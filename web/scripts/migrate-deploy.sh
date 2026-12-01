#!/bin/sh
# Aplica las migraciones pendientes. Si la base ya tiene tablas pero no historial
# de migraciones (creada antes con `prisma db push`), la registra como migrada
# SOLO si su estructura coincide exactamente con schema.prisma. Si no coincide,
# se detiene sin tocar nada.
set -eu

# Para migrar conviene la conexión directa (sin pooler) si existe.
export DATABASE_URL="${DATABASE_URL_UNPOOLED:-$DATABASE_URL}"
BASELINE="0_init"

if out=$(npx prisma migrate deploy 2>&1); then
  echo "$out"
  exit 0
fi
echo "$out"

case "$out" in
  *P3005*)
    echo "La base tiene tablas pero no historial de migraciones. Comprobando si coincide con el schema..."
    if npx prisma migrate diff --from-url "$DATABASE_URL" --to-schema-datamodel prisma/schema.prisma --exit-code >/dev/null 2>&1; then
      echo "Coincide: se registra $BASELINE como ya aplicada."
      npx prisma migrate resolve --applied "$BASELINE"
      npx prisma migrate deploy
    else
      echo "ERROR: la base existente NO coincide con schema.prisma. No se toca nada."
      npx prisma migrate diff --from-url "$DATABASE_URL" --to-schema-datamodel prisma/schema.prisma --script | head -40 || true
      exit 1
    fi
    ;;
  *)
    exit 1
    ;;
esac
