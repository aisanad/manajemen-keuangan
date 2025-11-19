<?php

namespace App\Models;

use Illuminate\Support\Carbon;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class WeeklyReport extends Model
{
    use HasFactory;

    protected $fillable = [
        'report_id',
        'week_number',
        'total_sales',
        'total_expenses',
    ];

    /**
     * Get the report that owns the weekly report.
     */
    public function report()
    {
        return $this->belongsTo(Report::class);
    }


    protected static function booted()
    {
        static::creating(function ($weeklyReport) {
            $report = \App\Models\Report::find($weeklyReport->report_id);

            if (!$report) return;

            $monthStart = \Carbon\Carbon::parse($report->report_date)->startOfMonth();
            $monthEnd = \Carbon\Carbon::parse($report->report_date)->endOfMonth();

            $week = $weeklyReport->week_number;

            switch ($week) {
                case 1:
                    $start = $monthStart->copy();
                    $end = $monthStart->copy()->addDays(6);
                    break;
                case 2:
                    $start = $monthStart->copy()->addDays(7);
                    $end = $monthStart->copy()->addDays(13);
                    break;
                case 3:
                    $start = $monthStart->copy()->addDays(14);
                    $end = $monthStart->copy()->addDays(20);
                    break;
                default:
                    $start = $monthStart->copy()->addDays(21);
                    $end = $monthEnd;
                    break;
            }

            $weeklyReport->total_sales = \App\Models\Sale::whereBetween('date', [$start, $end])
                ->where('user_id', $report->user_id)
                ->sum('total_amount');

            $weeklyReport->total_expenses = \App\Models\Expense::whereBetween('date', [$start, $end])
                ->where('user_id', $report->user_id)
                ->sum('amount');

            // Debug log (opsional)
            \Log::info("WeeklyReport {$report->report_name} week {$week}: sales = {$weeklyReport->total_sales}, expenses = {$weeklyReport->total_expenses}");
        });
    }
}
