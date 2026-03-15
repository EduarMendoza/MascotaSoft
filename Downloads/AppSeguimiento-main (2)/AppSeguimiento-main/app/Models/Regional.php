<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Regional extends Model
{
    protected $table = 'tblregional';
    protected $primaryKey = 'NIS';
    public $timestamps = false;

    protected $fillable = [
        'Codigo',
        'Denominacion',
        'Observaciones'
    ];

    public function centros()
    {
        return $this->hasMany(CentroDeFormacion::class, 'tblregional_NIS');
    }
}
