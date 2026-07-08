export default class ReservePage {
    constructor(page) {
        this.page = page
        this.titulo = 'h3'
        this.url = '/reserva\.php/'
    }

    async selecionar_titulo(voo, companhia) {
        await this.page.getByRole('row', { name: `Choose this flight ${voo} ${companhia}` })
            .getByRole('button')
            .click()
    }
    async verificar_url() {
        await this.page.waitForSelector(this.titulo)
        //const titulosecao = await this.page.textcontent(this.titulo)
        
        if (this.page.toHaveurl(this.url)){
            throw new Error('titulo da seção de voos ausente ou diferente do esperado')
        }
    }







}
