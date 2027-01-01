extends Node

var lengua: String = ""
var usuario: String = ""
var alumno_id: String = ""
var puntaje: int = 0

var alumnos: Array = [
	{"id": "1", "nombre": "Ana",     "password": "Abc123", "lengua": "nahuatl"},
	{"id": "2", "nombre": "Pedro",   "password": "Abc123", "lengua": "tenek"},
	{"id": "3", "nombre": "Misael",  "password": "Abc123", "lengua": "nahuatl"},
	{"id": "4", "nombre": "Patino",  "password": "Abc123", "lengua": "nahuatl"},
	{"id": "5", "nombre": "Brisa",   "password": "Abc123", "lengua": "tenek"},
	{"id": "6", "nombre": "Alondra", "password": "Abc123", "lengua": "tenek"},
]

var cuentos_nahuatl: Array = [
	{
		"titulo": "La lluvia y la milpa",
		"es": "Había una vez una milpa feliz que vivía bajo el sol. Sus hojas eran verdes y sus mazorcas doradas. Pero un día las nubes desaparecieron y el calor se hizo muy fuerte. Las hojas del maíz comenzaron a ponerse amarillas y a doblarse de tristeza.\n\nUna noche, el maíz lloró en silencio. Su llanto subió hasta el cielo y una nube pequeña lo escuchó. La nube sintió su tristeza y viajó toda la noche para llegar hasta él. Al amanecer comenzó a llover suavemente. El agua tocó cada hoja y cada raíz, y la milpa volvió a despertar.\n\nDesde ese día, cada vez que llueve, el maíz mueve sus hojas como dando gracias. Y los ancianos dicen que si escuchas con calma, puedes oír al maíz susurrarle gracias a las nubes.",
		"lengua": "Nopa atl huan nopa trigo mili\n\nAchtohui oncayaya se yolpaquilistli tlen itztoya itzintla tonati. Ixihuiyo eliyaya xoxohuic huan ixihuiyo eliyaya oro.\n\nPero se tonal ixpolijqui nopa mixtli huan nopa tlatotoniyalistli pejqui tlahuel chicahuac. Nopa ixiuitl nopa trigo pejki chichiltik uan mosokiui ika tlaijiyouilistli.\n\nSe youali nopa trigo chokak ika tlaseuilistli. Itzajtzilis tlejcoc hasta ilhuicac huan se mixtli tziquitetzi quicajqui.\n\nNopa mixtli kimachilik itlaijiyouilis uan nejnenki nochi youali para ajsito. Kema tlanesiyaya pejki tlauel tlaajaka.\n\nHuan nopa atl quiajsic nochi ixihuiyo huan nochi inelhuayohua huan nopa trigo mili sempa isac.\n\nUan nopa ueuejtlakamej kiijtouaj tlaj tijtlakakilis ika tlaseuilistli uelis tijkakis nopa trigo tlen tsotsontok pampa nopa mixtli.",
		"audio_es": "res://scenes/actividades/maiz_español.mp3",
		"audio_nahuatl": "res://scenes/actividades/cuento_maiz.mp3"
	},
	{
		"titulo": "El colibrí y la flor",
		"es": "Hace mucho tiempo vivía un colibrí curioso que cada mañana buscaba el néctar más dulce del campo. Pero las flores grandes siempre cerraban sus pétalos cuando él llegaba. Al final del día, cansado y triste, se posó en una rama sin haber probado nada.\n\nFue entonces cuando vio una florecita pequeña y sencilla al borde del camino. Sin pensarlo, la flor abrió sus pétalos y le ofreció todo su néctar con alegría. El colibrí bebió y sintió algo especial, no por el sabor, sino por el amor con que fue dado.\n\nDesde ese día el colibrí regresa cada mañana a visitar a su pequeña amiga. Y cuando alguien ve a un colibrí detenerse en una flor humilde, dicen que está recordando que la verdadera belleza vive en los corazones generosos.",
		"lengua": "Se tonal necia se colibrí tlen nochi tonatiuh temohua nectar itech tlalli. Pero xochitl huey nochi motzakua ikuak huallauh. Ipan tlayohuali mochiuh weyi uan tlaokoya motlali ipan cuahuitl amo kipia tlein.\n\nZan ikuak kita se xochitl tepiton uan yolyamanki ipan ohtli. Xochitl kixipoa itlakual uan kipiya nochi inectar ika miyak paki. Colibrí pia uan kisentilia se tlein miyak kuali iyolo amo pampa itlazo san pampa itlazohtlaliztli.\n\nAxkan nochi tonatiuh colibrí huallauh kiittaz ixochitl tepiton. Uan ikuak se tlakatl kita se colibrí motlali ipan xochitl kiijtoa tlen nelli chipahuak nemi itech yoltok tetlazohkamati.",
		"audio_es": "res://scenes/actividades/elcolibri_español.mp3",
		"audio_nahuatl": "res://scenes/actividades/El colibrí y la flor_Náhuatl.mp3"
	},
	{
		"titulo": "El venado sabio",
		"es": "En lo profundo del bosque vivía un venado muy viejo que todos respetaban. Cada mañana reunía a los venados jóvenes y les enseñaba a escuchar el bosque, a oler el viento y a fijarse en el vuelo de los pájaros. Les decía que el bosque siempre avisa, solo hay que saber escucharlo.\n\nUn día, de repente, todos los pájaros se callaron al mismo tiempo. El venado viejo reconoció esa señal y sin hacer ruido guió a todos hacia un lugar escondido entre los árboles. Poco después llegaron los humanos buscando animales, pero no encontraron nada.\n\nEsa noche los venados jóvenes le dieron las gracias. El venado viejo sonrió y les dijo que la sabiduría no se ve ni se toca, solo se escucha. Y desde ese día, ningún venado joven volvió a caminar por el bosque sin prestar atención a cada sonido.",
		"lengua": "Itech cuauhtla necia se mazatl huehueh tlen mochi kiitta.\n\nNochi tonatiuh quinechoa mazame pipiltzitzin uan kintlachtia tlen cuauhtla ihiyo ehecatl uan kiita quenin patlani cuauhtotome. Kimilhuia cuauhtla nochi kauistli tlahtoa zan moneki kimati caqui.\n\nSe tonalli nochi cuauhtotome mochipa necia zan se tlahco. Mazatl huehueh kikak señal uan amo tlahtoa kihuica nochi yolkame itech tlayohuayan itech cuauhtin. Zan achtopa huallauh tlakatl temohua yolkame amo kita tlein.\n\nYohualnepantla mazame pipiltzitzin tlazohkamati mazatl huehueh. Necia zan chipinki uan kimilhuia cuauhtla nochi kauistli tlahtoa zan moneki kimati caqui. Uan axkan amo se mazatl pipil oksepa nemi itech cuauhtla amo tlakakie nochi tlahtoa.",
		"audio_es": "res://scenes/actividades/el venado_sabioespañol.mp3",
		"audio_nahuatl": "res://scenes/actividades/el venado_nahuatl.mp3"
	},
]

