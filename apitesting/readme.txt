Instrucciones de Ejecución

Pre-requisitos:
- Java 11 o superior instalado
- Maven instalado
- Conexión a internet

Pasos para ejecutar las pruebas:
1. Abrir una terminal o consola de comandos.
2. Navegar a la carpeta raíz del proyecto (demoblaze-api-test) donde se encuentra el archivo pom.xml.
3. Ejecutar el siguiente comando de Maven:
   mvn clean test

4. Una vez finalizada la ejecución, los reportes de Karate se generarán en la carpeta:
   target/karate-reports/karate-summary.html
   Se puede abrir este archivo en cualquier navegador web para ver el detalle de los resultados de cada petición y respuesta.
