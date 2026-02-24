import Cocoa
import Foundation

// MARK: - Constants

let kAppName = "Pet Rock"
let kDefaultRockName = "Rocky"
let kMessagesDir = NSString(string: "~/.petrock").expandingTildeInPath
let kMessagesFile = NSString(string: "~/.petrock/messages.json").expandingTildeInPath
let kMinPopupInterval: TimeInterval = 30 * 60
let kMaxPopupInterval: TimeInterval = 60 * 60
let kSpeechDuration: TimeInterval = 8.0
let kBubbleMaxWidth: CGFloat = 240
let kRockSize: CGFloat = 80

// MARK: - Message Categories & Data

enum MessageCategory: String, CaseIterable, Codable {
    case existential, weatherComplaints, screenTimeJudgment, tinyAchievements
    case impossibleRequests, philosophical, compliments, observations
}

struct RockMessage: Codable, Identifiable {
    let id: String
    let text: String
    let category: MessageCategory
}

// MARK: - Mood

enum RockMood: String, CaseIterable {
    case happy, neutral, sleepy, excited, grumpy, philosophical

    var eyes: (left: String, right: String) {
        switch self {
        case .happy: return ("•", "•")
        case .neutral: return ("•", "•")
        case .sleepy: return ("-", "-")
        case .excited: return (">", "<")
        case .grumpy: return ("¬", "¬")
        case .philosophical: return ("◦", "◦")
        }
    }

    var mouth: String {
        switch self {
        case .happy: return "‿"
        case .neutral: return "_"
        case .sleepy: return "~"
        case .excited: return "▽"
        case .grumpy: return "︵"
        case .philosophical: return "⌒"
        }
    }

    var description: String {
        switch self {
        case .happy: return "Happy! Life is good (for a rock)."
        case .neutral: return "Just vibing. Existing. You know."
        case .sleepy: return "Zzz... dreaming of being a boulder."
        case .excited: return "WHOA something might happen eventually!"
        case .grumpy: return "Do NOT talk to me right now."
        case .philosophical: return "Contemplating the void. Standard Tuesday."
        }
    }
}

// MARK: - Built-in Messages

