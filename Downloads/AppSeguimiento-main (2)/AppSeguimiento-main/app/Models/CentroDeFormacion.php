<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class CentroDeFormacion extends Model
{
    protected $table = 'tblcentrodeformacion';
    protected $primaryKey = 'NIS';
    public $timestamps = false;

    protected $fillable = [
        'Codigo',
        'Denominacion',
        'Direccion',
        'Observaciones',
        'tblregional_NIS'
    ];

    public function regional()
    {
        return $this->belongsTo(Regional::class, 'tblregional_NIS');
    }

    public function fichas()
    {
        return $this->hasMany(FichaDeCaracterizacion::class, 'tblcentrodeformacion_NIS');
    }
}

