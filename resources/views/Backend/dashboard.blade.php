@extends('Backend.main')

@section('title', 'Dashboard')
@section('page', 'Dashboard')
@section('content')
<div class="row">
    <div class="col-xl-3 col-md-4 col-sm-6 mb-4">
        <div class="card">
            <div class="card-header p-3 pt-2">
                <div
                    class="icon icon-lg icon-shape bg-gradient-dark shadow-dark text-center border-radius-xl mt-n4 position-absolute">
                    <i class="material-icons opacity-10">weekend</i>
                </div>
                <div class="text-end pt-1">
                    <p class="text-sm mb-0 text-capitalize">Today's Money</p>
                    <h4 class="mb-0">
                        @isset($data['today_money'])
                        Rp.{{ number_format($data['today_money'], 0, ',', '.') }}
                        @else
                        Data not available
                        @endisset
                    </h4>
                </div>
            </div>
            <hr class="dark horizontal my-0">
            <div class="card-footer p-3">
                <p class="mb-0">
                    @isset($data['money_change'])
                    <span class="text-success text-sm font-weight-bolder">{{ $data['money_change'] }}</span>
                    @else
                    <span class="text-warning text-sm">No change data available</span>
                    @endisset
                </p>
            </div>
        </div>
    </div>

    <div class="col-xl-3 col-md-4 col-sm-6 mb-4">
        <div class="card">
            <div class="card-header p-3 pt-2">
                <div
                    class="icon icon-lg icon-shape bg-gradient-primary shadow-primary text-center border-radius-xl mt-n4 position-absolute">
                    <i class="material-icons opacity-10">account_balance_wallet</i>
                </div>
                <div class="text-end pt-1">
                    <p class="text-sm mb-0 text-capitalize">Total Expenses</p>
                    <h4 class="mb-0">
                        @isset($data['expenses'])
                        Rp. {{ number_format($data['expenses'], 0, ',', '.') }}
                        @else
                        Data not available
                        @endisset
                    </h4>
                </div>
            </div>
            <hr class="dark horizontal my-0">
            <div class="card-footer p-3">
                <p class="mb-0">
                    @isset($data['expenses_change'])
                    <span class="text-danger text-sm font-weight-bolder">{{ $data['expenses_change'] }}</span>
                    @else
                    <span class="text-warning text-sm">No change data available</span>
                    @endisset
                </p>
            </div>
        </div>
    </div>

    <div class="col-xl-3 col-md-4 col-sm-6 mb-4">
        <div class="card">
            <div class="card-header p-3 pt-2">
                <div
                    class="icon icon-lg icon-shape bg-gradient-success shadow-success text-center border-radius-xl mt-n4 position-absolute">
                    <i class="material-icons opacity-10">person</i>
                </div>
                <div class="text-end pt-1">
                    <p class="text-sm mb-0 text-capitalize">Total Users</p>
                    <h4 class="mb-0">
                        @isset($data['users'])
                        {{ number_format($data['users']) }}
                        @else
                        Data not available
                        @endisset
                    </h4>
                </div>
            </div>
            <hr class="dark horizontal my-0">
            <div class="card-footer p-3">
                <p class="mb-0">
                    @isset($data['users_change'])
                    <span class="text-success text-sm font-weight-bolder">{{ $data['users_change'] }}</span>
                    @else
                    <span class="text-warning text-sm">No change data available</span>
                    @endisset
                </p>
            </div>
        </div>
    </div>

    <div class="col-xl-3 col-md-4 col-sm-6 mb-4">
        <div class="card">
            <div class="card-header p-3 pt-2">
                <div
                    class="icon icon-lg icon-shape bg-gradient-info shadow-info text-center border-radius-xl mt-n4 position-absolute">
                    <i class="material-icons opacity-10">weekend</i>
                </div>
                <div class="text-end pt-1">
                    <p class="text-sm mb-0 text-capitalize">Sales</p>
                    <h4 class="mb-0">
                        @isset($data['sales'])
                        Rp. {{ number_format($data['sales'], 0, ',', '.') }}
                        @else
                        Data not available
                        @endisset
                    </h4>
                </div>
            </div>
            <hr class="dark horizontal my-0">
            <div class="card-footer p-3">
                <p class="mb-0">
                    @isset($data['sales_change'])
                    <span class="text-success text-sm font-weight-bolder">{{ $data['sales_change'] }}</span>
                    @else
                    <span class="text-warning text-sm">No change data available</span>
                    @endisset
                </p>
            </div>
        </div>
    </div>
    <div class="col-xl-12 col-md-4 col-sm-6 mb-4">
        <div class="card">
            <div class="card-header p-3 pt-2">
                <div class="icon icon-lg icon-shape
                        {{ $data['profit_or_loss_status'] === 'profit' ? 'bg-gradient-warning shadow-success' : 'bg-gradient-danger shadow-danger' }}
                        text-center border-radius-xl mt-n4 position-absolute">
                    <i class="material-icons opacity-10">
                        {{ $data['profit_or_loss_status'] === 'profit' ? 'trending_up' : 'trending_down' }}
                    </i>
                </div>
                <div class="text-end pt-1">
                    <p class="text-sm mb-0 text-capitalize">This Month's Result</p>
                    <h4 class="mb-0">
                        Rp. {{ number_format($data['profit_or_loss_amount'], 0, ',', '.') }}
                    </h4>
                </div>
            </div>
            <hr class="dark horizontal my-0">
            <div class="card-footer p-3">
                @if ($data['profit_or_loss_status'] === 'profit')
                <p class="mb-1 text-success text-sm font-weight-bolder">
                    <i class="material-icons text-success text-gradient me-1">trending_up</i>
                    Profit this month
                </p>
                @else
                <p class="mb-1 text-danger text-sm font-weight-bolder">
                    <i class="material-icons text-danger text-gradient me-1">trending_down</i>
                    Loss this month
                </p>
                @endif

                @isset($data['profit_or_loss_change'])
                <p class="text-sm text-muted mt-1">
                    {{ $data['profit_or_loss_change'] }} dibanding bulan lalu
                </p>
                @else
                <p class="text-sm text-warning mt-1">
                    Tidak ada data perbandingan bulan lalu
                </p>
                @endisset
            </div>
        </div>
    </div>
