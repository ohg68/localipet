# Localipet — web

Web y API de Localipet: Next.js 16 (App Router), Prisma + PostgreSQL y Auth.js.
La app móvil (`../mobile`) consume las rutas de `app/api/mobile`.

## Puesta en marcha local

```bash
cp .env.example .env      # rellena DATABASE_URL y AUTH_SECRET
npm install
npm run db:migrate        # aplica las migraciones a tu base
npm run dev               # http://localhost:3000
```

## Scripts

| Script | Qué hace |
| --- | --- |
| `npm run dev` | Servidor de desarrollo |
| `npm run build` | Build de producción |
| `npm run vercel-build` | Build en Vercel; en producción aplica antes las migraciones |
| `npm run lint` / `npm run typecheck` | Comprobaciones de calidad |
| `npm run db:migrate` | Aplica migraciones pendientes (ver `scripts/migrate-deploy.sh`) |
| `npm run db:migrate:dev` | Crea una migración nueva al cambiar `schema.prisma` |

## Despliegue en Vercel

- **Root Directory** del proyecto: `web`.
- Variables obligatorias: `DATABASE_URL`, `AUTH_SECRET`, `NEXT_PUBLIC_BASE_URL`.
- Solo los despliegues de **producción** aplican migraciones (con la conexión directa `DATABASE_URL_UNPOOLED` si existe). Si la base ya tenía tablas sin historial, se registra como migrada solo si coincide exactamente con el schema; si no, el despliegue se detiene sin tocarla. Las previews de cada PR no tocan la base, así un PR sin fusionar nunca cambia la base real.
