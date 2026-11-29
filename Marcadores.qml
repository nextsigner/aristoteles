import QtQuick

Item{
    id: r
    property var j: ({items:[]})
    Component.onCompleted: {
        //Item 1
        addItem(
                    "https://github.com/nextsigner/aristoteles/releases/download/filosof%C3%ADa/1.wav",
                    "Enrique Pedro Mesa\nARISTÓTELES 1/6",
                    "Se introduce a los conceptos de física y metafísica y comienza a explicar la física aristotélica."
                    )

        addMarc(                    "Introducción a la física",
                "Separamos la Física y la Metafísica Aristotélica. Mundo sublunar y supralunar, elementos y ether.",
                0
                )
        )


        addMarc(
                    "Teoría Hilemórficas",
                    "Forma y materia, sustancia primera y sustancia segunda.",
                    701000
                    )

        addMarc(
                    "Teleología y Cambio",
                    "Potencia y acto.",
                    1471000
                    )



        addMarc(
                    "Teoría de las 4 causas",
                    "Formal, Material, Eficiente y Final",
                    2081600
                    )

        addMarc(
                    "RESUMEN FINAL",
                    "Se explica de manera resumida lo explicado.",
                    getHmsToMs(0, 41, 5)
                    )




        //Item 2
        addItem("https://github.com/nextsigner/aristoteles/releases/download/filosof%C3%ADa/2.wav",
                "Enrique Pedro Mesa\nARISTÓTELES 2/6",
                "Comienza a explicar metafísica aristotélica, axiomas, categorías (principios universales que rigen la realidad
 física)"
                )


        addMarc(
                    "Introducción a la METAFÍSICA",
                    "¿Qué es la Metafísica? Estudia la realidad en cuanto tal.",
                    0
                    )
        addMarc(
                    "El ENTE",
                    "¿Qué es un Ente? El verbo SER. Las cosas son en cuanto que SON.",
                    getHmsToMs(0, 7, 8)
                    )
        addMarc(
                    "AXIOMAS Y CATAGORÍAS",
                    "¿Qué son los Axiomas y Categorías? Principios universales e indemostrables que rigen lo real.",
                    getHmsToMs(0, 9, 33)
                    )
        addMarc(
                    "AXIOMAS",
                    "Se explican algunos axiomas. Principio de identidad y de NO contradicción.",
                    getHmsToMs(0, 11, 48)
                    )

        addMarc(
                    "CATEGORÍAS",
                    "Se explican las categorías. Lo que puedo predicar de cualquier cosa. Por ejemplo tiempo y espacio.",
                    getHmsToMs(0, 17, 10)
                    )
        addMarc(
                    "EL PRIMER MOTOR INMOVIL",
                    "El fundamento del primer movimiento. La idea del infinito.",
                    getHmsToMs(0, 19, 29)
                    )
        addMarc(
                    "LA PERFECCIÓN DEL PRIMER MOTOR",
                    "La idea de bien. Teleologica de atraidos por la perfección, ACTO PURO SIN POTENCIA que solo se piensa a si mismo.",
                    getHmsToMs(0, 32, 14)
                    )
        addMarc(
                    "RESUMEN FINAL",
                    "Se explica de manera resumida lo explicado.",
                    getHmsToMs(0, 37, 14)
                    )
        //Item 3
        addItem(
                    "https://github.com/nextsigner/aristoteles/releases/download/filosof%C3%ADa/3.wav",
                    "Enrique Pedro Mesa\nARISTOTELES 3/6",
                    "Epistemología. Conocimiento Aristotélico."
                    )
        addMarc(
                    "Introducción",
                    "Nos ponemos en contexto. ¿Cómo se conoce? Reminiscencia Platónica.",
                    getHmsToMs(0, 0, 0)
                    )
        addMarc(
                    "La inducción",
                    "Comienza con los sentidos. El proceso del conocimiento que va desde los particular a lo general. Ejemplo de la madre, el niño y el perro.",
                    getHmsToMs(0, 1, 45)
                    )
        addMarc(
                    "Introducción: IMAGINACIÓN Y ENTENDIMIENTO",
                    "Introducción a la imaginación y el entendimiento (agente universal que abstrae y paciente individual que posibilita juicio).",
                    getHmsToMs(0, 7, 50)
                    )
        addMarc(
                    "Explicación: IMAGINACIÓN Y ENTENDIMIENTO",
                    "Se explica la imaginación y el entendimiento. Abstracción y se descubre la esencia.",
                    getHmsToMs(0, 9, 42)
                    )
        addMarc(
                    "ENTENDIMIENTOS AGENTE Y PACIENTE",
                    "¿Porqué el entendimiento agente es universal y el entendimiento paciente es individual?",
                    getHmsToMs(0, 13, 59)
                    )
        addMarc(
                    "LA LÓGICA",
                    "¿Qué sería la lógica? Aristóteles ha creado la lógica. Es un MÉTODO para agumentación rigurosa y coherente. Se ocupa de la validez no del contenido. SILOGISMO y FALACIA.",
                    getHmsToMs(0, 15, 59)
                    )
        addMarc(
                    "RESUMEN FINAL",
                    "Se explica de manera resumida lo explicado.",
                    getHmsToMs(0, 23, 45)
                    )

        //Item 4
        addItem(
                    "https://github.com/nextsigner/aristoteles/releases/download/filosof%C3%ADa/4.wav",
                    "Enrique Pedro Mesa\nARISTOTELES 4/6",
                    "Antropología Aristotélica."
                    )
        addMarc(
                    "Introducción",
                    "¿Qué es, cómo es un ser humano?. Se repasa el HILEMORFISMO. Cuerpo y alma son UNO (unión sustanciál conforman la sustancia primera).",
                    getHmsToMs(0, 0, 0)
                    )
        addMarc(
                    "Sobre el ALMA",
                    "El alma es mortal. Metáfora: El alma como energía de una batería. El entendimiento AGENTE es INMORTAL",
                    getHmsToMs(0, 4, 4)
                    )



        addMarc(
                    "Las 3 FACULTADES DEL ALMA",
                    "Vegetativa, Sensitiva y Intelectiva.",
                    getHmsToMs(0, 6, 4)
                    )
        addMarc(
                    "La FACULTAD VEGETATIVA",
                    "ATENCIÓN! Aquí se equivoca al decir SENSITIVA al comienzo. La capacidad de alimentarse y estar vivos.",
                    getHmsToMs(0, 8, 14)
                    )
        addMarc(
                    "La FACULTAD SENSITIVA",
                    "La capacidad de sentir de los animales y humanos que no tienen los vegetales. La capacidad de recibir estímolos nerviosos y desarrollarlos.",
                    getHmsToMs(0, 9, 22)
                    )



        addMarc(
                    "La FACULTAD INTELECTIVA",
                    "La capacidad del pensamiento racional. Intelección, capacidad superior, esencial y distintiva. Solo exclusiva de los seres humanos.",
                    getHmsToMs(0, 12, 12)
                    )
        addMarc(
                    "RESUMEN FINAL",
                    "Se explica de manera resumida lo explicado.",
                    getHmsToMs(0, 15, 13)
                    )

        //Item 5
        addItem(
                    "https://github.com/nextsigner/aristoteles/releases/download/filosof%C3%ADa/5.wav",
                    "Enrique Pedro Mesa\nARISTOTELES 5/6",
                    "Ética Aristotélica."
                    )
        addMarc(
                    "Introducción",
                    "Ética Teleológica o basada en ella. El DEMONISMO. Desarrollar la esencia para ALCANZAR LA FELICIDAD propia del ser humano.",
                    getHmsToMs(0, 0, 0)
                    )
        addMarc(
                    "La FELICIDAD de la VIDA CONTEMPLATIVA",
                    "¿Cuál es esta felicidad?. PENSAR. Facultad intelectiva. La vida contemplativa propia de los seres humanos.",
                    getHmsToMs(0, 2, 35)
                    )



        addMarc(
                    "PENSAR ¿EN QUÉ?",
                    "Lo que nos hace más felices es pensar sobre lo más abstracto, sobre el conocimiento de los seres y el primer motor inmóvil. FILOSOFAR.",
                    getHmsToMs(0, 7, 22)
                    )
        addMarc(
                    "VIRTUDES DIANOÉTICAS",
                    "Exclusiva de la divinidad. Son las que tienen que ver con el entendimiento, las facultades intelectuales, la sabiduría, reflexxión, comprensión, la argumentación...",
                    getHmsToMs(0, 10, 5)
                    )
        addMarc(
                    "VIDA CONTEMPLATIVA LIMITADA",
                    "Imposible de cumplir permanentemente porque tenemos necesidades corporales y sociales.",
                    getHmsToMs(0, 11, 33)
                    )
        addMarc(
                    "¿QUIÉN SERÁ SIEMPRE FELIZ?",
                    "La absoluta felicidad la tendrá aquél que no tenga ningúna necesidad corporal ni social, ninguna facultad vegetativa ni sensitiva. El primer motor inmovil.",
                    getHmsToMs(0, 13, 13)
                    )
        addMarc(
                    "VIRTUDES ÉTICAS/PRÁCTICAS",
                    "Las que realizamos en la vida cotidiana en relación con los demás, virtudes con características humanas. Permiten organizar la vida para ganar tiempo para la intelección.",
                    getHmsToMs(0, 14, 28)
                    )
        addMarc(
                    "PRUDENCIA: VIRTUD ÉTICA TÉRMINO MEDIO",
                    "Un hábito que va a consistir que a travez de la prudencia elija entre 2 extremos el término medio, extremo por defecto y otro por exceso.",
                    getHmsToMs(0, 24, 47)
                    )
        addMarc(
                    "RESUMEN FINAL",
                    "Se explica de manera resumida lo explicado.",
                    getHmsToMs(0, 39, 4)
                    )

        //Item 6
        addItem(
                    "https://github.com/nextsigner/aristoteles/releases/download/filosof%C3%ADa/6.wav",
                    item.tit="Enrique Pedro Mesa\nARISTOTELES 6/6",
                    item.des="Política Aristotélica."
                    )
        addMarc(
                    "Introducción",
                    "ZOON POLITIKÓN. Ser humano cono SER SOCIAL POR NATURALEZA.",
                    getHmsToMs(0, 0, 0)
                    )



        addMarc(
                    "EL LOGOS",
                    "El ser humano desea el LOGOS. La RACIANALIDAD, PENSAMIENTO RACIONAL, COMUNICACCIÓN Y LENGUAJE.",
                    getHmsToMs(0, 2, 12)
                    )
        addMarc(
                    "POLÍTICA REGIDA POR LA TELEOLOGÍA",
                    "Finalidad o meta, LA POLIS, el fin último de todo proceso social. Conformada por familia, tribu y aldeas.",
                    getHmsToMs(0, 5, 27)
                    )
        addMarc(
                    "LA FELICIDAD COMO FIN",
                    "Permitiendo que en dicha sociedad se desarrolle la VIRTUD ÉTICA O PRÁCITCA, tendría más tiempo para contemplar la vida y ser feliz.",
                    getHmsToMs(0, 7, 54)
                    )
        addMarc(
                    "EL LEGISLADOR - TEORÍA Y PRÁCTICA",
                    "El legislador no tiene que se solo un terórico, debe tener conocimientos prácticos regidos por LA PRUDENCIA, INTELIGENCIA PRÁCTICA.",
                    getHmsToMs(0, 9, 23)
                    )
        addMarc(
                    "UN BUEN GOBIERNO",
                    "El que junta la teoría y la práctica y busca el BIEN COMÚN y posibilitar que cada individuo pueda desarrollar su VIRTUD INDIVIDUAL.",
                    getHmsToMs(0, 11, 43)
                    )
        addMarc(
                    "Resume CLAVE",
                    "Se resume los dicho anteriormente.",
                    getHmsToMs(0, 13, 10)
                    )
        addMarc(
                    "3 TIPOS DE GOBIERNOS",
                    "Pueden ser perfectamente justos pero pueden generar CORRUPCIÓN. Las justas: MONARQUÍA (DE UNO), ARISTROCRACIA Y DEMOCRACIA. Formas corruptas: TIRANÍA, OLIGARQUÍA Y DEMAGOGIA.",
                    getHmsToMs(0, 13, 49)
                    )
        addMarc(
                    "RESUMEN FINAL",
                    "Se explica de manera resumida lo explicado.",
                    getHmsToMs(0, 21, 32)
                    )

        app.json=r.j

        app.loadDataAudios()
        app.loadData(0)
    }
    function addItem(url, tit, des){
        let item={}
        item.url=url
        item.tit=tit
        item.des=des
        r.j.items.push(item)
    }
    function addMarc(tit, des, ms){
        let index=r.j.items.length-1
        let marc={}
        addMarc(tit
                marc.des=des
                ms//getHmsToMs(aHMSInicio[0], aHMSInicio[1], aHMSInicio[2])
                //marc.msf=getHmsToMs(aHMSFin[0], aHMSFin[1], aHMSFin[2])
                if(!r.j.items[index].marcs){
                    r.j.items[index].marcs=[]
                }
                r.j.items[index].
    }
    }
