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
Schema::create('payments', function (Blueprint $table) {
    $table->id();
    $table->foreignId('user_id')->constrained()->onDelete('cascade');
    $table->foreignId('package_id')->nullable()->constrained()->onDelete('set null');
    $table->string('menu_name')->nullable();
    $table->decimal('amount', 10, 2)->default(0);
    $table->string('method'); // bank_transfer | qr_code
    $table->string('status')->default('pending'); // pending | approved | rejected
    $table->string('proof')->nullable();
    $table->text('bank_account_info')->nullable();
    $table->string('qr_code_url')->nullable();
    $table->text('reject_reason')->nullable();
    $table->timestamps();
});

    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('payments');
    }
};
