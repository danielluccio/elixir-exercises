defmodule OperacoesNumeros do
  def ler_numero(mensagem) do
    entrada =
      IO.gets(mensagem)
      |> String.trim()
      |> String.replace(",", ".")

    {numero, _} = Float.parse(entrada)
    numero
  end

  def ler_opcao do
    IO.puts("Escolha a operação desejada:")
    IO.puts("1 - Média entre os dois números digitados")
    IO.puts("2 - Diferença do maior pelo menor")
    IO.puts("3 - Produto entre os números digitados")
    IO.puts("4 - Divisão do primeiro pelo segundo")

    IO.gets("Digite a opção: ")
    |> String.trim()
    |> String.to_integer()
  end

  def calcular_resultado(num1, num2, opcao) do
    case opcao do
      1 -> (num1 + num2) / 2
      2 ->
        if num1 > num2 do
          num1 - num2
        else
          num2 - num1
        end

      3 -> num1 * num2
      4 ->
        if num2 == 0 do
          "Não é possível dividir por zero"
        else
          num1 / num2
        end

      _ -> "Opção inválida"
    end
  end
end

num1 = OperacoesNumeros.ler_numero("Digite o primeiro número: ")
num2 = OperacoesNumeros.ler_numero("Digite o segundo número: ")
opcao = OperacoesNumeros.ler_opcao()

resultado = OperacoesNumeros.calcular_resultado(num1, num2, opcao)

IO.puts("Resultado: #{resultado}")
