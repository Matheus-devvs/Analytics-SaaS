SaaS Analytics — Projeto End-to-End (PostgreSQL, Docker e Power BI)

Neste projeto, construí uma solução analítica voltada para o cenário SaaS, partindo da infraestrutura e estrutura do banco de dados até a criação de dashboards para acompanhar saúde financeira, receita recorrente e retenção de clientes.

O foco foi estruturar uma base consistente para monitorar indicadores fundamentais de assinaturas e ciclo de vida do cliente, como MRR, Churn, Ticket Médio e LTV. A partir disso, busquei enxergar não apenas o volume geral da operação, mas também como a receita evolui ano a ano e onde estão os principais pontos de perda de clientes.

Na parte técnica, montei o PostgreSQL rodando em container Docker, com a porta 5433 mapeada para a 5432 padrão para evitar conflito com outras instâncias locais. Usei o DBeaver para criar, organizar e validar as tabelas no banco. Depois, estruturei a modelagem dimensional em formato estrela no Power BI tendo a tb_assinaturas como tabela fato principal, conectada às dimensões tb_cliente, tb_plano e dCalendario, além de construir as medidas em DAX, formatações e navegação entre as visões Executiva e de Fidelidade e Análise Geográfica.

Olhando para os resultados, cerca de 42% do churn aparece concentrado nos planos Pro e Enterprise (44,95% no Enterprise e 43,30% no Pro), indicando um ponto importante de atenção na retenção de contas maiores. Também ficou claro um salto expressivo de crescimento de receita de 2024 para 2025 (+99,41%), seguido por uma queda próxima de 4,46% em 2026 que pede acompanhamento mais de perto, além do cruzamento entre o tempo de permanência dos clientes e a distribuição geográfica.


Aqui no repositório deixei o docker-compose.yml com a configuração do PostgreSQL na porta 5433, o arquivo estrutura_tabelas.sql com o DDL das tabelas do banco, o arquivo Analise Saas.pbix com todo o modelo estrela, medidas e visuais do Power BI, além das capturas de tela das páginas do dashboard.

Para reproduzir o ambiente localmente, basta subir o container do PostgreSQL rodando docker compose up -d, conectar ao banco pelo DBeaver em localhost na porta 5433, executar o script estrutura_tabelas.sql para criar a estrutura das tabelas e abrir o arquivo Analise Saas.pbix no Power BI Desktop.