</div>


<div class="card">
    <div class="card-body">
        <form method="GET" action="{{ route('dashboard') }}"
            class="d-flex align-items-center justify-content-end flex-wrap">
            <label for="month" class="me-2 mb-0">
                <i class="fas fa-calendar-alt me-1"></i> Bulan:
            </label>
            <select name="month" id="month" class="form-select w-auto me-3" onchange="this.form.submit()">
                @for ($m = 1; $m <= 12; $m++) <option value="{{ $m }}"
                    {{ request('month', now()->month) == $m ? 'selected' : '' }}>
                    {{ \Carbon\Carbon::create()->month($m)->translatedFormat('F') }}
                    </option>
                    @endfor
            </select>

            <label for="year" class="me-2 mb-0">
                <i class="fas fa-calendar-alt me-1"></i> Tahun:
            </label>
            <select name="year" id="year" class="form-select w-auto" onchange="this.form.submit()">
                @for ($y = now()->year; $y >= now()->year - 5; $y--)
                <option value="{{ $y }}" {{ request('year', now()->year) == $y ? 'selected' : '' }}>{{ $y }}</option>
                @endfor
            </select>
        </form>

    </div>
</div>



<div class="row">
    <div class="col-lg-6">
        <div class="card">
            <div class="card-header pb-0">
                <h6>Grafik Tren Pendapatan</h6>
            </div>
            <div class="card-body">
                <div class="chart-container" style="position: relative; width: 100%;">
                    <div title="{{ $data['sales_regression']['equation'] }}">
                        <img src="{{ route('chart.revenue', [
    'labels' => json_encode($data['sales_labels']),
    'data' => json_encode($data['sales_data']),
    'month' => \Carbon\Carbon::create()->month(request('month', now()->month))->translatedFormat('F'),
    'year' => request('year', now()->year)
]) }}" class="img-fluid" alt="Grafik Tren Pendapatan" style="max-height: 400px; display: block; margin: auto;" />
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="col-lg-6">
        <div class="card">
            <div class="card-header pb-0">
                <h6>Grafik Tren Pengeluaran</h6>
            </div>
            <div class="card-body">
                <div class="chart-container" style="position: relative; width: 100%;">
                    <div title="{{ $data['expense_regression']['equation'] }}">
                        <img src="{{ route('chart.expense', [
    'labels' => json_encode($data['expense_labels']),
    'data' => json_encode($data['expense_data']),
    'month' => \Carbon\Carbon::create()->month(request('month', now()->month))->translatedFormat('F'),
    'year' => request('year', now()->year)
]) }}" class="img-fluid" alt="Grafik Tren Pengeluaran" style="max-height: 400px; display: block;
                        margin: auto;" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>


