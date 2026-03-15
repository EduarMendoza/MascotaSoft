@extends('layouts.app')

@section('content')

    <div class="container">

        <h2 class="mb-4 text-center">Panel de Control</h2>

        <div class="row g-4">

            <div class="col-md-3">
                <div class="card text-center shadow">
                    <div class="card-body">
                        <h5>Aprendices</h5>
                        <p>Gestionar aprendices</p>
                        <a href="/aprendices" class="btn btn-primary">Entrar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card text-center shadow">
                    <div class="card-body">
                        <h5>Instructores</h5>
                        <p>Gestionar instructores</p>
                        <a href="/instructores" class="btn btn-success">Entrar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card text-center shadow">
                    <div class="card-body">
                        <h5>Fichas</h5>
                        <p>Fichas de formación</p>
                        <a href="/fichas" class="btn btn-warning">Entrar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card text-center shadow">
                    <div class="card-body">
                        <h5>Centros</h5>
                        <p>Centros de formación</p>
                        <a href="/centros" class="btn btn-danger">Entrar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card text-center shadow">
                    <div class="card-body">
                        <h5>Programas</h5>
                        <p>Programas de formación</p>
                        <a href="/programas" class="btn btn-dark">Entrar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card text-center shadow">
                    <div class="card-body">
                        <h5>EPS</h5>
                        <p>Entidades de salud</p>
                        <a href="/eps" class="btn btn-info">Entrar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card text-center shadow">
                    <div class="card-body">
                        <h5>Tipo Documento</h5>
                        <p>Tipos de identificación</p>
                        <a href="/tipodocumento" class="btn btn-secondary">Entrar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card text-center shadow">
                    <div class="card-body">
                        <h5>Etapa Productiva</h5>
                        <p>Alternativas de etapa</p>
                        <a href="/etapa" class="btn btn-primary">Entrar</a>
                    </div>
                </div>
            </div>

        </div>

    </div>

@endsection
