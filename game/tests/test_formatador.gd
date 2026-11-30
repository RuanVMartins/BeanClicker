extends BeanTestCase
## Formatação de números no padrão brasileiro (NumberFormatter).


func _fmt() -> Node:
	return (Engine.get_main_loop() as SceneTree).root.get_node("NumberFormatter")


func test_numeros_pequenos_sem_separador() -> void:
	assert_eq(_fmt().format_number(0), "0")
	assert_eq(_fmt().format_number(999), "999")


func test_separador_de_milhar_com_ponto() -> void:
	assert_eq(_fmt().format_number(1234), "1.234")
	assert_eq(_fmt().format_number(999_999), "999.999")


func test_sufixos_a_partir_do_milhao() -> void:
	assert_eq(_fmt().format_number(1_500_000), "1,5 Mi")
	assert_eq(_fmt().format_number(2_000_000_000), "2 Bi")


func test_negativos_mantem_o_sinal() -> void:
	assert_eq(_fmt().format_number(-1234), "-1.234")


func test_tempo_legivel() -> void:
	assert_eq(_fmt().format_time(9), "9s")
	assert_eq(_fmt().format_time(252), "4m 12s")
	assert_eq(_fmt().format_time(3900), "1h 05m")
