defmodule CalculaSalario do
  def ler_numero(mensagem) do
    entrada =
      IO.gets(mensagem)
      |> String.trim()
      |> String.replace(",", ".")

    {numero, _} = Float.parse(entrada)
    numero
  end

  def calcular_comissao(vendas) do
    vendas * 0.04
  end

  def calcular_salario_final(salario_fixo, vendas) do
    salario_fixo + calcular_comissao(vendas)
  end

  def formatar_valor(valor) do
    :erlang.float_to_binary(valor, decimals: 2)
  end
end

salario_fixo = CalculaSalario.ler_numero("Digite o salário fixo: ")
vendas = CalculaSalario.ler_numero("Digite o valor das vendas: ")

comissao = CalculaSalario.calcular_comissao(vendas)
salario_final = CalculaSalario.calcular_salario_final(salario_fixo, vendas)

IO.puts("Comissão: #{CalculaSalario.formatar_valor(comissao)}")
IO.puts("Salário final: #{CalculaSalario.formatar_valor(salario_final)}")
