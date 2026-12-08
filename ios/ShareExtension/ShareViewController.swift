import UIKit
import UniformTypeIdentifiers

final class ShareViewController: UIViewController {
    private var sharedURL: URL?
    private let message = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        // No confirmation step: the link is saved and the app opens as soon as a YouTube URL is found.
        view.backgroundColor = .clear
        message.textAlignment = .center
        message.numberOfLines = 0
        message.font = .preferredFont(forTextStyle:.subheadline)
        message.textColor = .secondaryLabel
        message.text = "WordAhead에 추가하는 중…"
        message.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(message)
        NSLayoutConstraint.activate([
            message.leadingAnchor.constraint(equalTo:view.safeAreaLayoutGuide.leadingAnchor,constant:24),
            message.trailingAnchor.constraint(equalTo:view.safeAreaLayoutGuide.trailingAnchor,constant:-24),
            message.centerYAnchor.constraint(equalTo:view.centerYAnchor)
        ])
        findSharedURL()
    }

    private func findSharedURL() {
        let items = extensionContext?.inputItems as? [NSExtensionItem] ?? []
        let providers = items.flatMap{$0.attachments ?? []}
        guard !providers.isEmpty else {showInvalid();return}
        load(from:providers,index:0)
    }

    private func load(from providers:[NSItemProvider],index:Int) {
        guard index < providers.count else {showInvalid();return}
        let provider = providers[index]
        let types = [UTType.url.identifier,UTType.plainText.identifier]
        guard let type = types.first(where:provider.hasItemConformingToTypeIdentifier) else {load(from:providers,index:index+1);return}
        provider.loadItem(forTypeIdentifier:type,options:nil){[weak self] item,_ in
            let candidate = (item as? URL)?.absoluteString ?? (item as? String)
            DispatchQueue.main.async {
                guard let self else{return}
                if let candidate,let url=self.youtubeURL(in:candidate){self.sharedURL=url;self.saveLink()}
                else{self.load(from:providers,index:index+1)}
            }
        }
    }

    private func youtubeURL(in text:String)->URL? {
        let candidates = [text] + (text.matches(of:/https?:\/\/[^\s<>]+/).map{String($0.output)})
        for candidate in candidates {
            guard let url=URLComponents(string:candidate.trimmingCharacters(in:CharacterSet(charactersIn:".,);]"))),
                  ["youtube.com","www.youtube.com","m.youtube.com","youtu.be"].contains(url.host?.lowercased() ?? "") else{continue}
            let id = url.host?.lowercased()=="youtu.be" ? url.path.split(separator:"/").first.map(String.init) : (url.queryItems?.first(where:{$0.name=="v"})?.value ?? url.path.split(separator:"/").last.map(String.init))
            guard let id,id.range(of:"^[A-Za-z0-9_-]{11}$",options:.regularExpression) != nil,let valid=URL(string:candidate) else{continue}
            return valid
        }
        return nil
    }

    private func showInvalid(){message.text="YouTube 동영상 링크를 공유해주세요.";DispatchQueue.main.asyncAfter(deadline:.now()+1.5){[weak self] in self?.extensionContext?.completeRequest(returningItems:nil)}}

    @objc private func saveLink(){
        guard let sharedURL,let defaults=UserDefaults(suiteName:"group.com.addvalue.wordahead") else{showInvalid();return}
        defaults.set(sharedURL.absoluteString,forKey:"pendingYouTubeURL")
        var components=URLComponents(); components.scheme="wordahead"; components.host="open"; components.queryItems=[URLQueryItem(name:"url",value:sharedURL.absoluteString)]
        if let appURL=components.url { openApp(appURL) }
        DispatchQueue.main.asyncAfter(deadline:.now()+0.3){[weak self] in self?.extensionContext?.completeRequest(returningItems:nil)}
    }

    private func openApp(_ url:URL){
        var responder:UIResponder?=self
        while let current=responder {
            if let application=current as? UIApplication { application.open(url,options:[:],completionHandler:nil); return }
            responder=current.next
        }
        extensionContext?.open(url,completionHandler:nil)
    }
}
