# Yacare Deck — Presentaciones con Claude Code

Skill de [Claude Code](https://claude.ai/code) para generar presentaciones HTML con la identidad visual de Yacare. Un solo comando, un archivo HTML listo para compartir.

## Que hace

- Genera presentaciones como archivos HTML autocontenidos
- Responsive: funciona en desktop y mobile (CSS scroll-snap)
- Chat Q&A integrado al final con las preguntas frecuentes del contenido
- Export a PDF desde el toolbar
- Sin dependencias: no necesita Reveal.js, ni frameworks, ni build step

## Instalacion

### Requisitos

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) instalado

### Un comando

```bash
git clone https://github.com/mariano-ia/presentaciones_yacare.git /tmp/presentaciones_yacare && bash /tmp/presentaciones_yacare/install.sh && rm -rf /tmp/presentaciones_yacare
```

Eso clona el repo, copia los archivos a `~/.claude/skills/deck/`, y limpia.

### Manual

Si preferis hacerlo paso a paso:

```bash
git clone https://github.com/mariano-ia/presentaciones_yacare.git
cd presentaciones_yacare
bash install.sh
```

## Uso

Abri Claude Code en cualquier proyecto y escribi:

```
/deck Propuesta de rediseno web para Acme Corp
```

O en lenguaje natural:

```
Haceme una presentacion sobre automatizacion con n8n para cliente retail
```

Claude lee la plantilla de referencia, arma las slides con tu contenido, genera el chat Q&A, y guarda el HTML en `./public/decks/`.

### Mas ejemplos

```
/deck Pitch de producto para inversores
/deck Presupuesto de desarrollo mobile para fintech
/deck Caso de exito: migracion cloud para empresa logistica
```

## Que se instala

```
~/.claude/skills/deck/
  SKILL.md          # Instrucciones para Claude Code
  template.html     # Plantilla de referencia (HTML completo)
  logo_yacare.svg   # Logo
```

## Actualizar

Para actualizar a la ultima version:

```bash
git clone https://github.com/mariano-ia/presentaciones_yacare.git /tmp/presentaciones_yacare && bash /tmp/presentaciones_yacare/install.sh && rm -rf /tmp/presentaciones_yacare
```

El mismo comando de instalacion sobreescribe los archivos.

## Desinstalar

```bash
rm -rf ~/.claude/skills/deck
```
