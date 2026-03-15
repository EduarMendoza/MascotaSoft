<?php

namespace App\Http\Controllers;

use App\Models\Aprendiz;
use App\Models\Eps;
use App\Models\TipoDocumento;
use App\Models\FichaDeCaracterizacion;
use Illuminate\Http\Request;

class AprendicesController extends Controller
{
    // Método Que Muestra El inicio de la vista
    public function index()
    {
        // Cargar relaciones para mostrar datos completos
        $data = Aprendiz::with(['eps', 'tipodocumento', 'fichacaracterizacion'])->get();

        return view('aprendices.index', compact('data'));
    }

    // Método encargado de retornar al formulario para crear aprendices
    public function create()
    {
        $eps = Eps::all();
        $tipodocumento = TipoDocumento::all();
        $fichas = FichaDeCaracterizacion::all();

        return view('aprendices.create', compact('eps', 'tipodocumento', 'fichas'));
    }

    // Método para guardar la información
    public function store(Request $request)
    {
        $validate = $request->validate([
            'Numdoc' => 'required|numeric|unique:tblaprendices,Numdoc',
            'Nombres' => 'required|string|max:100',
            'Apellidos' => 'required|string|max:100',
            'Direccion' => 'required|string|max:150',
            'Telefono' => 'required|numeric',
            'CorreoInstitucional' => 'required|email|unique:tblaprendices,CorreoInstitucional',
            'CorreoPersonal' => 'required|email',
            'Sexo' => 'required|in:1,0',
            'FechaNac' => 'required|date',
            'tbleps_NIS' => 'required|integer|exists:tbleps,NIS',
            'tbltipodedocumento_NIS' => 'required|integer|exists:tbltipodedocumento,NIS',
            'tblfichadecaracterizacion_NIS' => 'required|integer|exists:tblfichadecaracterizacion,NIS'
        ]);

        Aprendiz::create($validate);

        return redirect()->route('aprendices.index')
            ->with('success', 'Aprendiz creado correctamente');
    }

    // Vista para ver detalles del aprendiz
    public function show($id)
    {
        // Cargar relaciones para mostrar datos completos
        $data = Aprendiz::with(['eps', 'tipodocumento', 'fichacaracterizacion'])->findOrFail($id);

        return view('aprendices.show', compact('data'));
    }

    // Retorna a la vista editar
    public function edit($id)
    {
        $data = Aprendiz::findOrFail($id);
        $eps = Eps::all();
        $tipodocumento = TipoDocumento::all();
        $fichas = FichaDeCaracterizacion::all();

        return view('aprendices.edit', compact('data', 'eps', 'tipodocumento', 'fichas'));
    }

    // Encargado de editar los datos del aprendiz
    public function update(Request $request, $id)
    {
        $data = Aprendiz::findOrFail($id);

        $validate = $request->validate([
            'Numdoc' => 'required|numeric|unique:tblaprendices,Numdoc,' . $id . ',NIS',
            'Nombres' => 'required|string|max:100',
            'Apellidos' => 'required|string|max:100',
            'Direccion' => 'required|string|max:150',
            'Telefono' => 'required|numeric',
            'CorreoInstitucional' => 'required|email|unique:tblaprendices,CorreoInstitucional,' . $id . ',NIS',
            'CorreoPersonal' => 'required|email',
            'Sexo' => 'required|in:1,0',
            'FechaNac' => 'required|date',
            'tbleps_NIS' => 'required|integer|exists:tbleps,NIS',
            'tbltipodedocumento_NIS' => 'required|integer|exists:tbltipodedocumento,NIS',
            'tblfichadecaracterizacion_NIS' => 'required|integer|exists:tblfichadecaracterizacion,NIS'
        ]);

        $data->update($validate);

        return redirect()->route('aprendices.index')
            ->with('success', 'Aprendiz actualizado correctamente');
    }

    // Método encargado de eliminar datos
    public function destroy($id)
    {
        Aprendiz::destroy($id);

        return redirect()->route('aprendices.index')
            ->with('success', 'Aprendiz eliminado correctamente');
    }
}
