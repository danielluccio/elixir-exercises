defmodule AnalisePessoas do
  def ler_inteiro(mensagem) do
    IO.gets(mensagem)
    |> String.trim()
    |> String.to_integer()
  end

  def ler_numero(mensagem) do
    entrada =
      IO.gets(mensagem)
      |> String.trim()
      |> String.replace(",", ".")

    {numero, _} = Float.parse(entrada)
    numero
  end

  def ler_texto(mensagem) do
    IO.gets(mensagem)
    |> String.trim()
    |> String.upcase()
  end

  def analisar_pessoas(contador, qtd_item_a, soma_idades_item_b, qtd_item_b, qtd_olhos_azuis, qtd_ruivos_sem_azul) do
    if contador > 6 do
      {qtd_item_a, soma_idades_item_b, qtd_item_b, qtd_olhos_azuis, qtd_ruivos_sem_azul}
    else
      IO.puts("")
      IO.puts("Pessoa #{contador}")

      idade = ler_inteiro("Digite a idade: ")
      peso = ler_numero("Digite o peso: ")
      altura = ler_numero("Digite a altura: ")
      olhos = ler_texto("Digite a cor dos olhos (A/P/V/C): ")
      cabelos = ler_texto("Digite a cor dos cabelos (P/C/L/R): ")

      qtd_item_a =
        if idade > 50 and peso < 60 do
          qtd_item_a + 1
        else
          qtd_item_a
        end

      {soma_idades_item_b, qtd_item_b} =
        if altura < 1.50 do
          {soma_idades_item_b + idade, qtd_item_b + 1}
        else
          {soma_idades_item_b, qtd_item_b}
        end

      qtd_olhos_azuis =
        if olhos == "A" do
          qtd_olhos_azuis + 1
        else
          qtd_olhos_azuis
        end

      qtd_ruivos_sem_azul =
        if cabelos == "R" and olhos != "A" do
          qtd_ruivos_sem_azul + 1
        else
          qtd_ruivos_sem_azul
        end

      analisar_pessoas(
        contador + 1,
        qtd_item_a,
        soma_idades_item_b,
        qtd_item_b,
        qtd_olhos_azuis,
        qtd_ruivos_sem_azul
      )
    end
  end
end

{qtd_item_a, soma_idades_item_b, qtd_item_b, qtd_olhos_azuis, qtd_ruivos_sem_azul} =
  AnalisePessoas.analisar_pessoas(1, 0, 0, 0, 0, 0)

media_idades =
  if qtd_item_b > 0 do
    soma_idades_item_b / qtd_item_b
  else
    0.0
  end

porcentagem_olhos_azuis = qtd_olhos_azuis * 100 / 6

IO.puts("")
IO.puts("Quantidade de pessoas com idade superior a 50 anos e peso inferior a 60 kg: #{qtd_item_a}")
IO.puts("Média das idades das pessoas com altura inferior a 1,50 m: #{Float.round(media_idades, 2)}")
IO.puts("Porcentagem de pessoas com olhos azuis: #{Float.round(porcentagem_olhos_azuis, 2)}%")
IO.puts("Quantidade de pessoas ruivas e que não possuem olhos azuis: #{qtd_ruivos_sem_azul}")
