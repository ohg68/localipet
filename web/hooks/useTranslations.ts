"use client";

import { useSyncExternalStore } from "react";
import { Locale, translations } from "@/lib/i18n";

export function getCookie(name: string): string | null {
    if (typeof document === "undefined") return null;
    const value = `; ${document.cookie}`;
    const parts = value.split(`; ${name}=`);
    if (parts.length === 2) return parts.pop()?.split(";").shift() || null;
    return null;
}

const DEFAULT_LOCALE: Locale = "es";

function readLocale(): Locale {
    const saved = getCookie("NEXT_LOCALE");
    return saved === "es" || saved === "pt" ? saved : DEFAULT_LOCALE;
}

// La cookie solo cambia al recargar la página, así que no hace falta suscribirse a cambios.
const subscribe = () => () => {};

export function useTranslations() {
    // En el servidor se usa el idioma por defecto; en el cliente, el de la cookie.
    const locale = useSyncExternalStore(subscribe, readLocale, () => DEFAULT_LOCALE);
    return { t: translations[locale], locale };
}
