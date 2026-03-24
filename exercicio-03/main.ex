defmodule SalarioJoao do
  def ler_numero(mensagem) do
    entrada =
      IO.gets(mensagem)
      |> String.trim()
      |> String.replace(",", ".")

    {numero, _} = Float.parse(entrada)
    numero
  end

  def calcular_valor_com_multa(valor_conta) do
    valor_conta + valor_conta * 0.02
  end

  def calcular_restante(salario, conta1, conta2) do
    salario - calcular_valor_com_multa(conta1) - calcular_valor_com_multa(conta2)
  end
end

salario = SalarioJoao.ler_numero("Digite o salário de João: ")
conta1 = SalarioJoao.ler_numero("Digite o valor da primeira conta: ")
conta2 = SalarioJoao.ler_numero("Digite o valor da segunda conta: ")

restante = SalarioJoao.calcular_restante(salario, conta1, conta2)

IO.puts("Restará do salário de João: #{Float.round(restante, 2)}")
