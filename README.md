# Ilustre Pesquisa de Mercado

**Projeto experimental de pesquisa de mercado com agentes de IA**, baseado no [MiroFish](https://github.com/666ghj/MiroFish).

A proposta é usar simulações para explorar como diferentes perfis de consumidores podem reagir a produtos, preços, ofertas e campanhas. O projeto parte do motor multiagente do MiroFish e acrescenta uma experiência de pesquisa voltada ao mercado brasileiro.

## Acesse

- **Página do projeto:** https://disneymjr.github.io/Ilustre-Pesquisa-de-Mercado/
- **Repositório:** https://github.com/DisneyMjr/Ilustre-Pesquisa-de-Mercado
- **Projeto original:** https://github.com/666ghj/MiroFish

A página do projeto inclui um construtor de briefing. Ele organiza a pergunta, o público e os cenários em um prompt que você pode levar ao simulador.

## Rodar o simulador

O GitHub Pages hospeda somente a página estática. O motor MiroFish precisa de um ambiente Python/Node ativo e de credenciais próprias para o modelo de IA e para o Zep. Para usar pelo GitHub, abra o projeto em um Codespace:

1. Acesse [Abrir no GitHub Codespaces](https://codespaces.new/DisneyMjr/Ilustre-Pesquisa-de-Mercado).
2. Aguarde a preparação e, no terminal do Codespace, copie `.env.example` para `.env`.
3. Preencha `LLM_API_KEY`, `LLM_BASE_URL`, `LLM_MODEL_NAME` e `ZEP_API_KEY` com suas próprias credenciais. Não publique o arquivo `.env`.
4. Execute `npm run dev`.
5. Abra a porta 3000 para usar a interface do MiroFish.

Requisitos do projeto original: Node.js 18 ou superior, Python 3.11 ou 3.12 e uv. Consulte o [README original](https://github.com/666ghj/MiroFish#quick-start) se precisar de mais detalhes ou se os comandos mudarem upstream.

## Fluxo de um estudo

1. Escreva a decisão que precisa tomar.
2. Descreva o produto ou serviço e o público.
3. Escolha as variáveis e cenários que quer comparar.
4. Gere o briefing na página e use-o como material de entrada e instrução no MiroFish.
5. Compare respostas por segmento e valide sinais importantes com clientes reais.

## Limites de interpretação

Uma simulação com IA não equivale a uma amostra de consumidores entrevistados e não garante previsão de vendas. Trate os resultados como hipóteses exploratórias. Não insira dados pessoais ou confidenciais em serviços de IA sem avaliar a política do provedor.

## Licença e créditos

Este repositório é um fork do MiroFish e mantém a licença **GNU AGPL-3.0** do projeto original. Alterações distribuídas neste fork devem observar os termos da licença e manter os créditos e avisos aplicáveis. MiroFish é desenvolvido por [666ghj/MiroFish](https://github.com/666ghj/MiroFish).

Aaru é citada apenas como referência de categoria para simulação comportamental de públicos. Este projeto não é afiliado à Aaru e não reproduz seus dados, marca ou resultados.
