# Guia de publicação no GitHub e no Zenodo

## 1. Revise antes de publicar

Abra `docs/METADATA_TO_REVIEW.md` e confirme:

- lista e ordem de todos os autores/criadores;
- ORCID e afiliações;
- DOI do artigo associado;
- agência de fomento e número do projeto, quando aplicável;
- licença;
- título e palavras-chave;
- versões do R e dos pacotes.

O arquivo `Script_Final_ULTRASSOM.R` foi preservado como recebido. Leia também
`docs/REPRODUCIBILITY_NOTES.md`, pois existem trechos exploratórios que impedem
a execução integral automática.

## 2. Crie o repositório no GitHub

Nome sugerido:

`gc-fid-cigarette-authentication`

Descrição sugerida:

`R code, GC-FID peak-list data, and chromatograms supporting chemometric authentication of commercial cigarettes marketed in Brazil.`

Deixe o repositório **público** somente quando tiver certeza de que todos os
arquivos e metadados podem ser divulgados.

### Opção mais simples: navegador

1. Crie um repositório novo no GitHub.
2. Extraia este arquivo ZIP no computador.
3. Em **Add file > Upload files**, envie todo o conteúdo da pasta extraída,
   incluindo os arquivos ocultos `.zenodo.json` e `.gitignore`.
4. Use a mensagem de commit: `Initial archival version`.
5. Confirme o envio para a branch `main`.

### Opção pelo Git Bash

Crie no GitHub um repositório vazio, sem README, licença ou `.gitignore`.
Depois, dentro da pasta extraída:

```bash
git init
git add .
git commit -m "Initial archival version"
git branch -M main
git remote add origin https://github.com/SEU_USUARIO/gc-fid-cigarette-authentication.git
git push -u origin main
```

## 3. Conecte o GitHub ao Zenodo

1. Entre no Zenodo.
2. No menu do perfil, abra **Linked accounts** e conecte sua conta GitHub.
3. No menu do perfil, abra **GitHub**.
4. Clique em **Sync now**.
5. Localize o repositório e ative a chave de integração.

Faça isso **antes** de criar a release.

## 4. Crie a primeira versão

No GitHub:

1. Abra **Releases**.
2. Clique em **Draft a new release**.
3. Crie a tag `v1.0.0`.
4. Use o título `v1.0.0 – Initial archival release`.
5. Cole o conteúdo de `docs/RELEASE_NOTES_v1.0.0.md`.
6. Clique em **Publish release**.

O Zenodo deverá arquivar automaticamente a release e criar o DOI.

## 5. Depois que o DOI for criado

- confira autores, título, licença, palavras-chave e relação com o artigo;
- copie o DOI para o README;
- não substitua silenciosamente arquivos já publicados;
- para alterações futuras, faça uma nova release (`v1.0.1`, `v1.1.0` etc.),
  gerando uma nova versão vinculada no Zenodo.
