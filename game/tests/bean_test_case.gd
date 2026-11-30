class_name BeanTestCase
extends RefCounted
## Base dos testes: asserções simples e um "zerar economia" que não toca no save.

var failures: PackedStringArray = []


## Chamado antes de cada teste. Por padrão volta a economia para um jogo novo.
func before_each() -> void:
	reset_economy()


func reset_economy() -> void:
	var gm := _gm()
	gm.coins = 0.0
	gm.lifetime_earned = 0.0
	gm.run_earned = 0.0
	gm.perks.clear()
	gm.bets_unlocked = false
	gm.bets_total_count = 0
	gm.bets_total_wagered = 0.0
	gm._init_buildings()
	gm._init_upgrades()
	gm.recalculate()


func _gm() -> Node:
	return (Engine.get_main_loop() as SceneTree).root.get_node("GameManager")


func assert_true(cond: bool, msg: String = "esperava verdadeiro") -> void:
	if not cond:
		failures.append(msg)


func assert_false(cond: bool, msg: String = "esperava falso") -> void:
	if cond:
		failures.append(msg)


func assert_eq(got, expected, msg: String = "") -> void:
	if got != expected:
		failures.append("%sesperado %s, veio %s" % [(msg + ": ") if msg else "", str(expected), str(got)])


func assert_almost(got: float, expected: float, tol: float = 0.0001, msg: String = "") -> void:
	if absf(got - expected) > tol:
		failures.append("%sesperado ~%s, veio %s" % [(msg + ": ") if msg else "", str(expected), str(got)])
