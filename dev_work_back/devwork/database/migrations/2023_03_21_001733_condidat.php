<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('condidat', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('first_name',250)->unique();
            $table->string('email');
            $table->integer('numberphone');
            $table->integer('age');
            $table->string('skill');
            $table->rememberToken();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        //
    }
};
