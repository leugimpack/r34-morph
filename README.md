# Withered Fexa — Roblox Studio Morph Preview

Projeto de referência para montar uma prévia visual de um personagem no **seu próprio jogo Roblox**, usando Roblox Studio.

## Importante
- Este repositório é um ponto de partida, não um morph pronto/testado.
- Os arquivos `.mesh` precisam ser importados/publicados como assets pelo Roblox Studio e associados a IDs válidos.
- GitHub armazena os arquivos, mas não transforma meshes em assets Roblox.
- Não inclui integração com executores, injeção ou modificação de experiências de terceiros.
- O preview inicial não substitui o rig padrão, não replica para outros jogadores e não contém animações.

## Estrutura
- `assets/`: malhas de referência.
- `src/AssetIds.lua.example`: configuração dos IDs publicados.
- `src/MorphPreview.client.lua`: preview local para testar posicionamento no seu próprio place.

## Como preparar
1. Importe cada malha no Roblox Studio e publique-a como MeshPart/asset conforme o fluxo disponível na sua conta.
2. Copie os IDs publicados para uma cópia de `src/AssetIds.lua.example`, renomeada para `AssetIds.lua`.
3. Coloque os scripts em `StarterPlayer > StarterPlayerScripts` e adapte o preview ao rig do seu jogo.
4. Teste em uma experiência privada antes de publicar.

## Estado
Assets originais recebidos: torso, braço esquerdo/direito e perna esquerda/direita. A compatibilidade, escala e orientação ainda precisam ser validadas no Studio.