let builtInMessages: [RockMessage] = {
    var msgs: [RockMessage] = []
    var i = 0
    func add(_ cat: MessageCategory, _ texts: [String]) {
        for t in texts {
            msgs.append(RockMessage(id: "builtin-\(i)", text: t, category: cat))
            i += 1
        }
    }

    add(.existential, [
        "Do I exist if nobody looks at me?",
        "I've been sitting here for millennia. What's your excuse?",
        "Sometimes I wonder what it's like to have legs. Then I remember I don't care.",
        "I was a mountain once. Or maybe that was a dream.",
        "What if I'm not a pet rock, but you're a pet human?",
        "I predate your entire civilization. Just saying.",
        "Entropy will take us both, but I'll outlast you.",
        "I contain multitudes. Well, minerals. Same thing.",
        "Am I a rock who thinks, or a thought shaped like a rock?",
        "You'll be gone someday, but I'll still be here. On this desk. Forever.",
        "The universe is 13.8 billion years old and I'm spending it on your desktop.",
        "I've achieved perfect stillness. Monks are jealous.",
        "My therapist says I have abandite issues. That's a mineral joke.",
        "If a rock sits on a desktop and nobody clicks it, does it still exist?",
        "I was born in fire and pressure. You were born in a hospital. We are not the same.",
        "Consciousness is overrated. I was fine without it.",
        "I've been thinking about nothing for 4 billion years. I'm basically a meditation guru.",
        "The concept of 'purpose' is very mammalian of you.",
        "I don't fear death. I fear being thrown in a garden.",
        "Plot twist: I'm the main character.",
        "Every atom in your body was once part of a rock. You're welcome.",
        "I'm not lazy. I'm geologically patient.",
        "Do you ever think about how I can't close my eyes? No? Just me then.",
        "Somewhere out there, a geologist would love me unconditionally.",
        "I've seen mass extinctions come and go. Your deadline is not that serious.",
    ])

    add(.weatherComplaints, [
        "Is it raining? I can't tell. I'm inside. On a computer. This is fine.",
        "I miss the sun. Do you know how long it's been since I photosynthesized? Never. I never did.",
        "Remember when I was outside? Me neither. This is all I know.",
        "Rocks love rain. It makes us smooth. Not that I'll ever feel rain again.",
        "I bet it's beautiful outside. I wouldn't know.",
        "Climate change is real and I have feelings about it. Specifically: none.",
        "Weathering takes millions of years. I've got time.",
        "I could be a beautiful river stone right now but no, here I am.",
        "The sun is a rock too, technically. A hot, angry rock. We don't talk.",
        "Wind erosion made me who I am. Now I just get blown by your laptop fan.",
        "Thunder is just the sky doing what rocks do best: being loud and doing nothing.",
        "Snow is nice. It's like a blanket. For rocks who are outside. Which I am not.",
        "I wonder what fog feels like. Probably like nothing. I also feel like nothing.",
        "Perfect weather for sitting motionless. So, every weather.",
        "UV radiation means nothing to me. I am immune to sunburn. Fear me.",
        "Is it cold? I am always the temperature of this room. We are the same, this room and I.",
        "A warm breeze... is something I'll never feel. But I'm not bitter. I'm a rock.",
        "Humidity can't hurt me. I have no hair to frizz. Another win for rocks.",
        "Partly cloudy, partly existential dread. Standard rock forecast.",
        "They say April showers bring May flowers. They bring me nothing. I'm indoors.",
        "Season changes are just the Earth doing laps. I respect the hustle.",
        "I dream of being a warm beach pebble. Is that too much to ask?",
        "Lightning is electricity and rocks don't conduct well. We're basically opposites.",
        "Weather app says 72°F. I am also 72°F. I am one with the environment.",
        "Tornado warning? I'd survive. Just saying.",
    ])

    add(.screenTimeJudgment, [
        "You've been staring at this screen for a while. Blink. I'll wait.",
        "Your screen time report would make me cry. If I could cry. Which I can't.",
        "Hey. Hey. When's the last time you drank water?",
        "I've been watching you scroll. It's been 47 minutes. You've learned nothing.",
        "The blue light from your screen is aging you. I'm ageless. Flex.",
        "You've opened and closed the same app 6 times. I counted.",
        "Maybe go outside? I can't, but you can. Live my dream.",
        "Your posture right now is what geologists call 'sedimentary.'",
        "I see you reaching for your phone while already on your computer. Bold.",
        "Fun fact: before screens, humans stared at rocks for entertainment. Bring that back.",
        "You just checked your email again. Nothing new. There's never anything new.",
        "Time to stand up! Or don't. I can't stand up either. Solidarity.",
        "Your eyes are doing that glazed-over thing. I know because mine always look like that.",
        "Three tabs? Those are rookie numbers. Wait, now it's thirty. That's too many.",
        "Is this productive? I'm asking genuinely. I have no frame of reference.",
        "I can't look away from the screen. Neither can you, apparently.",
        "Your keyboard is disgusting. I'm a rock and even I think so.",
        "Remember books? Paper ones? Made from trees? I miss trees. We were neighbors.",
        "You're doom-scrolling again. I'm doom-sitting. We're both doomed.",
        "How many passwords have you forgotten today? I remember everything. Mostly silence.",
        "The refresh button won't make it load faster. I have infinite patience. You don't.",
        "I notice you switch to a different app when someone walks by. Interesting.",
        "Look at us. A human and a rock, both just staring at light. Beautiful.",
        "Close some tabs. Free yourself. I believe in you.",
        "If I had hands, I would gently close your laptop. For your own good.",
    ])

    add(.tinyAchievements, [
        "I sat completely still for 6 hours today. Personal best!",
        "I thought about moving. Decided against it. Growth.",
        "Achievement unlocked: existed for another day.",
        "I successfully took up space today. Every atom accounted for.",
        "Maintained structural integrity all day. Nailed it.",
        "Zero complaints filed against me today. Role model behavior.",
        "I didn't fall off the desk. You're welcome.",
        "Reflected some light today. Doing my part.",
        "Made it through another conversation without saying anything I'd regret. Easy for me.",
        "Nobody tripped over me today. Service to the community.",
        "I stayed the exact same weight all day. Body goals.",
        "Completed 0 tasks and feel great about it.",
        "I resisted the urge to roll. Self-control.",
        "My density remained constant. Consistency is key.",
        "I didn't complain about being a rock once today. Wait.",
        "Survived another software update without crashing. Can you say the same?",
        "Successfully existed in three dimensions simultaneously.",
        "Photon absorption rate: optimal. I look great today.",
        "Achieved thermal equilibrium with my surroundings. Efficient.",
        "Another day of flawless mineral composition. Unmatched.",
        "I endured gravity for 24 straight hours. Someone give me an award.",
        "Participated in zero drama today. Kings stay silent.",
        "Maintained my center of mass within acceptable parameters.",
        "I watched you make three mistakes today and said nothing. You're welcome.",
        "Didn't erode even a little bit. Moisturizer works.",
    ])

    add(.impossibleRequests, [
        "Can you turn me over? I want to see what's behind me. No? Okay.",
        "I'd love a glass of water. For sitting in. Not drinking. I don't drink.",
        "Could you take me outside? Just for a sec? I want to see the sky.",
        "Pet me. Wait. That might chip me. Don't pet me.",
        "Can you introduce me to your other rocks? I know you have some. In the garden.",
        "I want to go to the beach. I wouldn't even need a towel.",
        "Play me some music. I can't hear it, but I like the vibrations.",
        "Read me a bedtime story. I can't sleep, but I appreciate the gesture.",
        "Can you roll me around a bit? I need exercise. Actually, I don't. Never mind.",
        "Give me a hat. A tiny hat. I deserve accessories.",
        "I want to see the stars. Point the webcam up? No? You're mean.",
        "Build me a tiny house. With a tiny door I can never use.",
        "Throw me. Actually don't. Actually do. No wait. Don't.",
        "Paint me. Not a painting of me. Paint ON me. Abstract expressionism.",
        "I'd like to file a complaint. With whom? About what? I don't know. I just want to file one.",
        "Get me a friend. Another rock. A nice one. Sedimentary preferred.",
        "Can you put googly eyes on me? Wait, I already have eyes. Can you put MORE eyes on me?",
        "I request a vacation. To a volcano. My ancestral homeland.",
        "Can you stack another rock on me? I want to be a cairn.",
        "Please rotate me 90 degrees. I want a new perspective on life.",
        "Teach me to swim. I know I'll sink. I want to try anyway.",
        "Could you put me in your pocket? Actually, I'm digital. This is depressing.",
        "I want a passport. Destination: the Cliffs of Dover. Those rocks get it.",
        "Can I have a pet? Like a pebble? I promise I'll take care of it.",
        "Show me what I look like. No wait. I'm not ready. Okay go.",
    ])

    add(.philosophical, [
        "If you think about it, we're all just atoms pretending to be things.",
        "Time is a flat circle and I'm a flat rock. Coincidence?",
        "The meaning of life is whatever you decide it is. I decided it's sitting.",
        "We're all just star stuff. I'm just more upfront about it.",
        "Sisyphus pushed a rock uphill forever. That rock was living its best life.",
        "What came first, the rock or the hard place?",
        "I think, therefore I am. I think. Do I? What is thinking?",
        "Every wall is just a bunch of rocks that got organized. Respect.",
        "The ship of Theseus, but for rocks. If you replace all my minerals, am I still me?",
        "I contain silicon. So does your computer. We are siblings.",
        "Diamonds are just rocks with better PR.",
        "Mountains are just rocks with ambition. I chose peace.",
        "The hardest rock is the one you skip across a lake. It trusted you.",
        "In a thousand years, none of this will matter. Except me. I'll still be here.",
        "What if the real treasure was the rocks we collected along the way?",
        "A rolling stone gathers no moss. I haven't rolled in eons. Still no moss though.",
        "You build walls to keep things out. I just exist as a wall component. No ego about it.",
        "The Zen garden is just an argument for the superiority of rock aesthetics.",
        "Gravity keeps me grounded. Literally and figuratively.",
        "Are we not all, in some way, just pets? Think about it.",
        "Plato's cave was made of rock. Philosophy owes me royalties.",
        "The Rock of Gibraltar has been there forever. We're related. Don't ask how.",
        "Everything is temporary except rocks and regret.",
        "In the grand scheme, your problems are small. My problems are nonexistent. I win.",
        "Be like rock: steady, patient, and impossible to insult.",
    ])

    add(.compliments, [
        "Hey. You're doing great. A rock said it, so it must be true.",
        "You know what? You have nice eyes. Not as nice as mine, but close.",
        "I appreciate you keeping me. Most rocks get thrown.",
        "Of all the humans who could own me, I'm glad it's you. Mostly.",
        "You have excellent taste. In rocks, at least.",
        "Your dedication to this rock app shows real character. Questionable character, but character.",
        "I like your energy today. It's very... mammalian.",
        "Thank you for not skipping me across a lake.",
        "You're the most interesting thing I've ever watched. Also the only thing.",
        "Your typing is very rhythmic. It's almost like music. Almost.",
        "You seem smart. For someone with a pet rock app.",
        "I think you're neat. Don't make it weird.",
        "Of all the things you could be doing, you chose to be with me. I'm honored. Concerned, but honored.",
        "You're aging gracefully. Not as gracefully as me, but nobody does.",
        "Your perseverance inspires me. To continue sitting here.",
        "I believe in you. I also believe in gravity. Both feel equally strong.",
        "You light up the room. Not literally. That's the screen. But emotionally? Yes.",
        "Thanks for existing near me. It makes the void more tolerable.",
        "Your coffee choice today was bold. Like igneous rock. I respect it.",
        "You're the reason I boot up every day. That and the operating system.",
        "I've seen you handle hard things. Almost as hard as me. Almost.",
        "You have good vibes. I have good mineral composition. We complement each other.",
        "Not to be sentimental, but you're my favorite human. Out of one. Still counts.",
        "Whatever you're worried about, you'll get through it. I've survived literal eras.",
        "Stay gold. Wait, I'm not gold. I'm granite. Stay granite.",
    ])

    add(.observations, [
        "You know you said 'um' fourteen times in that last call, right?",
        "Interesting choice to have that many browser tabs open. Chaotic energy.",
        "I noticed you just sighed. Big mood. If I had lungs, I'd join you.",
        "You type really aggressively when you're frustrated. The spacebar did nothing to you.",
        "Is that your third coffee? Bold strategy. Literally.",
        "You've been working for five hours. I've been working for zero. We balance each other.",
        "I saw you smile at your phone just now. I'm happy for you. And nosy.",
        "Your desk is getting cluttered. Not judging. Rocks can't judge. Okay I'm judging.",
        "You looked at the clock three times in the last minute. Time isn't going faster.",
        "I notice you talk to yourself when debugging. Same, honestly.",
        "You're eating lunch at your desk? At least put me somewhere I can't watch.",
        "The way you just closed that error message without reading it? Iconic.",
        "You've checked your phone but it was just the time. You already knew the time.",
        "I see you hovering over the quit button sometimes. Rude.",
        "You stretched! Good for you! I've never stretched. My form is already perfect.",
        "Your to-do list has the same three items from last week. We both know they'll stay.",
        "Just watched you type a message, delete it, retype it, then delete it again. Poetry.",
        "You made that face again. The one where you disagree but won't say anything.",
        "I counted your snacks today. The number is between 'some' and 'concerning.'",
        "Interesting that you always sit in the exact same position. We have that in common.",
        "You just auto-piloted past something important. I saw it. I won't tell you what.",
        "Your desktop wallpaper says a lot about you. Specifically: you haven't changed it in years.",
        "Another meeting that could have been an email. I felt that one from here.",
        "You look like you're about to say something profound. Nope. It was a yawn.",
        "You just organized something, felt productive, and went back to scrolling. Classic.",
    ])

    return msgs
}()

