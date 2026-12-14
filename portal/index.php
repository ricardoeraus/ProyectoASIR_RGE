<?php
session_start();

// CONFIGURACIÓN DE LA API DE GLPI Y BASE DE DATOS LOCAL

// URL base y tokens para la conexión con la APIREST
$glpi_url   = "https://glpi.lav/apirest.php";
$app_token  = "9yO0DdMiLnBaKmikVU0Qn9upw3RejY3XMVEgke73";
$user_token = "6YwIeCi2N0K8M6e2Ka4UwiElpGwWCXyWKyL6HtWv";

// Credenciales de conexión a la base de datos para obtener activos 
$db_host = "127.0.0.1";
$db_name = "glpi";
$db_user = "root";
$db_pass = "asir";

// Variables de estado para la interfaz
$mensaje      = "";
$tipo_mensaje = "";
$error_login  = "";

// CONFIGURACIÓN DE PETICIONES A LA API DE GLPI

function glpi_api_request($endpoint, $method = "GET", $session_token = null, $payload = null, $is_multipart = false, $basic_auth = null)
{
    global $glpi_url, $app_token, $user_token;

    // Preparamos la dirección de la API
    $ch = curl_init($glpi_url . $endpoint);
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);

    // Redirigimos glpi.lav al propio servidor local ignorando el aviso del certificado autofirmado
    curl_setopt($ch, CURLOPT_RESOLVE, ["glpi.lav:443:127.0.0.1"]);
    curl_setopt($ch, CURLOPT_SSL_VERIFYPEER, false);
    curl_setopt($ch, CURLOPT_SSL_VERIFYHOST, false);

    // Añadimos las llaves de acceso 
    $headers = ["App-Token: " . $app_token];
    if ($basic_auth) {
        $headers[] = "Authorization: Basic " . base64_encode($basic_auth);
    } elseif ($session_token) {
        $headers[] = "Session-Token: " . $session_token;
    } else {
        $headers[] = "Authorization: user_token " . $user_token;
    }

    if (!$is_multipart) {
        $headers[] = "Content-Type: application/json";
    }

    // Procesamiento de datos adjuntos
    if ($method === "POST") {
        curl_setopt($ch, CURLOPT_POST, true);
        if ($payload !== null) {
            curl_setopt($ch, CURLOPT_POSTFIELDS, $is_multipart ? $payload : json_encode($payload));
        }
    }

    // Ejecutamos la petición y devolvemos la respuesta y los datos recibidos
    curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);
    $response   = curl_exec($ch);
    $curl_error = curl_error($ch);
    $http_code  = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);

    return [
        "code"  => $http_code,
        "data"  => json_decode($response, true),
        "raw"   => $response,
        "error" => $curl_error
    ];
}

// Apertura de sesión en la API y cierre de sesión al terminar
function glpi_with_session(callable $callback)
{
    $init = glpi_api_request("/initSession", "GET");
    if (!isset($init['data']['session_token'])) {
        return null;
    }

    $token = $init['data']['session_token'];
    try {
        glpi_api_request("/changeActiveEntities", "POST", $token, [
            "entities_id"  => 0,
            "is_recursive" => true
        ]);
        return $callback($token);
    } finally {
        glpi_api_request("/killSession", "GET", $token);
    }
}

// CIERRE DE SESIÓN

if (isset($_GET['logout'])) {
    // Destruimos la sesión y redirigimos al formulario de login
    session_destroy();
    header("Location: index.php");
    exit();
}

// INICIO DE SESIÓN CONTRA GLPI

