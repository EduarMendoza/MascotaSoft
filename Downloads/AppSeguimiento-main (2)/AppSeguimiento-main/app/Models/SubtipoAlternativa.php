<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SubtipoAlternativa extends Model
{
    protected $table = 'subtipo_alternativa';
    protected $primaryKey = 'NIS';
    public $timestamps = false;

    protected $fillable = ['Nombre', 'alternativa_NIS'];

    public function alternativa()
    {
        return $this->belongsTo(AlternativaEtapaProductiva::class, 'alternativa_NIS');
    }
}
