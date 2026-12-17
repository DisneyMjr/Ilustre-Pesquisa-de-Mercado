# Ilustre Pesquisa de Mercado

O Ilustre ajuda a explorar decisões de mercado criando perfis simulados de compradores e comparando como podem reagir a produtos, preços, ofertas e comunicação.

A ferramenta organiza estudos em cinco etapas: carregar materiais, montar os perfis, definir cenários, executar a simulação e analisar o relatório. Os agentes representam hipóteses geradas por IA. Os resultados não são entrevistas, dados observados nem previsões garantidas; valide os sinais com clientes reais.

## Acesse

- Página de briefing: https://disneymjr.github.io/Ilustre-Pesquisa-de-Mercado/
- Repositório: https://github.com/DisneyMjr/Ilustre-Pesquisa-de-Mercado
- Avisos legais e licença: [CREDITOS-E-LICENCA.md](CREDITOS-E-LICENCA.md)

## Windows

Baixe o instalador na área [Releases](https://github.com/DisneyMjr/Ilustre-Pesquisa-de-Mercado/releases). Na primeira execução, o assistente instala as dependências locais e abre o arquivo .env para você configurar suas credenciais. O endpoint e o modelo NVIDIA já vêm como padrão. O projeto não inclui chaves de API.

São necessárias uma chave NVIDIA NIM em LLM_API_KEY e uma chave Zep em ZEP_API_KEY. Guarde-as somente no arquivo .env local e nunca as envie ao GitHub. A chave NVIDIA compartilhada anteriormente deve ser revogada e substituída por uma nova.

## Executar pelo código-fonte

Requisitos: Node.js 18 ou superior, Python 3.11 ou superior e uv.

1. Copie .env.example para .env.
2. Preencha LLM_API_KEY e ZEP_API_KEY localmente.
3. Execute npm run setup:all.
4. Execute npm run dev e abra http://localhost:3000.

O GitHub Pages hospeda apenas a página estática de briefing. Para executar agentes e gerar relatórios, use o aplicativo local ou o Codespaces.

## Pesquisa de telhas sanduíche

O briefing de exemplo sobre telhas sanduíche para serralheiros e construtores no Centro-Oeste de Minas está disponível na página de briefing. Ele compara preço, oferta, produto, comunicação e concorrência. Trate a simulação como exploração de hipóteses, não como resultado representativo.

Consulte [avisos legais e licença](CREDITOS-E-LICENCA.md) para autoria e obrigações de distribuição.
