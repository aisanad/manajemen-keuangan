<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('guest_orders', function (Blueprint $table) {
            $table->unsignedBigInteger('payment_methods_id')->nullable(); // Menambahkan kolom unsignedBigInteger untuk ID payment_methods
            $table->foreign('payment_methods_id')->references('id')->on('payment_methods')->onDelete('set null'); // Menambahkan constraint foreign key
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('guest_orders', function (Blueprint $table) {
            $table->dropForeign(['payment_methods_id']); // Hapus foreign key
            $table->dropColumn('payment_methods_id'); // Hapus kolom payment_methods_id
        });
    }
};