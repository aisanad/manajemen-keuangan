<?php

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Database\Migrations\Migration;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('payment_types', function (Blueprint $table) {
            $table->id();
            $table->string('name');  // Nama jenis pembayaran (Tunai, Non Tunai)
            $table->timestamps();
        });

         // Tambahkan data default ke tabel payment_types
         DB::table('payment_types')->insert([
            ['name' => 'Tunai'],
            ['name' => 'Non Tunai'],
        ]);
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('payment_types');
    }
};