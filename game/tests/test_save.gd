extends BeanTestCase
## Save registra a versão do jogo que o gravou (Issue #16).


func test_save_grava_a_versao_do_jogo() -> void:
	assert_true(SaveSystem.save_game(), "não conseguiu gravar o save de teste")
	var dados = JSON.parse_string(FileAccess.get_file_as_string(SaveSystem.save_path))
	assert_true(dados is Dictionary and dados.has("game_version"), "save sem game_version")
	if dados is Dictionary:
		assert_eq(dados.get("game_version"), GameData.game_version())


func test_carregar_save_lembra_a_versao_que_gravou() -> void:
	var gm := _gm()
	SaveSystem.save_game()
	gm.save_game_version = ""
	assert_true(SaveSystem.load_game())
	assert_eq(gm.save_game_version, GameData.game_version())


func test_save_antigo_sem_versao_continua_abrindo() -> void:
	var f := FileAccess.open(SaveSystem.save_path, FileAccess.WRITE)
	f.store_string(JSON.stringify({"version": 3, "coins": 42.0}))
	f.close()
	assert_true(SaveSystem.load_game())
	assert_almost(_gm().coins, 42.0)
	assert_eq(_gm().save_game_version, "desconhecida")


func test_comparacao_de_versoes() -> void:
	assert_true(SaveSystem.is_newer_version("v2.1.0", "v2.0.1"))
	assert_true(SaveSystem.is_newer_version("v3.0.0", "v2.9.9"))
	assert_false(SaveSystem.is_newer_version("v2.0.1", "v2.1.0"))
	assert_false(SaveSystem.is_newer_version("v2.1.0", "v2.1.0"))
	assert_false(SaveSystem.is_newer_version("v2.1.0", "dev"), "build do editor não dispara aviso")
	assert_false(SaveSystem.is_newer_version("desconhecida", "v2.0.0"))