var cuentos_tenek: Array = [
	{
		"titulo": "La lluvia y la milpa",
		"es": "Había una vez una milpa feliz que vivía bajo el sol. Sus hojas eran verdes y sus mazorcas doradas. Pero un día las nubes desaparecieron y el calor se hizo muy fuerte. Las hojas del maíz comenzaron a ponerse amarillas y a doblarse de tristeza.\n\nUna noche, el maíz lloró en silencio. Su llanto subió hasta el cielo y una nube pequeña lo escuchó. La nube sintió su tristeza y viajó toda la noche para llegar hasta él. Al amanecer comenzó a llover suavemente. El agua tocó cada hoja y cada raíz, y la milpa volvió a despertar.\n\nDesde ese día, cada vez que llueve, el maíz mueve sus hojas como dando gracias. Y los ancianos dicen que si escuchas con calma, puedes oír al maíz susurrarle gracias a las nubes.",
		"lengua": "",
		"audio_es": "res://scenes/actividades/maiz_español.mp3",
		"audio_tenek": ""
	},
	{
		"titulo": "El colibrí y la flor",
		"es": "Hace mucho tiempo vivía un colibrí curioso que cada mañana buscaba el néctar más dulce del campo. Pero las flores grandes siempre cerraban sus pétalos cuando él llegaba. Al final del día, cansado y triste, se posó en una rama sin haber probado nada.\n\nFue entonces cuando vio una florecita pequeña y sencilla al borde del camino. Sin pensarlo, la flor abrió sus pétalos y le ofreció todo su néctar con alegría. El colibrí bebió y sintió algo especial, no por el sabor, sino por el amor con que fue dado.\n\nDesde ese día el colibrí regresa cada mañana a visitar a su pequeña amiga. Y cuando alguien ve a un colibrí detenerse en una flor humilde, dicen que está recordando que la verdadera belleza vive en los corazones generosos.",
		"lengua": "",
		"audio_es": "res://scenes/actividades/elcolibri_español.mp3",
		"audio_tenek": ""
	},
	{
		"titulo": "El venado sabio",
		"es": "En lo profundo del bosque vivía un venado muy viejo que todos respetaban. Cada mañana reunía a los venados jóvenes y les enseñaba a escuchar el bosque, a oler el viento y a fijarse en el vuelo de los pájaros. Les decía que el bosque siempre avisa, solo hay que saber escucharlo.\n\nUn día, de repente, todos los pájaros se callaron al mismo tiempo. El venado viejo reconoció esa señal y sin hacer ruido guió a todos hacia un lugar escondido entre los árboles. Poco después llegaron los humanos buscando animales, pero no encontraron nada.\n\nEsa noche los venados jóvenes le dieron las gracias. El venado viejo sonrió y les dijo que la sabiduría no se ve ni se toca, solo se escucha. Y desde ese día, ningún venado joven volvió a caminar por el bosque sin prestar atención a cada sonido.",
		"lengua": "",
		"audio_es": "res://scenes/actividades/el venado_sabioespañol.mp3",
		"audio_tenek": ""
	},
]

