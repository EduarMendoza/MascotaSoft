<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class TipoDocumento extends Model
{
    protected $table = 'tbltipodedocumento';
    protected $primaryKey = 'NIS';
    public $timestamps = false;

    protected $fillable = [
        'Denominacion',
        'Observaciones'
    ];
}
