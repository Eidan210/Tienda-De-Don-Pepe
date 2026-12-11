<div align="center">

<a href="https://eidan210.github.io/portafolio-junior/">
  <img src="docs/assets/banner.svg" alt="Tienda de Don Pepe" width="100%"/>
</a>

<br/>

![PSeInt](https://img.shields.io/badge/PSeInt-pseudocódigo-1565C0?style=for-the-badge)
![Lógica](https://img.shields.io/badge/lógica-Repetir_·_Según_·_Si-1565C0?style=for-the-badge)
![Autores](https://img.shields.io/badge/autores-2-1565C0?style=for-the-badge)

**Control de inventario de una tienda de barrio en PSeInt.**<br/>
Stock, entradas, salidas y una alerta cuando queda poco.

[El problema](#el-problema) ·
[Tecnologías](#tecnologías) ·
[Funciones clave](#funciones-clave) ·
[Evidencias](#evidencias) ·
[Instalación y uso](#instalación-y-uso) ·
[Aprendizajes](#aprendizajes)

</div>

---

## Sobre el proyecto

Algoritmo en **PSeInt** que controla el inventario de agua de una tienda de barrio. Desde un menú se consulta el stock, se registran entradas (abastecimiento) y salidas (ventas), con una **alerta de stock crítico** cuando quedan 5 unidades o menos. Fue uno de mis primeros ejercicios de lógica de programación, hecho en pareja.

![Diagrama de flujo del algoritmo generado por PSeInt](docs/diagrama-flujo.webp)

## El problema

Don Pepe lleva el inventario de agua de su tienda de memoria y no sabe cuándo debe volver a pedir. Necesita una herramienta sencilla para ver cuánto le queda, sumar lo que recibe, descontar lo que vende y recibir un aviso antes de quedarse sin producto.

## Tecnologías

| Tecnología | Para qué se usa |
| :--- | :--- |
| **PSeInt** | Pseudocódigo en español: variables tipadas, menú con `Repetir … Hasta Que`, `Segun` para las opciones y `Si` para las validaciones. |
| **Git y GitHub** | Publicación del algoritmo. |

## Funciones clave

<img src="docs/assets/features.svg" alt="Menú, stock, entradas, salidas y alerta de stock crítico" width="100%"/>

<details>
<summary><b>Ver todas las funciones</b></summary>

- **Menú repetitivo** que se muestra hasta elegir `0. salir`.
- **Consultar stock** (empieza en 50 unidades) con alerta si quedan 5 o menos.
- **Registrar entrada:** suma al inventario solo cantidades mayores que 0; si no, avisa *numero invalido*.
- **Registrar salida:** descuenta la venta solo si el stock sigue siendo positivo, y lanza la alerta de stock crítico tras cada venta cuando corresponde.

</details>

## Evidencias

**Diagrama de flujo** (arriba): exportado con el propio PSeInt (`psdrawE`) a partir del `Proceso` principal.

**Ejecución real en PSeInt** con una batería de entradas: consulta, tres ventas (la última se rechaza porque dejaría el stock en 0), un abastecimiento válido y otro inválido.

![Ejecución del algoritmo en la consola de PSeInt](docs/ejecucion.webp)

| Paso | Opción | Entrada | Stock | Resultado |
| :---: | :---: | :---: | :---: | :--- |
| — | — | — | 50 | Stock inicial |
| 1 | 1 | — | 50 | `el stock de agua actual es:50` |
| 2 | 3 | 30 | 20 | `La cantidad dada se ha vendido` |
| 3 | 3 | 16 | 4 | Vendido y `Alerta Stock Critico` |
| 4 | 3 | 4 | 4 | No se vende (quedaría en 0) y `Alerta Stock Critico` |
| 5 | 2 | 20 | 24 | `Se Realizo el abastecimiento` |
| 6 | 2 | -3 | 24 | `numero invalido` |
| 7 | 0 | — | 24 | `saliendo...` |

### Mejoras identificadas

- Las funciones `suma` y `venta` están definidas pero el proceso no las usa, y `suma` opera con una variable `num` que no existe.
- Una venta rechazada no muestra ningún mensaje si el stock es alto, y la comprobación `stock <= 0` nunca llega a cumplirse.
- La venta no valida cantidades negativas: registrar una salida de `-10` **aumenta** el stock en 10.

## Instalación y uso

1. Instala [PSeInt](https://pseint.sourceforge.net/).
2. Clona el repositorio:

   ```bash
   git clone https://github.com/Eidan210/Tienda-De-Don-Pepe.git
   ```

3. Abre `tienda_de_don_pepe.psc` en PSeInt y ejecútalo con **F9**. También puedes ver el diagrama de flujo con **F7**.

Desde la terminal, con el intérprete de PSeInt:

```bash
pseint tienda_de_don_pepe.psc
```

## Aprendizajes

- **Pensar la lógica antes que la sintaxis:** modelar un problema real con variables, ciclos y decisiones en pseudocódigo.
- **Estructuras de control:** `Repetir … Hasta Que` para el menú, `Segun` para elegir la opción y `Si` anidados para validar.
- **Leer un algoritmo como diagrama de flujo** y comprobarlo con una prueba de escritorio.
- **Trabajar en pareja** sobre un mismo algoritmo.

<div align="center">
<br/>
<sub>Desarrollado por <b>Eidan Alexander Carreño Cuadros</b> (<a href="https://github.com/Eidan210">@Eidan210</a>) y <b>Maria Jose Castro Sanjuan</b> · <a href="https://eidan210.github.io/portafolio-junior/">Ver mi portafolio</a></sub>
</div>