var lecciones_colores_nahuatl: Array = [
	{"texto": "Chichiltik (rojo)",    "imagen": "res://assets/imagenes/coloresNahuatl/rojo.png",     "audio": "res://assets/imagenes/coloresNahuatl/rojo.mp3"},
	{"texto": "Azoltik (azul)",       "imagen": "res://assets/imagenes/coloresNahuatl/azul.png",     "audio": "res://assets/imagenes/coloresNahuatl/azul.mp3"},
	{"texto": "Kamohtik (morado)",    "imagen": "res://assets/imagenes/coloresNahuatl/morado.png",   "audio": "res://assets/imagenes/coloresNahuatl/morado.mp3"},
	{"texto": "Xoxohuik (verde)",     "imagen": "res://assets/imagenes/coloresNahuatl/verde.png",    "audio": "res://assets/imagenes/coloresNahuatl/verde.mp3"},
	{"texto": "Coztik (amarillo)",    "imagen": "res://assets/imagenes/coloresNahuatl/amarillo.png", "audio": "res://assets/imagenes/coloresNahuatl/amarillo.mp3"},
]

var lecciones_colores_tenek: Array = [
	{"texto": "Tsakni (rojo)",     "imagen": "res://assets/imagenes/coloresTenek/rojo.webp",     "audio": "res://assets/audios/tenek/colores/rojo.mp3"},
	{"texto": "Tok'ikil (azul)",   "imagen": "res://assets/imagenes/coloresTenek/azul.webp",     "audio": "res://assets/audios/tenek/colores/azul.mp3"},
	{"texto": "Itsakni (naranja)", "imagen": "res://assets/imagenes/coloresTenek/naranja.webp",  "audio": "res://assets/audios/tenek/colores/naranja.mp3"},
	{"texto": "Tsuluw (morado)",   "imagen": "res://assets/imagenes/coloresTenek/morado.webp",   "audio": "res://assets/audios/tenek/colores/morado.mp3"},
	{"texto": "Manu (amarillo)",   "imagen": "res://assets/imagenes/coloresTenek/amarillo.webp", "audio": "res://assets/audios/tenek/colores/amarillo.mp3"},
]

