#language: pt
Funcionalidade: compra de passagem
   Cenario: compra com sucesso
      Dado que estou no site blazedemo
      Quando seleciona a origem como "<origem>"
      E seleciono o destino como "<destino>" 
      E clico no botao "find flights"
      Quando seleciono a origem como "Sao paolo"
      E seleciono o destino como "london"
      E clico no botao "find flights" 
      Quando seleciono a origem como "são paolo" e o destino como "london"
      Entao verifico o texto "flights from "<origem>" to "<destino">
      E se a url contem "reserve"
      Quando seleciono o voo "9696 da companhia "Aer liguns"
      Entao verifico se url contem "purchse"
      Quando preencher o nome como "charlie Brown"
      E Seleciono a bandeira do cartão como "amex"
      E marco a opcao "Remember me"
      E Clico no botao "purchase flight"
      Entao verifica se url contem "confimation"
      E se exibe a mesagem de agredecimento "thank you for your purchasse today!"
      E se contém a informacao "amount" como "555 USD"

   Esquema do Cenario: Compra com sucesso DDT  
      Dado que estou no site blazedemo
      Quando seleciona a origem como "Sao paolo
      E seleciono o destino como "London" 
      E clico no botao "find flights"
      Quando seleciono a origem como "Sao paolo"
      E seleciono o destino como "london"
      E clico no botaoi "find flights" 
      Quando seleciono a origem como "são paolo" e o destino como "london"
      Entao verifico o texto "flights from São paolo to london"
      E se a url contem "reserve"
      Quando seleciono o voo "<voo>" da "<companhia>"
      Entao verifico se url contem "purchse"
      Quando preencher o nome como "<nome>"
      E Seleciono a bandeira do cartão como "<bandeira>"
      E marco a opcao "Remember me"
      E Clico no botao "purchase flight"
      Entao verifica se url contem "confimation"
      E se exibe a mesagem de agredecimento "thank you for your purchasse today!"
      E se contém a informacao "amount" como "<preco>"

      Exemplos:
     | origem    | destino | voo  | companhia     | name         | Bandeira           | preco |
     | sao paolo | london  | 9696 | Aer Lingi     | charlie brow | visa               |555 USD|
     | portland  | Dublin  | 12   |virigin America| ronaldo      | American Express   |555 USD|
     | boston    |new York | 4346 |Lufthansa      | maicon       | Dinner's club      |555 USD|n