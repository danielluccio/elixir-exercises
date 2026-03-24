defmodule LucroTeatro do
  def calcular_preco(passo) do
    5.0 - passo * 0.5
  end

  def calcular_quantidade(passo) do
    120 + passo * 26
  end

  def calcular_lucro(preco, quantidade) do
    preco * quantidade - 200.0
  end

  def mostrar_tabela do
    IO.puts("Preço do ingresso | Quantidade vendida | Lucro")
    percorrer_tabela(0, -1.0, 0.0, 0)
  end

  def percorrer_tabela(passo, melhor_lucro, melhor_preco, melhor_quantidade) when passo > 8 do
    IO.puts("")
    IO.puts("Maior lucro esperado: #{Float.round(melhor_lucro, 2)}")
    IO.puts("Preço do ingresso com maior lucro: #{Float.round(melhor_preco, 2)}")
    IO.puts("Quantidade de ingressos vendidos: #{melhor_quantidade}")
  end

  def percorrer_tabela(passo, melhor_lucro, melhor_preco, melhor_quantidade) do
    preco = calcular_preco(passo)
    quantidade = calcular_quantidade(passo)
    lucro = calcular_lucro(preco, quantidade)

    IO.puts("#{Float.round(preco, 2)} | #{quantidade} | #{Float.round(lucro, 2)}")

    if lucro > melhor_lucro do
      percorrer_tabela(passo + 1, lucro, preco, quantidade)
    else
      percorrer_tabela(passo + 1, melhor_lucro, melhor_preco, melhor_quantidade)
    end
  end
end

LucroTeatro.mostrar_tabela()
