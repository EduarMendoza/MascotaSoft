<?php

namespace App\Http\Controllers;

use App\Models\AlternativaEtapaProductiva;
use Illuminate\Http\Request;

class AlternativaEtapaController extends Controller
{
    public function index()
    {
        // Traemos los datos para la tabla
        $alternativas = AlternativaEtapaProductiva::all();


        // Esta línea busca: resources/views/alternativas/index.blade.php
        return view('alternativas.index', compact('alternativas'));
    }

    public function create()
    {
        // Busca: resources/views/alternativas/create.blade.php
        return view('alternativas.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'Nombre' => 'required|string|max:255',
        ]);

        AlternativaEtapaProductiva::create($request->all());

        return redirect()->route('alternativas.index')
            ->with('success', 'Creado correctamente');
    }

    public function show($id)
    {
        $alternativa = AlternativaEtapaProductiva::with('subtipos')->findOrFail($id);
        return view('alternativas.show', compact('alternativa'));
    }

    public function edit($id)
    {
        $alternativa = AlternativaEtapaProductiva::findOrFail($id);
        return view('alternativas.edit', compact('alternativa'));
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'Nombre' => 'required|string|max:255',
        ]);

        $alternativa = AlternativaEtapaProductiva::findOrFail($id);
        $alternativa->update($request->all());

        return redirect()->route('alternativas.index')
            ->with('success', 'Actualizado correctamente');
    }

    public function destroy($id)
    {
        $alternativa = AlternativaEtapaProductiva::findOrFail($id);
        $alternativa->delete();

        return redirect()->route('alternativas.index')
            ->with('success', 'Eliminado correctamente');
    }
}
