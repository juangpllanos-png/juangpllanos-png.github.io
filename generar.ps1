<#
  Builds the JP Pro Studio website (GitHub Pages) in this folder:
    index.html            home page with the 4 apps
    privacidad/<app>.html one privacy policy per app (the link Play Console asks for)
    img/<app>.png         app icons (copied from ..\tienda)
  Usage: .\generar.ps1   then publish the folder.
#>
$Marca  = 'JP Pro Studio'
$Correo = 'juangpllanos@gmail.com'
$Fecha  = '4 de diciembre de 2026'
$Anio   = 2026
$raiz   = $PSScriptRoot
$utf8   = New-Object System.Text.UTF8Encoding $false

$apps = @(
  @{
    slug = 'teleprompter'; icono = 'teleprompter_ai'; nombre = 'Teleprompter IA'
    lema = 'Graba tus videos leyendo un guion que avanza con tu voz.'
    puntos = @('Guion con los titulares del día', 'El texto sigue tu voz', 'Graba directo a la galería')
    datos = @(
      'Usa la <b>cámara y el micrófono</b> para grabar tus videos. Los videos se guardan en la galería de tu teléfono; la app no los sube a ningún servidor.',
      'Para que el texto avance con tu voz, el audio se convierte en texto con el servicio de voz de tu teléfono (Google en Android, Apple en iPhone). La app no guarda el audio aparte del video que tú grabas.',
      'Para preparar guiones, la app descarga titulares públicos de noticias (Google News) sobre el tema que eliges. El tema se envía a ese servicio para buscar las noticias.',
      'Tus guiones y ajustes se guardan solo en tu teléfono.'
    )
  },
  @{
    slug = 'gastos-por-voz'; icono = 'gastos_voz'; nombre = 'Gastos por voz'
    lema = 'Anota tus gastos hablando y mira en qué se va tu dinero.'
    puntos = @('Di "almuerzo 5 dólares" y listo', 'Lee recibos con la cámara', 'Resumen por categoría')
    datos = @(
      'Tus gastos (monto, categoría, nota y fecha) se guardan <b>solo en tu teléfono</b>. No tenemos servidores ni cuentas de usuario.',
      'Si usas el micrófono, el audio se convierte en texto con el servicio de voz de tu teléfono (Google en Android, Apple en iPhone). La app no guarda el audio.',
      'Si tomas foto a un recibo, el texto se lee dentro del teléfono (Google ML Kit, sin internet). La foto no se guarda en la app.',
      'Si exportas tus gastos, tú eliges con qué app compartir el archivo.'
    )
  },
  @{
    slug = 'suscripciones'; icono = 'suscripciones'; nombre = 'Suscripciones'
    lema = 'Controla lo que pagas cada mes y que no te cobren por sorpresa.'
    puntos = @('Todas tus suscripciones en un lugar', 'Aviso antes de cada cobro', 'Enlace directo para cancelar')
    datos = @(
      'La lista de suscripciones que escribes (nombre, precio y fecha de cobro) se guarda <b>solo en tu teléfono</b>. La app no se conecta a tus cuentas, tarjetas ni a tu banco.',
      'Los recordatorios son notificaciones locales programadas en el teléfono; no pasan por ningún servidor.',
      'Los enlaces para cancelar abren la página oficial de cada servicio en tu navegador.'
    )
  },
  @{
    slug = 'mis-documentos'; icono = 'mis_documentos'; nombre = 'Mis documentos'
    lema = 'Tus documentos importantes siempre a mano y protegidos.'
    puntos = @('Foto y lectura del texto', 'Protegido con huella o PIN', 'Todo se queda en tu teléfono')
    datos = @(
      'Las fotos de tus documentos y el texto que se lee de ellas se guardan <b>solo en la carpeta privada de la app en tu teléfono</b>. No se suben a ningún servidor ni a copias de seguridad en la nube.',
      'El texto de las fotos se lee dentro del teléfono (Google ML Kit, sin internet).',
      'El bloqueo con huella, rostro o PIN lo hace el sistema del teléfono; la app nunca recibe tu huella ni tu PIN.',
      'Cuando envías un documento, tú eliges con qué app compartirlo.',
      'Si borras la app, se borran también tus documentos guardados en ella.'
    )
  },
  @{
    slug = 'camara-gps'; icono = 'camara_gps'; nombre = 'Cámara GPS'
    lema = 'Fotos con ubicación, mapa, fecha y hora impresas.'
    puntos = @('Mapa, dirección y coordenadas en la foto', 'Logo de tu empresa y notas', 'Informe PDF del día')
    datos = @(
      'Usa la <b>cámara</b> para tomar fotos y tu <b>ubicación precisa (GPS)</b> solo mientras la app está abierta, para imprimir en la foto la dirección, las coordenadas, la altitud y el mapa. La app no rastrea tu ubicación en segundo plano.',
      'La fecha y la hora que se imprimen son las del reloj de tu teléfono.',
      'Para mostrar la dirección, la app usa el servicio de direcciones de tu teléfono (Google en Android, Apple en iPhone). Para el mini mapa descarga una imagen de mapa de <b>Mapbox</b> (con datos de OpenStreetMap) solo la primera vez que tomas una foto en un lugar nuevo, y la guarda en tu teléfono; para el clima consulta al Instituto Meteorológico de Noruega (MET Norway). A estos servicios solo se envían las coordenadas aproximadas del lugar; nunca tu nombre ni tus fotos.',
      'Las fotos se guardan en la galería de tu teléfono y una copia en la carpeta privada de la app para el historial y los informes PDF. No se suben a ningún servidor.',
      'El nombre de la empresa, el responsable, las notas y el logo que escribes se guardan solo en tu teléfono.',
      'Cuando compartes una foto o un informe, tú eliges con qué app hacerlo.'
    )
  },
  @{
    slug = 'fotos-pro'; icono = 'fotos_pro'; nombre = 'Fotos Pro'
    lema = 'Aprende a tomar fotos como un profesional con la cámara de tu teléfono.'
    puntos = @('Más de 150 fotos reales con su configuración', 'Pasos para Android y iPhone', 'Ideas para editar tus fotos')
    datos = @(
      'La app <b>no usa tu cámara, tu galería ni tu ubicación</b>. Solo te muestra fotos de ejemplo y te explica cómo lograrlas con tu propio teléfono.',
      'Las fotos de ejemplo vienen dentro de la app y se usan con permiso de su autor y de las personas que aparecen en ellas.',
      'Tus favoritos y el tipo de teléfono que eliges (Android o iPhone) se guardan <b>solo en tu teléfono</b>. No tenemos servidores ni cuentas de usuario.',
      'La app usa la hora de tu teléfono solo para sugerirte fotos del momento del día (día, tarde o noche); no la envía a ningún lado.',
      'Si copias una de las ideas de texto para ChatGPT o Gemini, tú decides dónde pegarla. Lo que hagas en esas apps se rige por sus propias políticas de privacidad.'
    )
  }
)

