extends SceneTree
## Executor de testes automatizados do BeanClicker (sem plugin externo).
##
## Uso (a partir da raiz do repositório):
##   godot --headless --path game --script res://tests/run_tests.gd
##
## Procura arquivos res://tests/test_*.gd, roda todo método que começa com
## "test_" e encerra com código 1 se algum teste falhar (o CI depende disso).

const TESTS_DIR: String = "res://tests"

var _started: bool = false


func _process(_delta: float) -> bool:
	# Espera o primeiro frame para os autoloads (GameManager etc.) estarem prontos.
	if _started:
		return false
	_started = true
	quit(_run_all())
	return false


func _run_all() -> int:
	# Nunca encosta no save de verdade do jogador.
	SaveSystem.save_path = "user://beanclicker_save_testes.json"

	var total := 0
	var failed := 0
	for file in _test_files():
		var script: GDScript = load(TESTS_DIR + "/" + file)
		if script == null or not script.can_instantiate():
			print("  FALHOU  %s (o script não compila)" % file)
			failed += 1
			total += 1
			continue
		print("\n%s" % file)
		for method in script.get_script_method_list():
			var name: String = method["name"]
			if not name.begins_with("test_"):
				continue
			var case: BeanTestCase = script.new()
			case.before_each()
			case.call(name)
			total += 1
			if case.failures.is_empty():
				print("  ok      %s" % name)
			else:
				failed += 1
				print("  FALHOU  %s" % name)
				for msg in case.failures:
					print("          -> %s" % msg)

	print("\n%d teste(s), %d falha(s)" % [total, failed])
	return 1 if failed > 0 or total == 0 else 0


func _test_files() -> PackedStringArray:
	var out := PackedStringArray()
	for f in DirAccess.get_files_at(TESTS_DIR):
		if f.begins_with("test_") and f.ends_with(".gd"):
			out.append(f)
	out.sort()
	return out
