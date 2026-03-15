@extends('layouts.app')

@section('content')
    <div class="container mx-auto p-6">
        <div class="bg-white shadow-lg rounded-lg overflow-hidden">
            <div class="bg-gray-800 p-6">
                <div class="flex justify-between items-center text-white">
                    <div>
                        <h1 class="text-3xl font-bold">{{ $alternativa->Nombre }}</h1>
                        <p class="text-gray-400">NIS de Referencia: {{ $alternativa->NIS }}</p>
                    </div>
                    <div class="space-x-2">
                        <a href="{{ route('alternativas.index') }}" class="bg-gray-600 hover:bg-gray-700 px-4 py-2 rounded text-sm">Volver</a>
                        <a href="{{ route('alternativas.edit', $alternativa->NIS) }}" class="bg-yellow-500 hover:bg-yellow-600 px-4 py-2 rounded text-sm font-bold text-gray-900">Editar</a>
                    </div>
                </div>
            </div>

            <div class="p-6">
                <h2 class="text-xl font-bold text-gray-700 mb-4 flex items-center">
                    <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10"></path></svg>
                    Subtipos de Alternativa asociados
                </h2>

                @if($alternativa->subtipos->isEmpty())
                    <div class="bg-blue-50 text-blue-600 p-4 rounded-lg">
                        No hay subtipos registrados para esta alternativa.
                    </div>
                @else
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        @foreach($alternativa->subtipos as $subtipo)
                            <div class="border border-gray-200 p-4 rounded-lg hover:border-blue-300 transition shadow-sm">
                                <p class="text-sm font-semibold text-gray-500 uppercase">Subtipo NIS: {{ $subtipo->NIS }}</p>
                                <p class="text-lg text-gray-800">{{ $subtipo->Nombre }}</p>
                                {{-- Aquí puedes agregar más campos del modelo SubtipoAlternativa --}}
                            </div>
                        @endforeach
                    </div>
                @endif
            </div>
        </div>
    </div>
@endsection
