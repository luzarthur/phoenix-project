1. Cenário de Escala: Uma aplicação de e-commerce está sofrendo com lentidão na leitura do catálogo de produtos (PostgreSQL), mas a escrita (pedidos) é moderada. Qual estratégia você adotaria primeiro: Sharding ou Read Replicas? Justifique sua escolha considerando complexidade e custo.

R: Primeiramente eu utilizaria Read Replicas, uma vez que, atuaria imediatamente no principal problema de lentidão de leitura, de forma mais simples e com menor custo quando comparada com a utilização de Sharding. Apesar dessa solução não melhorar muito a questão da escrita, essa questão ainda não é considerada um problema no cenário citado, por isso, a opção de Sharding fica como alternativa caso se tenha problemas de escrita ou ainda na leitura no futuro.

2. Consistência: Você precisa armazenar dados de sessão de usuário (carrinho de compras temporário) que precisam de altíssima velocidade de escrita/leitura e expiram em 30 minutos. Você escolheria um banco SQL (ex: MySQL) ou NoSQL (ex: Redis/DynamoDB)? Por quê? Explique o conceito de CAP Theorem aplicado à sua escolha.

R: Eu escolheria um banco de dados NoSQL, por lidarem melhor com a questão de alta velocidade de escrita/leitura de forma mais simples e barata em comparação com um banco de dados SQL. Aplicando o conceito de CAP Theorem, penso que para este cenário seja mais importante garantir os aspectos de disponibilidade e tolerância a partições(AP) do que o aspecto de consistência(C), uma vez que o carrinho de compras é um dado temporário, podendo lidar com erros suaves, além de ser mais importante garantir a disponibilidade e tolerância a falhas para que o cliente continue comprando, não gerando perda de receita. Focando nos aspectos AP, eles favorecem a escolha de um banco NoSQL devido à facilidade dos mesmos para alta escalabilidade e arquitetura descentralizada, contribuindo justamente para disponibilidade e tolerância a falhas(AP).

3. Métrica vs Log: O uso de CPU de um servidor subiu para 95%, mas a aplicação continua respondendo 200 OK. O time de desenvolvimento diz que não mudou nada. Que tipo de dado (Métrica, Log ou Trace) seria mais útil para diagnosticar a causa raiz imediata desse comportamento (ex: um loop infinito ou Garbage Collection) e por quê?

R: Nesse caso a utilização de métricas como métricas do S.O ou do runtime utilizado pela aplicação seriam mais úteis, pois mostram o que está acontecendo no momento ou na janela de tempo em que o problema ocorre. Além disso, se for um caso como o loop infinito, por exemplo, pode ser que o código não chegue na linha que gera os logs, ou que o trace apenas mostre uma latência um pouco maior, tornando as métricas a melhor opção.


4. Alertas: Em um plantão anterior, você recebeu 500 emails de alerta durante a noite informando que a "Latência estava alta", mas o sistema se recuperou sozinho em segundos. Isso gerou fadiga de alerta. Como você reestruturaria essa política de alertas usando conceitos de SRE (SLO/SLA/Error Budget)?

R: Reestruturaria o alerta para que o mesmo seja acionado somente se a latência estiver alta durante um tempo considerável, durante alguns minutos, por exemplo, dessa forma o alerta não será acionado caso o sistema se recupere sozinho em tempo hábil.


5. Autenticação Unificada: A empresa possui um Active Directory (AD) Windows on-premise e está subindo 50 servidores Linux na nuvem. O time de segurança exige que o login nos Linux seja feito com as mesmas credenciais do AD. Quais ferramentas ou protocolos você utilizaria para integrar o Linux ao AD (ex: SSSD, LDAP, Kerberos)? 

R: Eu utilizaria o SSSD com os protocolos Kerberos e LDAP para realizar a autenticação e recuperação de informações do AD de forma segura, como complemento, utilizaria as ferramentas adcli e realmd para facilitar o ingresso automático do servidor linux no domínio AD.

6. Automação Cross-Platform: Precisamos de um script que verifique espaço em disco e status de serviços tanto em servidores Windows Server quanto em Ubuntu. Qual linguagem ou ferramenta de configuração você escolheria para manter uma base de código única (ou o mais unificada possível) para gerir ambos?

R: Eu utilizaria a ferramenta Ansible, pois através dela eu poderia criar um único script(playbook) com tasks para as máquinas Windows e outras para máquinas Linux, essas tasks não seriam complexas de se desenvolver, uma vez que o Ansible tem módulos simples para realizar atividades como verificação de disco e status de serviços, formando um script de fácil manutenção. Por fim, a execução do mesmo também seria de forma fácil, uma vez que não necessita da instalação de agents ou algo do tipo nas máquinas em questão.