function Get-Pagina($titulo, $prefijo, $cuerpo) {
@"
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$titulo</title>
<meta name="description" content="$Marca crea apps sencillas y privadas para tu día a día.">
<link rel="icon" href="${prefijo}img/logo.svg" type="image/svg+xml">
<link rel="stylesheet" href="${prefijo}estilos.css">
</head>
<body>
<header class="barra">
  <a class="marca" href="${prefijo}index.html"><img src="${prefijo}img/logo.svg" alt="" width="32" height="32">$Marca</a>
  <nav><a href="${prefijo}index.html#apps">Apps</a><a href="${prefijo}index.html#contacto">Contacto</a></nav>
</header>
$cuerpo
<footer class="pie">
  <p>&copy; $Anio $Marca &middot; Caluma, Ecuador &middot; <a href="mailto:$Correo">$Correo</a></p>
</footer>
</body>
</html>
"@
}

New-Item -ItemType Directory -Force (Join-Path $raiz 'img'), (Join-Path $raiz 'privacidad') | Out-Null
foreach ($a in $apps) {
  Copy-Item (Join-Path $raiz "..\tienda\$($a.icono)-icono-512.png") (Join-Path $raiz "img\$($a.slug).png") -Force
}

# Home page
$tarjetas = ($apps | ForEach-Object {
  $lis = ($_.puntos | ForEach-Object { "<li>$_</li>" }) -join ''
@"
  <article class="app">
    <img src="img/$($_.slug).png" alt="Icono de $($_.nombre)" width="96" height="96" loading="lazy">
    <h3>$($_.nombre)</h3>
    <p>$($_.lema)</p>
    <ul>$lis</ul>
    <div class="acciones"><span class="pronto">Pronto en Google Play</span><a href="privacidad/$($_.slug).html">Privacidad</a></div>
  </article>
"@
}) -join "`n"