var lecciones_numeros_nahuatl: Array = [
	{"texto": "Ce (uno)",         "imagen": "res://assets/imagenes/numerosNahuatl/uno.png",    "audio": "res://assets/imagenes/numerosNahuatl/uno.mp3"},
	{"texto": "Ome (dos)",        "imagen": "res://assets/imagenes/numerosNahuatl/dos.png",    "audio": "res://assets/imagenes/numerosNahuatl/dos.mp3"},
	{"texto": "Yeyi (tres)",      "imagen": "res://assets/imagenes/numerosNahuatl/tres.png",   "audio": "res://assets/imagenes/numerosNahuatl/tres.mp3"},
	{"texto": "Nahui (cuatro)",   "imagen": "res://assets/imagenes/numerosNahuatl/cuatro.png", "audio": "res://assets/imagenes/numerosNahuatl/cuatro.mp3"},
	{"texto": "Macuilli (cinco)", "imagen": "res://assets/imagenes/numerosNahuatl/cinco.png",  "audio": "res://assets/imagenes/numerosNahuatl/cinco.mp3"},
]

var lecciones_numeros_tenek: Array = []

var lecciones_pronombres_nahuatl: Array = [
	{"texto": "Nejuatl (yo)",          "imagen": "res://assets/imagenes/pronombres/yo.png",       "audio": "res://assets/imagenes/pronombres/yo.mp3"},
	{"texto": "Tejuatl (tú)",          "imagen": "res://assets/imagenes/pronombres/tu.png",       "audio": "res://assets/imagenes/pronombres/tu.mp3"},
	{"texto": "Yejuatl (él/ella)",     "imagen": "res://assets/imagenes/pronombres/el.png",       "audio": "res://assets/imagenes/pronombres/el.mp3"},
	{"texto": "Tejuantin (nosotros)",  "imagen": "res://assets/imagenes/pronombres/nosotros.png", "audio": "res://assets/imagenes/pronombres/nosotros.mp3"},
	{"texto": "Anmejuantin (ustedes)", "imagen": "res://assets/imagenes/pronombres/ustedes.png",  "audio": "res://assets/imagenes/pronombres/ustedes.mp3"},
]

var memorama_nahuatl: Array = [
	{"id": "rojo",     "tipo": "imagen", "contenido": "res://assets/imagenes/coloresNahuatl/rojo.png"},
	{"id": "rojo",     "tipo": "texto",  "contenido": "Chichiltik"},
	{"id": "azul",     "tipo": "imagen", "contenido": "res://assets/imagenes/coloresNahuatl/azul.png"},
	{"id": "azul",     "tipo": "texto",  "contenido": "Azoltik"},
	{"id": "morado",   "tipo": "imagen", "contenido": "res://assets/imagenes/coloresNahuatl/morado.png"},
	{"id": "morado",   "tipo": "texto",  "contenido": "Kamohtik"},
	{"id": "verde",    "tipo": "imagen", "contenido": "res://assets/imagenes/coloresNahuatl/verde.png"},
	{"id": "verde",    "tipo": "texto",  "contenido": "Xoxohuik"},
	{"id": "amarillo", "tipo": "imagen", "contenido": "res://assets/imagenes/coloresNahuatl/amarillo.png"},
	{"id": "amarillo", "tipo": "texto",  "contenido": "Coztik"},
]

var memorama_tenek: Array = [
	{"id": "rojo",     "tipo": "imagen", "contenido": "res://assets/imagenes/coloresTenek/rojo.webp"},
	{"id": "rojo",     "tipo": "texto",  "contenido": "Tsakni"},
	{"id": "azul",     "tipo": "imagen", "contenido": "res://assets/imagenes/coloresTenek/azul.webp"},
	{"id": "azul",     "tipo": "texto",  "contenido": "Tok'ikil"},
	{"id": "morado",   "tipo": "imagen", "contenido": "res://assets/imagenes/coloresTenek/morado.webp"},
	{"id": "morado",   "tipo": "texto",  "contenido": "Tsuluw"},
	{"id": "naranja",  "tipo": "imagen", "contenido": "res://assets/imagenes/coloresTenek/naranja.webp"},
	{"id": "naranja",  "tipo": "texto",  "contenido": "Itsakni"},
	{"id": "amarillo", "tipo": "imagen", "contenido": "res://assets/imagenes/coloresTenek/amarillo.webp"},
	{"id": "amarillo", "tipo": "texto",  "contenido": "Manu"},
]

