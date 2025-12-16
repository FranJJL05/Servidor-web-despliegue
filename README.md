# Mi Proyecto Web

Este proyecto contiene un servidor web Nginx con una página estática simple, todo contenerizado con Docker.
El objetivo es tener un entorno listo para producción que automatice la creación del contenedor mediante GitHub Actions.

## Estructura del Proyecto

```
.
├── .github/
│   └── workflows/
│       └── dev-pipeline.yml   # Workflow de GitHub Actions para CI/CD
├── conf/
│   └── default.conf           # Configuración de Nginx
├── src/
│   └── index.html             # Código fuente del Frontend
├── Dockerfile                 # Receta para construir la imagen Docker
└── README.md                  # Esta documentación
```

## Requisitos

- Docker instalado localmente para pruebas manuales.

## Instrucciones de Uso

### Construcción Local

Para construir la imagen Docker localmente:

```bash
docker build -t mi-proyecto-web .
```

### Ejecutar el Contenedor

Para iniciar el servidor web en el puerto 8080 (por ejemplo):

```bash
docker run -d -p 8080:80 --name mi-servidor-web mi-proyecto-web
```

Luego abre tu navegador en `http://localhost:8080`.

## Automatización (GitHub Actions)

El workflow definido en `.github/workflows/dev-pipeline.yml` se ejecuta automáticamente en cada `push` a la rama `main`.
Realiza las siguientes acciones:
1. **Checkout**: Obtiene el código del repositorio.
2. **Build**: Construye la imagen Docker para asegurar que no hay errores en el `Dockerfile` ni en la copia de archivos.
3. **Verify Config**: Ejecuta `nginx -t` dentro de un contenedor temporal para validar la sintaxis del archivo de configuración `default.conf`.

## Próximos Pasos (Fase de Desarrollo)

Estamos en fase de desarrollo activo. Puedes modificar `conf/default.conf` y `src/index.html`. El pipeline de CI validará tus cambios automáticamente.