import UIKit

struct SettingsItem {
    let title: String
    let iconName: String
    let iconBackgroundColor: UIColor
    let subTitle: String?
    let isSwitch: Bool
}

class ViewController: UIViewController {
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .insetGrouped)
        tableView.backgroundColor = .black
        return tableView
    }()
    
    private let data: [[SettingsItem]] = [
    [
        SettingsItem(title: "Авиарежим", iconName: "airplane", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: true),
        SettingsItem(title: "Wi-Fi", iconName: "wifi", iconBackgroundColor: .darkGray, subTitle: "WLAN_2.4G", isSwitch: false),
        SettingsItem(title: "Bluetooth", iconName: "bluetooth", iconBackgroundColor: .darkGray, subTitle: "Вкл.", isSwitch: false),
        SettingsItem(title: "Сотовая связь", iconName: "antenna.radiowaves.left.and.right", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: false)
    ],
    [
        SettingsItem(title: "Уведомления", iconName: "bell", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: false),
        SettingsItem(title: "Звук и тактильные сигналы", iconName: "speaker.wave.2", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: false)
    ],
    [
        SettingsItem(title: "Основные", iconName: "gear", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: false),
        SettingsItem(title: "Обновление ПО", iconName: "arrow.up.right.circle", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: false),
        SettingsItem(title: "Универсальный доступ", iconName: "figure.walk", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: false)
    ],
    [
        SettingsItem(title: "Конфиденциальность", iconName: "lock.shield", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: false),
        SettingsItem(title: "Локация", iconName: "location.fill", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: false)
    ],
    [
        SettingsItem(title: "Основные настройки", iconName: "ellipsis.circle", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: false),
        SettingsItem(title: "Сброс настроек", iconName: "arrow.uturn.backward.circle", iconBackgroundColor: .darkGray, subTitle: nil, isSwitch: false)
    ]
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        title = "Настройки"
        view.addSubview(tableView)
        
        tableView.frame = view.bounds
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
    }
}

extension ViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        data.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        data[section].count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let item = data[indexPath.section][indexPath.row]
        let cell = UITableViewCell(style: .value1, reuseIdentifier: "cell")
        
        cell.backgroundColor = .gray
        cell.textLabel?.text = item.title
        cell.detailTextLabel?.text = item.subTitle
        cell.imageView?.image = UIImage(systemName: item.iconName)
        cell.imageView?.tintColor = .white
        cell.imageView?.backgroundColor = item.iconBackgroundColor
        
        if item.isSwitch {
            cell.accessoryView = UISwitch()
        } else {
            cell.accessoryType = .disclosureIndicator
        }
        return cell
    }
}





