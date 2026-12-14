# Lamborghini Legends — Bellacosa Supercar Garage

Projeto educacional independente de Vagner Renato Bellacosa para o desafio DIO **Como Consumir API em APPs React Native na Prática**. Não afiliado à Lamborghini. Não realiza transações reais.

## Instalação
Pré-requisitos: Node.js LTS compatível com o Expo escolhido, npm, internet e Expo Go compatível ou emulador. Extraia o ZIP. Execute no PowerShell `powershell -ExecutionPolicy Bypass -File .\setup.ps1` ou no Linux/macOS `bash setup.sh`. Os scripts criam uma pasta irmã `legends-mobile` com o template Expo blank e instalam dependências. Não sobrescrevem pasta existente. Entre nela e execute `npx expo start`. Se necessário use `npx expo-doctor`. O template gera package.json e lockfile; publique estes arquivos também. Os scripts não foram executados contra o npm neste ambiente.

## Recursos
- Catálogo remoto, pesquisa sem acentos, décadas, ordenação e detalhes.
- Favoritos persistentes, comparador de até três veículos (seleção apenas na sessão).
- Garagem virtual: saldo inicial US$ 2 milhões, compra sem duplicatas, revenda por 90% do preço pago, conquistas baseadas na coleção atual, reinício confirmado.
- Cache JSON local da última sincronização, timeout de 10 segundos, validação do contrato e erros HTTP. Primeira execução exige internet; imagens remotas não são garantidas offline. Sem dados sensíveis.
- Easter egg: pressione longamente o rodapé da garagem.

## Contrato da API
GET https://digitalinnovationone.github.io/fake-data-api-lamborghini/api/lamborghini.json
Resposta: `{ "cars": [{ "id": 1, "carName": "...", "releaseYear": 2015, "price": "$450,000" }] }`. O adaptador normaliza preço em dólares inteiros. Imagens: `https://digitalinnovationone.github.io/fake-data-api-lamborghini/assets/{id}.png` (convenção baseada no exemplo do desafio; falhas apresentam placeholder). Valores fictícios da fonte, não cotações. Não há potência, velocidade nem estoque no contrato.

## Arquitetura
`App.js`: telas e estado; `src/api.js`: HTTP; `src/domain.cjs`: validação, pesquisa e regras de negócio puras; `tests/`: testes Node; `docs/`: homologação. NavigationContainer > Native Stack > Bottom Tabs (Catálogo, Favoritos, Comparar, Garagem); Detalhes no Stack. AsyncStorage mantém cache e jogo em chaves separadas. Nenhum backend de escrita: compra e venda são operações locais.

## Testes
`node --test tests/domain.test.cjs` — 12 testes unitários aprovados no ambiente de criação. Homologação nativa e chamadas HTTP em dispositivo ainda pendentes. Veja docs/homologacao.md. Workflow CI executa testes de domínio em push/PR.

## Créditos
- [Repositório original DIO](https://github.com/digitalinnovationone/trilha-react-native-expo-lamborghini-app)
- [API educacional DIO](https://digitalinnovationone.github.io/fake-data-api-lamborghini/api/lamborghini.json)
- [Expo](https://docs.expo.dev/), [React Navigation](https://reactnavigation.org/), [React Native](https://reactnative.dev/)
- Imagens remotas da fonte; não são redistribuídas neste pacote. Marcas pertencem a seus titulares. Verifique permissões antes de redistribuir imagens.

## Entrega
Crie repositório público vazio no GitHub. Na pasta Expo gerada, execute git init (se necessário), git add ., git commit -m "feat: supercar garage", git branch -M main, git remote add origin URL_DO_SEU_REPO, git push -u origin main. Adicione screenshots reais após homologação. Envie o link na DIO.
