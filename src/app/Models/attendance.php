<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class attendance extends Model
{

    use HasFactory;
    use SoftDeletes;

    protected $primaryKey = 'id'; // or null, depending on your needs
    protected $keyType = 'int';
    public $incrementing = true;
    public $timestamps = true;

    protected $dates = [
        'created_at',
        'updated_at',
        'deleted_at',
    ];

    protected $table = 'attendances';
    protected $fillable = [
        'id',
        'event_participant_id',
        'check_in_time',
        'location',
        'device_ip',
        'created_at',
    ];
    // public function eventParticipant()
    // {
    //     return $this->belongsTo(EventParticipants::class, 'event_participant_id');
    // }
}