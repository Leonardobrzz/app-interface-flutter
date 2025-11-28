# App Interface

Interface Flutter 

## 🎥 Demonstração do Projeto

### [▶️ **CLIQUE AQUI PARA VER O VÍDEO DO PROJETO**](https://flutterprojectinterface.netlify.app/)

---

## Screenshots

<p align="center">
  <img src="image.png" alt="Tela Principal" width="45%">
  <img src="image1.png" alt="Menu Lateral" width="45%">
</p>

## Características

- **Drawer lateral** com logo e menu (Usuários, Grupos, Configurações, Sobre, Mais)
- **Tela inicial** com:
  - Contador de usuários (quantidade)
  - Barra de pesquisa funcional
  - Lista de registros com informações (nome, email, grupo)
  - Botão flutuante para adicionar novos registros

## Como executar

### Primeira vez (apenas uma vez):
```powershell
cd "c:\Users\Leonardo\Downloads\flutter"
& "$env:USERPROFILE\flutter\bin\flutter.bat" pub get
```

### Sempre que for rodar o app:
```powershell
cd "c:\Users\Leonardo\Downloads\flutter"
& "$env:USERPROFILE\flutter\bin\flutter.bat" run -d chrome
```

**Ou se preferir, crie um atalho:**

Crie um arquivo `rodar.bat` na pasta do projeto com:
```batch
@echo off
cd /d "%~dp0"
%USERPROFILE%\flutter\bin\flutter.bat run -d chrome
```

Depois é só clicar duas vezes no arquivo `rodar.bat` para iniciar o app!


## Funcionalidades

- ✅ Pesquisa em tempo real nos registros
- ✅ Interface responsiva
- ✅ Navegação por drawer
- ✅ Lista de registros com cards
- ✅ Contador dinâmico de usuários
