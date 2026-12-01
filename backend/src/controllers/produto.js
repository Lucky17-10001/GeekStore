const db = require('../db');

const listar = (req, res) => {
    const sql = 'SELECT * FROM produto;'

    db.query(sql, (err, results) => {
        if (err) {
            console.error(err)
            res.status(500).json({ error: 'Erro ao buscar produtos' })
        } else {
            res.json(results)
        }
    })
}

const cadastrar = (req, res) => {
    const {
        nome, categoria, descricao, marca, preco,
        quantidade, imagem_url, data_lancamento,
        condicao, destaque
    } = req.body

    const sql = `
        INSERT INTO produto
        (nome, categoria, descricao, marca, preco, quantidade,
        imagem_url, data_lancamento, condicao, destaque)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?);
    `

    db.query(sql, [
        nome, categoria, descricao, marca, preco,
        quantidade, imagem_url, data_lancamento,
        condicao, destaque
    ], (err, results) => {
        if (err) {
            console.error(err)
            res.status(500).json({ error: 'Erro ao cadastrar produto' })
        } else {
            const novoproduto = { ...req.body, id: results.insertId }
            res.status(201).json({
                message: 'Produto cadastrado com sucesso',
                product: novoproduto
            })
        }
    })
}

const atualizar = (req, res) => {
    const id = Number(req.params.id)

    if (!Number.isInteger(id) || id <= 0) {
        return res.status(400).json({ erro: 'ID inválido' })
    }

    const permitidas = [
        'nome', 'categoria', 'descricao', 'marca',
        'preco', 'quantidade', 'imagem_url',
        'data_lancamento', 'condicao', 'destaque'
    ]

    const chaves = Object.keys(req.body)
        .filter(chave => permitidas.includes(chave))

    if (chaves.length === 0) {
        return res.status(400).json({ erro: 'Nenhum campo válido enviado' })
    }

    const campos = chaves.map(chave => `${chave} = ?`).join(', ')
    const valores = chaves.map(chave => req.body[chave])
    valores.push(id)

    const sql = `UPDATE produto SET ${campos} WHERE id = ?;`

    db.query(sql, valores, (err, results) => {
        if (err) {
            console.error(err)
            res.status(500).json({ erro: 'Erro ao alterar produto' })
        } else if (results.affectedRows === 0) {
            res.status(404).json({ msg: 'Produto não encontrado' })
        } else {
            res.json({ message: 'Produto alterado com sucesso' })
        }
    })
}

const deletar = (req, res) => {
    const id = Number(req.params.id)

    if (!Number.isInteger(id) || id <= 0) {
        return res.status(400).json({ erro: 'ID inválido' })
    }

    const sql = 'DELETE FROM produto WHERE id = ?;'

    db.query(sql, [id], (err, results) => {
        if (err) {
            console.error(err)
            res.status(500).json({ erro: 'Erro ao excluir produto' })
        } else if (results.affectedRows === 0) {
            res.status(404).json({ msg: 'Produto não encontrado' })
        } else {
            res.json({ message: 'Produto excluído com sucesso' })
        }
    })
}

module.exports = {
    listar,
    cadastrar,
    atualizar,
    deletar
}