let listaPessoas = document.getElementById("lista_pessoas")

fetch("/pessoas/listar")
    .then(function (resposta){
        if (resposta.ok){
            resposta.json().then(function (pessoas){
                let html = ``
                for (let i = 0; i < pessoas.length; i++) {
                    let avatar = pessoas[i].apelido[0]
                    if (pessoas[i].foto != null) {
                        avatar = `<img src="assets/imgs/imgsFamilia/${pessoas[i].foto}" alt="${pessoas[i].apelido}">`
                    }

                    html += `
                    <article class="pessoa">
                        <span class="pessoa-inicial">${avatar}</span>
                        <div>
                            <h3>${pessoas[i].apelido}</h3>
                            <p class="pessoa-relacao">${pessoas[i].relacao}</p>
                        </div>
                    </article>
                    `
                }
                listaPessoas.innerHTML = html
            })
        } else{
            listaPessoas.innerHTML = "Não foi possível carregar as pessoas!"
        }
    })
    .catch(function (erro) {
        console.log(erro)
    });