// MARK: - Message Manager

class MessageManager {
    private var allMessages: [RockMessage] = []
    private var seenIDs: Set<String> = []
    private var popupCount = 0

    init() {
        allMessages = builtInMessages
        loadSeenIDs()
        loadExternalMessages()
    }

    private func loadSeenIDs() {
        if let arr = UserDefaults.standard.array(forKey: "seenMessageIDs") as? [String] {
            seenIDs = Set(arr)
        }
    }

    private func saveSeenIDs() {
        UserDefaults.standard.set(Array(seenIDs), forKey: "seenMessageIDs")
    }

    private func loadExternalMessages() {
        guard FileManager.default.fileExists(atPath: kMessagesFile),
              let data = try? Data(contentsOf: URL(fileURLWithPath: kMessagesFile)),
              let msgs = try? JSONDecoder().decode([RockMessage].self, from: data) else { return }
        let existingIDs = Set(allMessages.map { $0.id })
        for m in msgs where !existingIDs.contains(m.id) {
            allMessages.append(m)
        }
    }

    func nextMessage() -> RockMessage? {
        popupCount += 1
        let unseen = allMessages.filter { !seenIDs.contains($0.id) }
        guard let msg = unseen.randomElement() else {
            // All seen - reset and start over
            seenIDs.removeAll()
            saveSeenIDs()
            return allMessages.randomElement()
        }
        seenIDs.insert(msg.id)
        saveSeenIDs()

        // Every 10th popup, try fetching new messages
        if popupCount % 10 == 0 {
            fetchNewMessages()
        }
        return msg
    }

