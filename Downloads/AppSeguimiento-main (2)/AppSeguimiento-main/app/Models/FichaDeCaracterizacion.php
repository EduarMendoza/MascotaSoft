<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class FichaDeCaracterizacion extends Model
{
    protected $table = 'tblfichadecaracterizacion';
    protected $primaryKey = 'NIS';
    public $timestamps = false;

    protected $fillable = [
        'Codigo',
        'Denominacion',
        'Cupo',
        'FechaInicio',
        'FechaFin',
        'Observaciones',
        'tblprogramadeformacion_NIS',
        'tblcentrodeformacion_NIS'
    ];

    public function programa()
    {
        return $this->belongsTo(ProgramaDeFormacion::class, 'tblprogramadeformacion_NIS');
    }

    public function centro()
    {
        return $this->belongsTo(CentroDeFormacion::class, 'tblcentrodeformacion_NIS');
    }

    public function aprendices()
    {
        return $this->hasMany(Aprendiz::class, 'tblfichadecaracterizacion_NIS');
    }
}
