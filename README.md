# English Platform Nodo4D

Canal de distribución para Windows 10 y 11 de 64 bits (x64).

**La versión piloto 0.1.0 instala el lanzador sin lecciones ni exámenes.** El mensaje «El curso está pendiente» indica que aún falta instalar el contenido.

## Instalación

1. [Descarga el instalador de Windows x64](https://github.com/mindy80/english-platform-nodo4d/releases/download/v0.1.0/Instalar-EnglishPlatform-Nodo4D.exe). También puedes descargar el [ZIP con ícono e instrucciones](https://github.com/mindy80/english-platform-nodo4d/raw/main/piloto/EnglishPlatform-Nodo4D-Windows-x64.zip) y extraerlo.
2. Abre `Instalar-EnglishPlatform-Nodo4D.exe` en tu perfil de Windows y pulsa **Instalar**. Este piloto aún no cuenta con certificado de editor de Windows.
3. Abre **English Platform Nodo4D** desde el escritorio o el menú Inicio.

## Prueba de actualización 0.1.2

La [versión 0.1.2](https://github.com/mindy80/english-platform-nodo4d/releases/tag/v0.1.2) permite comprobar la descarga y la apertura local. Es un diagnóstico técnico sin lecciones ni exámenes.

1. Con internet, pulsa **Buscar actualizaciones**. Si ya aparece **Actualización disponible**, continúa.
2. Pulsa **Instalar actualización** y espera a que aparezca **Abrir curso**.
3. Pulsa **Abrir curso**. En el navegador debe aparecer **¡Actualización instalada!** y el indicador verde **Página e ícono locales verificados**.
4. Cierra la pestaña, desconecta el equipo de internet y vuelve a pulsar **Abrir curso**. Comprueba que aparecen la página y el ícono otra vez.

El panel puede decir «Curso instalado» porque así identifica el lanzador cualquier paquete activo. El número 0.1.2 corresponde a la prueba. El pie de la ventana sigue mostrando 0.1.0, la versión del lanzador.

## Actualizaciones

Al abrir el lanzador y cada 24 horas mientras permanece abierto, el equipo consulta la ficha firmada de la última publicación estable. También puedes pulsar **Buscar actualizaciones**. Si hay una versión más reciente, cierra el curso y pulsa **Instalar actualización**.

Para un equipo sin internet, elige **Instalar desde USB** y selecciona el paquete completo `EnglishPlatform.n4d` de una versión posterior. El archivo `version.n4d` contiene la ficha de verificación. Por sí solo no instala el curso.

Las [versiones publicadas](https://github.com/mindy80/english-platform-nodo4d/releases) son el canal de actualización. Un cambio en los archivos del repositorio por sí solo no genera un aviso.

La plataforma verifica la firma RSA y el resumen SHA-256 antes de activar cada entrega. Las publicaciones de este repositorio son públicas.

## Verificación del instalador 0.1.0

SHA-256 de `Instalar-EnglishPlatform-Nodo4D.exe`

```text
0e0a3fe572b397046f582392535f8911257e1ca2e396a69cb279817a85876912
```

Para desinstalar, cierra el curso y el lanzador, abre **Configuración → Aplicaciones** de Windows y busca **English Platform Nodo4D**.
