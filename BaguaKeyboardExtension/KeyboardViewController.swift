import UIKit

final class KeyboardViewController: UIInputViewController {
    fileprivate enum Trigram: String, CaseIterable {
        case qian = "☰"
        case dui = "☱"
        case li = "☲"
        case zhen = "☳"
        case xun = "☴"
        case kan = "☵"
        case gen = "☶"
        case kun = "☷"

        var title: String {
            switch self {
            case .qian: return "乾"
            case .dui: return "兑"
            case .li: return "离"
            case .zhen: return "震"
            case .xun: return "巽"
            case .kan: return "坎"
            case .gen: return "艮"
            case .kun: return "坤"
            }
        }
    }

    fileprivate struct Hexagram {
        let number: Int
        let name: String

        var symbol: String {
            guard let scalar = UnicodeScalar(0x4DC0 + number - 1) else { return "" }
            return String(Character(scalar))
        }
    }

    private let composer = HexagramComposer()
    private var pendingUpper: Trigram?
    private let statusLabel = UILabel()
    private var trigramButtons: [Trigram: UIButton] = [:]

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        buildKeyboard()
        updateStatus()
    }

    private func buildKeyboard() {
        let root = UIStackView()
        root.axis = .vertical
        root.alignment = .fill
        root.distribution = .fill
        root.spacing = 8
        root.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(root)

        statusLabel.font = .preferredFont(forTextStyle: .footnote)
        statusLabel.textAlignment = .center
        statusLabel.textColor = .secondaryLabel
        statusLabel.adjustsFontForContentSizeCategory = true
        root.addArrangedSubview(statusLabel)

        let rows = [
            Array(Trigram.allCases[0..<4]),
            Array(Trigram.allCases[4..<8])
        ]

        rows.forEach { rowTrigrams in
            let row = UIStackView()
            row.axis = .horizontal
            row.alignment = .fill
            row.distribution = .fillEqually
            row.spacing = 8
            root.addArrangedSubview(row)

            rowTrigrams.forEach { trigram in
                let button = makeTrigramButton(for: trigram)
                trigramButtons[trigram] = button
                row.addArrangedSubview(button)
            }
        }

        let commandRow = UIStackView()
        commandRow.axis = .horizontal
        commandRow.alignment = .fill
        commandRow.distribution = .fillEqually
        commandRow.spacing = 8
        root.addArrangedSubview(commandRow)

        commandRow.addArrangedSubview(makeCommandButton(title: "清", action: #selector(clearPending)))
        commandRow.addArrangedSubview(makeCommandButton(title: "⌫", action: #selector(deleteBackward)))
        commandRow.addArrangedSubview(makeCommandButton(title: "🌐", action: #selector(nextKeyboard)))

        NSLayoutConstraint.activate([
            root.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            root.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -10),
            root.topAnchor.constraint(equalTo: view.topAnchor, constant: 8),
            root.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -8),
            statusLabel.heightAnchor.constraint(greaterThanOrEqualToConstant: 20)
        ])
    }

    private func makeTrigramButton(for trigram: Trigram) -> UIButton {
        let button = UIButton(type: .system)
        button.configuration = .filled()
        button.configuration?.baseBackgroundColor = .secondarySystemFill
        button.configuration?.baseForegroundColor = .label
        button.configuration?.title = "\(trigram.rawValue)\n\(trigram.title)"
        button.configuration?.titleAlignment = .center
        button.titleLabel?.numberOfLines = 2
        button.titleLabel?.font = .systemFont(ofSize: 24, weight: .semibold)
        button.layer.cornerRadius = 8
        button.tag = Trigram.allCases.firstIndex(of: trigram) ?? 0
        button.addTarget(self, action: #selector(tapTrigram(_:)), for: .touchUpInside)
        return button
    }

    private func makeCommandButton(title: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.configuration = .tinted()
        button.configuration?.title = title
        button.configuration?.baseForegroundColor = .label
        button.titleLabel?.font = .systemFont(ofSize: 20, weight: .medium)
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }

    @objc private func tapTrigram(_ sender: UIButton) {
        let trigram = Trigram.allCases[sender.tag]

        if let upper = pendingUpper {
            let hexagram = composer.hexagram(lower: trigram, upper: upper)
            textDocumentProxy.insertText(hexagram.symbol)
            pendingUpper = nil
        } else {
            pendingUpper = trigram
        }

        updateStatus()
    }

    @objc private func clearPending() {
        pendingUpper = nil
        updateStatus()
    }

    @objc private func deleteBackward() {
        if pendingUpper != nil {
            pendingUpper = nil
            updateStatus()
        } else {
            textDocumentProxy.deleteBackward()
        }
    }

    @objc private func nextKeyboard() {
        advanceToNextInputMode()
    }

    private func updateStatus() {
        for (trigram, button) in trigramButtons {
            let selected = trigram == pendingUpper
            button.configuration?.baseBackgroundColor = selected ? .systemYellow : .secondarySystemFill
        }

        if let pendingUpper {
            statusLabel.text = "上卦 \(pendingUpper.rawValue) \(pendingUpper.title) · 请选择下卦"
        } else {
            statusLabel.text = "先选上卦，再选下卦"
        }
    }
}

private struct HexagramComposer {
    private let kingWenByLowerUpper: [KeyboardViewController.Trigram: [KeyboardViewController.Trigram: HexagramEntry]] = [
        .qian: [.qian: .init(1, "乾"), .dui: .init(43, "夬"), .li: .init(14, "大有"), .zhen: .init(34, "大壮"), .xun: .init(9, "小畜"), .kan: .init(5, "需"), .gen: .init(26, "大畜"), .kun: .init(11, "泰")],
        .dui: [.qian: .init(10, "履"), .dui: .init(58, "兑"), .li: .init(38, "睽"), .zhen: .init(54, "归妹"), .xun: .init(61, "中孚"), .kan: .init(60, "节"), .gen: .init(41, "损"), .kun: .init(19, "临")],
        .li: [.qian: .init(13, "同人"), .dui: .init(49, "革"), .li: .init(30, "离"), .zhen: .init(55, "丰"), .xun: .init(37, "家人"), .kan: .init(63, "既济"), .gen: .init(22, "贲"), .kun: .init(36, "明夷")],
        .zhen: [.qian: .init(25, "无妄"), .dui: .init(17, "随"), .li: .init(21, "噬嗑"), .zhen: .init(51, "震"), .xun: .init(42, "益"), .kan: .init(3, "屯"), .gen: .init(27, "颐"), .kun: .init(24, "复")],
        .xun: [.qian: .init(44, "姤"), .dui: .init(28, "大过"), .li: .init(50, "鼎"), .zhen: .init(32, "恒"), .xun: .init(57, "巽"), .kan: .init(48, "井"), .gen: .init(18, "蛊"), .kun: .init(46, "升")],
        .kan: [.qian: .init(6, "讼"), .dui: .init(47, "困"), .li: .init(64, "未济"), .zhen: .init(40, "解"), .xun: .init(59, "涣"), .kan: .init(29, "坎"), .gen: .init(4, "蒙"), .kun: .init(7, "师")],
        .gen: [.qian: .init(33, "遁"), .dui: .init(31, "咸"), .li: .init(56, "旅"), .zhen: .init(62, "小过"), .xun: .init(53, "渐"), .kan: .init(39, "蹇"), .gen: .init(52, "艮"), .kun: .init(15, "谦")],
        .kun: [.qian: .init(12, "否"), .dui: .init(45, "萃"), .li: .init(35, "晋"), .zhen: .init(16, "豫"), .xun: .init(20, "观"), .kan: .init(8, "比"), .gen: .init(23, "剥"), .kun: .init(2, "坤")]
    ]

    func hexagram(lower: KeyboardViewController.Trigram, upper: KeyboardViewController.Trigram) -> KeyboardViewController.Hexagram {
        let entry = kingWenByLowerUpper[lower]?[upper] ?? .init(1, "乾")
        return KeyboardViewController.Hexagram(number: entry.number, name: entry.name)
    }
}

private struct HexagramEntry {
    let number: Int
    let name: String

    init(_ number: Int, _ name: String) {
        self.number = number
        self.name = name
    }
}
