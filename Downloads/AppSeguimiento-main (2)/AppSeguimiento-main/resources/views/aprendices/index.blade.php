<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Lista de Aprendices</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="d-flex justify-content-between mb-3">
        <h3>Lista de Aprendices</h3>
        <a href="{{ route('aprendices.create') }}" class="btn btn-primary">Nuevo Aprendiz</a>
    </div>

    @if(session('success'))
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            {{ session('success') }}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif

    <div class="card shadow">
        <div class="card-body">

            <table class="table table-hover">
                <thead class="table-dark">
                <tr>
                    <th>NIS</th>
                    <th>Documento</th>
                    <th>Nombre Completo</th>
                    <th>Teléfono</th>
                    <th>Correo</th>
                    <th>Sexo</th>
                    <th>EPS</th>
                    <th>Ficha</th>
                    <th>Acciones</th>
                </tr>
                </thead>

                <tbody>
                @forelse($data as $aprendiz)
                    <tr>
                        <td>{{ $aprendiz->NIS }}</td>
                        <td>{{ $aprendiz->Numdoc }}</td>
                        <td>{{ $aprendiz->Nombres }} {{ $aprendiz->Apellidos }}</td>
                        <td>{{ $aprendiz->Telefono }}</td>
                        <td>{{ $aprendiz->CorreoInstitucional }}</td>
                        <td>
                            @if($aprendiz->Sexo == 1)
                                <span class="badge bg-primary">Masculino</span>
                            @else
                                <span class="badge bg-danger">Femenino</span>
                            @endif
                        </td>
                        <td>{{ $aprendiz->eps->RazonSocial ?? 'N/A' }}</td>
                        <td>{{ $aprendiz->fichacaracterizacion->Codigo ?? 'N/A' }}</td>
                        <td>
                            <a href="{{ route('aprendices.show', $aprendiz->NIS) }}" class="btn btn-info btn-sm">Ver</a>
                            <a href="{{ route('aprendices.edit', $aprendiz->NIS) }}" class="btn btn-warning btn-sm">Editar</a>
                            <form action="{{ route('aprendices.destroy', $aprendiz->NIS) }}" method="POST" style="display:inline">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-danger btn-sm"
                                        onclick="return confirm('¿Está seguro de eliminar este aprendiz?')">
                                    Eliminar
                                </button>
                            </form>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="9" class="text-center">No hay aprendices registrados</td>
                    </tr>
                @endforelse
                </tbody>
            </table>

        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
