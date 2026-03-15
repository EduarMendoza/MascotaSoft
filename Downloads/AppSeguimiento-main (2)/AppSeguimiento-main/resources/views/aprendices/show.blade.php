<!DOCTYPE html>
<html>
<head>
    <title>Detalle Aprendiz</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<div class="container mt-5">

    <div class="card shadow">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">Detalle del Aprendiz</h4>
        </div>

        <div class="card-body">
            <div class="row">
                <div class="col-md-6">
                    <p><strong>NIS:</strong> {{ $data->NIS }}</p>
                    <p><strong>Documento:</strong> {{ $data->Numdoc }}</p>
                    <p><strong>Tipo Documento:</strong> {{ $data->tipodocumento->Denominacion ?? 'N/A' }}</p>
                    <p><strong>Nombres:</strong> {{ $data->Nombres }} {{ $data->Apellidos }}</p>
                    <p><strong>Dirección:</strong> {{ $data->Direccion }}</p>
                    <p><strong>Teléfono:</strong> {{ $data->Telefono }}</p>
                </div>
                <div class="col-md-6">
                    <p><strong>Correo Institucional:</strong> {{ $data->CorreoInstitucional }}</p>
                    <p><strong>Correo Personal:</strong> {{ $data->CorreoPersonal }}</p>
                    <p><strong>Sexo:</strong>
                        @if($data->Sexo == 1)
                            <span class="badge bg-primary">Masculino</span>
                        @else
                            <span class="badge bg-danger">Femenino</span>
                        @endif
                    </p>
                    <p><strong>Fecha Nacimiento:</strong> {{ $data->FechaNac }}</p>
                    <p><strong>EPS:</strong> {{ $data->eps->RazonSocial ?? 'N/A' }}</p>
                    <p><strong>Ficha:</strong> {{ $data->fichacaracterizacion->Codigo ?? 'N/A' }} - {{ $data->fichacaracterizacion->Denominacion ?? 'N/A' }}</p>
                </div>
            </div>
        </div>

        <div class="card-footer">
            <a href="{{ route('aprendices.index') }}" class="btn btn-secondary">Volver</a>
            <a href="{{ route('aprendices.edit', $data->NIS) }}" class="btn btn-warning">Editar</a>
        </div>
    </div>

</div>

</body>
</html>
