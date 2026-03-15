<?php

namespace App\Http\Controllers;

use App\Models\CentroDeFormacion;
use Illuminate\Http\Request;

class CentrosController extends Controller
{
    public function index()
    {
        $data = CentroDeFormacion::all();
        return view('centros.index', compact('data'));
    }

    public function create()
    {
        return view('centros.create');
    }

    public function store(Request $request)
    {
        CentroDeFormacion::create($request->all());
        return redirect()->route('centros.index');
    }

    public function show($id)
    {
        $data = CentroDeFormacion::findOrFail($id);
        return view('centros.show', compact('data'));
    }

    public function edit($id)
    {
        $data = CentroDeFormacion::findOrFail($id);
        return view('centros.edit', compact('data'));
    }

    public function update(Request $request, $id)
    {
        $data = CentroDeFormacion::findOrFail($id);
        $data->update($request->all());
        return redirect()->route('centros.index');
    }

    public function destroy($id)
    {
        CentroDeFormacion::destroy($id);
        return redirect()->route('centros.index');
    }
}
