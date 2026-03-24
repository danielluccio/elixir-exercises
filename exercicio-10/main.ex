defmodule MediaIdades do
  def ler_inteiro(mensagem) do
    IO.gets(mensagem)
    |> String.trim()
    |> String.to_integer()
  end

  def calcular_media(soma_idades, quantidade_idades) do
    idade = ler_inteiro("Digite uma idade ou 0 para encerrar: ")

    if idade == 0 do
      if quantidade_idades > 0 do
        soma_idades / quantidade_idades
      else
        0.0
      end
    else
      calcular_media(soma_idades + idade, quantidade_idades + 1)
    end
  end
end

media = MediaIdades.calcular_media(0, 0)

IO.puts("A média das idades digitadas é: #{Float.round(media, 2)}")