if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST['glpi_user'])) {
    $user = trim($_POST['glpi_user']);
    $pass = $_POST['glpi_pass'];

    // Validación de credenciales contra la API de GLPI 
    $login_res = glpi_api_request("/initSession", "GET", null, null, false, "$user:$pass");

    if ($login_res['code'] == 200 && isset($login_res['data']['session_token'])) {
        $_SESSION['glpi_user'] = $user;
        glpi_api_request("/killSession", "GET", $login_res['data']['session_token']);
        header("Location: index.php");
        exit();
    } else {
        $detalle     = !empty($login_res['error']) ? "cURL Error: {$login_res['error']}" : htmlspecialchars(substr($login_res['raw'], 0, 300));
        $error_login = "Error HTTP {$login_res['code']}. Respuesta GLPI: " . $detalle;
    }
}

// PANTALLA DE LOGIN

if (!isset($_SESSION['glpi_user'])):
?>
    <!DOCTYPE html>
    <html lang="es">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Login - Portal Ferroviario</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            html,
            body {
                height: 100%;
                margin: 0;
            }

            body {
                background: linear-gradient(rgba(0, 0, 0, 0.65), rgba(0, 0, 0, 0.65)), url('img/Fondo-ferroviario.png') no-repeat center center fixed;
                background-size: cover;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .card {
                background-color: rgba(255, 255, 255, 0.95);
                backdrop-filter: blur(5px);
            }
        </style>
    </head>

    <body>
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-md-5">
                    <div class="card shadow-lg border-0 p-4">
                        <h4 class="text-center mb-3">Acceso Portal Mantenimiento LAV</h4>
                        <p class="text-muted text-center small">Introduce tus credenciales</p>
                        <?php if ($error_login): ?>
                            <div class="alert alert-danger py-2 small text-break"><?= $error_login ?></div>
                        <?php endif; ?>
                        <form method="POST">
                            <div class="mb-3">
                                <label class="form-label">Usuario</label>
                                <input type="text" class="form-control" name="glpi_user" required autocomplete="username">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Contraseña</label>
                                <input type="password" class="form-control" name="glpi_pass" required autocomplete="current-password">
                            </div>
                            <button type="submit" class="btn btn-primary w-100">Entrar</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- Pie de página -->
        <footer class="bg-dark text-white py-2 px-4 position-fixed bottom-0 start-0 w-100" style="z-index: 1030;">
            <div class="container-fluid d-flex justify-content-between align-items-center">
                <span class="small fw-bold">PROYECTO ASIR</span>
                <span class="small">RICARDO GONZÁLEZ ERAUS</span>
            </div>
        </footer>
    </body>

    </html>
<?php
    exit();
endif;

//  OBTENCIÓN DE ACTIVOS AGRUPADOS POR CATEGORÍA

$activos_agrupados = [];

glpi_with_session(function ($st_list) use (&$activos_agrupados, $db_host, $db_name, $db_user, $db_pass) {
    $fuentes_activos = [];

    // Consulta en la base de datos de los activos 
    try {
        $pdo  = new PDO("mysql:host=$db_host;dbname=$db_name;charset=utf8mb4", $db_user, $db_pass, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
        ]);
        $stmt = $pdo->query("SELECT system_name, label FROM glpi_assets_assetdefinitions WHERE is_active = 1");
        while ($def = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $clase = "Glpi\\CustomAsset\\" . $def['system_name'] . "Asset";
            $fuentes_activos[$clase] = trim(!empty($def['label']) ? $def['label'] : $def['system_name']);
        }
    } catch (Exception $e) {
    }

    // Bucle para consultar todas las categorías
    foreach ($fuentes_activos as $itemtype => $etiqueta) {
        $res_items = glpi_api_request("/" . rawurlencode($itemtype) . "?range=0-500", "GET", $st_list);
        if ($res_items['code'] == 200 && is_array($res_items['data'])) {
            foreach ($res_items['data'] as $item) {
                if (isset($item['id'], $item['name']) && empty($item['is_deleted'])) {
                    $serial = !empty($item['serial']) ? " (S/N: {$item['serial']})" : "";
                    $activos_agrupados[$etiqueta][] = [
                        "value" => $itemtype . ":" . $item['id'] . "|" . $item['name'],
                        "label" => $item['name'] . $serial
                    ];
                }
            }
        }
    }
});


