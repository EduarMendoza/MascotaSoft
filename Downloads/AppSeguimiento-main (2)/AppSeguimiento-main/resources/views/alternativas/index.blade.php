@extends('layouts.app')

@section('content')
    <div class="container mx-auto p-6">
        <div class="flex justify-between items-center mb-6">
            <h1 class="text-2xl font-bold text-gray-800">Alternativas de Etapa Productiva</h1>
            <a href="{{ route('alternativas.create') }}" class="bg-blue-600 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
                + Nueva Alternativa
            </a>
        </div>

        @if(session('success'))
            <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">
                {{ session('success') }}
            </div>
        @endif

        <div class="bg-white shadow-md rounded-lg overflow-hidden">
            <table class="min-w-full leading-normal">
                <thead>
                <tr class="bg-gray-100 text-gray-600 uppercase text-sm leading-normal">
                    <th class="py-3 px-6 text-left">NIS (ID)</th>
                    <th class="py-3 px-6 text-left">Nombre de la Alternativa</th>
                    <th class="py-3 px-6 text-center">Subtipos</th>
                    <th class="py-3 px-6 text-center">Acciones</th>
                </tr>
                </thead>
                <tbody class="text-gray-600 text-sm font-light">
                @foreach($alternativas as $alternativa)
                    <tr class="border-b border-gray-200 hover:bg-gray-50">
                        <td class="py-3 px-6 text-left whitespace-nowrap font-medium">
                            {{ $alternativa->NIS }}
                        </td>
                        <td class="py-3 px-6 text-left">
                            {{ $alternativa->Nombre }}
                        </td>
                        <td class="py-3 px-6 text-center">
                        <span class="bg-purple-200 text-purple-700 py-1 px-3 rounded-full text-xs">
                            {{ $alternativa->subtipos->count() }} subtipos
                        </span>
                        </td>
                        <td class="py-3 px-6 text-center">
                            <div class="flex item-center justify-center space-x-2">
                                <a href="{{ route('alternativas.show', $alternativa->NIS) }}" class="text-blue-500 hover:text-blue-700">Ver detalles</a>
                                <a href="{{ route('alternativas.edit', $alternativa->NIS) }}" class="text-yellow-500 hover:text-yellow-700">Editar</a>
                                <form action="{{ route('alternativas.destroy', $alternativa->NIS) }}" method="POST" onsubmit="return confirm('¿Estás seguro?')">
                                    @csrf
                                    @method('DELETE')
                                    <button type="submit" class="text-red-500 hover:text-red-700">Eliminar</button>
                                </form>
                            </div>
                        </td>
                    </tr>
                @endforeach
                </tbody>
            </table>
        </div>
    </div>
@endsection
