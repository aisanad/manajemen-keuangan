<?php

namespace Database\Seeders;

use App\Models\Partner;
use Illuminate\Database\Seeder;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;

class PartnerSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Partner::create(['name' => 'Tomi A', 'phone' => '081234567890', 'type' => 'customer']);
        Partner::create(['name' => 'Supplier X', 'phone' => '081234567891', 'type' => 'supplier']);
    }
}