$inicio = @"
<main>
<section class="hero">
  <p class="etiqueta">Estudio independiente de apps</p>
  <h1>Apps sencillas que <span>resuelven tu día</span>.</h1>
  <p class="sub">En $Marca hacemos aplicaciones útiles, rápidas y privadas: tus datos se quedan en tu teléfono.</p>
  <a class="boton" href="#apps">Ver las apps</a>
</section>

<section id="apps" class="seccion">
  <h2>Nuestras apps</h2>
  <div class="rejilla">
$tarjetas
  </div>
</section>

<section class="seccion valores">
  <div><h3>Privadas</h3><p>Sin cuentas ni servidores: lo que guardas vive en tu teléfono.</p></div>
  <div><h3>Simples</h3><p>Cada app hace una cosa y la hace bien, sin menús complicados.</p></div>
  <div><h3>Gratis</h3><p>Funcionan gratis con anuncios; puedes quitarlos con un pago único.</p></div>
</section>

<section id="contacto" class="seccion contacto">
  <h2>Contacto</h2>
  <p>¿Dudas, ideas o encontraste un error? Escríbenos y te respondemos.</p>
  <a class="boton" href="mailto:$Correo">$Correo</a>
</section>
</main>
"@
[IO.File]::WriteAllText((Join-Path $raiz 'index.html'), (Get-Pagina "$Marca · Apps para tu día a día" '' $inicio), $utf8)

# Privacy policies
foreach ($a in $apps) {
  $lista = ($a.datos | ForEach-Object { "    <li>$_</li>" }) -join "`n"
  $cuerpo = @"
<main class="legal">
<img src="../img/$($a.slug).png" alt="" width="72" height="72">
<h1>Política de privacidad de $($a.nombre)</h1>
<p class="fecha">Última actualización: $Fecha</p>
<p>Esta política explica qué datos usa la app <b>$($a.nombre)</b>, publicada en Google Play por $Marca (Juan Gabriel Perez Llanos, Ecuador).</p>

<h2>Tus datos</h2>
<ul>
$lista
</ul>

<h2>Anuncios (Google AdMob)</h2>
<p>La versión gratuita muestra anuncios de Google AdMob. Para mostrarlos y medirlos, Google puede recoger el identificador de publicidad del teléfono, la dirección IP (ubicación aproximada), datos del dispositivo y cómo interactúas con los anuncios. En los países donde la ley lo exige, te pedimos tu consentimiento al abrir la app y puedes cambiarlo después. Más información: <a href="https://policies.google.com/technologies/partner-sites">cómo usa Google los datos</a>.</p>

<h2>Compras</h2>
<p>El pago único para quitar anuncios lo procesa Google Play. No recibimos los datos de tu tarjeta.</p>

<h2>Niños</h2>
<p>La app no está dirigida a menores de 13 años.</p>

<h2>Borrar tus datos</h2>
<p>No tenemos cuentas de usuario ni guardamos tus datos en servidores. Puedes borrar tus datos dentro de la app o al desinstalarla.</p>

<h2>Cambios</h2>
<p>Si cambiamos esta política, publicaremos la nueva versión en esta página con su fecha.</p>

<h2>Contacto</h2>
<p>Si tienes preguntas, escribe a <a href="mailto:$Correo">$Correo</a>.</p>
</main>
"@
  [IO.File]::WriteAllText((Join-Path $raiz "privacidad\$($a.slug).html"), (Get-Pagina "Privacidad · $($a.nombre)" '../' $cuerpo), $utf8)
}

# GitHub Pages: serve files as-is
[IO.File]::WriteAllText((Join-Path $raiz '.nojekyll'), '', $utf8)
'Sitio generado en ' + $raiz