// PROCESAMIENTO DE ENVÍO DE TICKET Y ADJUNTOS A GLPI

if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST['titulo'])) {
    $categoria     = $_POST['categoria'] ?? 'INCIDENCIA';
    $emplazamiento = $_POST['emplazamiento'] ?? '';
    $tecnologia    = $_POST['tecnologia'] ?? '';
    $titulo        = $_POST['titulo'] ?? '';
    $descripcion   = $_POST['descripcion'] ?? '';

    // Concatenamos los técnicos implicados
    $tecnicos_input = $_POST['tecnicos_implicados'] ?? [];
    $tecnicos       = is_array($tecnicos_input) ? implode(", ", array_filter($tecnicos_input)) : $tecnicos_input;

    // Separamos los activos elegidos
    $repuestos_input  = $_POST['repuesto_id'] ?? [];
    $activos_nombres  = [];
    $activos_vincular = [];

    if (is_array($repuestos_input)) {
        foreach (array_filter($repuestos_input) as $val) {
            $partes = explode("|", $val, 2);
            $meta   = explode(":", $partes[0], 2);
            if (count($meta) === 2) {
                $activos_vincular[] = ["itemtype" => $meta[0], "items_id" => (int)$meta[1]];
            }
            $activos_nombres[] = $partes[1] ?? $val;
        }
    }
    $repuesto_texto = !empty($activos_nombres) ? implode(", ", $activos_nombres) : "Ninguno";

    $hora_aviso  = $_POST['hora_aviso'] ?? '';
    $hora_inicio = $_POST['hora_inicio'] ?? '';
    $hora_fin    = $_POST['hora_fin'] ?? '';

    // Tablas de equivalencia entre los valores del formulario y los IDs de GLPI
    $categorias_map = ["INCIDENCIA" => 1, "MANTENIMIENTO" => 2, "INSTALACIÓN" => 3];
    $grupos_map     = ["GSMR" => 1, "CABLEADO" => 2, "TRANSMISION" => 3, "ISP" => 4, "GENERAL" => 5];
    $locations_map  = [
        "Edificio Técnico 1" => 6,
        "Edificio Técnico 2" => 9,
        "BTS 1A" => 10,
        "BTS 2B" => 12,
        "BTS 3A" => 13,
        "BTS 4B" => 14,
        "BTS 5A" => 15,
        "BTS 6B" => 16,
        "OP 01" => 18,
        "OP 02" => 19,
        "OP 03" => 20,
        "OP 04" => 21,
        "OP 05" => 23,
        "OP 06" => 24,
        "ATF 1.1" => 26,
        "ATI 1.5" => 27,
        "SSEE CENTRAL" => 28,
        "ATI 2.5" => 31,
        "ATF 3.1" => 32
    ];

    $sesion_ok = glpi_with_session(function ($session_token) use (
        &$mensaje,
        &$tipo_mensaje,
        $categoria,
        $emplazamiento,
        $tecnologia,
        $titulo,
        $descripcion,
        $tecnicos,
        $repuesto_texto,
        $hora_aviso,
        $hora_inicio,
        $hora_fin,
        $categorias_map,
        $grupos_map,
        $locations_map,
        $activos_vincular
    ) {
        // Creamos el ticket principal en GLPI con todos los datos 
        $ticket_res = glpi_api_request("/Ticket", "POST", $session_token, [
            "input" => [
                "name"              => "[$emplazamiento] [$tecnologia] " . $titulo,
                "content"           => "Tipo de Actuación: $categoria\nEmplazamiento: $emplazamiento\nTecnología: $tecnologia\nTécnico(s): $tecnicos\nActivo(s) Intervenido(s): $repuesto_texto\nHora de Aviso: $hora_aviso\nHora de Inicio: $hora_inicio\nHora de Finalización: $hora_fin\n\nDescripción:\n$descripcion",
                "entities_id"       => 0,
                "itilcategories_id" => $categorias_map[$categoria] ?? 1,
                "locations_id"      => $locations_map[$emplazamiento] ?? 1,
                "groups_id_tech"    => $grupos_map[$tecnologia] ?? 0
            ]
        ]);

        if ($ticket_res['code'] == 201 && isset($ticket_res['data']['id'])) {
            $ticket_id    = $ticket_res['data']['id'];
            $mensaje      = "Actuación registrada correctamente ID #$ticket_id";
            $tipo_mensaje = "success";

            // Asociamos cada activo seleccionado al ticket creado 
            foreach ($activos_vincular as $act) {
                glpi_api_request("/Item_Ticket", "POST", $session_token, [
                    "input" => [
                        "itemtype"   => $act['itemtype'],
                        "items_id"   => $act['items_id'],
                        "tickets_id" => $ticket_id
                    ]
                ]);
            }

            // Subimos los adjuntos y los vinculamos al ticket
            if (isset($_FILES['archivo_adjunto']) && $_FILES['archivo_adjunto']['error'] === UPLOAD_ERR_OK) {
                $postfields = [
                    "uploadManifest" => json_encode([
                        "input" => [
                            "name"        => "Evidencia Ticket #$ticket_id - " . $_FILES['archivo_adjunto']['name'],
                            "entities_id" => 0
                        ]
                    ]),
                    "filename[0]" => new CURLFile($_FILES['archivo_adjunto']['tmp_name'], $_FILES['archivo_adjunto']['type'], $_FILES['archivo_adjunto']['name'])
                ];

                $doc_res = glpi_api_request("/Document", "POST", $session_token, $postfields, true);
                if ($doc_res['code'] == 201) {
                    $d = $doc_res['data'];
                    $document_id = $d['id'] ?? ($d[0]['id'] ?? ($d['document_id'] ?? null));
                    if ($document_id) {
                        glpi_api_request("/Document_Item", "POST", $session_token, [
                            "input" => ["documents_id" => $document_id, "itemtype" => "Ticket", "items_id" => $ticket_id]
                        ]);
                        $mensaje .= " con archivo adjunto subido y vinculado correctamente.";
                    }
                }
            }
        } else {
            $mensaje      = "Error al registrar el ticket en GLPI (HTTP {$ticket_res['code']})";
            $tipo_mensaje = "danger";
        }
        return true;
    });

    if (!$sesion_ok) {
        $mensaje      = "Error de conexión con la API de GLPI";
        $tipo_mensaje = "danger";
    }
}

