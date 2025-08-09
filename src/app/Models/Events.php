<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Testing\Fluent\Concerns\Has;

class Events extends Model
{
    use HasFactory;
    use SoftDeletes;


    protected $table = 'events';
    protected $metaTable = "event_meta";
    protected $fillable = [
        'event_name',
        'event_date',
        'description',
        'location',
        'created_by'
    ];

    protected static function boot()
    {
        parent::boot();
        static::creating(fn ($event) => $event->event_id = (string) \Illuminate\Support\Str::uuid());
    }

    public function creator()
    {
        // return $this->belongsTo(Admin::class, 'created_by');
    }

    public function sessions()
    {
        return $this->hasMany(Sessions::class, 'event_id');
    }
}
