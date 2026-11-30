extends BeanTestCase
## Regras básicas da economia (GameManager).


func test_gasto_sem_saldo_e_recusado() -> void:
	var gm := _gm()
	gm.coins = 10.0
	assert_false(gm.spend(15.0), "não pode gastar mais do que tem")
	assert_almost(gm.coins, 10.0, 0.0001, "saldo não muda quando o gasto é recusado")


func test_gasto_zero_ou_negativo_e_recusado() -> void:
	var gm := _gm()
	gm.coins = 100.0
	assert_false(gm.spend(0.0), "gasto zero")
	assert_false(gm.spend(-50.0), "gasto negativo não pode virar dinheiro")
	assert_almost(gm.coins, 100.0)


func test_saldo_nunca_fica_negativo() -> void:
	var gm := _gm()
	gm.coins = -30.0
	assert_almost(gm.coins, 0.0, 0.0001, "o setter de coins trava em zero")


func test_tolerancia_de_ponto_flutuante_no_preco() -> void:
	# Regressão da Issue #3: 999,9999 na memória aparece como 1.000 na tela.
	var gm := _gm()
	gm.coins = 999.9999
	assert_true(gm.can_afford(1000.0))


func test_renda_produtiva_conta_para_o_historico() -> void:
	var gm := _gm()
	gm.earn(250.0)
	assert_almost(gm.coins, 250.0)
	assert_almost(gm.lifetime_earned, 250.0)
	gm.earn(-100.0)
	assert_almost(gm.coins, 250.0, 0.0001, "renda negativa é ignorada")


func test_dinheiro_de_aposta_nao_conta_para_a_falencia() -> void:
	var gm := _gm()
	gm.add_coins(5000.0)
	assert_almost(gm.coins, 5000.0)
	assert_almost(gm.lifetime_earned, 0.0, 0.0001, "add_coins não mexe no histórico")


func test_preco_da_primeira_estrutura_e_o_preco_base() -> void:
	var gm := _gm()
	assert_eq(gm.get_building_price(0), 15.0, "Mini Bean custa 15")


func test_preco_sobe_quinze_por_cento_a_cada_compra() -> void:
	var gm := _gm()
	gm.coins = 15.0
	assert_eq(gm.buy_building(0, 1), 1)
	assert_eq(gm.get_building_price(0), ceil(15.0 * 1.15))


func test_compra_sem_saldo_nao_entrega_estrutura() -> void:
	var gm := _gm()
	gm.coins = 14.0
	assert_eq(gm.buy_building(0, 1), 0)
	assert_eq(int(gm.buildings[0]["count"]), 0)


func test_aposta_abaixo_de_uma_moeda_e_recusada() -> void:
	var gm := _gm()
	gm.coins = 100.0
	assert_false(gm.place_bet(0.5))
	assert_false(gm.place_bet(-10.0))
	assert_eq(gm.bets_total_count, 0)


func test_aposta_valida_debita_o_saldo() -> void:
	var gm := _gm()
	gm.coins = 100.0
	assert_true(gm.place_bet(40.0))
	assert_almost(gm.coins, 60.0)
	assert_eq(gm.bets_total_count, 1)
