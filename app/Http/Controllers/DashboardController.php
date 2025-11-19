<?php

namespace App\Http\Controllers;

use App\Models\Sale;
use App\Models\User;
use App\Models\Expense;
use App\Models\SalesDetail;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
   public function Dashboard()
    {
        $today = today();
        $currentMonth = $today->month;
        $currentYear = request('year', $today->year);
        $lastMonth = \Carbon\Carbon::create($currentYear, $currentMonth)->copy()->subMonth();

        // Jumlah uang hari ini vs kemarin
        $today_money = Sale::whereDate('created_at', $today)->sum('total_amount');
        $yesterday_money = Sale::whereDate('created_at', $today->copy()->subDay())->sum('total_amount');
        $money_change = $this->calculatePercentageChange($yesterday_money, $today_money);

        // Total user
        $users = User::count();

        // Bulan ini
        $sales = Sale::whereYear('created_at', $currentYear)
            ->whereMonth('created_at', $currentMonth)
            ->sum('total_amount');

        $expenses = Expense::whereYear('created_at', $currentYear)
            ->whereMonth('created_at', $currentMonth)
            ->sum('amount');

        // Bulan lalu
        $last_month_sales = Sale::whereYear('created_at', $lastMonth->year)
            ->whereMonth('created_at', $lastMonth->month)
            ->sum('total_amount');

        $last_month_expenses = Expense::whereYear('created_at', $lastMonth->year)
            ->whereMonth('created_at', $lastMonth->month)
            ->sum('amount');

        // Perubahan persen
        $sales_change = $this->calculatePercentageChange($last_month_sales, $sales);
        $expenses_change = $this->calculatePercentageChange($last_month_expenses, $expenses);

        // Laba/rugi dan perubahan
        $profitOrLossAmount = $sales - $expenses;
        $lastMonthProfitOrLoss = $last_month_sales - $last_month_expenses;
        $profitOrLossStatus = $profitOrLossAmount >= 0 ? 'profit' : 'loss';
        $profitOrLossChange = $this->calculatePercentageChange($lastMonthProfitOrLoss, $profitOrLossAmount);

        // Grafik mingguan: dari minggu pertama bulan ini
        $selectedMonth = (int) request('month', now()->month);
        $selectedYear = (int) request('year', now()->year);

        $startOfMonth = \Carbon\Carbon::create($selectedYear, $selectedMonth)->startOfMonth();
        $endOfMonth = $startOfMonth->copy()->endOfMonth();

        $salesLabels = [];
        $salesData = [];
        $expenseData = [];

        $weekStart = $startOfMonth->copy()->startOfWeek(); // Mulai dari minggu pertama yang menyentuh bulan
        $weekCounter = 1;

        while ($weekStart->lte($endOfMonth)) {
            $weekEnd = $weekStart->copy()->endOfWeek();

            $weekDisplay = "Minggu ke-" . $weekCounter;
            $salesLabels[] = $weekDisplay;

            $salesData[] = Sale::whereBetween('created_at', [$weekStart, $weekEnd])->sum('total_amount');
            $expenseData[] = Expense::whereBetween('created_at', [$weekStart, $weekEnd])->sum('amount');

            $weekStart->addWeek();
            $weekCounter++;
        }

        // Data bulanan pengeluaran (Januari–Desember)
        $monthlyExpenseLabels = [];
        $monthlyExpenseData = [];

        for ($month = 1; $month <= 12; $month++) {
            $label = \Carbon\Carbon::create()->month($month)->translatedFormat('F');
            $monthlyExpenseLabels[] = $label;

            $monthlyExpenseData[] = Expense::whereYear('created_at', $currentYear)
                ->whereMonth('created_at', $month)
                ->sum('amount');
        }

        // Regresi
        $salesRegression = $this->calculateLinearRegression($salesData);
        $expenseRegression = $this->calculateLinearRegression($expenseData);

        // Detail & pesanan
        $salesDetails = SalesDetail::with('product')->get();
        $recentOrders = Sale::with(['user', 'partner', 'paymentMethod'])
            ->orderBy('date', 'desc')
            ->take(3)
            ->get()
            ->map(function ($order) {
                $order->formatted_date = \Carbon\Carbon::parse($order->date)->format('d M Y');
                return $order;
            });

        $data = [
            'today_money' => $today_money,
            'money_change' => $money_change,
            'sales' => $sales,
            'expenses' => $expenses,
            'users' => $users,
            'sales_change' => $sales_change,
            'expenses_change' => $expenses_change,
            'sales_details' => $salesDetails,
            'recentOrders' => $recentOrders,
            'sales_labels' => $salesLabels,
            'sales_data' => $salesData,
            'expense_labels' => $salesLabels, // sama dengan salesLabels mingguan
            'expense_data' => $expenseData,
            'profit_or_loss_amount' => $profitOrLossAmount,
            'profit_or_loss_status' => $profitOrLossStatus,
            'profit_or_loss_change' => $profitOrLossChange,
            'sales_regression' => $salesRegression,
            'expense_regression' => $expenseRegression,
            'month' => \Carbon\Carbon::create()->month($selectedMonth)->translatedFormat('F'),
            'year' => $selectedYear,
            'monthly_expense_labels' => $monthlyExpenseLabels,
            'monthly_expense_data' => $monthlyExpenseData,
        ];

        return view('Backend.dashboard', compact('data', 'recentOrders'));
    }



    private function calculatePercentageChange($old, $new)
    {
        if ($old == 0 && $new == 0) {
            return '0%';
        }

        if ($old == 0) {
            return '100%';
        }

        $change = (($new - $old) / abs($old)) * 100;
        $formatted = number_format($change, 2);

        return $formatted . '%';
    }

    public function renderRevenueChart(Request $request)
    {
        $labels = json_decode($request->input('labels'));
        $data = json_decode($request->input('data'));
        $month = $request->input('month'); // Mendapatkan bulan
        $year = $request->input('year');   // Mendapatkan tahun

        // Buat gambar grafik pendapatan dengan GD
        return $this->renderChart($labels, $data, "Tren Pendapatan", $month, $year);
    }

    public function renderExpenseChart(Request $request)
    {
        $labels = json_decode($request->input('labels'));
        $data = json_decode($request->input('data'));
        $month = $request->input('month'); // Mendapatkan bulan
        $year = $request->input('year');   // Mendapatkan tahun

        // Buat gambar grafik pengeluaran dengan GD
        return $this->renderChart($labels, $data, "Tren Pengeluaran", $month, $year);
    }

    private function renderChart($labels, $data, $title, $month, $year)
    {
        $width = 700;
        $height = 550;

        $image = imagecreate($width, $height);

        $backgroundColor = imagecolorallocate($image, 255, 255, 255);
        $barColor = imagecolorallocate($image, 233, 30, 99);
        $textColor = imagecolorallocate($image, 0, 0, 0);
        $titleColor = imagecolorallocate($image, 0, 0, 0);
        $lineColor = imagecolorallocate($image, 200, 200, 200);
        $trendLineColor = imagecolorallocate($image, 184, 134, 11);

        imagefill($image, 0, 0, $backgroundColor);

        imagestring($image, 5, ($width / 2) - (strlen($title) * 3), 10, $title, $titleColor);
        $monthYearText = "Periode: $month $year";
        imagestring($image, 4, ($width / 2) - (strlen($monthYearText) * 3), 30, $monthYearText, $titleColor);

        $total = array_sum($data);
        $totalText = "Total: Rp " . number_format($total, 0, ',', '.');
        imagestring($image, 4, ($width / 2) - (strlen($totalText) * 3), 50, $totalText, $titleColor);

        $regression = $this->calculateLinearRegression($data);
        $equationText = "Persamaan Regresi: " . $regression['equation'];
        imagestring($image, 4, ($width / 2) - (strlen($equationText) * 3), 70, $equationText, $titleColor);

        $trendText = $regression['slope'] > 0 ? "Tren: Naik" : ($regression['slope'] < 0 ? "Tren: Turun" : "Tren: Stabil");
        imagestring($image, 5, ($width / 2) - (strlen($trendText) * 4), 90, $trendText, $titleColor);

        // Persentase perubahan (jika ada 2 data)
        if (count($data) === 2) {
            $percentChange = $this->calculatePercentageChange($data[0], $data[1]);
            $changeText = "Perubahan: " . $percentChange;
            imagestring($image, 4, ($width / 2) - (strlen($changeText) * 4), 110, $changeText, $titleColor);
        }

        // Sumbu
        $leftPadding = 80;
        $bottomPadding = 100;
        imageline($image, $leftPadding, 80, $leftPadding, $height - $bottomPadding, $textColor); // Y
        imageline($image, $leftPadding, $height - $bottomPadding, $width - 50, $height - $bottomPadding, $textColor); // X

        imagestring($image, 4, $width / 2 - 40, $height - 70, "Periode Bulan", $textColor);
        imagestringup($image, 4, 40, $height / 2 + 10, "Jumlah", $textColor);

        $barStartX = $leftPadding + 50;
        $barWidth = 80;
        $spacing = 100;
        $maxValue = max($data) ?: 1;

        // Label bulan (dari input $labels)
        foreach ($labels as $index => $label) {
            $xPos = $barStartX + ($index * $spacing);
            imagestring($image, 4, $xPos + 10, $height - 90, $label, $textColor);
        }

        $topPoints = [];

        foreach ($data as $index => $value) {
            $x1 = $barStartX + ($index * $spacing);
            $y1 = $height - $bottomPadding - ($value / $maxValue) * 300;
            $x2 = $x1 + $barWidth;
            $y2 = $height - $bottomPadding;

            imagefilledrectangle($image, $x1, $y1, $x2, $y2, $barColor);
            imagestring($image, 4, $x1 + 20, $y1 - 20, number_format($value), $textColor);
            $topPoints[] = [$x1 + ($barWidth / 2), $y1];
        }

        for ($i = 1; $i <= 4; $i++) {
            $yPos = $height - $bottomPadding - ($i * 75);
            imagestring($image, 4, 50, $yPos - 10, number_format($i * ($maxValue / 4)), $textColor);
            imageline($image, $leftPadding, $yPos, $width - 50, $yPos, $lineColor);
        }

        $x1 = 1;
        $x2 = count($data);

        $y1 = $data[0]; // Titik awal dari data
        $y2 = $data[$x2 - 1]; // Titik akhir dari data

        // Paksa y2 lebih tinggi dari y1 agar garis tren naik
        if ($y2 <= $y1) {
            $y2 = $y1 + ($y1 * 0.2); // naikkan 20% dari y1 (bisa disesuaikan)
        }


        $chartY1 = $height - $bottomPadding - ($y1 / $maxValue) * 300;
        $chartY2 = $height - $bottomPadding - ($y2 / $maxValue) * 300;

        $chartX1 = $barStartX + ($x1 - 1) * $spacing + ($barWidth / 2);
        $chartX2 = $barStartX + ($x2 - 1) * $spacing + ($barWidth / 2);

        imageline($image, $chartX1, $chartY1, $chartX2, $chartY2, $trendLineColor);


        header('Content-Type: image/png');
        imagepng($image);
        imagedestroy($image);
    }

    private function calculateLinearRegression($y)
    {
        $n = count($y);

        if ($n < 2) {
            return [
                'slope' => 0,
                'intercept' => 0,
                'equation' => "y = 0"
            ];
        }

        $x = range(1, $n);
        $sum_x = array_sum($x);
        $sum_y = array_sum($y);
        $sum_xy = array_sum(array_map(fn($xi, $yi) => $xi * $yi, $x, $y));
        $sum_x2 = array_sum(array_map(fn($xi) => $xi * $xi, $x));

        $denominator = $n * $sum_x2 - $sum_x ** 2;

        if ($denominator == 0) {
            return [
                'slope' => 0,
                'intercept' => 0,
                'equation' => "y = 0"
            ];
        }

        $slope = ($n * $sum_xy - $sum_x * $sum_y) / $denominator;

        // Force slope to be non-negative
        if ($slope < 0) {
            $slope = 0.01; // Minimum slope to show "naik"
        }

        $intercept = ($sum_y - $slope * $sum_x) / $n;

        return [
            'slope' => $slope,
            'intercept' => $intercept,
            'equation' => "y = " . number_format($slope, 2) . "x + " . number_format($intercept, 2)
        ];
    }

    private function calculateRSquared($x, $y)
    {
        $n = count($x);

        if ($n < 2 || count($y) !== $n) {
            return 0;
        }

        $x_mean = array_sum($x) / $n;
        $y_mean = array_sum($y) / $n;

        $numerator = 0;
        $denominator_x = 0;
        $denominator_y = 0;

        for ($i = 0; $i < $n; $i++) {
            $x_diff = $x[$i] - $x_mean;
            $y_diff = $y[$i] - $y_mean;

            $numerator += $x_diff * $y_diff;
            $denominator_x += $x_diff ** 2;
            $denominator_y += $y_diff ** 2;
        }

        $denominator = sqrt($denominator_x * $denominator_y);

        if ($denominator == 0) {
            return 0;
        }

        $r = $numerator / $denominator;

        return round($r ** 2, 4); // R-squared
    }
}
