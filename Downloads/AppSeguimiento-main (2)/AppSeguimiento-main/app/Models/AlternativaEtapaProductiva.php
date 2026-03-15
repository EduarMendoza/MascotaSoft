<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AlternativaEtapaProductiva extends Model
{
    protected $table = 'alternativa_etapa_productiva';
    protected $primaryKey = 'NIS';
    public $timestamps = false;

    protected $fillable = ['Nombre'];

    public function subtipos()
    {
        return $this->hasMany(SubtipoAlternativa::class, 'alternativa_NIS');
    }
}
