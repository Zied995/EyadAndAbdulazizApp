import SwiftUI

struct LetterItem: Identifiable {
    let id = UUID()
    let letter: String
    let word: String
    let emoji: String
}

struct NumberItem: Identifiable {
    let id = UUID()
    let number: String
    let name: String
    let countEmojis: String
}

struct EyadView: View {
    @StateObject private var speechManager = SpeechManager.shared
    @State private var selectedSection = 0
    
    let letters: [LetterItem] = [
        LetterItem(letter: "أ", word: "أرنب", emoji: "🐰"),
        LetterItem(letter: "ب", word: "بطة", emoji: "🦆"),
        LetterItem(letter: "ت", word: "تفاحة", emoji: "🍎"),
        LetterItem(letter: "ث", word: "ثعلب", emoji: "🦊"),
        LetterItem(letter: "ج", word: "جمل", emoji: "🐪"),
        LetterItem(letter: "ح", word: "حصان", emoji: "🐴"),
        LetterItem(letter: "خ", word: "خاروف", emoji: "🐑"),
        LetterItem(letter: "د", word: "دب", emoji: "🐻"),
        LetterItem(letter: "ذ", word: "ذئب", emoji: "🐺"),
        LetterItem(letter: "ر", word: "رمان", emoji: "🪸"),
        LetterItem(letter: "ز", word: "زرافة", emoji: "🦒"),
        LetterItem(letter: "س", word: "سيارة", emoji: "🚗"),
        LetterItem(letter: "ش", word: "شمس", emoji: "☀️"),
        LetterItem(letter: "ص", word: "صقر", emoji: "🦅"),
        LetterItem(letter: "ض", word: "ضفدع", emoji: "🐸"),
        LetterItem(letter: "ط", word: "طائرة", emoji: "✈️"),
        LetterItem(letter: "ظ", word: "ظرف", emoji: "✉️"),
        LetterItem(letter: "ع", word: "عنكبوت", emoji: "🕷️"),
        LetterItem(letter: "غ", word: "غزالة", emoji: "🦌"),
        LetterItem(letter: "ف", word: "فيل", emoji: "🐘"),
        LetterItem(letter: "ق", word: "قمر", emoji: "🌙"),
        LetterItem(letter: "ك", word: "كرة", emoji: "⚽️"),
        LetterItem(letter: "ل", word: "ليمون", emoji: "🍋"),
        LetterItem(letter: "م", word: "موز", emoji: "🍌"),
        LetterItem(letter: "ن", word: "نجمة", emoji: "⭐️"),
        LetterItem(letter: "هـ", word: "هدية", emoji: "🎁"),
        LetterItem(letter: "و", word: "وردة", emoji: "🌹"),
        LetterItem(letter: "ي", word: "يد", emoji: "✋")
    ]
    
    let numbers: [NumberItem] = [
        NumberItem(number: "١", name: "واحد", countEmojis: "🦁"),
        NumberItem(number: "٢", name: "اثنان", countEmojis: "⭐️⭐️"),
        NumberItem(number: "٣", name: "ثلاثة", countEmojis: "🍎🍎🍎"),
        NumberItem(number: "٤", name: "أربعة", countEmojis: "🎈🎈🎈🎈"),
        NumberItem(number: "٥", name: "خمسة", countEmojis: "🚗🚗🚗🚗🚗"),
        NumberItem(number: "٦", name: "ستة", countEmojis: "🐱🐱🐱🐱🐱🐱"),
        NumberItem(number: "٧", name: "سبعة", countEmojis: "🌺🌺🌺🌺🌺🌺🌺"),
        NumberItem(number: "٨", name: "ثمانية", countEmojis: "⚽️⚽️⚽️⚽️⚽️⚽️⚽️⚽️"),
        NumberItem(number: "٩", name: "تسعة", countEmojis: "🦋🦋🦋🦋🦋🦋🦋🦋🦋"),
        NumberItem(number: "١٠", name: "عشرة", countEmojis: "🍌🍌🍌🍌🍌🍌🍌🍌🍌🍌")
    ]
    
