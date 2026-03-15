<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Eps extends Model
{
    protected $table = 'tbleps';
    protected $primaryKey = 'NIS';
    public $timestamps = false;

    protected $fillable = [
        'RazonSocial',
        'Direccion',
        'Telefono',
        'CorreoInstitucional'
    ];
}
