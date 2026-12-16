<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI CheckBox 4D Logo" width="280">
</p>

<h1 align="center">FluiCheckBox4D</h1>

<p align="center">
  <strong>Componente moderno e altamente personalizável de caixa de seleção para Delphi VCL, com renderização vetorial em GDI+, cantos arredondados, gradientes e posicionamento flexível do rótulo.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20Anti--Aliasing-blue.svg" alt="GDI+">
  <img src="https://img.shields.io/badge/Dependencies-Zero-brightgreen.svg" alt="Zero Dependencies">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 🌟 Destaques e Recursos

- 🎨 **Renderização em GDI+:** desenho suave, com anti-aliasing e aparência moderna.
- 🔲 **Cantos configuráveis:** ajuste o raio dos cantos da caixa com `Rounding` e o tamanho com `BoxSize`.
- 🌈 **Gradientes:** fundo em degradê nos estados desmarcado e marcado.
- 🏷️ **Posição do rótulo:** à esquerda, à direita, acima ou abaixo da caixa.
- 🖌️ **Cores completas:** borda, fundo (início e fim), estado marcado e cor do símbolo de marcação.

---

## 🖥️ Projeto Demo

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração interativa do FluiCheckBox4D" width="760">
</p>

O repositório inclui uma aplicação VCL interativa em [`demo/`](demo/), no padrão visual **FLUI** (fonte Google Sans e logo oficial):

- Estados desmarcado e marcado.
- As quatro posições do rótulo (`lpLeft`, `lpRight`, `lpTop`, `lpBottom`).
- Variações de cor, formato e gradiente.
- Exibe o evento `OnCheckedChanged` em tempo real.
- Compile `demo/DemoCheckBox.dpr`. A fonte e a logo são carregadas das pastas `fonts-style` e `assets`.

---

## 📋 Propriedades

| Propriedade | Tipo | Descrição |
| --- | --- | --- |
| `Checked` | `Boolean` | Define ou retorna se a caixa está marcada. |
| `Caption` | `string` | Texto associado à caixa de seleção. |
| `LabelPosition` | `TFluiLabelPosition` | Posição do rótulo (`lpLeft`, `lpRight`, `lpTop`, `lpBottom`). |
| `BoxSize` | `Integer` | Tamanho da caixa, em pixels. |
| `Rounding` | `Integer` | Raio dos cantos da caixa. |
| `BorderColor` | `TColor` | Cor da borda da caixa. |
| `UseGradient` | `Boolean` | Ativa o degradê de fundo. |
| `ColorStart` / `ColorEnd` | `TColor` | Cores inicial e final do degradê no estado desmarcado. |
| `ColorCheckedStart` / `ColorCheckedEnd` | `TColor` | Cores inicial e final do degradê no estado marcado. |
| `CheckedColor` | `TColor` | Cor de fundo sólida no estado marcado. |
| `CheckmarkColor` | `TColor` | Cor do símbolo de marcação. |
| `CheckmarkWidth` | `Single` | Espessura do símbolo de marcação. |
| `OnCheckedChanged` | `TNotifyEvent` | Disparado quando o estado `Checked` muda. |

---

## 📦 Instalação

1. Abra o Delphi.
2. Vá em `File > Open...` e selecione `FluiCheckBox4D.dpk`.
3. No Project Manager, clique com o botão direito no pacote e escolha **Install**.
4. O componente aparecerá na categoria **FLUI** da Tool Palette.

Para uso sem instalar o pacote, adicione a pasta `Source` ao Search Path do projeto.

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** testado com o compilador do Delphi 12 Athens.
- **Framework:** VCL puro com GDI+ nativo do Windows.
- **Dependências Externas:** Nenhuma.

---

## 🔗 Componentes Relacionados

- [FluiPanel4D](https://github.com/useflui/FluiPanel4D)
- [FluiToast4D](https://github.com/useflui/FluiToast4D)
- [FluiEdit4D](https://github.com/useflui/FluiEdit4D)

---

## 👤 Autor

Criado por **TheJoaoVitorio**.

---

## 📄 Licença

Este projeto é disponibilizado sob a licença MIT. Sinta-se livre para usar, estudar, modificar e distribuir em projetos pessoais e comerciais.