    let fatihaVerses = [
        "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ",
        "الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ",
        "الرَّحْمَٰنِ الرَّحِيمِ",
        "مَالِكِ يَوْمِ الدِّينِ",
        "إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ",
        "اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ",
        "صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ"
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [Color.orange.opacity(0.6), Color.red.opacity(0.6)]), startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack(spacing: 15) {
                // Header Banner
                VStack(spacing: 8) {
                    HStack {
                        Text("🦁")
                            .font(.system(size: 45))
                        Text("أهلاً بك يا إياد الأسد")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundColor(.white)
                    }
                    
                    Button(action: {
                        speechManager.speak("أهلاً بك يا إياد الأسد")
                    }) {
                        HStack {
                            Image(systemName: "speaker.wave.2.fill")
                            Text("استمع للترحيب")
                        }
                        .font(.subheadline)
                        .padding(.horizontal, 15)
                        .padding(.vertical, 8)
                        .background(Color.white)
                        .foregroundColor(.orange)
                        .cornerRadius(15)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.black.opacity(0.2))
                .cornerRadius(20)
                .padding(.horizontal)
                
                // Section Picker
                Picker("القسم", selection: $selectedSection) {
                    Text("الأحرف 🔤").tag(0)
                    Text("الأرقام 🔢").tag(1)
                    Text("سورة الفاتحة 📖").tag(2)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding(.horizontal)
                .background(Color.white.opacity(0.8))
                .cornerRadius(10)
                .padding(.horizontal)
                
                // Section Content
                if selectedSection == 0 {
                    lettersSection
                } else if selectedSection == 1 {
                    numbersSection
                } else {
                    fatihaSection
                }
            }
            .padding(.top, 10)
        }
        .onAppear {
            speechManager.speak("أهلاً بك يا إياد الأسد")
        }
    }
    
    // Letters Section Grid
    var lettersSection: some View {
        ScrollView {
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 15) {
                ForEach(letters) { item in
                    VStack(spacing: 6) {
                        Text(item.letter)
                            .font(.system(size: 38, weight: .bold))
                            .foregroundColor(.orange)
                        
                        Text(item.emoji)
                            .font(.system(size: 30))
                        
                        Text(item.word)
                            .font(.headline)
                            .foregroundColor(.primary)
                    }
                    .frame(height: 120)
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .cornerRadius(18)
                    .shadow(radius: 3)
                    .onTapGesture {
                        speechManager.speak("\(item.letter) - \(item.word)")
                    }
                }
            }
            .padding()
        }
    }
    
    // Numbers Section List
    var numbersSection: some View {
        ScrollView {
            VStack(spacing: 12) {
                ForEach(numbers) { item in
                    HStack {
                        Button(action: {
                            speechManager.speak("\(item.name)")
                        }) {
                            Image(systemName: "speaker.wave.2.fill")
                                .foregroundColor(.orange)
                                .font(.title2)
                        }
                        
                        Spacer()
                        
                        Text(item.countEmojis)
                            .font(.title3)
                        
                        Spacer()
                        
                        VStack(alignment: .trailing) {
                            Text(item.number)
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.red)
                            Text(item.name)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(15)
                    .shadow(radius: 2)
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
    }
    
    // Surah Al-Fatiha Section
    var fatihaSection: some View {
        ScrollView {
            VStack(spacing: 15) {
                Button(action: {
                    let fullText = fatihaVerses.joined(separator: " . ")
                    speechManager.speak(fullText, rate: 0.40)
                }) {
                    HStack {
                        Image(systemName: "play.circle.fill")
                            .font(.title)
                        Text("قراءة سورة الفاتحة كاملة 🔊")
                            .font(.headline)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(15)
                    .shadow(radius: 3)
                }
                .padding(.horizontal)
                
                ForEach(Array(fatihaVerses.enumerated()), id: \.offset) { index, verse in
                    HStack {
                        Button(action: {
                            speechManager.speak(verse, rate: 0.40)
                        }) {
                            Image(systemName: "speaker.wave.2.fill")
                                .foregroundColor(.green)
                        }
                        
                        Spacer()
                        
                        Text(verse)
                            .font(.system(size: 20, weight: .medium, design: .serif))
                            .multilineTextAlignment(.trailing)
                            .foregroundColor(.black)
                        
                        Text("﴿\(index + 1)﴾")
                            .font(.caption)
                            .bold()
                            .foregroundColor(.orange)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .shadow(radius: 2)
                    .padding(.horizontal)
                }
            }
            .padding(.vertical)
        }
    }
}
