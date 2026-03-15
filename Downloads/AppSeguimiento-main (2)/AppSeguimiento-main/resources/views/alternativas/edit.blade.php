@extends('layouts.app')

@section('content')
    <div class="container mx-auto p-6 max-w-lg">
        <div class="bg-white shadow-lg rounded-lg p-8">
            <h1 class="text-2xl font-bold text-gray-800 mb-6 border-b pb-4">Editar Alternativa</h1>

            <form action="{{ route('alternativas.update', $alternativa->NIS) }}" method="POST">
                @csrf
                @method('PUT')

                <div class="mb-4">
                    <p class="text-sm text-gray-500">Editando NIS: <span class="font-mono font-bold">{{ $alternativa->NIS }}</span></p>
                </div>

                <div class="mb-6">
                    <label for="Nombre" class="block text-sm font-medium text-gray-700 mb-2">Nombre de la Alternativa</label>
                    <input type="text" name="Nombre" id="Nombre"
                           class="w-full px-4 py-2 border rounded-lg focus:ring-2 focus:ring-yellow-500 focus:outline-none @error('Nombre') border-red-500 @enderror"
                           value="{{ old('Nombre', $alternativa->Nombre) }}" required>

                    @error('Nombre')
                    <p class="text-red-500 text-xs mt-2">{{ $message }}</p>
                    @enderror
                </div>

                <div class="flex items-center justify-end space-x-3">
                    <a href="{{ route('alternativas.index') }}" class="text-gray-600 hover:underline">Cancelar</a>
                    <button type="submit" class="bg-yellow-500 hover:bg-yellow-600 text-white font-bold py-2 px-6 rounded-lg transition duration-200">
                        Actualizar Cambios
                    </button>
                </div>
            </form>
        </div>
    </div>
@endsection
