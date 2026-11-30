extends BeanTestCase
## Versão mostrada no menu (Issue #15): vem do build, não de texto fixo.


func test_versao_carimbada_ganha_o_v() -> void:
	assert_eq(GameData.version_label("2.0.1"), "v2.0.1")


func test_tag_que_ja_tem_v_nao_duplica() -> void:
	assert_eq(GameData.version_label("v2.1.0"), "v2.1.0")


func test_sem_carimbo_aparece_dev() -> void:
	assert_eq(GameData.version_label(""), "dev")
	assert_eq(GameData.version_label("   "), "dev")


func test_menu_nao_tem_versao_escrita_a_mao() -> void:
	var fonte := FileAccess.get_file_as_string("res://ui/TitleMenu.gd")
	var fixa := RegEx.create_from_string("\"v\\d+\\.\\d+")
	assert_true(fixa.search(fonte) == null, "TitleMenu.gd ainda tem uma versão fixa no texto")
