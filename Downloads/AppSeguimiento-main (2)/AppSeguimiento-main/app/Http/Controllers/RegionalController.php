<?php

namespace App\Http\Controllers;
use app\models\Regional;

use Illuminate\Http\Request;

class RegionalController extends Controller
{
    public function index()
    {
        $data = Regional::all();
        return view('regionales.index', compact('data'));
    }

    public function create()
    {
        return view('regionales.create');
    }

    public function store(Request $request)
    {
        Regional::create($request->all());
        return redirect()->route('regionales.index');
    }

    public function show($id)
    {
        $data = Regional::findOrFail($id);
        return view('regionales.show', compact('data'));
    }

    public function edit($id)
    {
        $data = Regional::findOrFail($id);
        return view('regionales.edit', compact('data'));
    }

    public function update(Request $request, $id)
    {
        $data = Regional::findOrFail($id);
        $data->update($request->all());
        return redirect()->route('regionales.index');
    }

    public function destroy($id)
    {
        Regional::destroy($id);
        return redirect()->route('regionales.index');
    }
}