// Catálogos estáticos del formulario 
$lista_tecnicos = [
    "Ricardo González Eraus",
    "Pedro Martínez Ruiz",
    "Ana Belén Gómez",
    "José Pérez Soria",
    "Laura Torres Blanco"
];

$lista_emplazamientos = [
    "Edificios Técnicos" => ["Edificio Técnico 1", "Edificio Técnico 2"],
    "RED GSMR"           => ["BTS 1A", "BTS 2B", "BTS 3A", "BTS 4B", "BTS 5A", "BTS 6B"],
    "RED OPERADORAS"     => ["OP 01", "OP 02", "OP 03", "OP 04", "OP 05", "OP 06"],
    "RED SUBESTACIONES"  => ["ATF 1.1", "ATI 1.5", "SSEE CENTRAL", "ATI 2.5", "ATF 3.1"]
];
?>
<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Portal de Mantenimiento Ferroviario LAV</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        html,
        body {
            height: 100%;
            margin: 0;
            display: flex;
            flex-direction: column;
        }

        body {
            background: url('img/Fondo-ferroviario.png') no-repeat center center fixed;
            background-size: cover;
        }

        .card {
            background-color: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(5px);
            box-shadow: 0 1rem 3rem rgba(0, 0, 0, 0.47) !important;
        }
    </style>
</head>

