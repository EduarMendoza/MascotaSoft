<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Instructor extends Model
{
    protected $table = 'tblinstructores';
    protected $primaryKey = 'NIS';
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
        'tblcentrodeformacion_NIS',
        'tblentecoformadores_NIS'
    ];
}
