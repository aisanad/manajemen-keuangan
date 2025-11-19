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
        Schema::table('guest_order_partner', function (Blueprint $table) {
            $table->foreignId('payment_methods_id')
            ->nullable() // Bisa null untuk data lama
            ->constrained('payment_methods') // Menghubungkan ke tabel payment_methods
            ->onDelete('cascade') // Hapus baris di guest_order_partner jika relasi di payment_methods dihapus
            ->after('partner_id'); // Letakkan setelah kolom partner_id
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('guest_order_partner', function (Blueprint $table) {
            $table->dropForeign(['payment_methods_id']);
            $table->dropColumn('payment_methods_id');
        });
    }
};