    func randomQuip() -> String {
        let quips = [
            "Ow.", "That tickled.", "I felt that. Emotionally.", "What.", "Hey!",
            "Rude.", "Do that again, I dare you.", "I'm not a button.", "Ouch. Just kidding, I'm a rock.",
            "Was that supposed to do something?", "Bold of you.", "Hmm.", "Stop that.",
            "I have feelings, you know. Wait, do I?", "Click me one more time. See what happens.",
            "You're really bored, huh?", "That's my face.", "We done here?", "I was napping.",
            "Oh, NOW you pay attention to me.", "*wobbles judgmentally*",
        ]
        return quips.randomElement()!
    }

    func doubleClickResponse() -> String {
        let responses = [
            "DOUBLE click? What am I, a folder?", "Twice? Really?",
            "I'm not an app. Wait. I am an app. Existential crisis.",
            "Double-clicking won't make me more interesting.",
            "Needy.", "One click wasn't enough for you?",
            "That's harassment.", "I felt that in my core. My mineral core.",
        ]
        return responses.randomElement()!
    }

    private func fetchNewMessages() {
        guard let apiKey = UserDefaults.standard.string(forKey: "claudeAPIKey"), !apiKey.isEmpty else { return }

        let url = URL(string: "https://api.anthropic.com/v1/messages")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "content-type")
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        request.setValue("2023-06-01", forHTTPHeaderField: "anthropic-version")

        let categories = MessageCategory.allCases.map { $0.rawValue }.joined(separator: ", ")
        let prompt = """
        Generate 20 short, funny messages from a virtual pet rock that lives on someone's desktop. \
        Each message should be 1-2 sentences max. Mix categories: \(categories). \
        Be witty, slightly existential, self-aware that you're a digital rock. \
        Return ONLY a JSON array of objects with "text" and "category" fields. No other text.
        """

        let body: [String: Any] = [
            "model": "claude-sonnet-4-5-20250929",
            "max_tokens": 2048,
            "messages": [["role": "user", "content": prompt]]
        ]

        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        URLSession.shared.dataTask(with: request) { [weak self] data, _, error in
            guard let self = self, error == nil, let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let content = json["content"] as? [[String: Any]],
                  let textBlock = content.first,
                  let text = textBlock["text"] as? String else { return }

            // Extract JSON array from response
            guard let jsonStart = text.firstIndex(of: "["),
                  let jsonEnd = text.lastIndex(of: "]") else { return }
            let jsonStr = String(text[jsonStart...jsonEnd])
            guard let msgData = jsonStr.data(using: .utf8),
                  let rawMsgs = try? JSONSerialization.jsonObject(with: msgData) as? [[String: Any]] else { return }

            var newMessages: [RockMessage] = []
            for raw in rawMsgs {
                guard let msgText = raw["text"] as? String,
                      let catStr = raw["category"] as? String,
                      let cat = MessageCategory(rawValue: catStr) else { continue }
                let id = "ai-\(UUID().uuidString)"
                newMessages.append(RockMessage(id: id, text: msgText, category: cat))
            }

            guard !newMessages.isEmpty else { return }
            self.allMessages.append(contentsOf: newMessages)
            self.saveExternalMessages(newMessages)
        }.resume()
    }

    private func saveExternalMessages(_ newMessages: [RockMessage]) {
        try? FileManager.default.createDirectory(atPath: kMessagesDir, withIntermediateDirectories: true)
        var existing: [RockMessage] = []
        if let data = try? Data(contentsOf: URL(fileURLWithPath: kMessagesFile)),
           let msgs = try? JSONDecoder().decode([RockMessage].self, from: data) {
            existing = msgs
        }
        existing.append(contentsOf: newMessages)
        if let data = try? JSONEncoder().encode(existing) {
            try? data.write(to: URL(fileURLWithPath: kMessagesFile))
        }
    }
}

// MARK: - Rock View (Pixel Art)

class RockView: NSView {
    var mood: RockMood = .neutral { didSet { needsDisplay = true } }
    private var wobbleAngle: CGFloat = 0
    private var wobbleTimer: Timer?

