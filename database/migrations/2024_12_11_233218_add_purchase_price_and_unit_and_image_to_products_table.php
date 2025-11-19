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
        Schema::table('products', function (Blueprint $table) {
          // Menambahkan kolom harga beli setelah kolom harga jual
          $table->decimal('purchase_price', 10, 2)->after('price');

          // Menambahkan kolom satuan setelah kolom stok
          $table->enum('unit', ['pcs', 'set', 'box', 'tangkai'])->after('stock');

          // Menambahkan kolom gambar produk setelah kolom deskripsi
          $table->string('image')->nullable()->after('description');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('products', function (Blueprint $table) {
            // Menghapus kolom yang ditambahkan
            $table->dropColumn(['purchase_price', 'unit', 'image']);
        });
    }
};