defmodule MenorNumero do
  def ler_numero(mensagem) do
    entrada =
      IO.gets(mensagem)
      |> String.trim()
      |> String.replace(",", ".")

    {numero, _} = Float.parse(entrada)
    numero
  end

  def calcular_menor(num1, num2) do
    if num1 < num2 do
      num1
    else
      num2
    end
  end
end

num1 = MenorNumero.ler_numero("Digite o primeiro número: ")
num2 = MenorNumero.ler_numero("Digite o segundo número: ")

menor = MenorNumero.calcular_menor(num1, num2)

IO.puts("O menor número é: #{menor}")
