Este projeto é um Sistema de Gestão de Banco de Dados Relacional desenvolvido em MySQL, desenhado para informatizar e controlar as operações de uma oficina mecânica.
O objetivo principal é garantir a integridade dos dados e a rastreabilidade completa dos serviços, peças e mão de obra de cada Ordem de Serviço (OS).

📝 Descrição do Projeto
O sistema mecanica possui uma estrutura robusta composta por 13 tabelas, organizada para capturar a complexidade da operação da oficina:
Gestão do Cliente e Veículo: Associa cada cliente a um ou mais veículos, sendo o ponto de partida para qualquer serviço.
Controle da Ordem de Serviço (OS): A tabela central do sistema. Rastreia o status da OS (usando ENUM para consistência), datas, valores totais e o status de pagamento.
Controle Transacional (N:M): O uso das tabelas de associação (Os_servico, Os_peca, OS_mecanico) é crucial. Elas permitem que uma única OS tenha múltiplos serviços e peças, e que o valor cobrado seja registrado no momento da venda (o valor transacional), protegendo-o de futuras alterações nos preços de catálogo.
Recursos Humanos e Inventário: Gerencia as equipe_mecanica, o Mecanico e o inventário de peças e seus fornecedor_pecas.
O projeto demonstrou domínio em Data Definition Language (DDL) e Data Manipulation Language (DML), com comandos validados para inserção, consulta e modificação de dados que respeitam todas as regras de integridade referencial.

➡️ Ordem Correta de Execução dos Scripts
A ordem de execução é crucial e deve ser rigorosamente seguida para evitar erros de Chave Estrangeira (FKs), como o erro 1452, pois as tabelas precisam existir antes de serem populadas, e as tabelas-pai precisam ter dados antes das tabelas-filho.
rdem	Arquivo SQL	Descrição da Etapa
1º	01_DDL_Criacao_Tabelas.sql	Definição de Dados (Estrutura): Cria o banco de dados mecanica e todas as 13 tabelas. Deve ser executado primeiro.
2º	02_DML_Insercao_Dados.sql	Manipulação de Dados (População): Insere os dados de teste nas tabelas. Este script segue uma ordem estrita de dependência (ex: Clientes antes de Veículos, Fornecedores antes de Peças).
3º	03_DML_Consultas.sql	Consulta e Análise: Demonstra a capacidade de extrair informações (relatórios de produtividade, faturamento, recorrência de clientes) usando JOINs e cláusulas de restrição.
4º	04_DML_Update_Delete.sql	Modificação de Dados: Contém comandos de UPDATE e DELETE. Os DELETEs são executados com cautela, removendo as dependências nas tabelas N:M antes de excluir a linha principal, garantindo a integridade dos dados.
