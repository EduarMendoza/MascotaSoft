<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Aprendiz extends Model
{
    protected $table = 'tblaprendices';
    protected $primaryKey = 'NIS';
    public $incrementing = true;
    public $timestamps = false;

    protected $fillable = [
        'Numdoc',
        'Nombres',
        'Apellidos',
        'Direccion',
        'Telefono',
        'CorreoInstitucional',
        'CorreoPersonal',
        'Sexo',
        'FechaNac',
        'tbleps_NIS',
        'tbltipodedocumento_NIS',
        'tblfichadecaracterizacion_NIS'
    ];

    // Relación con EPS
    public function eps()
    {
        return $this->belongsTo(Eps::class, 'tbleps_NIS');
    }

    // Relación con TipoDocumento
    public function tipodocumento()
    {
        return $this->belongsTo(TipoDocumento::class, 'tbltipodedocumento_NIS');
    }

    // Relación con FichaDeCaracterizacion
    public function fichacaracterizacion()
    {
        return $this->belongsTo(FichaDeCaracterizacion::class, 'tblfichadecaracterizacion_NIS');
    }
}
