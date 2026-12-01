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
| `npm run vercel-build` | Migraciones + build (lo usa Vercel) |
| `npm run lint` / `npm run typecheck` | Comprobaciones de calidad |
| `npm run db:migrate` | Aplica migraciones pendientes (`prisma migrate deploy`) |
| `npm run db:migrate:dev` | Crea una migración nueva al cambiar `schema.prisma` |

## Despliegue en Vercel

- **Root Directory** del proyecto: `web`.
- Variables obligatorias: `DATABASE_URL`, `AUTH_SECRET`, `NEXT_PUBLIC_BASE_URL`.
- Cada despliegue aplica las migraciones pendientes antes de compilar.
