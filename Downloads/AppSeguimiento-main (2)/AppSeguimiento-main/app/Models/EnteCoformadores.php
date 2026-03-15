<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Entecoformador extends Model
{
    protected $table = 'tblentecoformadores';
    protected $primaryKey = 'NIS';
    public $timestamps = false;

    protected $fillable = [
        'Numdoc',
        'Denominacion',
        'Observaciones'
    ];

    public function instructores()
    {
        return $this->hasMany(Instructor::class, 'tblentecoformadores_NIS');
    }
}
