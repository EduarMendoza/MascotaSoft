<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ProgramaDeFormacion extends Model
{
    protected $table = 'tblprogramadeformacion';
    protected $primaryKey = 'NIS';
    public $timestamps = false;

    protected $fillable = [
        'Codigo',
        'Denominacion',
        'Observaciones'
    ];

    public function fichas()
    {
        return $this->hasMany(FichaDeCaracterizacion::class, 'tblprogramadeformacion_NIS');
    }
}
