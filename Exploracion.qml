import QtQuick

// MODO EXPLORACIÓN del reproductor. Está siempre activo.
// Sin TalkBack lo hace todo esta capa. Con TalkBack, Qt no le pasa el dedo a
// QML: TalkBack elige el control y su sombra (Sombra.qml) llama a mostrar().
// Es el mismo sistema que se probó en runik-ejemplo:
//   - Apoyar y arrastrar un dedo (o pasar el mouse): se dice qué hay debajo.
//   - Doble toque: activa lo que está debajo (o lo último que se dijo).
//   - Arrastrar hacia arriba / abajo por la franja de zonaVertical (volumen):
//     cambia el valor de forma continua (todo el alto = de 0 a 100).
//   - Deslizar RÁPIDO a la derecha / izquierda: adelanta / retrocede 30 segundos.
//
// Para que el explorador encuentre un elemento, el elemento tiene que tener
//   property string voz: "Tipo, nombre, estado"
// y opcionalmente:
//   function activar() { ... }   // doble toque
//   function subir() { ... }     // deslizar rápido hacia arriba
//   function bajar() { ... }     // deslizar rápido hacia abajo
// Un Text sin "voz" se lee igual, como "Texto: ...".

Item {
    id: ex
    anchors.fill: parent
    z: 50
    visible: activo

    property bool activo: false
    property Item raiz: null        // dónde se buscan los elementos (xApp)
    property Item respaldo: null    // elemento que se usa si no se encuentra otro (área de reproducción)
    property Item zonaVertical: null // deslizar arriba/abajo en cualquier parte de su franja (de arriba a abajo) usa su subir()/bajar()
    property var principal: null    // objeto con la función hablar(t)
    property real fs: 16
    property string dicho: ""

    function hablar(t) { if (principal) principal.hablar(t) }
    // Voz detallada o resumida (casilla "Voz detallada" de la app)
    function d(largo, corto) { return (principal && typeof principal.d === "function") ? principal.d(largo, corto) : largo }
    function conTalkback() { return principal !== null && principal.hayTalkback === true }

    function tieneVoz(it) { return typeof it.voz === "string" && it.voz !== "" }
    function esTexto(it) { return typeof it.text === "string" && it.text !== "" && typeof it.wrapMode !== "undefined" }
    function dentro(it, x, y) { let p = it.mapFromItem(ex, x, y); return p.x >= 0 && p.y >= 0 && p.x <= it.width && p.y <= it.height }

    // Elemento que está debajo del punto (x, y) de ex
    function itemEn(x, y) {
        if (!raiz || !dentro(raiz, x, y)) return null
        let it = raiz
        let p = raiz.mapFromItem(ex, x, y)
        let conVoz = null, texto = null
        while (it) {
            if (tieneVoz(it)) conVoz = it
            else if (!conVoz && esTexto(it)) texto = it
            let c = it.childAt(p.x, p.y)
            if (!c) break
            p = c.mapFromItem(it, p.x, p.y)
            it = c
        }
        if (conVoz) return conVoz
        if (texto) return texto
        if (respaldo && respaldo.visible && dentro(respaldo, x, y)) return respaldo
        return null
    }

    function describir(it) {
        if (!it) return ""
        if (tieneVoz(it)) return it.voz
        return d("Texto: ", "") + it.text
    }

    // Con TalkBack: la sombra del control avisa que TalkBack lo enfocó.
    // TalkBack ya lo lee en voz alta; acá solo se marca y se muestra el texto.
    function mostrar(it, texto) {
        area.foco = it
        area.actual = it
        dicho = texto
        area.marcar()
    }

    function activarItem(it) {
        if (!it) { hablar(d("Acá no hay nada", "Nada")); return }
        if (typeof it.activar === "function") it.activar()
        else hablar(d(describir(it) + ". No se puede activar", describir(it)))
    }

    // ¿El punto (x, y) de ex está en la franja de zonaVertical (todo el alto de raiz)?
    function enZonaVertical(x, y) {
        if (!zonaVertical || !zonaVertical.visible || !raiz) return false
        let p = raiz.mapFromItem(ex, x, y)
        let z = zonaVertical.mapToItem(raiz, 0, 0, zonaVertical.width, zonaVertical.height)
        return p.x >= z.x - zonaVertical.width * 0.5 && p.x <= z.x + z.width + zonaVertical.width * 0.5
    }

    // Deslizamiento rápido. dx, dy en coordenadas de raiz (así funciona aunque la app esté girada)
    //   arriba / abajo     -> subir() / bajar()        (volumen: en toda la franja derecha)
    //   derecha / izquierda -> derecha() / izquierda() (listas, tiempo); si no hay, adelanta / retrocede 30 s
    function gesto(x0, y0, dx, dy) {
        let it = itemEn(x0, y0)
        if (it && it.soloTocar === true && !enZonaVertical(x0, y0)) return   // ej.: barra de pausar/reproducir
        if (Math.abs(dy) > Math.abs(dx)) {
            let f = dy < 0 ? "subir" : "bajar"
            if (enZonaVertical(x0, y0)) zonaVertical[f]()
            else if (it && typeof it[f] === "function") it[f]()
            else hablar(d("Para el volumen, deslizá hacia arriba o hacia abajo por el costado derecho. En las listas y en el tiempo, deslizá hacia los costados", "Nada para cambiar"))
        } else {
            let f = dx > 0 ? "derecha" : "izquierda"
            if (it && typeof it[f] === "function") it[f]()
            else if (principal) principal.saltar(dx > 0 ? 30000 : -30000)
        }
    }

    MouseArea {
        id: area
        anchors.fill: parent
        enabled: ex.activo
        hoverEnabled: true
        property var actual: null   // elemento bajo el dedo / puntero
        property var foco: null     // último elemento que se dijo
        property real x0: 0
        property real y0: 0
        property double t0: 0
        property bool enZona: false        // el dedo se apoyó en la franja de zonaVertical (volumen)
        property bool arrastrandoZona: false

        function tocar(mx, my) {
            let it = ex.itemEn(mx, my)
            if (it === actual) return
            actual = it
            if (it) { foco = it; ex.hablar(ex.describir(it)) }
            marcar()
        }
        function marcar() {
            if (!foco || !ex.activo || !foco.visible) { marco.visible = false; return }
            let rc = foco.mapToItem(ex, 0, 0, foco.width, foco.height)
            marco.x = rc.x - 4; marco.y = rc.y - 4
            marco.width = rc.width + 8; marco.height = rc.height + 8
            marco.visible = true
        }

        onPressed: (m) => {
            x0 = m.x; y0 = m.y; t0 = Date.now(); actual = null
            arrastrandoZona = false
            enZona = ex.enZonaVertical(m.x, m.y) && typeof ex.zonaVertical.arrastrar === "function"
            tocar(m.x, m.y)
        }
        onPositionChanged: (m) => {
            // Arrastre continuo en la franja del volumen: mueve el valor como un slider
            if (pressed && enZona && ex.raiz) {
                let p0 = ex.raiz.mapFromItem(ex, x0, y0)
                let p1 = ex.raiz.mapFromItem(ex, m.x, m.y)
                let dy = p1.y - p0.y
                if (!arrastrandoZona && Math.abs(dy) > ex.fs * 0.5) {
                    arrastrandoZona = true
                    ex.zonaVertical.empezarArrastre()
                }
                if (arrastrandoZona) {
                    let z = ex.zonaVertical.mapToItem(ex.raiz, 0, 0, ex.zonaVertical.width, ex.zonaVertical.height)
                    ex.zonaVertical.arrastrar(-dy / Math.max(1, z.height))
                    return
                }
            }
            tocar(m.x, m.y)
        }
        onExited: actual = null
        onReleased: (m) => {
            if (arrastrandoZona) {
                arrastrandoZona = false
                enZona = false
                ex.zonaVertical.terminarArrastre()
                return
            }
            enZona = false
            if (!ex.raiz) return
            let dt = Date.now() - t0
            let p0 = ex.raiz.mapFromItem(ex, x0, y0)
            let p1 = ex.raiz.mapFromItem(ex, m.x, m.y)
            let dx = p1.x - p0.x, dy = p1.y - p0.y
            let minimo = Math.min(ex.raiz.width, ex.raiz.height) * 0.12
            if (dt < 450 && Math.max(Math.abs(dx), Math.abs(dy)) > minimo) ex.gesto(x0, y0, dx, dy)
        }
        onDoubleClicked: (m) => {
            if (ex.conTalkback()) return     // con TalkBack ya se activó en onClicked
            let it = ex.itemEn(m.x, m.y)
            ex.activarItem(it ? it : foco)   // en un lugar vacío: activa el último que se dijo
        }
        // Con TalkBack, el doble toque de TalkBack llega a la app como UN toque
        // simple en el centro del control (cuando la acción de accesibilidad no
        // lo activa). Ese toque tiene que activar, no solo describir.
        // Se descarta si el dedo se movió o tardó (exploración con dos dedos).
        onClicked: (m) => {
            if (!ex.conTalkback()) return
            let movido = Math.abs(m.x - x0) + Math.abs(m.y - y0)
            if (Date.now() - t0 > 500 || movido > ex.fs) return
            let it = ex.itemEn(m.x, m.y)
            ex.activarItem(it ? it : foco)
        }
        onEnabledChanged: { foco = null; actual = null; marcar() }
    }

    Timer { interval: 300; repeat: true; running: marco.visible; onTriggered: area.marcar() }

    // ---------- Con TalkBack: el dedo llega por Runik ----------
    // Con TalkBack prendido Android no le pasa el dedo a la app. Runik (versión
    // con accesibilidad.exploracionPropia) pone una capa encima que sí lo recibe
    // y lo manda acá: así un dedo explora y el doble toque activa, igual que sin TalkBack.
    readonly property bool runikPasaElDedo: typeof accesibilidad !== "undefined"
                                            && typeof accesibilidad.exploracionPropia !== "undefined"
    Component.onCompleted: if (runikPasaElDedo) accesibilidad.exploracionPropia = true
    Component.onDestruction: if (runikPasaElDedo) accesibilidad.exploracionPropia = false

    Connections {
        target: ex.runikPasaElDedo ? accesibilidad : null
        ignoreUnknownSignals: true
        function onExplorado(x, y, fase) {
            if (fase === 0) area.actual = null      // dedo nuevo: vuelve a leer
            if (fase === 2) { area.actual = null; return }
            let p = ex.mapFromGlobal(x, y)
            area.tocar(p.x, p.y)
        }
        function onDobleToque() {
            ex.activarItem(area.foco)               // lo último que se dijo (lo que está bajo el dedo)
        }
        function onAjustado(direccion) {
            // TalkBack: deslizar arriba / abajo con un dedo sobre lo último que se dijo
            let it = area.foco
            let f = direccion > 0 ? "subir" : "bajar"
            let g = direccion > 0 ? "derecha" : "izquierda"
            if (it && typeof it[f] === "function") it[f]()
            else if (it && typeof it[g] === "function") it[g]()
            else ex.hablar(ex.d("Acá no hay nada para cambiar", "Nada para cambiar"))
        }
    }

    // Marco alrededor del último elemento que se dijo
    Rectangle {
        id: marco
        visible: false
        color: "transparent"
        border.color: "#ff8800"
        border.width: 4
        radius: 6
        Accessible.ignored: true
    }

    // Lo último que se dijo (para ver qué se habría dicho si no hay voz)
    Rectangle {
        visible: ex.dicho !== ""
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.margins: ex.fs * 0.5
        height: tDicho.implicitHeight + ex.fs
        radius: ex.fs * 0.4
        color: "#e0202020"
        Accessible.ignored: true
        Text {
            id: tDicho
            x: ex.fs * 0.5; y: ex.fs * 0.5
            width: parent.width - ex.fs
            wrapMode: Text.WordWrap
            text: "🔊 " + ex.dicho
            color: "white"
            font.pixelSize: ex.fs * 0.9
            Accessible.ignored: true
        }
    }
}