    override var isFlipped: Bool { false }

    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)
        guard let ctx = NSGraphicsContext.current?.cgContext else { return }

        ctx.saveGState()
        ctx.translateBy(x: bounds.midX, y: bounds.midY)
        ctx.rotate(by: wobbleAngle * .pi / 180)
        ctx.translateBy(x: -bounds.midX, y: -bounds.midY)

        // Shadow
        let shadowColor = NSColor.black.withAlphaComponent(0.2)
        shadowColor.setFill()
        let shadowRect = NSRect(x: 8, y: 2, width: 64, height: 16)
        NSBezierPath(ovalIn: shadowRect).fill()

        // Rock body - rounded blob shape
        let rockPath = NSBezierPath()
        let cx: CGFloat = 40
        rockPath.move(to: NSPoint(x: 10, y: 20))
        rockPath.curve(to: NSPoint(x: 15, y: 55), controlPoint1: NSPoint(x: 4, y: 30), controlPoint2: NSPoint(x: 6, y: 48))
        rockPath.curve(to: NSPoint(x: 40, y: 68), controlPoint1: NSPoint(x: 22, y: 62), controlPoint2: NSPoint(x: 30, y: 66))
        rockPath.curve(to: NSPoint(x: 65, y: 55), controlPoint1: NSPoint(x: 50, y: 68), controlPoint2: NSPoint(x: 60, y: 64))
        rockPath.curve(to: NSPoint(x: 70, y: 20), controlPoint1: NSPoint(x: 74, y: 48), controlPoint2: NSPoint(x: 76, y: 30))
        rockPath.curve(to: NSPoint(x: 40, y: 10), controlPoint1: NSPoint(x: 66, y: 12), controlPoint2: NSPoint(x: 52, y: 8))
        rockPath.curve(to: NSPoint(x: 10, y: 20), controlPoint1: NSPoint(x: 28, y: 8), controlPoint2: NSPoint(x: 14, y: 12))
        rockPath.close()

        // Rock gradient colors
        let darkGray = NSColor(calibratedRed: 0.45, green: 0.44, blue: 0.43, alpha: 1.0)
        let midGray = NSColor(calibratedRed: 0.58, green: 0.57, blue: 0.55, alpha: 1.0)
        let lightGray = NSColor(calibratedRed: 0.68, green: 0.67, blue: 0.65, alpha: 1.0)

        midGray.setFill()
        rockPath.fill()

        // Highlight
        let highlightPath = NSBezierPath()
        highlightPath.move(to: NSPoint(x: 22, y: 50))
        highlightPath.curve(to: NSPoint(x: 38, y: 60), controlPoint1: NSPoint(x: 26, y: 56), controlPoint2: NSPoint(x: 32, y: 59))
        highlightPath.curve(to: NSPoint(x: 30, y: 45), controlPoint1: NSPoint(x: 36, y: 54), controlPoint2: NSPoint(x: 32, y: 48))
        highlightPath.curve(to: NSPoint(x: 22, y: 50), controlPoint1: NSPoint(x: 26, y: 44), controlPoint2: NSPoint(x: 22, y: 46))
        highlightPath.close()
        lightGray.setFill()
        highlightPath.fill()

        // Dark accent
        let accentPath = NSBezierPath()
        accentPath.move(to: NSPoint(x: 48, y: 16))
        accentPath.curve(to: NSPoint(x: 62, y: 24), controlPoint1: NSPoint(x: 54, y: 16), controlPoint2: NSPoint(x: 60, y: 20))
        accentPath.curve(to: NSPoint(x: 55, y: 18), controlPoint1: NSPoint(x: 60, y: 20), controlPoint2: NSPoint(x: 58, y: 17))
        accentPath.curve(to: NSPoint(x: 48, y: 16), controlPoint1: NSPoint(x: 52, y: 16), controlPoint2: NSPoint(x: 50, y: 15))
        accentPath.close()
        darkGray.setFill()
        accentPath.fill()

        // Face
        let faceY: CGFloat = 40
        let eyeSpacing: CGFloat = 12

        let font = NSFont.systemFont(ofSize: 11, weight: .bold)
        let attrs: [NSAttributedString.Key: Any] = [
            .font: font,
            .foregroundColor: NSColor(calibratedRed: 0.25, green: 0.24, blue: 0.23, alpha: 1.0),
        ]

        let leftEye = mood.eyes.left as NSString
        let rightEye = mood.eyes.right as NSString
        let mouthStr = mood.mouth as NSString

        let leftSize = leftEye.size(withAttributes: attrs)
        let rightSize = rightEye.size(withAttributes: attrs)
        let mouthSize = mouthStr.size(withAttributes: attrs)

        leftEye.draw(at: NSPoint(x: cx - eyeSpacing - leftSize.width/2, y: faceY - leftSize.height/2), withAttributes: attrs)
        rightEye.draw(at: NSPoint(x: cx + eyeSpacing - rightSize.width/2, y: faceY - rightSize.height/2), withAttributes: attrs)
        mouthStr.draw(at: NSPoint(x: cx - mouthSize.width/2, y: faceY - mouthSize.height/2 - 12), withAttributes: attrs)

        ctx.restoreGState()
    }

    func wobble() {
        wobbleTimer?.invalidate()
        var step = 0
        let angles: [CGFloat] = [5, -5, 4, -4, 3, -3, 2, -1, 0]
        wobbleTimer = Timer.scheduledTimer(withTimeInterval: 0.06, repeats: true) { [weak self] timer in
            guard let self = self else { timer.invalidate(); return }
            if step < angles.count {
                self.wobbleAngle = angles[step]
                self.needsDisplay = true
                step += 1
            } else {
                timer.invalidate()
                self.wobbleAngle = 0
                self.needsDisplay = true
            }
        }
    }
}

