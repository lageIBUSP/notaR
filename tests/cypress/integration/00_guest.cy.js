describe('Visit page as a guest', () => {
    it('shows a homepage', () => {
        cy.visit('/')

        cy.contains('notaR')
    });
    it('shows exercicios link', () => {
        cy.visit('/')

        cy.contains('a', 'Exercícios')
            .should('have.attr', 'href')
            .and('include', 'http://app/exercicio')

        cy.contains('a', 'Exercícios').click()
        cy.url().should('include', '/exercicio')
    })
});
