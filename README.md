# ReminderFramework

Biblioteca de componentes reutilizáveis em UIKit para aplicativos iOS. Oferece botões personalizáveis, checkbox, onboarding e padrões de cores, tipografia e espaçamento para construir interfaces com consistência visual.

## Componentes disponíveis

| Componente | Funcionalidade |
| --- | --- |
| `CustomButton` | Botão com título, cor de fundo e ícone opcional à esquerda ou à direita |
| `ToogleCheckBoxButton` | Checkbox com alternância ao toque e consulta do estado |
| `OnboardingView` | Apresentação de etapas com imagem e texto |
| `Color` | Paleta de cores compartilhada |
| `Typography` | Estilos de fonte |
| `Metric` | Valores padronizados de espaçamento e tamanho |

## Requisitos

- iOS 26.5 ou superior, conforme a configuração atual do pacote.
- Toolchain compatível com Swift Tools 5.9 ou superior.
- UIKit.

## Instalação

Adicione o framework ao seu projeto usando o Swift Package Manager:

1. No Xcode, abra **File > Add Package Dependencies…**.
2. Informe a URL do repositório:

   ```text
   https://github.com/julianosgarbossa/ReminderFramework.git
   ```

3. Selecione a versão ou branch desejada.
4. Adicione o produto `ReminderFramework` ao target do aplicativo.

Nos arquivos que utilizarem os componentes, importe o módulo:

```swift
import UIKit
import ReminderFramework
```

## Uso

Os componentes são criados programaticamente. Ao adicionar botões e checkboxes à interface, configure sua posição e tamanho usando Auto Layout.

### Botão com ação

Crie um `CustomButton` e implemente `CustomButtonDelegate` para receber o toque:

```swift
import UIKit
import ReminderFramework

final class LoginViewController: UIViewController, CustomButtonDelegate {
    private lazy var loginButton: CustomButton = {
        let button = CustomButton(title: "Entrar")
        button.translatesAutoresizingMaskIntoConstraints = false
        button.delegate(delegate: self)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .systemBackground
        view.addSubview(loginButton)

        NSLayoutConstraint.activate([
            loginButton.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: Metric.medium
            ),
            loginButton.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -Metric.medium
            ),
            loginButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            loginButton.heightAnchor.constraint(equalToConstant: Metric.huge)
        ])
    }

    func buttonAction() {
        print("Botão Entrar pressionado")
    }
}
```

O delegate é mantido por referência fraca. No exemplo, o próprio view controller recebe a ação.

### Botão com ícone

Use `.leading` para posicionar o ícone antes do título ou `.trailing` para posicioná-lo depois:

```swift
if let icon = UIImage(systemName: "arrow.right") {
    let button = CustomButton(
        title: "Continuar",
        icon: icon,
        iconPosition: .trailing,
        backgroundColor: Color.primaryBlueBase
    )

    // Adicione o botão à hierarquia e configure suas constraints.
}
```

### Checkbox

O checkbox começa desmarcado e alterna automaticamente de estado ao receber um toque. Dentro de um `UIViewController`, adicione-o à interface:

```swift
private let checkbox = ToogleCheckBoxButton()

override func viewDidLoad() {
    super.viewDidLoad()

    checkbox.translatesAutoresizingMaskIntoConstraints = false
    view.addSubview(checkbox)

    NSLayoutConstraint.activate([
        checkbox.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        checkbox.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        checkbox.widthAnchor.constraint(equalToConstant: Metric.large),
        checkbox.heightAnchor.constraint(equalToConstant: Metric.large)
    ])
}
```

Para consultar o estado, por exemplo ao enviar um formulário:

```swift
let aceitouTermos = checkbox.getIsCheckedState()
```

### Onboarding

Dentro de um `UIViewController`, apresente uma sequência de etapas com imagem e texto:

```swift
let onboarding = OnboardingView()

onboarding.presentOnboarding(
    view: view,
    steps: [
        (
            image: UIImage(systemName: "checkmark.circle"),
            text: "Organize suas tarefas."
        ),
        (
            image: UIImage(systemName: "calendar"),
            text: "Acompanhe seus compromissos."
        )
    ]
)
```

Forneça pelo menos uma etapa. O onboarding ocupa toda a view informada e é removido ao avançar após a última etapa. As imagens são opcionais.

### Padrões visuais

Utilize as constantes públicas para manter a consistência entre as telas:

```swift
let label = UILabel()
label.text = "Minhas tarefas"
label.font = Typography.heading
label.textColor = Color.gray100

let stackView = UIStackView()
stackView.axis = .vertical
stackView.spacing = Metric.regular
```

Estilos de tipografia disponíveis: `heading`, `subHeading`, `input`, `label`, `body` e `tag`.

| Métrica | Valor em pontos |
| --- | --- |
| `Metric.little` | 4 |
| `Metric.tiny` | 8 |
| `Metric.small` | 12 |
| `Metric.regular` | 16 |
| `Metric.medium` | 24 |
| `Metric.large` | 32 |
| `Metric.huge` | 48 |
| `Metric.giant` | 64 |

## Aplicativo de exemplo

O repositório inclui um aplicativo com demonstrações de botões e checkbox.

1. Clone o repositório:

   ```sh
   git clone https://github.com/julianosgarbossa/ReminderFramework.git
   ```

2. Abra `ReminderFramework.xcodeproj` no Xcode.
3. Selecione o scheme `Example`.
4. Execute em um simulador ou dispositivo compatível com os requisitos do projeto.

O código das demonstrações está no diretório [Example](Example/).