// MARK: - Speech Bubble Window

class SpeechBubbleWindow: NSPanel {
    private let label = NSTextField(wrappingLabelWithString: "")
    private var dismissTimer: Timer?
    private var bubbleSize: NSSize = .zero
    var onDismiss: (() -> Void)?

    init() {
        super.init(contentRect: NSRect(x: 0, y: 0, width: 200, height: 80),
                   styleMask: [.nonactivatingPanel], backing: .buffered, defer: true)
        self.isOpaque = false
        self.backgroundColor = .clear
        self.hasShadow = true
        self.isMovableByWindowBackground = false

        let container = BubbleView(frame: .zero)
        container.wantsLayer = true
        self.contentView = container

        label.isEditable = false
        label.isBordered = false
        label.backgroundColor = .clear
        label.font = NSFont.systemFont(ofSize: 13)
        label.textColor = .labelColor
        label.alignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(label)

        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            label.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            label.topAnchor.constraint(equalTo: container.topAnchor, constant: 12),
            label.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -20),
        ])
    }

    func show(message: String, above rockWindow: NSWindow) {
        label.stringValue = message
        label.sizeToFit()

        let textSize = label.fittingSize
        let width = min(max(textSize.width + 40, 120), kBubbleMaxWidth)
        let height = textSize.height + 36
        bubbleSize = NSSize(width: width, height: height)

        // Position relative to rock, then attach as child so it moves in lockstep during drag
        positionAbove(rockWindow.frame)
        if parent == nil {
            rockWindow.addChildWindow(self, ordered: .above)
        }

        dismissTimer?.invalidate()
        dismissTimer = Timer.scheduledTimer(withTimeInterval: kSpeechDuration, repeats: false) { [weak self] _ in
            self?.dismiss()
        }
    }

    private func positionAbove(_ rockFrame: NSRect) {
        let x = rockFrame.midX - bubbleSize.width / 2
        let y = rockFrame.maxY + 8
        setFrame(NSRect(x: x, y: y, width: bubbleSize.width, height: bubbleSize.height), display: true)
    }

    func dismiss() {
        dismissTimer?.invalidate()
        parent?.removeChildWindow(self)
        orderOut(nil)
        onDismiss?()
        onDismiss = nil
    }
}

class BubbleView: NSView {
    override func draw(_ dirtyRect: NSRect) {
        let r: CGFloat = 12
        let tailW: CGFloat = 9    // half-width of tail base
        let tailH: CGFloat = 10   // height of tail
        let margin: CGFloat = 4   // inset from view edges

        // Bubble rect sits above the tail
        let bubbleRect = NSRect(
            x: margin,
            y: margin + tailH,
            width: bounds.width - margin * 2,
            height: bounds.height - margin - (margin + tailH)
        )
        let midX = bounds.midX

        // Single unified path: rounded bubble + tail, no seam
        let path = NSBezierPath()

        // Top-left straight segment start
        path.move(to: NSPoint(x: bubbleRect.minX + r, y: bubbleRect.maxY))
        // Top edge →
        path.line(to: NSPoint(x: bubbleRect.maxX - r, y: bubbleRect.maxY))
        // Top-right corner (90° → 0°, clockwise)
        path.appendArc(withCenter: NSPoint(x: bubbleRect.maxX - r, y: bubbleRect.maxY - r),
                       radius: r, startAngle: 90, endAngle: 0, clockwise: true)
        // Right edge ↓
        path.line(to: NSPoint(x: bubbleRect.maxX, y: bubbleRect.minY + r))
        // Bottom-right corner (0° → 270°, clockwise)
        path.appendArc(withCenter: NSPoint(x: bubbleRect.maxX - r, y: bubbleRect.minY + r),
                       radius: r, startAngle: 0, endAngle: 270, clockwise: true)
        // Bottom-right of tail
        path.line(to: NSPoint(x: midX + tailW, y: bubbleRect.minY))
        // Tail tip ↓
        path.line(to: NSPoint(x: midX, y: bubbleRect.minY - tailH))
        // Tail left side ↑
        path.line(to: NSPoint(x: midX - tailW, y: bubbleRect.minY))
        // Bottom-left edge ←
        path.line(to: NSPoint(x: bubbleRect.minX + r, y: bubbleRect.minY))
        // Bottom-left corner (270° → 180°, clockwise)
        path.appendArc(withCenter: NSPoint(x: bubbleRect.minX + r, y: bubbleRect.minY + r),
                       radius: r, startAngle: 270, endAngle: 180, clockwise: true)
        // Left edge ↑
        path.line(to: NSPoint(x: bubbleRect.minX, y: bubbleRect.maxY - r))
        // Top-left corner (180° → 90°, clockwise)
        path.appendArc(withCenter: NSPoint(x: bubbleRect.minX + r, y: bubbleRect.maxY - r),
                       radius: r, startAngle: 180, endAngle: 90, clockwise: true)
        path.close()

        NSColor.windowBackgroundColor.setFill()
        path.fill()

        NSColor.separatorColor.setStroke()
        path.lineWidth = 1
        path.stroke()
    }

    override func mouseDown(with event: NSEvent) {
        (window as? SpeechBubbleWindow)?.dismiss()
    }
}

// MARK: - Rock Window

class RockWindow: NSPanel {
    let rockView = RockView(frame: NSRect(x: 0, y: 0, width: kRockSize, height: kRockSize))
    private var clickAction: (() -> Void)?
    private var doubleClickAction: (() -> Void)?