7. Otimização de Imagem: Um desenvolvedor entregou uma imagem Docker de 2GB para uma aplicação Node.js simples. Isso está deixando o deploy lento. Cite 3 técnicas que você aplicaria no Dockerfile para reduzir drasticamente esse tamanho (ex: Multi-stage build).

R: A 1ª técnica seria utilizar uma imagem base mais leve, ao invés de utilizar imagens padrões com tag “latest”, utilizaria alguma com a tag “slim”, por terem o que preciso e serem mais leves. A 2ª técnica consiste na utilização de Multi-stage build, criando um ou mais stages para compilar/instalar e depois copiar apenas o necessário para o stage final, evitando carregar ferramentas de compilação ou código-fonte desnecessário na imagem final. A 3ª técnica seria colocar um comando no dockerfile para limpar o cache que fica ao executar comandos como o npm install, assim evitando que esse cache desnecessário fique na imagem final.


8. Troubleshooting Kubernetes: Um Pod está em status CrashLoopBackOff. O comando kubectl logs não retorna nada útil porque o container morre antes de escrever no stdout. Que outros comandos ou estratégias você usaria para descobrir por que o container não está subindo?

R: Primeiramente eu tentaria conseguir alguma informação executando o comando kubectl describe nome-pod e olhando na seção events, por exemplo. Caso eu não conseguisse com o comando anterior, eu utilizaria a estratégia de mudar o comando de inicialização no arquivo de deployment para um comando em loop utilizando sleep, algo como "/bin/sh", "-c", "sleep 3600", dessa forma eu conseguiria manter o container em execução, acessá-lo iterativamente com o comando kubectl -it e então verificar dependências ou executar a aplicação manualmente para que eu possa ver algum log ou output. Isso não mataria o container pois o processo principal dele agora seria o comando sleep.

9. Segurança de Rede: Qual a diferença prática entre um Security Group e uma Network ACL (NACL) na AWS? Em qual cenário você precisaria bloquear explicitamente um IP malicioso?

R: Securit group é stateful(se a entrada é liberada, a saída automaticamente também é) e aplicado ao nível de instância(instância EC2, por exemplo), enquanto a NACL é statless(precisa liberar entrada e saída) e aplicada ao nível de uma sub-rede. Para bloquear um IP malicioso, seria a NACL, uma vez que no Security Group só é possível criar regras de permissão, não de bloqueio.

10. Gerenciamento de Custos: Um ambiente de desenvolvimento fica ligado 24/7, mas os devs só trabalham das 9h às 18h. Além de desligar as máquinas (schedule), que modelo de compra de instâncias (On-Demand, Savings Plan, Spot) você recomendaria para os ambientes de Produção vs. Desenvolvimento/CI para otimizar custos? 

R: Para o ambiente de produção eu utilizaria Savings Plan, por ser um ambiente que exige disponibilidade constante e que normalmente é previsível, então seria mais fácil de estipular um valor a ser gasto e se comprometer com ele no Savings Plan. Em eventuais picos de carga eu poderia utilizar instâncias on-demand para complementar as que já tenho no Savings Plan. Para ambientes de desenvolvimento eu utilizaria instâncias spot, pois não são ambientes críticos e permitem interrupções sem impacto crítico, e em eventuais necessidades de maior disponibilidade/criticidade, utilizaria instâncias on-demand.

11. Storage: Diferencie Block Storage (EBS) de Object Storage (S3). Se sua aplicação precisa processar uploads de fotos de usuários e depois servir essas fotos em um site estático, qual você usaria e por quê?

R: O EBS é utilizado para criar um volume de armazenamento e anexá-lo em instâncias do EC2, fazendo com que o for armazenado naquela instância seja persistido, enquanto o S3 é utilizado para armazenar arquivos em buckets de forma independente, não tendo que anexá-los a uma instância ou algo do tipo. Para o cenário da aplicação, eu utilizaria o S3, devido a sua escalabilidade e facilidade de acesso via internet, diferente do EBS, em que isso envolveria mais ações, além do custo menor por parte do S3.

12. IaC State: Por que é considerado uma má prática manter o arquivo de estado do Terraform (terraform.tfstate) na máquina local do engenheiro? Como você resolveria isso em um time de 5 pessoas?

R: Pois dessa forma o tfstate fica inacessível para outras pessoas e não oferece mecanismos de locking para evitar conflitos, dificultando com que elas consigam trabalhar no mesmo código e infraestrutura de forma organizada e coerente. No caso de um time, a melhor solução seria a implementação do remote state, uma feature do terraform que permite com que o state fique armazenado em um local remoto, como o S3 por exemplo, ficando acessível e seguro para que todos possam trabalhar em conjunto.
