# BlazeDemo - Teste de Estresse

Projeto de teste de performance para o cenário de compra de passagem bem-sucedida no BlazeDemo.

## Pré-requisitos

- **Apache JMeter 5.5+** instalado
- Variável de ambiente `JMETER_HOME` configurada apontando para o diretório do JMeter
- Java 8+ instalado

## Estrutura do Projeto

```
blazedemo-stress/
├── blazedemo-stress-test.jmx    # Plano de teste JMeter
├── load-test.properties         # Configuração do teste de carga
├── spike-test.properties        # Configuração do teste de pico
├── run-load-test.bat            # Script para executar teste de carga
├── run-spike-test.bat           # Script para executar teste de pico
└── README.md                    # Documentação
```

## Configuração

### Variável de Ambiente

Configure a variável `JMETER_HOME`:

```powershell
$env:JMETER_HOME = "C:\caminho\para\apache-jmeter-5.x"
```

Para configuração permanente:
```powershell
[Environment]::SetEnvironmentVariable("JMETER_HOME", "C:\caminho\para\apache-jmeter-5.x", "User")
```

## Execução dos Testes

### Teste de Carga

Simula carga sustentada de 250 RPS por 5 minutos com ramp-up de 30 segundos:

```powershell
.\run-load-test.bat
```

### Teste de Pico

Simula pico de carga com 250 RPS por 2 minutos com ramp-up rápido de 10 segundos:

```powershell
.\run-spike-test.bat
```

### Execução Manual

Você também pode executar diretamente via JMeter:

```powershell
# Teste de Carga
jmeter -n -t blazedemo-stress-test.jmx -q load-test.properties -l results.jtl -e -o reports/load

# Teste de Pico
jmeter -n -t blazedemo-stress-test.jmx -q spike-test.properties -l results.jtl -e -o reports/spike
```

## Cenário de Teste

O teste simula requisições POST para o endpoint de confirmação de compra:

**Endpoint:** `https://www.blazedemo.com/confirmation.php`

**Dados enviados:**
- Nome: Lucas
- Endereço: Rua Arara, 345
- Cidade: Osasco
- Estado: São Paulo
- CEP: 06280-120
- Tipo de cartão: Visa
- Número do cartão: 1234567890
- Validade: 11/2030
- Nome no cartão: Lucas Santos

## Relatório de Execução

> 📄 **Análise detalhada dos resultados está disponível em [ANALISE_RESULTADOS.md](./ANALISE_RESULTADOS.md)**

### Teste de Carga

**Configuração:**
- Usuários virtuais: 250
- Ramp-up: 30 segundos
- Duração: 300 segundos (5 minutos)
- Taxa alvo: 250 RPS

**Resultados Esperados:**
- Throughput: ≥ 250 requisições/segundo
- Tempo de resposta 90th percentil: < 2000ms
- Taxa de erro: < 1%

### Teste de Pico

**Configuração:**
- Usuários virtuais: 250
- Ramp-up: 10 segundos
- Duração: 120 segundos (2 minutos)
- Taxa alvo: 250 RPS

**Resultados Esperados:**
- Throughput: ≥ 250 requisições/segundo durante o pico
- Tempo de resposta 90th percentil: < 2000ms
- Taxa de erro: < 5%
- Sistema deve recuperar-se após o pico

### Métricas Monitoradas

Os relatórios HTML gerados incluem:

1. **Statistics:** Resumo geral das requisições
2. **Response Times Over Time:** Evolução dos tempos de resposta
3. **Throughput:** Taxa de requisições por segundo
4. **Response Time Percentiles:** Percentis 90, 95 e 99
5. **Active Threads Over Time:** Threads ativas durante o teste

## Critério de Aceitação

✅ **250 requisições por segundo** com **tempo de resposta 90th percentil inferior a 2 segundos**

### Validação

Após executar os testes, verifique no relatório HTML:

- **APDEX (Application Performance Index)** deve estar acima de 0.8
- **90th Percentile** na seção "Response Time Percentiles" deve ser < 2000ms
- **Throughput** na seção "Statistics" deve ser ≥ 250/s

## Ajustes e Otimização

### Ajustar Taxa de Requisições

Edite o arquivo `.properties` correspondente e modifique o valor de `target.rps`:

```properties
target.rps=15000  # 15000 req/min = 250 req/s
```

### Ajustar Número de Threads

Para otimizar o uso de recursos:

```properties
threads=250  # Ajuste conforme necessário
```

### Ajustar Duração do Teste

```properties
duration=300  # Tempo em segundos
```

## Considerações Técnicas

### Limitações do BlazeDemo

O BlazeDemo é um site de demonstração que pode ter limitações de capacidade. Os resultados reais dependem de:

- Infraestrutura do servidor BlazeDemo
- Latência de rede
- Recursos da máquina executando o teste

### Otimizações Implementadas

1. **Constant Throughput Timer:** Controla a taxa de requisições para atingir exatamente 250 RPS
2. **HTTP KeepAlive:** Reutiliza conexões TCP para melhor performance
3. **Assertions mínimas:** Apenas validação do código HTTP 200
4. **Dados estáticos:** Evita overhead de geração de dados randômicos

### Recomendações

- Execute os testes em horários de baixo tráfego no site alvo
- Para testes em produção real, considere distribuir a carga usando JMeter em modo distribuído
- Monitore recursos da máquina executando o teste (CPU, memória, rede)
- Use máquina dedicada para testes de alta carga

## Troubleshooting

### JMeter não encontrado

```
ERRO: JMETER_HOME nao configurado
```

**Solução:** Configure a variável de ambiente `JMETER_HOME`

### Erros de conexão

Se houver muitos erros de conexão:

1. Reduza o número de threads
2. Aumente o ramp-up time
3. Verifique a conectividade com o servidor

### Timeout de requisições

Ajuste no arquivo JMX ou via propriedades:

```properties
connect.timeout=10000
response.timeout=10000
```

## Análise de Resultados

Os relatórios são gerados automaticamente em `reports/` com timestamp.

Abra `index.html` no navegador para visualizar:

- Dashboard com métricas principais
- Gráficos de performance ao longo do tempo
- Tabelas estatísticas detalhadas
- Top 5 requisições mais lentas

---

**Desenvolvido para atender os critérios de:**
- 250 RPS com 90th percentil < 2s
- Teste de carga sustentado
- Teste de pico com recuperação

## Autor

Lucas Neves
