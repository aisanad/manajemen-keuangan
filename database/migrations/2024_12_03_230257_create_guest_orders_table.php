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
        Schema::create('guest_orders', function (Blueprint $table) {
            $table->id();
            $table->string('order_number')->unique(); // Nomor pesanan
            $table->string('status')->default('pending'); // Status pesanan
            $table->timestamps();
        });

        // Tabel pivot untuk menyimpan hubungan antara pesanan dan produk
        Schema::create('guest_order_product', function (Blueprint $table) {
            $table->id();
            $table->foreignId('guest_order_id')->constrained()->onDelete('cascade');
            $table->foreignId('product_id')->constrained()->onDelete('cascade');
            $table->integer('quantity'); // Jumlah produk yang dipesan
            $table->decimal('price', 10, 2); // Harga produk pada saat dipesan
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('guest_order_product');
        Schema::dropIfExists('guest_orders');
    }
};
