defmodule PrecoCarro do
  def ler_numero(mensagem) do
    entrada =
      IO.gets(mensagem)
      |> String.trim()
      |> String.replace(",", ".")

    {numero, _} = Float.parse(entrada)
    numero
  end

  def calcular_preco_consumidor(custo_fabrica) do
    {percentual_distribuidor, percentual_impostos} =
      cond do
        custo_fabrica <= 12_000 -> {0.05, 0.0}
        custo_fabrica <= 25_000 -> {0.10, 0.15}
        true -> {0.15, 0.20}
      end

    valor_distribuidor = custo_fabrica * percentual_distribuidor
    valor_impostos = custo_fabrica * percentual_impostos

    custo_fabrica + valor_distribuidor + valor_impostos
  end

  def formatar_valor(valor) do
    :erlang.float_to_binary(valor, decimals: 2)
  end
end

custo_fabrica = PrecoCarro.ler_numero("Digite o custo de fábrica do carro: ")
preco_consumidor = PrecoCarro.calcular_preco_consumidor(custo_fabrica)

IO.puts("O preço ao consumidor é: #{PrecoCarro.formatar_valor(preco_consumidor)}")