var escucha_nahuatl: Array = [
	{"audio": "res://assets/imagenes/numerosNahuatl/uno.mp3",  "opciones": ["res://assets/imagenes/numerosNahuatl/uno.png",   "res://assets/imagenes/numerosNahuatl/dos.png",    "res://assets/imagenes/numerosNahuatl/tres.png"],   "respuesta": "res://assets/imagenes/numerosNahuatl/uno.png"},
	{"audio": "res://assets/imagenes/numerosNahuatl/dos.mp3",  "opciones": ["res://assets/imagenes/numerosNahuatl/tres.png",  "res://assets/imagenes/numerosNahuatl/dos.png",    "res://assets/imagenes/numerosNahuatl/cuatro.png"], "respuesta": "res://assets/imagenes/numerosNahuatl/dos.png"},
	{"audio": "res://assets/imagenes/numerosNahuatl/tres.mp3", "opciones": ["res://assets/imagenes/numerosNahuatl/cinco.png", "res://assets/imagenes/numerosNahuatl/cuatro.png", "res://assets/imagenes/numerosNahuatl/tres.png"],   "respuesta": "res://assets/imagenes/numerosNahuatl/tres.png"},
]

var escucha_tenek: Array = []

var arrastra_nahuatl: Array = [
	{"palabra": "Ce",   "respuesta": "res://assets/imagenes/numerosNahuatl/uno.png",  "opciones": ["res://assets/imagenes/numerosNahuatl/uno.png",  "res://assets/imagenes/numerosNahuatl/dos.png",  "res://assets/imagenes/numerosNahuatl/tres.png"]},
	{"palabra": "Ome",  "respuesta": "res://assets/imagenes/numerosNahuatl/dos.png",  "opciones": ["res://assets/imagenes/numerosNahuatl/dos.png",  "res://assets/imagenes/numerosNahuatl/tres.png", "res://assets/imagenes/numerosNahuatl/uno.png"]},
	{"palabra": "Yeyi", "respuesta": "res://assets/imagenes/numerosNahuatl/tres.png", "opciones": ["res://assets/imagenes/numerosNahuatl/tres.png", "res://assets/imagenes/numerosNahuatl/dos.png",  "res://assets/imagenes/numerosNahuatl/uno.png"]},
]

var arrastra_tenek: Array = []

var tema_leccion: String = "colores"
var cuento_actual: Dictionary = {}

func login(nombre_usuario: String, password: String) -> bool:
	for a in alumnos:
		if a["nombre"].to_lower() == nombre_usuario.strip_edges().to_lower():
			if a["password"] == password:
				usuario = a["nombre"]
				alumno_id = a["id"]
				lengua = a["lengua"]
				return true
	return false

func nombre_lengua() -> String:
	return "Nahuatl" if lengua == "nahuatl" else "Tenek"

func get_cuentos() -> Array:
	return cuentos_nahuatl if lengua == "nahuatl" else cuentos_tenek

func get_lecciones_colores() -> Array:
	return lecciones_colores_nahuatl if lengua == "nahuatl" else lecciones_colores_tenek

func get_lecciones_numeros() -> Array:
	return lecciones_numeros_nahuatl if lengua == "nahuatl" else lecciones_numeros_tenek

func get_memorama() -> Array:
	return memorama_nahuatl if lengua == "nahuatl" else memorama_tenek

func get_escucha() -> Array:
	return escucha_nahuatl if lengua == "nahuatl" else escucha_tenek

func get_arrastra() -> Array:
	return arrastra_nahuatl if lengua == "nahuatl" else arrastra_tenek

func get_lecciones_activas() -> Array:
	match tema_leccion:
		"colores":
			return get_lecciones_colores()
		"numeros":
			return get_lecciones_numeros()
		"pronombres":
			return lecciones_pronombres_nahuatl
	return []

func logout() -> void:
	lengua = ""
	usuario = ""
	alumno_id = ""
	puntaje = 0
var musica_player: AudioStreamPlayer

func _ready():
	musica_player = AudioStreamPlayer.new()
	add_child(musica_player)
	musica_player.stream = load("res://animales/musica.mp3")
	musica_player.volume_db = -10
	musica_player.autoplay = true
	musica_player.stream.loop = true
	musica_player.play()

func toggle_musica():
	if musica_player.playing:
		musica_player.stop()
	else:
		musica_player.play()
