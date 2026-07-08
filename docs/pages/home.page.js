  export default class Homepage {  

    //construtor com mapeamento dos elementos
    constructor(page){
        this.page = page  // o objeto do pw interio recebe o objeto do pw externo
        this.titulo = 'h1'
        this.origem = '[name=fromPort]'
        this.destino = '[name=toPort]' // xpath
        this.url = 'https://www.blazedemo.com'
        this.btnFind = '[type=submit]'
    }

    // Mapear as acões
    async selecionar_origem(cidade_origem) {
        await this.page.locator(this.origem).selectOption(cidade_origem)
    }

    async selecionar_destino(cidade_destino){ 
        await this.page.locator(this.destino).selectOption(cidade_destino)
    }

    async clicar_find_flights(){
        await this.page.locator(this.btnFind).click()
    }

    // jeito "rebelde"-verificar dentro do mapeamento
    async Verificar_mesagem_boas_vindas() {
      // espera o seletor indicado carregar: texto que serve de titulo da página
      await this.page.waitForSelector(this.titulo)
      // extrair o texto que estiver no elmento e guardar na costante titulo_pagina
      const titulo_pagina = await this.page.textContent(this.titulo)
      if(!titulo_pagina.includes('welcome to the simple travel agency!')) {
         throw new Error('Titulo na Home ausente ou difrente do esperado')
        
      }
      
    }

}