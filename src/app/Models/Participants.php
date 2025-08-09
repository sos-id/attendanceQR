<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Participants extends Model
{
    use HasFactory;
    use SoftDeletes;

    protected $tabel = "participants";
    protected $metaTable = "participants_meta";
    protected $fillable = [
        'full_name',
        'email',
        'phone',
        'position',
        'company_name',
    ];

    public function users() {
        return $this->hasMany(User::class)->withTrashed();
    }
}
