# Sistema de gestión de Jornada Laboral para empresa de sector de la Construcción

## Miembros del grupo L2 - GRUPO 3

1. Barrera Lozano, Cayetano
2. Ragel Ruiz, Luca
3. García Félix, Alejandro

## 1. Introducción al problema

Nuestro cliente corresponde a una empresa la cual se dedica a la construcción, rehabilitación y reformas de infraestructuras por todo el territorio español. Una de las muchas labores que se llevan a cabo en dicha empresa es el control en cuanto al registro de jornada laboral.

Actualmente el cliente lleva a cabo el registro de la jornada laboral manualmente mediante partes de trabajo "a papel", donde el responsable de cada obra escribe a mano las horas de entrada y salida de cada Trabajador para posteriormente enviarlas al responsable que se encuentra en las oficinas de la empresa. En la siguiente imagen observamos la plantilla que se va rellenando diariamente:

![Ejemplo](images/registro-jornada-tiempo-completo.png)

Sin embargo, en cuanto a este método utilizado, encuentran varios inconvenientes, entre ellos los siguientes:

- En España, el registro de la jornada laboral está regulado en el artículo 34.9 del Estatuto de los Trabajadores (introducido por el [Real Decreto-ley 8/2019](https://www.boe.es/eli/es/rdl/2019/03/08/8/con)) y es de obligatorio cumplimiento para todas las empresas, con independencia de su tamaño o sector.
El Ministerio de Trabajo mantiene en tramitación un proyecto de Real Decreto de Registro de Jornada Digital. Cuando este texto definitivo se apruebe y se publique en el Boletín Oficial del Estado (BOE). El formato físico (papel y plantillas manuales) quedará expresamente prohibido y se exigirá obligatoriamente que el sistema sea electrónico o digital, garantizando la inmutabilidad de los datos (que no se puedan borrar ni alterar los fichajes sin dejar una huella/auditoría clara).

- El Personal de Oficina debe esperar a que los responsables de cada obra envíen los partes por medio de fotos, lo que a menudo provoca retrasos.

- Han ocurrido algunos incidentes que involucran las pérdidas de dichos partes con sus correspondientes sanciones económicas, así como las dificultades del Personal de Oficina para calcular el salario mensual de los Trabajadores afectados.

- Los propios Trabajadores que necesitan firmar el parte de forma diaria encuentran incómodo el hecho de tener que desplazarse hasta la garita donde se ubica dicho registro de firma, perdiendo tiempo que podría ser dedicado al desarrollo de sus funciones laborales.

Ante estos inconvenientes, el cliente solicita un software que permita gestionar de manera digital la creación y gestión de partes de trabajo cumpliendo la normativa vigente y permitiendo fácil adaptación a futuras normativas o cambios de la ley. Además, el cliente busca que sea escalable, permitiendo de forma sencilla para los responsables poder gestionar un mayor número de proyectos a futuro e incorporación de nuevos Trabajadores sin necesidad de consumir una gran cantidad de tiempo.

Por otro lado, se exige una forma en la que los propios Trabajadores, de forma independiente, puedan registrar de forma intuitiva y sencilla sus correspondientes detalles de parte.


## 2. Glosario de términos

- Detalle de parte: entrada (fila), correspondiente a un Trabajador y parte de trabajo concreto, que incluye su registro de jornada (hora de entrada y salida, actividades realizadas y  notas del Trabajador)
- Incidencia: registro asignado a un Parte que se utiliza para referirse a un suceso importante que afecta al correcto desarrollo de la jornada o proyecto.
- Tipo de pago: propiedad de un Trabajador que indica la forma de percibir su pago mensual. Tipos disponibles:
    - Por administración: se calcula el total de horas trabajadas a lo largo del mes, y su líquido a percibir a partir de ese dato y un coste por hora que tiene asociado el Trabajador.
    - Por jornada: se calcula el total de días que ha asistido el Trabajador a un proyecto, independientemente del tiempo que haya durado su jornada.
    - Por producción: se calcula a partir del número de unidades producidas por el Trabajador (por ejemplo: m², unidades de obra o piezas, etc.) 
- Parte de trabajo: registro (tabla) en el sistema que pertenece a un día concreto y un proyecto (obra), el cual consta de uno o varios detalles de parte.
- Proyecto (obra): registro en el sistema que hace referencia a una construcción en la que la empresa está trabajando.

## 3. Visión general del sistema

### 3.1. Requisitos generales

#### R.G.01. Gestión de partes

Se deben de crear **Partes de trabajo** para cada **Proyecto** de forma que se pueda tener un control del registro de hora de entrada y salida de los trabajadores, pudiendo ser visualizado por el Personal de oficina y Administradores para realizar todo tipo de operaciones con dichos datos.

#### R.G.02. Gestión de Incidencias

Los Encargados y Personal de Oficina (Administradores) pueden crear y visualizar **Incidencias** asociadas a un **Parte de trabajo** concreto, así como el Trabajador asociado a dicha **Incidencia** (si lo hubiera).

#### R.G.03. Gestión de Equipos

El sistema gestionará equipos formados por los Trabajadores del proyecto, de modo que puedan encontrarse organizados por vehículo de empresa el cual tienen asociado como equipo y puedan ser manipulados como un único conjunto en caso de ser necesario.

### 3.2. Usuarios del sistema

El cliente, al corresponder a una empresa privada, exige un software cuyo uso sea privado de forma que puedan tener acceso al software solo aquellos usuarios que hayan sido registrados previamente, y recibido un usuario y una contraseña concreta para poder acceder a esta (Trabajadores / miembros de la empresa). Por ende, los usuarios que harán uso de la aplicación se clasifican en:

- Administrador: rol otorgado a los jefes y Personal de Oficina, los cuales tendrán acceso a toda la información y permisos del sistema, de forma que dicho Personal de Oficina pueda desempeñar sus labores almacenando y comprobando todos los **Partes de trabajo** del día correspondiente.

- Encargado: personal reducido de la empresa el cual tiene un papel fundamental en un determinado **Proyecto**. Cada Encargado tiene asociado un **Proyecto** concreto y desempeñará labores relacionadas con el control de la situación en la obra y asegurarse del correcto desempeño de las labores por parte de los Trabajadores. Asimismo, atender contratiempos o incidentes que puedan suceder en el proceso de las mismas.

- Trabajador: menor cargo asociado a la empresa al cual pertenecen la mayoría de miembros de esta. Cada uno de estos se encarga de una determinada especialidad en la obra y pueden estar organizados en grupos de modo que cada equipo contará con un líder que asimismo será otro Trabajador el cual responderá ante cualquier suceso relacionado con el mismo. Estos Trabajadores serán los que tendrán asociados unos determinados **Detalles de parte** ya mencionados en el glosario de términos.

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### R.F.01. Consulta del listado de partes de trabajo 

Como Encargado, quiero poder acceder a los partes de trabajo asociados al **Proyecto** del cual soy Encargado.

**Pruebas de aceptación**

- Si selecciono un **Parte de trabajo** de un **Proyecto** del que soy Encargado, puedo ver en tiempo real los datos que van añadiendo los Trabajadores.
- En el apartado de **Partes de trabajo**, no deben aparecer aquellos cuyo **Proyecto** no soy Encargado. Aun así, si intento acceder a uno al cual no tengo permiso, el sistema debe impedírmelo y devolverme un error.
- Se debe aplicar la regla de negocio R.N.08


#### R.F.02. Consulta de los partes de trabajo con filtros

Como Personal de Oficina/Administrador quiero que los **Partes de trabajo** se puedan ver de manera unificada con tres filtros (por **Proyecto**, por Trabajador y por fecha) con el objetivo de que en el  caso de tener que presentar dicha información ante una inspección o tener que calcular la nómina de los Trabajadores pueda hacerlo de forma rápida y efectiva. Además, en el caso de filtrar solo por un Trabajador, quiero poder acceder a todos los **Detalles del parte** asociados a ese Trabajador en los distintos **Proyectos** en los que haya participado en el mes en el que nos encontramos.

**Prueba de aceptación**
- Si en el apartado de **Partes de trabajo** almacenados, filtro por el nombre de un Trabajador concreto obtengo únicamente sus registros asociados a dicho mes en cualquier **Proyecto**.
- Si aplico un filtro incorrecto (un mes del que no hay datos o posterior al actual), obtengo un mensaje que indique la inexistencia de registros asociados a dicho filtro.


#### R.F.03. Consulta del registro de entrada y salida

Como Trabajador quiero poder consultar mi hora de entrada y de salida (**Detalle de parte**) en el **Parte de trabajo** correspondiente.

**Pruebas de aceptación**
- Si intento acceder a un Detalle de parte que anteriormente rellené, tengo acceso.
- Si intento acceder a un Detalle de parte que no está asociado a mi usuario, el sistema me lo impide.
- Se debe aplicar la regla de negocio R.N.03


#### R.F.04. Consulta de anotaciones en el parte de trabajo

Como Personal de Oficina quiero poder visualizar anotaciones en el **Detalle de parte** añadidas por el Trabajador y que pueda ser visto por el Encargado.

**Pruebas de aceptación**
- Si existe algún texto en el apartado de anotaciones lo debe de poder ver el Personal de Oficina y el Encargado.
- Si no existe nada en el apartado de anotaciones, el Personal de Oficina y el Encargado verán el campo vacío.

#### R.F.05. Consulta de tareas realizadas

Como Personal de Oficina, quiero poder consultar de aquellos Trabajadores cuyo **Tipo de pago** sea **Por Producción**, cuál ha sido su tarea desempeñada a lo largo de la jornada.

**Pruebas de aceptación**
- Si el **Tipo de pago** de un Trabajador es **Por Producción** debo de poder ver cuál ha sido su tarea desempeñada a lo largo de la jornada.
- Si el **Tipo de pago** de un Trabajador no es **Por Producción** no me debe salir la opción de ver la tarea desempeñada.
- Se debe aplicar la regla de negocio R.N.05


#### R.F.06. Consulta de incidencias

Como Encargado quiero poder consultar **Incidencias** asociadas a un **Parte de trabajo** para llevar un registro de los eventos inesperados que afectan al normal desarrollo del **Proyecto**, así como el trabajador asociado (si hay).

**Pruebas de aceptación**
- Si creo una **Incidencia**, el Personal de Oficina debe poder ver la **Incidencia** y el Trabajador asociado a ella (si lo hubiera).
- Si creo una **Incidencia**, debe no ser visible para otro tipo de personal ajeno al especificado anteriormente.
- Se debe aplicar la regla de negocio R.N.06

#### R.F.07. Consulta de partes

Como Administrador quiero poder consultar cualquier **Parte de trabajo**, tanto de días anteriores como los del día actual, para corregir errores si los hubiera.

**Pruebas de aceptación**
- En el apartado de **Partes de trabajo** debo tener un listado de todos los **Partes de trabajo** de todos los **Proyectos** del sistema.
- Si no soy Administrador, no debo de tener permisos para acceder a la sección de **Partes de trabajo** almacenados.
- Se debe aplicar la regla de negocio R.N.02

#### R.F.08. Consulta de equipos y vehículos

Como Personal de Oficina quiero poder consultar los equipos de trabajo que los Encargados crean, así como el vehículo que tienen asociado

**Pruebas de aceptación**
- Si soy Administrador, puedo ver los equipos y los vehículos.
- Si no soy Administrador, no debo tener acceso a esa información.


#### R.F.09. Consulta del historial de jornadas del Trabajador

Como Trabajador, quiero poder consultar el historial de mis **Detalles de parte** de jornadas anteriores, incluyendo las horas de entrada y salida, las anotaciones y las actividades asignadas, para comprobar las jornadas que he realizado y detectar posibles errores en mis registros.

**Pruebas de aceptación**
- Si accedo al historial de jornadas, puedo consultar mis **Detalles de parte** de días anteriores, incluyendo las horas registradas y las anotaciones correspondientes.
- Si intento consultar los **Detalles de parte** de otro Trabajador, el sistema me deniega el acceso.


#### R.F.10. Consulta de información del proyecto

Como Encargado, quiero poder consultar la información del proyecto que tengo asignado, incluyendo su ubicación, estado y equipos asociados, para conocer la situación de la obra que gestiono.

**Pruebas de aceptación**
- Si accedo a la información de mi proyecto asignado, puedo consultar su ubicación, estado y equipos asociados.
- Si intento consultar la información de un proyecto que no tengo asignado, el sistema me deniega el acceso.

#### R.F.11. Consulta de registros de auditoría

Como Administrador, quiero poder consultar los registros de auditoría de los partes en un mes concreto, para asegurar la validez legal de los datos.

**Pruebas de aceptación**
- Si soy Administrador y accedo a los registros de auditoría de un mes concreto, puedo verlos.
- Si no soy Administrador y accedo a los registros de auditoría de un mes concreto, el sistema me deniega el acceso.

#### 4.1.1. Requisitos de información

##### R.I.01. Información de usuarios

Como Administrador quiero que existan usuarios en el sistema de un tipo determinado (Administrador, Encargado o Trabajador) para dar acceso al sistema al personal de la empresa. Estos deben contener el nombre completo, un email y una contraseña; y el DNI. Asimismo, el Trabajador debe tener atributos adicionales: número de seguridad social, especialidad y un tipo de pago, el cual podrá ser **Por producción**, **Por administración** o **Por jornada**. Los Encargados deben tener además almacenado su teléfono corporativo. El administrador, por último, contará con un departamento específico al que pertenecerá dentro de la oficina.


##### R.I.02. Información de equipos

Como personal de oficina, necesito que los Trabajadores puedan agruparse formando equipos de modo que a la hora de poder asociarles incentivos o el pago asociado a su producción, este pueda ir destinado al propio equipo. Esto también beneficia a la hora de adjudicarles un vehículo de empresa. Un equipo, por ende, cuenta con un conjunto de Trabajadores y un vehículo asociado, identificado por su matrícula. Asimismo, cada equipo puede tener un líder.

##### R.I.03. Información de proyectos

Como Administrador, quiero que existan **Proyectos** que sean las obras que lleva a cabo la empresa. Estos **Proyectos** deben tener un nombre, una ubicación y un estado, que puede ser activo, pausado o finalizado. Un **Proyecto** debe tener un Encargado que será el que gestionará el **Proyecto** mientras esté activo, además de uno o varios equipos que serán los que trabajarán en el **Proyecto**. Además, un **Proyecto** tiene asociado un **Parte de trabajo** por cada día que el **Proyecto** haya estado activo.


##### R.I.04. Información de incidencias

Como Encargado, quiero que existan **Incidencias** en caso de que ocurra algo inesperado que influya en el normal desarrollo del **Proyecto**. La **Incidencia** tiene una descripción y la hora exacta a la que ocurrió (la fecha es obtenida del parte al que pertenece). Las **Incidencias** van relacionadas con el **Parte de trabajo** del día en el que haya ocurrido la **Incidencia**. Además, si hay algún Trabajador involucrado en la **Incidencia** me gustaría poder relacionarlo con la **Incidencia**.


##### R.I.05. Información de partes

Como Administrador, necesito que cada uno de los **Proyectos** con los que cuento, de forma diaria, cuente con un **Parte de trabajo** de registro diario asociado a cada una de estas obras. Estos partes cuentan con una fecha, además, cada uno de estos partes cuenta con un número de Trabajadores asociados los cuales cuentan con sus propios **Detalles de parte** y además, tendrán asociados unas **Incidencias** que se registrarán de forma diaria con el fin de tener un control diario de todos mis **Proyectos**. 


##### R.I.06. Información de auditorías
Como Administrador, necesito que exista un historial de auditoría para cada acción realizada sobre los partes de trabajo diarios y sus detalles asociados. Este registro debe activarse cada vez que un **Detalle de parte** sea modificado, con el fin de garantizar la seguridad y trazabilidad de los datos de las obras. Cada uno de estos registros cuenta con una fecha y hora cuando se realizó la modificación y qué clave (atributo) se ha modificado y su valor anterior y nuevo, respectivamente.


##### R.I.07. Información de detalles de parte
Como Trabajador, necesito que existan detalles asociados a mí como Trabajador de forma que estos se incluyan en el parte. Necesito poder incluir la hora de entrada y salida en mi turno. Por otro lado, necesito poder incluir anotaciones para añadir comentarios y por último, los Encargados necesitan poder asociarme una actividad en caso de que el **Tipo de pago** sea **Por producción**.


#### 4.1.2. Reglas de negocio

##### R.N.01. Turnos de trabajo
Cada Trabajador tiene asignado un turno (Mañana 7:00 - 15:00 o Tarde 17:00 - 22:00) y no puede registrar una hora de llegada anterior a la del inicio del turno, pero sí una hora de salida posterior a la de fin de turno.

**Prueba de aceptación**
- Como Trabajador, no debo poder registrar una hora de llegada anterior a la de inicio de mi turno.
- Como Trabajador, debo poder registrar una hora de llegada igual o posterior a la de inicio de mi turno.

##### R.N.02. Modificación de los datos 
La hora de entrada y salida no puede ser modificada ni por el Encargado ni por el Trabajador. En caso de error, se debe avisar al Encargado para que contacte con el Personal de Oficina, quienes sí pueden modificar estos campos. Se creará un registro de auditoría correspondiente para guardar el valor anterior modificado.

**Prueba de aceptación**
- Como Trabajador, accedo a los **Detalles de parte** asociados a mí pero una vez se inserta la hora de llegada, me salta un error al intentar modificarla.
- Como Administrador del sistema, puedo acceder a un **Parte de trabajo** concreto y modifico la hora que ha sido introducida de forma errónea.

##### R.N.03. Ubicación a la hora de registrar la jornada
Los Trabajadores deben activar la ubicación de su dispositivo a la hora de registrar su jornada, si se encuentran en un rango de 250 metros respecto a la ubicación del **Proyecto**, pueden continuar con la acción; en caso contrario no.

**Prueba de aceptación**
- Como Trabajador, intento registrar mi hora de llegada estando a unos 300 metros de la zona de la obra, obteniendo un error que me indica la imposibilidad de realizar esta acción.
- Como Trabajador, me encuentro a 100 metros de la obra, pudiendo registrar mi jornada.

##### R.N.04. Jornadas diarias por Trabajador
Los Trabajadores solo pueden registrar una jornada en un día concreto. No pueden estar en dos **Proyectos** distintos en el mismo día.

**Prueba de aceptación**
- Como Trabajador, intento registrar una jornada en dos **Proyectos** distintos en el mismo día, obteniendo un error que me indica la imposibilidad de registrarme en dos **Proyectos** el mismo día.
- Como Trabajador, intento registrar una hora de inicio por primera vez en el día, el sistema me lo permite.

##### R.N.05. Registro de actividades
Los Encargados deben rellenar el atributo "actividades" solo de aquellos usuarios que tienen pago **Por Producción** y de ningún otro.

**Prueba de aceptación**
- Como Encargado, accedo a un Trabajador cuyo método de pago es **Por producción** y cuento con una casilla para poderle asociar una actividad concreta.
- Como Encargado, accedo a un Trabajador cuyo método de pago es **Por administración** y no cuento con ninguna casilla la cual pueda completar con su tarea desarrollada.

##### R.N.06. Creación de incidencias
Solo los Encargados deben poder crear **Incidencias**, y siempre relacionadas con el **Parte de trabajo** del día actual.

**Prueba de aceptación**
- Como Trabajador, no veo en la aplicación nada relacionado con las **Incidencias**.
- Como Encargado, puedo ver en la aplicación la opción de crear una **Incidencia** relacionada con el **Parte de trabajo** del día actual.

##### R.N.07. Asignación del Trabajador al proyecto
Un Trabajador solo puede registrar su jornada en un **Proyecto** si previamente ha sido asignado de manera activa a dicho **Proyecto** por parte del Administrador o Personal de Oficina para la fecha correspondiente.

**Prueba de aceptación**
- Como Trabajador, intento acceder a otro **Proyecto** el cual no me corresponde y recibo un mensaje de error indicando que ese **Proyecto** no se me ha asignado aún.
- Como trabajador, puedo acceder a aquellos **Proyectos** a los que he sido asignado y poder registrar mi jornada.


##### R.N.08. Asignación y exclusividad de Encargados
Un **Proyecto** solo puede tener un Encargado principal asignado para una fecha dada. Un mismo Encargado no puede gestionar más de un **Proyecto** activo de manera simultánea en la misma jornada laboral.

**Prueba de aceptación**
- Como Encargado, no puedo acceder a más de un **Proyecto** por jornada. 
- Como Encargado, debo ver y gestionar un **Proyecto** por jornada.

##### R.N.09. Unicidad de líder por equipo
Un equipo solo puede tener un único Trabajador designado como líder de forma simultánea.

**Prueba de aceptación**
- Como Administrador, intento asignar un segundo líder a un equipo que ya cuenta con uno activo y el sistema me lo impide mostrando un mensaje de error.
- Como Administrador, asigno un líder a un equipo que no tiene ninguno y el sistema lo registra correctamente.

### 4.2. Mapa de historias de usuario (opcional)

[Link](https://github.com/users/CayeOficial/projects/2/views/1)

### 4.3. Requisitos no funcionales (opcional)

**R.N.F. 01. Disponibilidad y 100% de tiempo de actividad**
Como dueño del sistema quiero que el sistema esté disponible durante las 24h del día, todos los días para el correcto funcionamiento de la administración.

**R.N.F. 02. Persistencia de datos**
Se debe garantizar que los datos están disponibles durante al menos 4 años, independientemente de si el Trabajador asociado a dichos datos sigue trabajando en la empresa.

**R.N.F. 03. Escalabilidad**
La base de datos y los demás servicios consultados deben estar preparados para escalarse horizontalmente en el caso de requerir una arquitectura con más espacio de almacenamiento.

**R.N.F. 04. Seguridad**
Como en el sistema se guardan datos sensibles (DNI, número de seguridad social), se debe garantizar que los datos están cifrados y protegidos ante ciberataques, así como que ningún personal ajeno a la empresa pueda acceder a ellos.

-- fin entregable 1 --


## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

![Diagrama](UML.svg)
### 5.2. Escenarios de prueba 

Para validar el modelo, se definen los siguientes escenarios de instanciación con sus respectivos diagramas y objetivos.

#### Escenario de prueba EP-01: Registro hora de entrada.

**Objetivo:** Comprobar que un trabajador asignado al proyecto puede registrar correctamente su hora de entrada estando dentro del rango geográfico permitido y dentro de su turno de trabajo.

**Descripción textual:** El trabajador Alejandro García, asignado a un equipo (con matrícula `6767HYN`) dentro del proyecto activo "Rehabilitación Centro", registra su hora de llegada (07:15) en su turno de mañana (07:00 - 15:00) estando ubicado a 50 metros de la obra. El sistema valida la ubicación y genera el correspondiente detalle de parte vinculado al parte de trabajo del día actual (6/7/2026).

- `t1:Trabajador` (nombreCompleto="Alejandro García") vinculado (pertenece a) con `e1:Equipo` 
- `p1:Proyecto` (nombre="Rehabilitación Centro", ubicacion="Calle Susona")
- `e1:Equipo` (matriculaVehiculo="6767HYN") vinculado (trabaja en) con `p1:Proyecto`
- `P1:Parte` (fecha=6/7/2026) vinculado (pertenece a) con `p1:Proyecto`
- `dp1:Detalle de Parte` (turno=TipoTurno.MAÑANA, horaEntrada="7:15") vinculado (pertenece a) con `P1:Parte` y `t1:Trabajador`

![EP-01 Imagen](images/EP-01.drawio.svg)


#### Escenario de prueba EP-02: Asignación de un encargado a un proyecto

**Objetivo:** Validar que el sistema impide que un mismo encargado gestione simultáneamente más de un proyecto activo.

**Descripción textual:** Se intenta asignar al *encargado* (Jose Antonio Morales) como líder del proyecto *Construcción Urbanización Torremolinos* cuyo estado es activo para la fecha 10/11/2026, cuando dicho encargado ya figura como líder activo asignado al proyecto *Construcción Faro de Ceuta* (TipoEstado.ACTIVO).

- `e1:Encargado` (nombreCompleto="Jose Antonio Morales")
- `p1:Proyecto` (nombre="Construcción Urbanización Torremolinos", estado=TipoEstado.ACTIVO)
- `p2:Proyecto` (nombre="Construcción Faro de Ceuta", estado=TipoEstado.ACTIVO)
- `R.N.08` Se aplica regla de negocio

![EP-02 Imagen](images/EP-02.drawio.svg)

## 6. Matrices de trazabilidad
### 6.1. Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos de información

|                          | RI-1       | RI-2       | RI-3       | RI-4       | RI-5        | RI-6       | RI-7       | 
|:-------------------------|:-----------|:-----------|:-----------|:-----------| :-----------|:-----------|:-----------|
|Usuario                   |X           |            |            |            |             |            |            |
|Trabajador                |X           |X           |            |X           |X            |            |X           |
|Encargado                 |X           |            |X           |X           |             |            | X           |
|Administrador             |X           |X           |X           |            |X            |X           |            |
|Equipo                    |            |X           |X           |            |             |            |            |
|AsociaciónTrabajadorEquipo|            |X           |            |            |             |            |            |
|Parte                     |            |            |X           |X           |X            | X           |X           |
|Proyecto                  |            |            |X           |X           |X            |            |            |
|Incidencia                |            |            |            |X           |X            |            |            |
|DetalleDeParte            |            |            |            |            |X            |X           |X           |
|Auditoría                 |            |            |            |            |             |X           |            |

### 6.2. Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos funcionales

|                            | RF-1 | RF-2 | RF-3 | RF-4 | RF-5 | RF-6 | RF-7 | RF-8 | RF-9 | RF-10 | RF-11 |
| :------------------------- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :---- | ----- |
| Usuario (*)                |      |      |      |      |      |      |      |      |      |       |       |
| Trabajador                 |      | X    | X    | X    | X    | X     |      |      | X    |       |       |
| Encargado                  | X    |      |      | X    |      | X    |      | X    |      | X     |       |
| Administrador              |      | X    |      | X    | X    | X     | X    | X    |      |       | X      |
| Equipo                     |      |      |      |      |      |      |      | X    |      | X      |       |
| AsociaciónTrabajadorEquipo |      |      |      |      |      |      |      | X    |      |       |       |
| Parte                      | X    | X    | X    |      |      | X    | X    |      |      |       | X      |
| Proyecto                   | X    | X    |      |      |      | X    | X    |      |      | X     |       |
| Incidencia                 |      |      |      |      |      | X    |      |      |      |       |       |
| DetalleDeParte             |      | X    | X    | X    | X     |      | X    |      | X    |       | X      |
| Auditoría                  |      |      |      |      |      |      |      |      |      |       | X     |

\* Usuario es una clase abstracta de la que heredan Trabajador, Encargado y Administrador.

### 6.3. Matriz de trazabilidad entre los elementos del modelo conceptual y las reglas de negocio

|                            | RN-1 | RN-2 | RN-3 | RN-4 | RN-5 | RN-6 | RN-7 | RN-8 | RN-9 |
| :------------------------- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | ---- |
| Usuario                    |      |      |      |      |      |      |      |      |      |
| Trabajador                 | X    | X    | X    | X    | X    |      | X    |      | X    |
| Encargado                  |      | X    |      |      | X    | X    |      | X    |      |
| Administrador              |      | X    |      |      |      |      | X    |      | X    |
| Equipo                     |      |      |      |      |      |      | X    |      | X    |
| AsociaciónTrabajadorEquipo |      |      |      |      |      |      | X    |      | X    |
| Parte                      |      |      |      | X    |      | X    |      |      |      |
| Proyecto                   |      |      | X    | X    |      |      | X    | X    |      |
| Incidencia                 |      |      |      |      |      | X    |      |      |      |
| DetalleDeParte             | X    | X    | X    | X    | X    |      |      |      |      |
| Auditoría                  |      | X    |      |      |      |      |      |      |      |



-- fin entregable 2 --

## 7. Modelo relacional en 3FN


**Proyectos**(id, encargadoId, nombre, ubicacion, estado)<br>
    PK(id)<br>
    FK(encargadoId)/Encargados

**Partes**(id, proyectoId, fecha)<br>
    PK(id)<br>
    FK(proyectoId)/Proyectos<br>
    AK(proyectoId, fecha)

**DetallesDeParte**(id, trabajadorId, parteId, turno, horaEntrada, horaSalida, actividadesRealizadas, notas)<br>
    PK(id)<br>
    FK(trabajadorId)/Trabajadores<br>
    FK(parteId)/Partes<br>
    AK(trabajadorId, parteId)

**RegistrosAuditorias**(id, detalleDeParteId, fechaEjecucion, horaEjecucion, claveModificada, valorAntiguo, valorNuevo)<br>
    PK(id)<br>
    FK(detalleDeParteId)/DetallesDeParte

**Equipos**(id, proyectoId, matriculaVehiculo)<br>
    PK(id)<br>
    FK(proyectoId)/Proyectos

**AsociacionesTrabajadorEquipo**(id, trabajadorId, equipoId, esLider)<br>
    PK(id)<br>
    FK(trabajadorId)/Trabajadores<br>
    FK(equipoId)/Equipos<br>
    AK(trabajadorId,equipoId)

**Incidencias**(id, parteId, trabajadorId, hora, descripcion)<br>
    PK(id)<br>
    FK(parteId)/Partes<br>
    FK(trabajadorId)/Trabajadores

En otra forma:
```
Proyectos(!id, @encargadoId, nombre, ubicacion, estado)
Partes(!id, @proyectoId, fecha, #(proyectoId, fecha))
DetallesDeParte(!id, @trabajadorId, @parteId, turno, horaEntrada, horaSalida, actividadesRealizadas, notas, #(trabajadorId, parteId))
RegistrosAuditorias(!id, @detalleDeParteId, fechaEjecucion, horaEjecucion, claveModificada, valorAntiguo, valorNuevo)
Equipos(!id, @proyectoId, matriculaVehiculo)
AsociacionesTrabajadorEquipo(!id, @trabajadorId, @equipoId, esLider, #(trabajadorId, equipoId))
Incidencias(!id, @parteId, @trabajadorId, hora, descripcion)
```
    


### 7.1.  Justificación de la estrategia de transformación de jerarquías

Para realizar la transformación de jerarquías hemos creado una relación para cada clase de la jerarquía, es decir, contaremos con cuatro relaciones, una para la entidad padre y una por cada una de las entidades hijas. Esto nos permite eliminar valores nulos (NULL) en las columnas, ya que la mayoría de usuarios del sistema son Trabajadores. Al separarlos en tablas propias, los atributos exclusivos solo existen en las filas que realmente los usan, manteniendo la integridad y limpieza de los datos sin columnas vacías para el resto de usuarios. Si más adelante se incorpora un nuevo rol con atributos propios, basta con crear una nueva tabla referenciando a Usuarios(id) sin modificar la estructura de las tablas existentes.

**Usuarios**(id, nombreCompleto, correo, password, dni)<br>
    PK(id)<br>
    AK(correo)

**Administradores**(usuarioId, departamento)<br>
    PK(usuarioId)<br>
    FK(usuarioId)/Usuarios

**Encargados**(usuarioId, telefonoCorporativo)<br>
    PK(usuarioId)<br>
    FK(usuarioId)/Usuarios

**Trabajadores**(usuarioId, numeroSeguridadSocial, especialidad, tipoPago)<br>
    PK(usuarioId)<br>
    FK(usuarioId)/Usuarios<br>
    AK(numeroSeguridadSocial)

En otra forma:
```
Usuarios(!id, nombreCompleto, correo, password, dni, #correo)
Administradores(!@usuarioId, departamento)
Encargados(!@usuarioId, telefonoCorporativo)
Trabajadores(!@usuarioId, numeroSeguridadSocial, especialidad, tipoPago, #numeroSeguridadSocial)
```

### 8. Matriz de trazabilidad MC/SQL

#### 8.1. Trazabilidad: Elementos SQL vs. Entidades del Modelo Conceptual

| Elemento SQL | Usuario | Admin. | Encargado | Trabajador | Proyecto | Parte | Equipo | Asoc.Trab.Eq. | Incidencia | DetalleParte | Reg.Auditoria |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **TABLA-1:** `usuarios` | X | | | | | | | | | | |
| **TABLA-2:** `administradores` | | X | | | | | | | | | |
| **TABLA-3:** `encargados` | | | X | | | | | | | | |
| **TABLA-4:** `trabajadores` | | | | X | | | | | | | |
| **TABLA-5:** `proyectos` | | | | | X | | | | | | |
| **TABLA-6:** `partes` | | | | | | X | | | | | |
| **TABLA-7:** `equipos` | | | | | | | X | | | | |
| **TABLA-8:** `asociaciones_trabajador_equipo` | | | | | | | | X | | | |
| **TABLA-9:** `incidencias` | | | | | | | | | X | | |
| **TABLA-10:** `detalles_de_parte` | | | | | | | | | | X | |
| **TABLA-11:** `registros_auditoria` | | | | | | | | | | | X |
| **TRIG-1:** `t_lider_unico_por_equipo` | | | | X | | | X | X | | | |
| **TRIG-2:** `t_proyecto_unico_por_encargado` | | | X | | X | | | | | | |
| **TRIG-3:** `t_campo_actividades_solo_...` | | | | X | | | | | | X | |
| **TRIG-4:** `t_solo_una_jornada_laboral_por_dia` | | | | X | | X | | | | X | |
| **TRIG-5:** `t_crear_registro_auditoria` | | | | | | | | | | X | X |
| **TRIG-6:** `t_validar_hora_entrada` | | | | | | | | | | X | |
| **CONST-1:** `CHECK email_valido` | X | | | | | | | | | | |
| **CONST-2:** `CHECK dni_valido` | X | | | | | | | | | | |
| **CONST-3:** `CHECK telefono_valido` | | | X | | | | | | | | |
| **CONST-4:** `CHECK nss_valido` | | | | X | | | | | | | |
| **CONST-5:** `CHECK matricula_valida` | | | | | | | X | | | | |
| **CONST-6:** `UNIQUE (email)` | X | | | | | | | | | | |
| **CONST-7:** `UNIQUE (numero_seguridad_social)` | | | | X | | | | | | | |
| **CONST-8:** `UNIQUE (proyecto_id, fecha)` | | | | | X | X | | | | | |
| **CONST-9:** `ENUM tipo_pago` | | | | X | | | | | | | |
| **CONST-10:** `ENUM estado` | | | | | X | | | | | | |
| **CONST-11:** `ENUM turno` | | | | | | | | | | X | |
| **CONST-12:** `FK administradores.usuario_id` | X | X | | | | | | | | | |
| **CONST-13:** `FK encargados.usuario_id` | X | | X | | | | | | | | |
| **CONST-14:** `FK trabajadores.usuario_id` | X | | | X | | | | | | | |
| **CONST-15:** `FK proyectos.encargado_id` | | | X | | X | | | | | | |
| **CONST-16:** `FK partes.proyecto_id` | | | | | X | X | | | | | |
| **CONST-17:** `FK equipos.proyecto_id` | | | | | X | | X | | | | |
| **CONST-18:** `PK/FK asoc_trab_eq (trab_id, eq_id)` | | | | X | | | X | X | | | |
| **CONST-19:** `FK incidencias.parte_id` | | | | | | X | | | X | | |
| **CONST-20:** `FK incidencias.trabajador_id` | | | | X | | | | | X | | |
| **CONST-21:** `FK detalles_de_parte (trab_id, parte_id)` | | | | X | | X | | | | X | |
| **CONST-22:** `FK registros_auditoria.detalle_id` | | | | | | | | | | X | X |

#### 8.2. Trazabilidad: Elementos SQL vs. Asociaciones del Modelo Conceptual

| Elemento SQL | Herencia (`Usuario`) | `lidera` | `trabajaEn` | `formaParteDe` | `perteneceA` (Parte-Proy.) | `asociadaA` | `involucradoEn` | `esRegistradoEn` | `perteneceA` (Aud.-Det.) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **TABLA-2:** `administradores` | X | | | | | | | | |
| **TABLA-3:** `encargados` | X | | | | | | | | |
| **TABLA-4:** `trabajadores` | X | | | | | | | | |
| **TABLA-8:** `asociaciones_trabajador_equipo` | | | | X | | | | | |
| **TABLA-10:** `detalles_de_parte` | | | | | | | | X | |
| **TRIG-1:** `t_lider_unico_por_equipo` | | | | X | | | | | |
| **TRIG-2:** `t_proyecto_unico_por_encargado` | | X | | | | | | | |
| **TRIG-4:** `t_solo_una_jornada_laboral_por_dia` | | | | | | | | X | |
| **TRIG-5:** `t_crear_registro_auditoria` | | | | | | | | | X |
| **CONST-12:** `FK administradores.usuario_id` | X | | | | | | | | |
| **CONST-13:** `FK encargados.usuario_id` | X | | | | | | | | |
| **CONST-14:** `FK trabajadores.usuario_id` | X | | | | | | | | |
| **CONST-15:** `FK proyectos.encargado_id` | | X | | | | | | | |
| **CONST-16:** `FK partes.proyecto_id` | | | | | X | | | | |
| **CONST-17:** `FK equipos.proyecto_id` | | | X | | | | | | |
| **CONST-18:** `PK/FK asoc_trab_eq (trab_id, eq_id)` | | | | X | | | | | |
| **CONST-19:** `FK incidencias.parte_id` | | | | | | X | | | |
| **CONST-20:** `FK incidencias.trabajador_id` | | | | | | | X | | |
| **CONST-21:** `FK detalles_de_parte (trab_id, parte_id)` | | | | | | | | X | |
| **CONST-22:** `FK registros_auditoria.detalle_id` | | | | | | | | | X |

#### 8.3. Trazabilidad: Reglas de Negocio vs. Constraints, Triggers y Procedimientos SQL

| Elemento SQL | R.N.01 | R.N.02 | R.N.03* | R.N.04 | R.N.05 | R.N.06 | R.N.07 | R.N.08 | R.N.09 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **TRIG-1:** `t_lider_unico_por_equipo` | | | | | | | | | X |
| **TRIG-2:** `t_proyecto_unico_por_encargado` | | | | | | | | X | |
| **TRIG-3:** `t_campo_actividades_solo_para_usuarios_con_pago_por_produccion` | | | | | X | | | | |
| **TRIG-4:** `t_solo_una_jornada_laboral_por_dia` | | | | X | | | | | |
| **TRIG-5:** `t_crear_registro_auditoria` | | X | | | | | | | |
| **TRIG-6:** `t_validar_hora_entrada` | X | | | | | | | | |
| **CONST-9:** `ENUM tipo_pago` (`trabajadores`) | | | | | X | | | | |
| **CONST-10:** `ENUM estado` (`proyectos`) | | | | | | | | X | |
| **CONST-11:** `ENUM turno` (`detalles_de_parte`) | X | | | | | | | | |
| **CONST-15:** `FK proyectos.encargado_id` | | | | | | | | X | |
| **PROC-2:** `fichar_entrada` *(y FUNC-3 `trabajador_asignado_a_proyecto`)* | X | | | | | | X | | |
| **PROC-4:** `registrar_incidencia` | | | | | | X | | | |
| **PROC-5:** `corregir_horario_admin` | | X | | | | | | | |

*\*Nota: **R.N.03** (validación de ubicación en un rango de 250 metros) corresponde a una regla de negocio de la capa de aplicación/dispositivo y no se implementa mediante restricciones SQL.*