<body>
    <!-- Barra superior con identificación del técnico conectado -->
    <nav class="navbar navbar-dark bg-dark px-4 mb-4">
        <span class="navbar-brand mb-0 h1">Mantenimiento Ferroviario LAV</span>
        <div class="d-flex align-items-center text-white">
            <span class="me-3">Usuario: <strong><?= htmlspecialchars($_SESSION['glpi_user'] ?? '') ?></strong></span>
            <a href="index.php?logout=true" class="btn btn-outline-light btn-sm">Cerrar Sesión</a>
        </div>
    </nav>

    <div class="container pb-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow-lg border-0">
                    <div class="card-body p-4">
                        <?php if ($mensaje): ?>
                            <div class="alert alert-<?= $tipo_mensaje ?>" role="alert"><?= $mensaje ?></div>
                        <?php endif; ?>

                        <!-- Formulario principal -->
                        <form method="POST" action="" enctype="multipart/form-data">
                            <div class="mb-3">
                                <label class="form-label">Personal Asignado</label>
                                <div id="tecnicos-container">
                                    <div class="input-group mb-2">
                                        <select class="form-select" name="tecnicos_implicados[]" id="select-tecnicos-base" required>
                                            <option value="" selected disabled>Selecciona un técnico...</option>
                                            <?php foreach ($lista_tecnicos as $tec): ?>
                                                <option value="<?= htmlspecialchars($tec, ENT_QUOTES, 'UTF-8') ?>"><?= htmlspecialchars($tec, ENT_QUOTES, 'UTF-8') ?></option>
                                            <?php endforeach; ?>
                                        </select>
                                        <button type="button" class="btn btn-outline-secondary" id="add-tecnico">Añadir otro</button>
                                    </div>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="categoria" class="form-label">Tipo de Actuación</label>
                                <select class="form-select" id="categoria" name="categoria" required>
                                    <option value="" selected disabled>Selecciona tipo de actuación...</option>
                                    <option value="INCIDENCIA">Incidencia</option>
                                    <option value="INSTALACIÓN">Instalación</option>
                                    <option value="MANTENIMIENTO">Mantenimiento Preventivo</option>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="emplazamiento" class="form-label">Emplazamiento</label>
                                <select class="form-select" id="emplazamiento" name="emplazamiento" required>
                                    <option value="" selected disabled>Selecciona ubicación...</option>
                                    <?php foreach ($lista_emplazamientos as $grupo_emp => $ubicaciones): ?>
                                        <optgroup label="<?= htmlspecialchars($grupo_emp, ENT_QUOTES, 'UTF-8') ?>">
                                            <?php foreach ($ubicaciones as $ub): ?>
                                                <option value="<?= htmlspecialchars($ub, ENT_QUOTES, 'UTF-8') ?>"><?= htmlspecialchars($ub, ENT_QUOTES, 'UTF-8') ?></option>
                                            <?php endforeach; ?>
                                        </optgroup>
                                    <?php endforeach; ?>
                                </select>
                            </div>

                            <div class="mb-3">
                                <label for="tecnologia" class="form-label">Grupo Técnico</label>
                                <select class="form-select" id="tecnologia" name="tecnologia" required>
                                    <option value="" selected disabled>Selecciona tecnología...</option>
                                    <option value="GSMR">GSMR</option>
                                    <option value="CABLEADO">Cableado</option>
                                    <option value="TRANSMISION">Transmisión</option>
                                    <option value="ISP">ISP (Instalaciones de Seguridad y Protección)</option>
                                </select>
                            </div>

                            <!-- Control horario de la intervención -->
                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <label for="hora_aviso" class="form-label">Hora de Aviso</label>
                                    <input type="time" class="form-control" id="hora_aviso" name="hora_aviso" value="00:00" required>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <label for="hora_inicio" class="form-label">Hora de Inicio</label>
                                    <input type="time" class="form-control" id="hora_inicio" name="hora_inicio" value="00:00" required>
                                </div>
                                <div class="col-md-4 mb-3">
                                    <label for="hora_fin" class="form-label">Hora de Finalización</label>
                                    <input type="time" class="form-control" id="hora_fin" name="hora_fin" value="00:00" required>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="titulo" class="form-label">Resumen de la actuación / Incidencia</label>
                                <input type="text" class="form-control" id="titulo" name="titulo" required>
                            </div>

                            <div class="mb-3">
                                <label for="descripcion" class="form-label">Descripción detallada de los trabajos realizados</label>
                                <textarea class="form-control" id="descripcion" name="descripcion" rows="4" required></textarea>
                            </div>

                            <!-- Selector de activos empleados -->
                            <div class="mb-3">
                                <label class="form-label">Activos / Repuestos utilizados (GLPI)</label>
                                <div id="repuestos-container">
                                    <div class="input-group mb-2">
                                        <select class="form-select" name="repuesto_id[]" id="select-activos-base">
                                            <option value="" selected>Ninguno / Sin activo asociado</option>
                                            <?php foreach ($activos_agrupados as $categoria_activo => $lista_items): ?>
                                                <optgroup label="<?= htmlspecialchars($categoria_activo, ENT_QUOTES, 'UTF-8') ?>">
                                                    <?php foreach ($lista_items as $act): ?>
                                                        <option value="<?= htmlspecialchars($act['value'], ENT_QUOTES, 'UTF-8') ?>">
                                                            <?= htmlspecialchars($act['label'], ENT_QUOTES, 'UTF-8') ?>
                                                        </option>
                                                    <?php endforeach; ?>
                                                </optgroup>
                                            <?php endforeach; ?>
                                        </select>
                                        <button type="button" class="btn btn-outline-secondary" id="add-repuesto">Añadir otro</button>
                                    </div>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="archivo_adjunto" class="form-label">Adjuntar Fotografía o Documento (Opcional)</label>
                                <input type="file" class="form-control" id="archivo_adjunto" name="archivo_adjunto" accept="image/*,.pdf,.doc,.docx,.txt">
                            </div>

                            <button type="submit" class="btn btn-primary w-100 py-2 mt-3 shadow-sm">Imputar Actuación</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Script para añadir y eliminar técnicos y activos en el formulario -->
    <script>
        // Guardamos las opciones iniciales para clonarlas al añadir filas 
        const opcionesTecnicosHTML = document.getElementById('select-tecnicos-base').innerHTML;
        const opcionesActivosHTML = document.getElementById('select-activos-base').innerHTML;

        // Crea dinámicamente una nueva fila y un botón de eliminación
        function agregarFila(containerId, nameAttr, optionsHTML, obligatorio = false) {
            const div = document.createElement('div');
            div.className = 'input-group mb-2';
            div.innerHTML = `
                <select class="form-select" name="${nameAttr}" ${obligatorio ? 'required' : ''}>${optionsHTML}</select>
                <button type="button" class="btn btn-outline-danger">Eliminar</button>
            `;
            document.getElementById(containerId).appendChild(div);
            div.querySelector('button').addEventListener('click', () => div.remove());
        }

        document.getElementById('add-tecnico').addEventListener('click', () => agregarFila('tecnicos-container', 'tecnicos_implicados[]', opcionesTecnicosHTML, true));
        document.getElementById('add-repuesto').addEventListener('click', () => agregarFila('repuestos-container', 'repuesto_id[]', opcionesActivosHTML, false));
    </script>

    <!-- Pie de página -->
    <footer class="bg-dark text-white py-2 px-4 position-fixed bottom-0 start-0 w-100" style="z-index: 1030;">
        <div class="container-fluid d-flex justify-content-between align-items-center">
            <span class="small fw-bold">PROYECTO ASIR</span>
            <span class="small">RICARDO GONZÁLEZ ERAUS</span>
        </div>
    </footer>
</body>

</html>