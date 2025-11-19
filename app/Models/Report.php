<?php

namespace App\Models;

use Illuminate\Support\Carbon;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Report extends Model
{
    use HasFactory;

    protected $fillable = [
        'report_name',
        'report_date',
        'status',
        'note',
        'user_id'
    ];

    protected $casts = [
        'report_date' => 'datetime',
    ];

    // Relasi banyak ke satu (Laporan dibuat oleh satu pengguna)
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    // Relasi satu ke banyak (Laporan memiliki banyak detail laporan)
    public function reportDetails()
    {
        return $this->hasMany(ReportDetail::class);
    }

     protected static function booted()
    {
        static::created(function ($report) {
            $startOfMonth = Carbon::parse($report->report_date)->startOfMonth();
            $endOfMonth = Carbon::parse($report->report_date)->endOfMonth();

            for ($week = 1; $week <= 4; $week++) {
                $start = $startOfMonth->copy()->addDays(7 * ($week - 1));
                $end = $week < 4
                    ? $start->copy()->addDays(6)
                    : $endOfMonth;

                $totalSales = \App\Models\Sale::whereBetween('date', [$start, $end])
                    ->where('user_id', $report->user_id)
                    ->sum('total_amount');

                $totalExpenses = \App\Models\Expense::whereBetween('date', [$start, $end])
                    ->where('user_id', $report->user_id)
                    ->sum('amount');

                $report->weeklyReports()->create([
                    'week_number'    => $week,
                    'total_sales'    => $totalSales,
                    'total_expenses' => $totalExpenses,
                ]);
            }
        });
    }



    public function weeklyReports()
    {
        return $this->hasMany(WeeklyReport::class);
    }
}