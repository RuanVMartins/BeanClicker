extends BeanTestCase
## Desconto de atacado (Issue #17): 10 ou mais unidades numa compra só = 5% off.


## Soma dos preços unitários, como se o jogador comprasse um por um.
func _soma_unitaria(base_price: float, quantidade: int) -> float:
	var soma := 0.0
	for i in range(quantidade):
		soma += base_price * pow(1.15, float(i))
	return soma


func test_dez_unidades_saem_com_cinco_por_cento_de_desconto() -> void:
	var gm := _gm()
	var cheio := _soma_unitaria(15.0, 10)
	assert_eq(gm.get_bulk_price(0, 10), ceilf(cheio * 0.95))
	assert_true(gm.get_bulk_price(0, 10) < ceilf(cheio), "x10 tem que ser mais barato que 10 compras de 1")


func test_abaixo_de_dez_unidades_paga_preco_cheio() -> void:
	var gm := _gm()
	assert_eq(gm.get_bulk_price(0, 9), ceilf(_soma_unitaria(15.0, 9)))
	assert_eq(gm.get_bulk_price(0, 1), 15.0)


func test_desconto_acumula_com_demissao_em_massa() -> void:
	var gm := _gm()
	gm.perks["demissao"] = true
	var esperado := ceilf(_soma_unitaria(15.0, 10) * 0.9 * 0.95)
	assert_eq(gm.get_bulk_price(0, 10), esperado)


func test_compra_de_dez_debita_o_valor_com_desconto() -> void:
	var gm := _gm()
	var preco: float = gm.get_bulk_price(0, 10)
	gm.coins = preco
	assert_eq(gm.buy_building(0, 10), 10)
	assert_almost(gm.coins, 0.0, 0.01, "sobrou ou faltou dinheiro")


func test_modo_max_enxerga_o_desconto() -> void:
	# Com o preço exato de 10 unidades no atacado, o MAX tem que oferecer 10, não 9.
	var gm := _gm()
	gm.coins = gm.get_bulk_price(0, 10)
	assert_eq(gm.get_max_affordable(0), 10)
