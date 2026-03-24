defmodule SomaNumeros do
  def ler_inteiro(mensagem) do
    IO.gets(mensagem)
    |> String.trim()
    |> String.to_integer()
  end

  def somar_numeros(contador, soma_pares, soma_impares) do
    if contador > 10 do
      {soma_pares, soma_impares}
    else
      numero = ler_inteiro("Digite o #{contador}º número: ")

      if rem(numero, 2) == 0 do
        somar_numeros(contador + 1, soma_pares + numero, soma_impares)
      else
        somar_numeros(contador + 1, soma_pares, soma_impares + numero)
      end
    end
  end
end

{soma_pares, soma_impares} = SomaNumeros.somar_numeros(1, 0, 0)

IO.puts("Soma dos números pares: #{soma_pares}")
IO.puts("Soma dos números ímpares: #{soma_impares}")
