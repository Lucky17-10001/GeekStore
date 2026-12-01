const express = require("express")
const router = express.Router()

const Produto = require('./controllers/produto')

const rotaInicial = (req, res) => {
    res.json("Back-end GeekStore respondendo")
}

router.get('/',rotaInicial)
router.get('/listar', Produto.listar)
router.post('/cadastrar', Produto.cadastrar)
router.put('/atualizar/:id', Produto.atualizar)
router.delete('/deletar/:id', Produto.deletar)

module.exports = router