<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SeleccionEtapa extends Model
{
    protected $table = 'seleccion_etapa';
    protected $primaryKey = 'NIS';
    public $timestamps = false;

    protected $fillable = [
        'tblaprendices_NIS',
        'subtipo_alternativa_NIS',
        'FechaRegistro'
    ];

    public function aprendiz()
    {
        return $this->belongsTo(Aprendiz::class, 'tblaprendices_NIS');
    }

    public function subtipo()
    {
        return $this->belongsTo(SubtipoAlternativa::class, 'subtipo_alternativa_NIS');
    }
}
