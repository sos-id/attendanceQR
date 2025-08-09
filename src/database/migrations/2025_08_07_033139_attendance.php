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
        //create table attendance
        Schema::create('attendance', function (Blueprint $table) {
            $table->id();
            $table->foreignId('event_participant_id');
            $table->date('check_in_time');
            $table->string('location');
            $table->string('device_ip');
            $table->string('created_at');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        //drop table
        Schema::dropIfExists('attendance');
    }
};