<div class="row mt-4">
    <div class="col-lg-8 col-md-6 mb-md-0 mb-4">
        <div class="card">
            <div class="card-header pb-0">
                <div class="row">
                    <div class="col-lg-6 col-7">
                        <h6>Sales Details</h6>
                        <p class="text-sm mb-0">
                            <i class="fa fa-check text-info" aria-hidden="true"></i>
                            <span class="font-weight-bold">{{ $data['sales_details']->count() }} items</span> sold
                            this
                            month
                        </p>
                    </div>
                    <div class="col-lg-6 col-5 my-auto text-end">
                        <div class="dropdown float-lg-end pe-4">
                            <a class="cursor-pointer" id="dropdownTable" data-bs-toggle="dropdown"
                                aria-expanded="false">
                                <i class="fa fa-ellipsis-v text-secondary"></i>
                            </a>
                            <ul class="dropdown-menu px-2 py-3 ms-sm-n4 ms-n5" aria-labelledby="dropdownTable">
                                <li><a class="dropdown-item border-radius-md" href="javascript:;">Action</a></li>
                                <li><a class="dropdown-item border-radius-md" href="javascript:;">Another action</a>
                                </li>
                                <li><a class="dropdown-item border-radius-md" href="javascript:;">Something else
                                        here</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
            <div class="card-body px-0 pb-2">
                <div class="table-responsive">
                    <table class="table align-items-center mb-0">
                        <thead>
                            <tr>
                                <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">
                                    Product
                                </th>
                                <th class="text-uppercase text-secondary text-xxs font-weight-bolder opacity-7 ps-2">
                                    Quantity</th>
                                <th
                                    class="text-center text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">
                                    Price</th>
                                <th
                                    class="text-center text-uppercase text-secondary text-xxs font-weight-bolder opacity-7">
                                    SubTotal</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($data['sales_details'] as $detail)
                            @php
                            $pricePerUnit = $detail->quantity > 0 ? $detail->subtotal / $detail->quantity : 0;
                            @endphp
                            <tr>
                                <td>
                                    <div class="d-flex px-2 py-1">
                                        <div>
                                            <img src="{{ asset('storage/' . $detail->product->image) }}"
                                                class="avatar avatar-sm me-3" alt="{{ $detail->product->name }}">
                                        </div>
                                        <div class="d-flex flex-column justify-content-center">
                                            <h6 class="mb-0 text-sm">{{ $detail->product->product_name }}</h6>
                                        </div>
                                    </div>
                                </td>
                                <td class="align-middle text-center text-sm">
                                    <span class="text-xs font-weight-bold">{{ $detail->quantity }}</span>
                                </td>
                                <td class="align-middle text-center text-sm">
                                    <span
                                        class="text-xs font-weight-bold">Rp.{{ number_format($pricePerUnit, 2) }}</span>
                                </td>
                                <td class="align-middle text-center text-sm">
                                    <span class="text-xs font-weight-bold">Rp.
                                        {{ number_format($detail->subtotal, 2) }}</span>
                                </td>
                            </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>


    <div class="col-lg-4 col-md-6">
        <div class="card h-100">
            <div class="card-header pb-0">
                <h6>Orders Overview</h6>
                <p class="text-sm">
                    <i class="fa fa-arrow-up text-success" aria-hidden="true"></i>
                    <span class="font-weight-bold">{{ $recentOrders->count() }}</span> orders this month
                </p>
            </div>
            <div class="card-body p-3">
                <div class="timeline timeline-one-side">
                    @forelse($recentOrders as $order)
                    <div class="timeline-block mb-3">
                        <span class="timeline-step">
                            <i class="material-icons text-success text-gradient">shopping_cart</i>
                        </span>
                        <div class="timeline-content">
                            <h6 class="text-dark text-sm font-weight-bold mb-0">
                                Order #{{ $order->id }} - Rp.{{ number_format($order->total_amount, 0, ',', '.') }}
                            </h6>
                            <p class="text-secondary font-weight-bold text-xs mt-1 mb-0">
                                {{ $order->formatted_date }}
                            </p>
                            <div class="alert alert-info py-2 px-2 d-inline-block text-white text-xs font-weight-bold">
                                <i class="fas fa-check-circle"></i> Diproses
                            </div>
                            <p class="text-sm text-muted mb-0">
                                <i class="fas fa-user text-info"></i> {{ $order->user->nama ?? 'Guest' }}
                            </p>
                            <p class="text-sm text-muted">
                                <i class="fas fa-money-bill text-warning"></i>
                                {{ $order->paymentMethod->method_name ?? 'Unknown' }}
                            </p>
                        </div>
                    </div>
                    @empty
                    <div class="timeline-block mb-3">
                        <span class="timeline-step">
                            <i class="material-icons text-dark text-gradient">info</i>
                        </span>
                        <div class="timeline-content">
                            <h6 class="text-dark text-sm font-weight-bold mb-0">No recent orders</h6>
                            <p class="text-secondary font-weight-bold text-xs mt-1 mb-0">
                                There are no orders to display.
                            </p>
                        </div>
                    </div>
                    @endforelse
                </div>
            </div>
        </div>
    </div>



