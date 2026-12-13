# Desenvolvimento da Escola API

Mantenha o clone no host e execute o SDK .NET, o NuGet, os testes e o Allure no Dev Container. Use a versão do SDK definida em `global.json`. No host, execute os comandos abaixo na raiz do repositório. Dentro do container, use os comandos `dotnet` diretamente.

```sh
devcontainer up --workspace-folder .
devcontainer exec --workspace-folder . dotnet restore Escola.slnx
devcontainer exec --workspace-folder . dotnet format Escola.slnx --verify-no-changes --no-restore
devcontainer exec --workspace-folder . dotnet build Escola.slnx -c Release --no-restore -warnaserror
devcontainer exec --workspace-folder . dotnet test Escola.slnx -c Release --no-build
```

Os testes HTTP usam a API em memória e dispensam o arquivo `.env`. Para executar a API manualmente, siga a seção do Dev Container no README. Preserve o `.env` existente e mantenha chaves, códigos e tokens fora dos logs e do Git.

Execute Docker Compose e os testes que iniciam outros containers no host. O Dev Container não monta o socket do Docker.
