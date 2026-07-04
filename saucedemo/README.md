# SauceDemo Playwright Automation

Este proyecto contiene una suite de pruebas automatizadas con Playwright para verificar la funcionalidad de ordenamiento de productos en la tienda SauceDemo Shopify.

## Requisitos

- Node.js instalado (v16+)
- npm instalado

## Instalación

1.  Instala las dependencias:
    ```bash
    npm install
    ```

2.  Instala los navegadores de Playwright:
    ```bash
    npx playwright install chromium
    ```

## Ejecución de Pruebas

Para ejecutar las pruebas en modo "headless" (sin interfaz gráfica):
```bash
npm test
```

Para ejecutar las pruebas con el visor de UI de Playwright:
```bash
npx playwright test --ui
```




