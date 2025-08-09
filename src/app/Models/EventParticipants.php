<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class EventParticipants extends Model
{
    protected $table = 'event_participants';

    protected $fillable = [
        'participant_id',
        'event_id',
        'session_id',
        'registration_status',
        'assigned_table',
    ];


    public function participant()
    {
        return $this->belongsTo(Participants::class);
    }

    public function event()
    {
        return $this->belongsTo(Event::class);
    }

    public function session()
    {
        return $this->belongsTo(Sessions::class);
    }

    public function attendance()
    {
        return $this->hasOne(Attendance::class);
    }
}