</div>

<style>
.chart-container {
    overflow: hidden;
    text-align: center;
    max-height: 400px;
}
</style>

<canvas id="revenueChart" height="400"></canvas>
<script>
const ctx = document.getElementById('revenueChart').getContext('2d');

const labels = @json($data['sales_labels']);
const dataValues = @json($data['sales_data']);
const selectedYear = {
    {
        request('year', now() - > year)
    }
};

// Hitung regresi linear (sederhana)
function linearRegression(y, x) {
    const n = y.length;
    const sum_x = x.reduce((a, b) => a + b, 0);
    const sum_y = y.reduce((a, b) => a + b, 0);
    const sum_xy = x.reduce((sum, xi, i) => sum + xi * y[i], 0);
    const sum_x2 = x.reduce((sum, xi) => sum + xi * xi, 0);

    const slope = (n * sum_xy - sum_x * sum_y) / (n * sum_x2 - sum_x * sum_x);
    const intercept = (sum_y - slope * sum_x) / n;

    return {
        slope,
        intercept
    };
}

const x = labels.map((_, i) => i + 1);
const regression = linearRegression(dataValues, x);

// Buat garis regresi
const regressionData = x.map(xi => regression.slope * xi + regression.intercept);

new Chart(ctx, {
    type: 'bar',
    data: {
        labels,
        datasets: [{
                label: 'Pendapatan',
                data: dataValues,
                backgroundColor: 'rgba(233,30,99,0.6)',
            },
            {
                label: 'Regresi Linear',
                data: regressionData,
                type: 'line',
                borderColor: 'rgba(184,134,11,1)',
                fill: false,
                tension: 0.3
            }
        ]
    },
    options: {
        plugins: {
            tooltip: {
                callbacks: {
                    footer: () =>
                        `Rumus: y = ${regression.slope.toFixed(2)}x + ${regression.intercept.toFixed(2)}`
                }
            }
        },
        scales: {
            y: {
                beginAtZero: true
            }
        }
    }
});
</script>


@endsection
