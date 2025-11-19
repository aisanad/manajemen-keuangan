<?php

namespace Database\Seeders;

use App\Models\PaymentMethod;
use Illuminate\Database\Seeder;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;

class PaymentMethodSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        PaymentMethod::insert([
            ['method_name' => 'Tunai', 'type' => 'DP 50%', 'created_at' => now(), 'updated_at' => now()],
            ['method_name' => 'Non-Tunai', 'type' => 'Transfer', 'created_at' => now(), 'updated_at' => now()],
        ]);
    }
}