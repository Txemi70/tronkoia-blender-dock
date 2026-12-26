# Vast dock · TronkoIA Blender

Imagen Docker con **Blender 5.2.2 LTS**, **MPFB 2.0.18**, los assets CC0 de MakeHuman y la bata
de laboratorio CC0 `crudelabcoatopen`. Se construye una sola vez con GitHub Actions y se publica
en GHCR:

`ghcr.io/txemi70/tronkoia-blender-dock:latest`

Pasos usados:
1. Crear un repo público en GitHub con `Dockerfile` y `.github/workflows/build-tronka.yml`.
2. El workflow (`docker/login-action` + `docker/build-push-action`) construye y publica en GHCR.
3. Poner el paquete público (GHCR público no exige credenciales a Vast).
4. Crear una plantilla nueva de Vast con esa imagen, el mismo `env`, disco y `runtype` que la
   plantilla 855144. La plantilla vieja no se toca.

No cobra GitHub Actions para este repo público ni GHCR para la imagen pública. No contiene claves
ni proyectos: solo el entorno. El proyecto se sube aparte en cada trabajo.
