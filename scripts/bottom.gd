extends Container

var selected = 0

var progress_bars = {
	"hunger" : 0,
	"happyness" : 30,
	"love" : 0,
	"health" : 100,
	"smell" : 20,
	"hate" : 0,
	"mind" : 90,
}

var lest = {
	1: "комплимент",
	2: "припудрить носик",
	3: "поцеловать",
	4: "придушить",
	0: 4,
}

var holya = {
	0: 6,
	1: "погладить",
	2: "поправить одежду",
	3: "умыть",
	4: "пластырь",
	5: "одеть маску",
	6: "дать игрушку",
}

var syt = {
	0: 4,
	1: "бефстроганов",
	2: "спагетти аматричана",
	3: "крудо из цитрусов с бурратой",
	4: "наполеон",
}

var pakost = {
	0: 6,
	1: "подножка",
	2: "ударить!",
	3: "стянуть маску",
	4: "дернуть за волосы",
	5: "ущипнуть",
	6: "сюрстреминг",
}

var places = {
	1: "",
	2: "",
	3: "",
	4: "",
	5: "",
	6: "",
}

func _ready():
	for i in 7:
		match i:
			1:
				%mreply.text = ""
			2:
				%mreply2.text = ""
			3:
				%mreply3.text = ""
			4:
				%reply0.text = ""
			5:
				%reply2.text = ""
			6:
				%reply3.text = ""

func change_name_in_file(stat):
	var n = stat.get(0)
	for i in n + 1:
		if i == 0:
			continue
		places.set(i, stat.get(i))

func change_name(stat):
	change_name_in_file(stat)
	var n = stat.get(0)
	for i in n + 1:
		match i:
			1:
				%mreply.text = stat.get(i)
			2:
				%mreply2.text = stat.get(i)
			3:
				%mreply3.text = stat.get(i)
			4:
				%reply0.text = stat.get(i)
			5:
				%reply2.text = stat.get(i)
			6:
				%reply3.text = stat.get(i)
	if n < 6:
		%reply2.text = ""
		%reply3.text = ""

func _on_lest_pressed():
	selected = 1
	change_name(lest)


func _on_holya_pressed():
	selected = 2
	change_name(holya)


func _on_syt_pressed():
	selected = 3
	change_name(syt)


func _on_pakost_pressed():
	selected = 4
	change_name(pakost)

func change_stat(stat, n):
	var prev = progress_bars.get(stat)
	prev += n
	prev = 0 if prev < 0 else prev
	prev = 100 if prev > 100 else prev
	progress_bars.set(stat, prev)

func update_stats():
	%hunger.value = progress_bars.get("hunger")
	%happyness.value = progress_bars.get("happyness")
	%love.value = progress_bars.get("love")
	%health.value = progress_bars.get("health")
	%smell.value = progress_bars.get("smell")
	%hate.value = progress_bars.get("hate")
	%mind.value = progress_bars.get("mind")

func _on_mreply_pressed():
	match selected:
		1:
			change_stat("happyness", 20)
			change_stat("mind", 20)
		2:
			change_stat("happyness", 10)
		3:
			change_stat("hunger", -10)
			change_stat("mind", 10)
		4:
			change_stat("happyness", -10)
			change_stat("love", -10)
			change_stat("health", -10)
			change_stat("hate", +10)
	update_stats()


func _on_mreply_2_pressed():
	match selected:
		1:
			change_stat("happyness", 5)
		2:
			change_stat("happyness", 15)
			change_stat("mind", 15)
		3:
			change_stat("mind", 15)
			change_stat("hunger", -15)
			change_stat("love", 15)
		4:
			change_stat("health", -20)
			change_stat("mind", -20)
			change_stat("love", 20)
			change_stat("happyness", 20)
	update_stats()


func _on_mreply_3_pressed():
	match selected:
		1:
			change_stat("happyness", 25)
			change_stat("mind", 25)
			change_stat("love", 25)
		2:
			change_stat("happyness", 20)
			change_stat("health", 20)
			change_stat("love", 20)
		3:
			change_stat("hunger", -20)
			change_stat("happyness", 20)
		4:
			change_stat("happyness", -20)
			change_stat("mind", -20)
			change_stat("health", -20)
			change_stat("hate", 10)
	update_stats()


func _on_reply_0_pressed():
	match selected:
		1:
			change_stat("happyness", 30)
			change_stat("love", 30)
			change_stat("mind", -10)
			change_stat("health", -10)
		2:
			change_stat("mind", 20)
			change_stat("health", 20)
			change_stat("smell", 5)
		3:
			change_stat("happyness", 20)
			change_stat("hunger", -20)
		4:
			change_stat("health", -25)
			change_stat("mind", -25)
			change_stat("love", 10)
	update_stats()


func _on_reply_2_pressed():
	match selected:
		2:
			change_stat("mind", 20)
			change_stat("smell", 10)
		4:
			change_stat("health", -5)
			change_stat("mind", -5)
			change_stat("happyness", -5)
			change_stat("love", 5)
	update_stats()


func _on_reply_3_pressed():
	match selected:
		2:
			change_stat("mind", 25)
			change_stat("love", 25)
		4:
			change_stat("health", -30)
			change_stat("mind", -30)
			change_stat("hate", 30)
	update_stats()


func _on_restart_pressed():
	progress_bars.set("hunger", 0)
	progress_bars.set("happyness", 30)
	progress_bars.set("love", 0)
	progress_bars.set("health", 100)
	progress_bars.set("smell", 20)
	progress_bars.set("hate", 0)
	progress_bars.set("mind", 90)
	update_stats()