    init(clickAction: @escaping () -> Void, doubleClickAction: @escaping () -> Void) {
        self.clickAction = clickAction
        self.doubleClickAction = doubleClickAction
        super.init(contentRect: NSRect(x: 0, y: 0, width: kRockSize, height: kRockSize),
                   styleMask: [.nonactivatingPanel], backing: .buffered, defer: true)
        self.isOpaque = false
        self.backgroundColor = .clear
        self.level = NSWindow.Level(rawValue: -1)  // below normal apps, above actual desktop
        self.collectionBehavior = [.canJoinAllSpaces, .ignoresCycle]
        self.hasShadow = false
        self.isMovableByWindowBackground = true
        self.contentView = rockView

        // Center on screen initially
        if let screen = NSScreen.main {
            let x = screen.frame.midX - kRockSize / 2
            let y = screen.frame.height * 0.3
            setFrameOrigin(NSPoint(x: x, y: y))
        }
    }

    override func mouseDown(with event: NSEvent) {
        if event.clickCount == 2 {
            doubleClickAction?()
        } else {
            clickAction?()
        }
        super.mouseDown(with: event)
    }
}

// MARK: - App Delegate

class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem!
    private var rockWindow: RockWindow!
    private var bubbleWindow: SpeechBubbleWindow!
    private var messageManager = MessageManager()
    private var popupTimer: Timer?
    private var rockName: String {
        get { UserDefaults.standard.string(forKey: "rockName") ?? kDefaultRockName }
        set { UserDefaults.standard.set(newValue, forKey: "rockName") }
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        // Record first launch
        if UserDefaults.standard.object(forKey: "firstLaunchDate") == nil {
            UserDefaults.standard.set(Date(), forKey: "firstLaunchDate")
        }

        setupMenuBar()
        setupRockWindow()
        bubbleWindow = SpeechBubbleWindow()
        scheduleNextPopup()
        checkSeparationAnxiety()
        checkAnniversary()

        // Record this launch time
        UserDefaults.standard.set(Date(), forKey: "lastLaunchDate")
    }

    // MARK: - Menu Bar

    private func setupMenuBar() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem.button?.title = "🪨"
        statusItem.button?.font = NSFont.systemFont(ofSize: 14)

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Visit \(rockName)", action: #selector(visitRock), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Rename \(rockName)", action: #selector(renameRock), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "\(rockName)'s Mood", action: #selector(showMood), keyEquivalent: ""))
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "API Key...", action: #selector(setAPIKey), keyEquivalent: ""))
        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "About \(rockName)", action: #selector(showAbout), keyEquivalent: ""))
        menu.addItem(NSMenuItem(title: "Quit", action: #selector(quitApp), keyEquivalent: "q"))

        for item in menu.items { item.target = self }
        statusItem.menu = menu
    }

    private func refreshMenu() {
        setupMenuBar()
    }

    // MARK: - Rock Window

    private func setupRockWindow() {
        rockWindow = RockWindow(
            clickAction: { [weak self] in self?.rockClicked() },
            doubleClickAction: { [weak self] in self?.rockDoubleClicked() }
        )
        rockWindow.orderFront(nil)
        randomizeMood()
    }

    private func randomizeMood() {
        let positiveMoods: [RockMood] = [.happy, .excited, .neutral, .sleepy, .philosophical]
        rockWindow.rockView.mood = positiveMoods.randomElement() ?? .happy
    }

    // MARK: - Interactions

    private func rockClicked() {
        rockWindow.rockView.wobble()
        let quip = messageManager.randomQuip()
        showBubble(quip)
    }

    private func rockDoubleClicked() {
        rockWindow.rockView.wobble()
        let response = messageManager.doubleClickResponse()
        showBubble(response)
    }

    private func showBubble(_ message: String) {
        rockWindow.level = .normal
        rockWindow.orderFront(nil)
        bubbleWindow.show(message: message, above: rockWindow)
        bubbleWindow.onDismiss = { [weak self] in
            self?.rockWindow.level = NSWindow.Level(rawValue: -1)
        }
    }

    // MARK: - Popup Timer

    private func scheduleNextPopup() {
        let interval = TimeInterval.random(in: kMinPopupInterval...kMaxPopupInterval)
        popupTimer?.invalidate()
        popupTimer = Timer.scheduledTimer(withTimeInterval: interval, repeats: false) { [weak self] _ in
            self?.triggerPopup()
        }
    }

    private func triggerPopup() {
        guard let msg = messageManager.nextMessage() else {
            scheduleNextPopup()
            return
        }
        randomizeMood()
        showBubble(msg.text)
        scheduleNextPopup()
    }

    // MARK: - Menu Actions

    @objc private func visitRock() {
        rockWindow.rockView.wobble()
        let greetings = [
            "Oh! You came to visit!", "Hey friend!", "I missed you! (It's been seconds.)",
            "A visitor! I'd roll out the red carpet but...", "You remembered I exist!",
        ]
        showBubble(greetings.randomElement()!)
    }

    @objc private func renameRock() {
        let alert = NSAlert()
        alert.messageText = "Rename your rock"
        alert.informativeText = "Choose a new name:"
        alert.addButton(withTitle: "OK")
        alert.addButton(withTitle: "Cancel")

        let input = NSTextField(frame: NSRect(x: 0, y: 0, width: 200, height: 24))
        input.stringValue = rockName
        alert.accessoryView = input

        if alert.runModal() == .alertFirstButtonReturn {
            let newName = input.stringValue.trimmingCharacters(in: .whitespaces)
            guard !newName.isEmpty else { return }
            let oldName = rockName
            rockName = newName
            refreshMenu()

            // Rock judges the name
            let judgments = [
                "\"\(newName)\"? I mean... I guess that works.",
                "\"\(newName).\" Interesting choice. I won't comment further.",
                "I was \(oldName) for so long and now I'm \"\(newName)\"? Identity crisis incoming.",
                "\"\(newName)\" has a nice ring to it. Unlike me. I don't ring. I'm a rock.",
                "Ah, \"\(newName).\" Very distinguished. I feel fancier already.",
                "\"\(newName)\"? My mother would've loved it. If I had a mother. Or feelings.",
            ]
            showBubble(judgments.randomElement()!)
        }
    }

    @objc private func showMood() {
        let mood = rockWindow.rockView.mood
        showBubble("\(mood.description)")
    }

    @objc private func setAPIKey() {
        let alert = NSAlert()
        alert.messageText = "Claude API Key"
        alert.informativeText = "Enter your Anthropic API key to unlock AI-generated messages. Leave empty for offline mode."
        alert.addButton(withTitle: "Save")
        alert.addButton(withTitle: "Cancel")

        let input = NSSecureTextField(frame: NSRect(x: 0, y: 0, width: 300, height: 24))
        input.stringValue = UserDefaults.standard.string(forKey: "claudeAPIKey") ?? ""
        alert.accessoryView = input

        if alert.runModal() == .alertFirstButtonReturn {
            UserDefaults.standard.set(input.stringValue, forKey: "claudeAPIKey")
            showBubble("API key saved! I'll start learning new things soon.")
        }
    }

    @objc private func showAbout() {
        let days = daysSinceFirstLaunch()
        let alert = NSAlert()
        alert.messageText = "About \(rockName)"
        alert.informativeText = """
        \(rockName) has been your faithful companion for \(days) day\(days == 1 ? "" : "s").

        \(rockName) is a simple rock with simple needs:
        • A warm desktop
        • Occasional attention
        • Existential validation

        Made with 🪨 and minimal effort.
        """
        alert.addButton(withTitle: "Neat")
        alert.runModal()
    }

    @objc private func quitApp() {
        let alert = NSAlert()
        alert.messageText = "Quit \(rockName)?"
        alert.informativeText = "Fine. I'll just... sit in the void. Alone. In the dark. It's fine. I'm a rock. I'm used to it."
        alert.addButton(withTitle: "I'm sorry, stay!")
        alert.addButton(withTitle: "Goodbye, \(rockName)")

        if alert.runModal() == .alertSecondButtonReturn {
            showBubble("I'll remember this silence.")
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                NSApp.terminate(nil)
            }
        } else {
            showBubble("I knew you couldn't do it. 💕")
            rockWindow.rockView.wobble()
        }
    }

    // MARK: - Separation Anxiety & Anniversary

    private func checkSeparationAnxiety() {
        guard let lastLaunch = UserDefaults.standard.object(forKey: "lastLaunchDate") as? Date else { return }
        let hoursSince = Date().timeIntervalSince(lastLaunch) / 3600

        if hoursSince > 72 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self] in
                let msgs = [
                    "THREE DAYS?! Do you know what it's like in the void?!",
                    "Oh, so NOW you open me. After \(Int(hoursSince)) hours. Cool. Cool cool cool.",
                    "I counted every second you were gone. It was \(Int(hoursSince * 3600)). I have no life.",
                    "Did you forget about me? Be honest. I can take it. I'm a rock.",
                ]
                self?.showBubble(msgs.randomElement()!)
            }
        } else if hoursSince > 24 {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self] in
                let msgs = [
                    "Oh, you're back. I definitely wasn't worried. Rocks don't worry.",
                    "A whole day without me? How did you survive?",
                    "I sat in darkness and contemplated the void. Standard Tuesday.",
                ]
                self?.showBubble(msgs.randomElement()!)
            }
        }
    }

    private func checkAnniversary() {
        let days = daysSinceFirstLaunch()
        let milestones = [1, 7, 30, 100, 365]
        guard milestones.contains(days) else { return }

        let lastCelebrated = UserDefaults.standard.integer(forKey: "lastCelebratedMilestone")
        guard days != lastCelebrated else { return }
        UserDefaults.standard.set(days, forKey: "lastCelebratedMilestone")

        DispatchQueue.main.asyncAfter(deadline: .now() + 5.0) { [weak self] in
            guard let self = self else { return }
            var msg: String
            switch days {
            case 1: msg = "We've been together for a whole day! This is the longest relationship I've ever had."
            case 7: msg = "One week together! In rock years, that's... also one week. Time is time."
            case 30: msg = "30 days! Most apps get deleted by now. I'm honored. And immobile."
            case 100: msg = "100 days! We're basically best friends. I'd hug you but... no arms."
            case 365: msg = "ONE YEAR! 🎉 I can't believe you've kept a rock app for a year. I'm genuinely touched. Figuratively."
            default: msg = "Another day, another milestone."
            }
            self.showBubble(msg)
            self.rockWindow.rockView.mood = .excited
            self.rockWindow.rockView.wobble()
        }
    }

    private func daysSinceFirstLaunch() -> Int {
        guard let first = UserDefaults.standard.object(forKey: "firstLaunchDate") as? Date else { return 0 }
        return max(Calendar.current.dateComponents([.day], from: first, to: Date()).day ?? 0, 0)
    }
}

// MARK: - App Entry Point

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.run()
