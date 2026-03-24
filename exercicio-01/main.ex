defmodule MultNumInteiros do
  # Nesta função, a ideia é ler a entrada !
  def entrada_inteiros do
    IO.gets("Digite um número inteiro: \n")
    # A função trim vai remover espaçõs em branco !
    |> String.trim()
    # A função to_integer vai fazer um cast pra mim !
    |> String.to_integer()
  end

  def multiplicacao(num1, num2, num3) do
    num1 * num2 * num3
  end
end

entrada1 = MultNumInteiros.entrada_inteiros()
entrada2 = MultNumInteiros.entrada_inteiros()
entrada3 = MultNumInteiros.entrada_inteiros()
resultado = MultNumInteiros.multiplicacao(entrada1, entrada2, entrada3)
IO.puts("O resultado da multiplicação é: #{resultado}")
