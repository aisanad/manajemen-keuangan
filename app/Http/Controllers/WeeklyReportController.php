<?php

namespace App\Http\Controllers;

use Carbon\Carbon;
use App\Models\Sale;
use App\Models\Report;
use App\Models\Expense;
use App\Models\WeeklyReport;
use Illuminate\Http\Request;

class WeeklyReportController extends Controller
{
    public function index()
    {
        $weeklyReports = WeeklyReport::with('report')->latest()->paginate(10);

        foreach ($weeklyReports as $weeklyReport) {
            $report = $weeklyReport->report;

            if (!$report) continue;

            $startOfMonth = Carbon::parse($report->report_date)->copy()->startOfMonth();
            $endOfMonth = Carbon::parse($report->report_date)->copy()->endOfMonth();

            // Hitung tanggal berdasarkan minggu ke-
            $week = $weeklyReport->week_number;
            $start = $startOfMonth->copy()->addDays(($week - 1) * 7);
            $end = $week === 4 ? $endOfMonth : $start->copy()->addDays(6);

            // Hitung total penjualan dan pengeluaran di minggu tersebut
            $sales = Sale::whereBetween('date', [$start, $end])
                ->where('user_id', $report->user_id)
                ->sum('total_amount');

            $expenses = Expense::whereBetween('date', [$start, $end])
                ->where('user_id', $report->user_id)
                ->sum('amount');

            // Update ke database
            $weeklyReport->total_sales = $sales;
            $weeklyReport->total_expenses = $expenses;
            $weeklyReport->save();
        }

        // Ambil 1 laporan per nama (untuk modal atau tampilan opsional)
        $reports = Report::select('id', 'report_name')
            ->with('weeklyReports')
            ->orderBy('created_at', 'asc')
            ->get()
            ->groupBy('report_name')
            ->map(fn($group) => $group->first());

        $role = auth()->user()->role;

        return view('Backend.owner.laporan-mingguan.index', compact('weeklyReports', 'reports', 'role'));
    }


    public function store(Request $request)
    {
        $request->validate([
            'report_id' => 'required|exists:reports,id',
            'week_number' => 'required|integer|min:1|max:4',
            'total_sales' => 'required|numeric',
            'total_expenses' => 'required|numeric',
        ]);

        WeeklyReport::create([
            'report_id' => $request->report_id,
            'week_number' => $request->week_number,
            'total_sales' => $request->total_sales,
            'total_expenses' => $request->total_expenses,
        ]);

        return redirect()->route('weekly-reports.index')->with('success', 'Laporan Mingguan berhasil ditambahkan.');
    }

    public function show(string $id)
    {
        $weeklyReport = WeeklyReport::with('report')->findOrFail($id);
        return view('Backend.owner.laporan-mingguan.show', compact('weeklyReport'));
    }

    public function edit(string $id)
    {
        $weeklyReport = WeeklyReport::with('report')->findOrFail($id);
        $reports = Report::select('id', 'report_name')
            ->with('weeklyReports') // Optionally eager load related weekly reports
            ->orderBy('created_at', 'asc') // Ensure reports are ordered by creation date
            ->get()
            ->groupBy('report_name') // Group reports by their name
            ->map(function ($group) {
                return $group->first(); // Select the first (earliest) report from each group
            });
        return view('Backend.owner.laporan-mingguan.edit', compact('weeklyReport', 'reports'));
    }

    public function update(Request $request, string $id)
    {
        $request->validate([
            'report_id' => 'required|exists:reports,id',
            'week_number' => 'required|integer|min:1|max:4',
            'total_sales' => 'required|numeric',
            'total_expenses' => 'required|numeric',
        ]);

        $weeklyReport = WeeklyReport::findOrFail($id);
        $weeklyReport->update([
            'report_id' => $request->report_id,
            'week_number' => $request->week_number,
            'total_sales' => $request->total_sales,
            'total_expenses' => $request->total_expenses,
        ]);

        return redirect()->route('weekly-reports.index')->with('success', 'Laporan Mingguan berhasil diperbarui.');
    }

    public function destroy(string $id)
    {
        $weeklyReport = WeeklyReport::findOrFail($id);
        $weeklyReport->delete();

        return redirect()->route('weekly-reports.index')->with('success', 'Laporan Mingguan berhasil dihapus.');
    }
}
