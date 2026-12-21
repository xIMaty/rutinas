# Gym Tracker

App web instalable en el iPhone. Los datos se guardan en tu propio proyecto de **Supabase** (gratis) y además quedan copiados en el teléfono, así funciona sin señal en el gimnasio y se sincroniza cuando vuelve la conexión.

## Archivos
- `index.html`: la app.
- `config.js`: aquí van la dirección y la clave pública de tu proyecto de Supabase.
- `schema.sql`: crea la tabla y las reglas para que cada usuario vea solo sus datos.
- `supabase.js`: librería oficial de Supabase (v2.97.0), incluida para que abra sin conexión.
- `sw.js`, `manifest.json`, íconos: permiten instalarla y abrirla sin conexión.
- `exercises.js`, `img/`: los 54 ejercicios (imágenes de free-exercise-db, dominio público).

## 1. Crear el proyecto en Supabase
1. Crea una cuenta en https://supabase.com y luego un proyecto nuevo (región: São Paulo es la más cercana a Chile).
2. Ve a **SQL Editor → New query**, pega el contenido de `schema.sql` y presiona **Run**.
3. Ve a **Project Settings → API** (o "Data API" / "API Keys") y copia:
   - la **Project URL** (`https://xxxx.supabase.co`)
   - la clave **publishable** o **anon public** (nunca la `service_role` ni la `secret`).
4. Pon esos dos datos en `config.js`.

## 2. Publicar la app en GitHub Pages
1. Crea un repositorio en GitHub y sube todos los archivos de esta carpeta.
2. En el repositorio: **Settings → Pages → Source: Deploy from a branch**, rama `main`, carpeta `/ (root)`.
3. En unos minutos queda en `https://<tu-usuario>.github.io/<repo>/`.

## 3. Avisarle a Supabase dónde vive la app
En Supabase: **Authentication → URL Configuration**:
- **Site URL**: la dirección de GitHub Pages del paso anterior.
- **Redirect URLs**: agrega esa misma dirección.

Así los enlaces de confirmación de correo y de "Olvidé mi contraseña" vuelven a tu app.

## 4. Instalarla en el iPhone
1. Abre la dirección en **Safari**.
2. Toca Compartir → **Agregar a pantalla de inicio**.
3. Abre la app, toca **Crear cuenta**, confirma el correo y luego **Entrar**. En la compu o en otro teléfono entras con el mismo correo y contraseña.

## Actualizar la app
Cuando cambies archivos, sube el número de `VERSION` en `sw.js` (por ejemplo `rutinas-v3`) para que el teléfono descargue la versión nueva.

## Nota sobre el plan gratis
Supabase pausa los proyectos gratis que pasan una semana sin uso. Si pasa, se reactiva desde su panel y no se pierden datos.

## Créditos

- Imágenes de ejercicios: [free-exercise-db](https://github.com/yuhonas/free-exercise-db) (dominio público).
- Silueta y mapa muscular (`body.js`): [react-native-body-highlighter](https://github.com/HichamELBSI/react-native-body-highlighter), licencia MIT, (c) 2022 ELABBASSI Hicham.
