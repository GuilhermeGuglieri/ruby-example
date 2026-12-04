# Ruby Cucumber Tests

Projeto de testes automatizados com Cucumber e Selenium WebDriver. Os cenários testam botões e campos de entrada do [QA Playground](https://playwright-playground.com/).

## Requisitos

- Ruby 3.4
- Bundler
- Chrome ou Firefox instalado para execução local
- Acesso à internet para acessar o QA Playground

## Instalação

Na raiz do projeto, instale as dependências:

```powershell
bundle install
```

## Executar os testes

Execute todos os cenários:

```powershell
bundle exec cucumber
```

Execute somente uma feature:

```powershell
bundle exec cucumber features/buttons.feature
bundle exec cucumber features/inputs.feature
```

## Escolher o navegador

Por padrão, os testes usam Chrome. Para escolher o navegador no PowerShell:

```powershell
$env:BROWSER = 'chrome'
bundle exec cucumber
```

Ou:

```powershell
$env:BROWSER = 'firefox'
bundle exec cucumber
```

Para remover a escolha da sessão atual do PowerShell:

```powershell
Remove-Item Env:BROWSER
```

## Relatório HTML local

Crie a pasta `reports` e execute o Cucumber com os formatters de progresso e HTML:

```powershell
New-Item -ItemType Directory -Force reports
bundle exec cucumber --format progress --format html --out reports/cucumber.html
```

O relatório será salvo em `reports/cucumber.html`.

## GitHub Actions

O workflow em `.github/workflows/cucumber.yml` executa os testes em Chrome e Firefox quando há um push ou pull request. Também pode ser iniciado manualmente pela aba **Actions** do GitHub.

Cada execução publica um relatório HTML como artifact. Para baixá-lo, abra a execução na aba **Actions** e procure a seção **Artifacts**.

## Estrutura do projeto

- `features/buttons.feature`: cenários para os botões.
- `features/inputs.feature`: cenário para o campo de username.
- `features/step_definitions/`: implementações Ruby dos passos Cucumber.
- `features/support/env.rb`: configuração e encerramento do navegador.
- `Gemfile` e `Gemfile.lock`: dependências Ruby.
- `.github/workflows/cucumber.yml`: pipeline de CI.

Os testes dependem da disponibilidade do QA Playground e de uma conexão com a internet.