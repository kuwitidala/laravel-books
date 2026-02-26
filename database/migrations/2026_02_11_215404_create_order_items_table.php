<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('order_items', function (Blueprint $table) {
            $table->id();
            $table->foreignId('order_id')->constrained('orders')->onDelete('cascade'); // к какому заказу
            $table->foreignId('book_id')->constrained('catalog')->onDelete('cascade'); // какая книга
            $table->integer('quantity')->default(1); // количество
            $table->decimal('price', 10, 2); // цена на момент заказа
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('order_items');
    }
};