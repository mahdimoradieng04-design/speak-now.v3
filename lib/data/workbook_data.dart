import 'workbook_models.dart';

List<WbLesson>? _cache;
List<WbLesson> workbookLessons() => _cache ??= parseWorkbook(kWorkbookData);

/// Answers for Workbook lessons 1-17.
/// solved   = solved from the uploaded Workbook PDF (lessons 1-6).
/// compiled = taken from the user's "Complete Answer Compilation" file and NOT
///            yet re-checked against the Workbook (lessons 7-17).
/// inferred = guessed from the printed dialogue text; needs the video.
/// Persian meanings were rewritten (the compilation file had reversed text).
/// Format: kind|label|answer;;alternative|note
const String kWorkbookData = r'''
@lesson 1 | NEW FRIENDS | solved
v|first name|نام کوچک
v|middle name|نام میانی
v|last name|نام خانوادگی
v|Good morning.|صبح بخیر
v|Good afternoon.|بعدازظهر بخیر
v|Good evening.|عصر بخیر
v|How are you?|حال شما چطور است؟
v|How are you doing?|حالت چطوره؟
v|I'm fine, thank you.|خوبم، ممنون
v|Not bad.|بد نیستم
v|Goodbye.|خداحافظ
v|Have a nice day.|روز خوبی داشته باشید
v|See you.|می‌بینمت
v|Take care.|مراقب خودت باش
@section Vocabulary | 1
@part Part 1 | پاسخ شخصی: نام کوچک، نام میانی و نام خانوادگی خودتان را بنویسید
o|1 (first name)||پاسخ شخصی
o|2 (middle name)||پاسخ شخصی
o|3 (last name)||پاسخ شخصی
@part Part 2 | برای هر مکالمه بهترین کلمه یا عبارت را انتخاب و بنویسید
t|1 (اول)|How are you doing, Mao?;;How are you doing|بعدش Mao می‌گوید «Fine, thanks.» پس سؤال حال‌پرسی است.
t|1 (دوم)|OK. Good night.;;Good night|وقتی قطار می‌رسد، خداحافظی می‌کنیم؛ نه حال‌پرسی.
t|2 (اول)|Hello|با خانم Kim رسمی صحبت می‌شود؛ Hey غیررسمی است.
t|2 (دوم)|I'm fine, thank you.;;Good|بعد از «How are you?» هر دو پاسخ مناسب است؛ پاسخ رسمی‌تر: I'm fine, thank you.
t|3|Not bad.|مکالمه‌ی دوستانه و غیررسمی است.
t|4|Goodbye|پاسخ استاد «Goodbye, Melissa.» است.
@section Reading & Writing | 2
@part Part 1 | نامه را بخوانید و جمله‌ها را کامل کنید
t|1|Renee|
t|2|Maria|
t|3|Smith|
t|4|letter;;formal letter|نامه‌ی رسمی (formal letter)
t|5|Fiori|
@part Part 2 | نامه‌ی رسمی کوتاه به آقای Fiori بنویسید
o|نامه||نمونه: Dear Mr. Fiori, / My name is Mehdi Moradi. I am happy that I can study at your university. / Thank you for considering my application. I look forward to hearing from you. / Sincerely, Mehdi
@lesson 2 | NEW FRIENDS | solved
v|classmate|هم‌کلاسی
v|teacher|معلم
v|friend|دوست
v|neighbor|همسایه
v|relative|فامیل، خویشاوند
v|colleague|همکار
v|boss|رئیس
v|stranger|غریبه
v|homestay|اقامت در خانه‌ی خانواده‌ی میزبان
@section Vocabulary | 3
@part Part 1 | کلمه‌ها را با تعریف‌هایشان تطبیق دهید
t|1|colleague|
t|2|stranger|
t|3|neighbor|
t|4|classmate|
t|5|boss|
t|6|teacher|
t|7|relative|مادربزرگ مادر یکی از اعضای خانواده (relative) است.
t|8|friend|
@part Part 2 | پاسخ شخصی: افراد را از بیشترین تا کمترین دفعات دیدن مرتب کنید
o|ترتیب||پاسخ شخصی
@part Part 3 | جای‌خالی را با کلمه‌ی مناسب پر کنید و پاسخ نفر دوم را بنویسید
t|1 (جای‌خالی)|colleague|
o|1 (پاسخ Ralph)||نمونه: Nice to meet you.
t|2 (جای‌خالی)|friend|
o|2 (پاسخ Bak)||نمونه: Nice to meet you, too.
t|3 (جای‌خالی)|neighbor|
o|3 (پاسخ David)||نمونه: Nice to meet you. I'm David.
@section Reading & Writing | 4
@part Part 1 | درست (T) یا نادرست (F) را مشخص کنید
f|1|T|
f|2|F|Qing از چین است.
f|3|T|
f|4|T|
f|5|F|او می‌خواهد در لندن یا یورکشایر (بریتانیا) زندگی کند.
f|6|F|برنامه سه ماهه است.
@part Part 1 (اصلاح جمله‌های نادرست) | جمله‌های نادرست را اصلاح کنید
s|2|Qing is from China.|
s|5|Qing wants to live in London or Yorkshire in the U.K.|
s|6|Qing wants to go for three months.|
@part Part 2 | درخواست اقامت (homestay) را درباره‌ی خودتان بنویسید
o|متن||نمونه: Hello, my name is Mehdi. I would like to join the homestay program because I want to improve my English and learn about another culture. I am friendly and respectful, and I enjoy meeting new people. Thank you for considering my application.
@lesson 3 | NEW FRIENDS | solved
v|e-mail|ایمیل
v|text|پیامک
v|in person|حضوری
v|instant message|پیام فوری
v|video chat|چت تصویری
v|social network|شبکه‌ی اجتماعی
v|letter|نامه
v|on the phone|تلفنی
v|communicate|ارتباط برقرار کردن
@section Vocabulary | 5
@part Part 1 | فعل مناسب را بنویسید (اگر لازم نیست X بنویسید)
t|1|write;;send|write / send an e-mail
t|2|send;;write|send a text
t|3|talk;;meet;;X|talk / meet in person
t|4|send;;write|send an instant message
t|5|have;;do;;X|have a video chat
t|6|use;;join;;X|use / join a social network
t|7|write;;send|write / send a letter
t|8|talk;;X|talk on the phone
@part Part 2 | پاسخ شخصی: هر فعالیت را در نمودار قرار دهید
o|نمودار||پاسخ شخصی
@section Reading & Writing | 6
@part Part 1 | متن توضیح کلاس را بخوانید و به سؤال‌ها پاسخ دهید
s|1|Professor Ahmad.|
s|2|Three hours a week (Tuesdays and Thursdays, 8:30-10 p.m.; 1.5 hours each).|
s|3|Communication 101.|
s|4|How communication has changed in the last 100 years.|
s|5|All students.|
@part Part 2 | اعلامیه‌ی یک جلسه‌ی چت هفتگی بنویسید
o|متن||نمونه: Weekly Chat Club / Friday afternoons, Room 205, 4-5 p.m. / Open to all students!
@lesson 4 | NEW FRIENDS | solved
v|small talk|گپ‌وگفت معمولی
v|weather|آب‌وهوا
v|sunny|آفتابی
v|cloudy|ابری
v|hot|گرم
v|cold|سرد
v|postcard|کارت‌پستال
v|host family|خانواده‌ی میزبان
v|busy|مشغول، پرمشغله
@section Vocabulary | 7
@part Part 1 | پاسخ شخصی: موضوع‌ها را از ۱ تا ۸ رتبه‌بندی کنید
o|رتبه‌بندی||پاسخ شخصی
@part Part 2 | جمله‌هایی که برای small talk مناسب‌اند را علامت بزنید (✓ مناسب، ✗ نامناسب)
y|1|✓|
y|2|✓|
y|3|✓|
y|4|✗|پرسیدن سن در small talk مناسب نیست.
y|5|✓|
y|6|✓|
y|7|✓|
y|8|✗|پرسیدن نام میانی small talk نیست.
y|9|✓|
@part Part 3 | با جمله‌های Part 2 دو مکالمه‌ی کوتاه بسازید
o|مکالمه‌ها||نمونه: You: It's really beautiful today, isn't it? / Partner: It really is.
@section Reading & Writing | 8
@part Part 1 | کارت‌پستال را بخوانید و کلمه‌ی درست را بنویسید
t|1|Leah|
t|2|two|سه شب در کل؛ از دیشب شروع شده، پس دو شب مانده.
t|3|Manu|
t|4|cloudy and a little cold;;cloudy and cold|
t|5|a month;;one month;;1 month|
@part Part 2 | پاسخ شخصی: طبق دستور کتاب کار بنویسید
o|متن||پاسخ شخصی
@section Video Comprehension | 9
@part Lessons 1-4 Video Cloze | جاهای خالی را با دیدن ویدیوی New Neighbors پر کنید | inferred
s|1|apartment|
s|2|name's;;name is|
s|3|building|
s|4|neighbors|
s|5|friend|
s|6|Nice to meet you;;Hi|
s|7|going|
s|8|Pretty;;Sounds|
s|9|dinner|
s|10|back|
s|11|nice|
s|12|phone number;;number|
s|13|repeat|
s|14|soon;;later|
s|15|later;;soon|
@section Grammar | 10
@part Grammar A - Part 1 | شکل مخفف را دور بزنید و شکل کامل را بنویسید
t|2|what is|
t|3|I am|
t|4|we are|
t|5|who is|
t|6|it is|
@part Grammar A - Part 2 | جمله‌ها را با شکل مخفف بازنویسی کنید
t|2|Mike doesn't like chocolate.|
t|3|My name's Walter.|
t|4|She's a teacher.|
t|5|He isn't a student.;;He's not a student.|
t|6|We don't have a test today.|
@part Grammar B - Part 1 | tag question را بنویسید
t|2|does she|بعد از جمله‌ی منفی، tag مثبت می‌آید.
t|3|isn't she|
t|4|do we|
t|5|doesn't he|
t|6|was it|
@part Grammar B - Part 2 | پاسخ کوتاه بنویسید
t|2|No, it wasn't.|
t|3|Yes, they do.|
t|4|Yes, I do.;;No, I don't.|پاسخ شخصی است.
t|5|No, she doesn't.|
t|6|No, it isn't.|
@lesson 5 | INTERESTS | solved
v|opera|اپرا
v|pop|پاپ
v|country|موسیقی کانتری
v|vocal|آوازی
v|classical|کلاسیک
v|blues|بلوز
v|folk|موسیقی محلی (فولک)
v|techno|تکنو
v|heavy music|موسیقی سنگین
v|reggae|رگی
v|I love ...|عاشق ... هستم
v|I don't really like ...|زیاد ... را دوست ندارم
v|Me too.|من هم همین‌طور.
v|Neither do I.|من هم همین‌طور (منفی).
v|So do I.|من هم همین‌طور (مثبت).
@section Vocabulary | 13
@part Part 1 | پاسخ شخصی: درباره‌ی هر نوع موسیقی بنویسید دوستش دارید یا نه
o|1 تا 10||نمونه: I don't really like opera. / I love pop. / I like classical music.
@part Part 2 | در پاسخ B یک کلمه اشتباه است؛ کلمه‌ی درست را بنویسید
t|2|Neither|«Either do I» غلط است؛ پاسخ منفی با Neither do I.
t|3|too|Me neither برای جمله‌ی منفی است؛ برای جمله‌ی مثبت Me too.
t|4|So|پاسخ مثبت: So do I.
t|5|do|A دوست ندارد، B دوست دارد: I do.
t|6|don't|Really? I don't. یعنی B آن را بد نمی‌داند.
@part Part 3 | A و B سلیقه‌ی یکسان (S) دارند یا متفاوت (D)؟
sd|1|D|
sd|2|S|
sd|3|S|
sd|4|S|
sd|5|D|
sd|6|D|
@section Reading & Writing | 14
@part Part 1 | نوع موسیقی را با تاریخ کنسرت تطبیق دهید
t|1 (May 3)|d|smooth sounds with horns and piano ← pop
t|2 (May 10)|c|heavy music
t|3 (May 17)|a|orchestra ← classical
t|4 (May 24)|e|trance (این مورد و مورد بعد را از روی توصیف حدس زده‌ام)
t|5 (May 31)|b|techno (loud, with a good beat)
@part Part 2 | درباره‌ی یک رویداد شهر خودتان مقاله بنویسید
o|متن||نمونه: I like listening to pop and classical music. I usually listen to music when I relax or travel. I don't really like heavy music.
@lesson 6 | INTERESTS | solved
v|movies|فیلم‌ها
v|sports|ورزش‌ها
v|food|غذا
v|video games|بازی‌های ویدیویی
v|music|موسیقی
v|books|کتاب‌ها
v|shopping|خرید
v|travel|سفر
v|decade|دهه
v|scene|صحنه
v|amazing|شگفت‌انگیز
v|acting|بازیگری
v|review|نقد و بررسی
@section Vocabulary | 15
@part Part 1 | پاسخ شخصی: علاقه‌مندی‌ها را رتبه‌بندی کنید و سه کلمه بنویسید
o|رتبه‌بندی||پاسخ شخصی
@part Part 2 | پاسخ شخصی: مکالمه را با نظر خودتان کامل کنید
o|1 تا 8||نمونه: My favorite movie is Peru Journey. / I'm crazy about Emma Watson. / I like pop music. / I like action games.
@section Reading & Writing | 16
@part Part 1 | مقاله را بخوانید و جمله‌ها را کامل کنید
s|1|ten years|
s|2|nine years ago|
s|3|the music|
s|4|the information; the scenes of Peru|
s|5|the acting|
@part Part 2 | نقد یک فیلم بنویسید
o|متن||نمونه: The Transporter - I like this action movie because it is exciting. The story is interesting and the actors are good. I enjoy action movies, so I recommend it.
@lesson 7 | INTERESTS | compiled
v|after|بعد از (در ساعت: «و»)
v|past|گذشته از، «و»
v|to|مانده به
v|half past|و نیم
v|quarter after|یک ربع گذشته
v|quarter to|یک ربع مانده به
v|noon|ظهر
v|midnight|نیمه‌شب
v|leave|حرکت کردن
v|arrive|رسیدن
v|travel time|مدت سفر
v|flight number|شماره‌ی پرواز
v|gate|گیت
@section Vocabulary | 17
@part Part 1 | ساعت‌ها را بکشید و زمان را بنویسید
s|1|11:30|
s|2|8:45|
s|3|3:55|
s|4|12:00 noon|
s|5|1:15|
s|6|12:00 midnight|
@part Part 2 | ساعت‌ها را با کلمه بنویسید
t|10:05|It's five after ten.;;five after ten;;It's five past ten;;five past ten|
t|3:10|It's ten after three.;;ten after three;;It's ten past three;;ten past three|
t|8:20|It's twenty after eight.;;twenty after eight;;It's twenty past eight;;twenty past eight|
t|6:25|It's twenty-five after six.;;twenty-five after six;;It's twenty-five past six;;twenty-five past six|
t|7:40|It's twenty to eight.;;twenty to eight|
t|5:50|It's ten to six.;;ten to six|
t|1:35|It's twenty-five to two.;;twenty-five to two|
@part Part 3 | برنامه‌ی شخصی
o|سه سؤال||نمونه: It's at half past ten. / It's at one o'clock. / It's at half past seven.
@section Reading & Writing | 18
@part Part 1 | جدول زمان‌بندی سفر
s|George|Train, Saturday; leaves 6:45 a.m.; arrives 9:30 a.m.; travel time 2 h 45 min|
s|Greg|Flight 484, gate 448; leaves 8:30 a.m.; arrives 9:15 a.m.; travel time 45 min|
@part Part 2-3 | جدول و مکالمه‌ی شخصی
o|جدول و مکالمه||نمونه: A: What time does the train leave? B: It leaves at seven o'clock. A: What time does it arrive? B: It arrives at half past eight.
@lesson 8 | INTERESTS | compiled
v|jet skiing|جت‌اسکی
v|kayaking|کایاک‌سواری
v|wrestling|کشتی
v|boxing|بوکس
v|bungee jumping|بانجی‌جامپینگ
v|skydiving|چتربازی
v|rock climbing|صخره‌نوردی
v|snowboarding|اسنوبورد
v|challenging|چالش‌برانگیز
v|dangerous|خطرناک
v|exciting|هیجان‌انگیز
v|boring|خسته‌کننده
v|safety course|دوره‌ی ایمنی
v|state approval|تأییدیه‌ی ایالت
@section Vocabulary | 19
@part Part 1 | کدام کلمه با بقیه فرق دارد؟
t|1|golf|
t|2|bungee jumping|
t|3|kayaking|
t|4|wrestling|
t|5|boring|
t|6|boxing|
t|7|soccer|
@part Part 3 | متضادها
t|exciting|boring|
t|easy|hard|
t|safe|dangerous|
@part Part 2-4 | مکالمه و دسته‌بندی فعالیت‌ها
o|مکالمه||نمونه: What do you think about jet skiing? / I think it's dangerous. / Really? I think it sounds fun.
@section Reading & Writing | 20
@part Part 1 | آگهی دوره‌ی ایمنی را بخوانید
s|1|People who want to jet ski.|
s|2|Six lessons.|
s|3|California Safe Boating Department.|
s|4|Yes - the course is for people of all ages and skills.|
s|5|Courses with state approval.|
@part Part 2 | ایمیل بنویسید
o|متن||نمونه: Hi Ali, I found an interesting jet ski safety course. I think we should take it together. The course teaches us how to stay safe on the water. I think it is important because jet skiing can be dangerous. What do you think? Best, Mehdi
@lesson 9 | PEOPLE | compiled
v|grandmother|مادربزرگ
v|grandfather|پدربزرگ
v|aunt|خاله، عمه
v|uncle|دایی، عمو
v|cousin|پسرخاله، دخترخاله، پسرعمو، دخترعمو و ...
v|nephew|برادرزاده یا خواهرزاده‌ی پسر
v|niece|برادرزاده یا خواهرزاده‌ی دختر
v|grandparents|پدربزرگ و مادربزرگ
v|parents|والدین
v|only child|تک‌فرزند
v|host family|خانواده‌ی میزبان
v|stay with|نزد (کسی) ماندن
@section Vocabulary | 25
@part Part 1 | درخت خانوادگی
s|1|grandmother; grandfather; father; aunt; uncle|
@part Part 2 | کلمه‌ی مناسب را بنویسید
t|1|grandparents|
t|2|cousin|
t|3|cousin|
t|4|nephew|
t|5|niece|
t|6|parents|
@part Part 3 | پاسخ شخصی
o|1 تا 8||نمونه: 1 have / 2 cousin / 3 brother / 5 am / 6 sister, brother
@section Reading & Writing | 26
@part Part 1 | ایمیل را بخوانید
s|1|Beka|
s|2|Nadine is Kyle's grandmother.|
s|3|Kelly and Kyle|
s|4|Beka is an only child.|
s|5|James is her uncle and Cynthia is her aunt.|
@part Part 2 | پاسخ ایمیل
o|متن||نمونه: Dear Cynthia, Thank you for your email. I'm very happy to stay with your family. My name is Mehdi. I enjoy watching movies, listening to music, and traveling. Best regards, Mehdi
@lesson 10 | PEOPLE | compiled
v|patient|صبور
v|friendly|خوش‌برخورد
v|shy|خجالتی
v|smart|باهوش
v|confident|با اعتمادبه‌نفس
v|funny|بامزه
v|serious|جدی
v|quiet|کم‌حرف، ساکت
v|personality|شخصیت
v|conversation partner|شریک مکالمه
v|mistake|اشتباه
v|improve|بهتر کردن، بهبود دادن
@section Vocabulary | 27
@part Part 2 | جمله‌ها را کامل کنید
t|1|patient|
t|2|friendly|
t|3|shy|
t|4|smart|
t|5|confident|
t|6|funny|
t|7|serious|
@part Part 3 | کدام جمله‌ها درست‌اند؟
f|1|T|
f|2|F|
f|3|T|
f|4|F|
f|5|T|
f|6|T|
f|7|F|
@section Reading & Writing | 28
@part Part 1 | ایمیل را بخوانید
t|1|students|
t|2|English, Portuguese;;English and Portuguese|
t|3|haven't|
t|4|isn't|
t|5|August 31|
@part Part 2 | پاسخ ایمیل
o|متن||نمونه: Dear Mr. Silva, My name is Mehdi. I would like to be a conversation partner for the American students. I am friendly, patient, and helpful.
@lesson 11 | PEOPLE | compiled
v|jacket|کت، ژاکت
v|jeans|شلوار جین
v|shirt|پیراهن
v|T-shirt|تی‌شرت
v|shorts|شلوارک
v|skirt|دامن
v|sweater|پلیور
v|dress|پیراهن زنانه
v|watch|ساعت مچی
v|bracelet|دستبند
v|ring|انگشتر
v|belt|کمربند
v|sale|حراج
v|discount|تخفیف
@section Vocabulary | 29
@part Part 3 | جمله‌ها را کامل کنید
t|1|sweaters, jackets;;sweaters and jackets;;jackets, sweaters|
t|2|T-shirts, shorts;;T-shirts and shorts|
t|3|watches|
t|4|rings|
t|5|belts|
t|6|dresses, skirts;;dresses and skirts|
@part Part 1-2 | دسته‌بندی لباس‌ها
o|دسته‌بندی||نمونه: Tops: coats, turtlenecks / Bottoms: pants
@section Reading & Writing | 30
@part Part 1 | آگهی Clothing Forever (T/F)
f|1|F|
f|2|T|
f|3|F|
f|4|T|
f|5|F|
@part Part 2 | پوستر حراج
o|متن||نمونه: SUMMER SALE! T-shirts 30% off, jeans 20% off, jackets 40% off. Sale ends Friday!
@lesson 12 | PEOPLE | compiled
v|white|سفید
v|red|قرمز
v|green|سبز
v|blue|آبی
v|yellow|زرد
v|orange|نارنجی
v|black|مشکی
v|brown|قهوه‌ای
v|pink|صورتی
v|purple|بنفش
v|gray|خاکستری
v|unusual|غیرمعمول
v|stylish|شیک
v|comfortable|راحت
v|catalog|کاتالوگ
@section Vocabulary | 31
@part Part 2 | به تصویر نگاه کنید
s|1|That red shirt looks good on you.|
@part Part 3 | جمله با رنگ‌ها
o|جمله‌ها||نمونه: I love to wear purple. / An apple is red. / My car is white.
@section Reading & Writing | 32
@part Part 1 | کاتالوگ
t|1|even after|
t|2|unusual|
t|3|shirt|
t|4|jacket|
t|5|cannot|
@part Part 2 | سه لباس مورد علاقه
o|متن||نمونه: My black jacket is perfect for cold weather. It looks stylish and feels comfortable.
@lesson 13 | DAILY LIFE | compiled
v|daily life|زندگی روزمره
v|routine|برنامه‌ی روزانه
v|take a shower|دوش گرفتن
v|check e-mail|ایمیل را چک کردن
v|send a text|پیامک فرستادن
v|talk on the phone|تلفنی صحبت کردن
v|exercise|ورزش کردن
v|before bed|قبل از خواب
v|journal article|مقاله‌ی نشریه
v|affect|تأثیر گذاشتن
v|wake up|بیدار شدن
v|go to bed|به رختخواب رفتن
@section Vocabulary | 36
@part Part 1 | فعالیت‌ها در طول روز
s|Mornings|take a shower|
s|Afternoons|work|
s|Evenings|watch TV|
s|Mornings and afternoons|talk on the phone|
s|Mornings and evenings|study|
s|Afternoons and evenings|exercise|
s|All three|check e-mail; send texts|
s|Never|take a bath|
@part Part 3 | پاسخ ساعت‌ها
o|1 تا 7||نمونه: 1 At 5:30. 2 At 2:15. 3 At 9:45. 4 At 6:35. 5 At 11:45. 6 At 12:00. 7 No, I don't.
@section Reading & Writing | 37
@part Part 1 | مقاله Mobile Phones before Bed
s|1|About 7 a.m.|
s|2|The United States / America.|
s|3|Do the same things.|
s|4|About 11 p.m.; about 6:20 a.m.|
s|5|More.|
@lesson 14 | DAILY LIFE | compiled
v|go shopping|خرید رفتن
v|work out|ورزش کردن (تمرین)
v|go to the mall|رفتن به مرکز خرید
v|watch movies|فیلم دیدن
v|go out to eat|بیرون غذا خوردن
v|go to the library|به کتابخانه رفتن
v|watch sports|تماشای ورزش
v|take a walk|پیاده‌روی کردن
v|free time|اوقات فراغت
v|activity|فعالیت
v|alone|تنها
v|spend time|وقت گذراندن
@section Vocabulary | 38
@part Part 1 | فعالیت‌ها
s|1|go shopping; work out; go to the mall; watch movies; go out to eat; go to the library; watch sports; take a walk|
@part Part 3 | مکالمه‌ها
o|1 تا 4||نمونه: Anna: Who do you go with? / Keiko: Where do you exercise? / Manuel: What do you do there? / Matteo: What kind of movies do you usually watch?
@section Reading & Writing | 39
@part Part 1 | مقاله‌ی مجله
t|1|44%|
t|2|11%|
t|3|12.5%|
t|4|About 35%.;;35%|
@lesson 15 | DAILY LIFE | compiled
v|go out with friends|با دوستان بیرون رفتن
v|sleep in late|دیر بیدار شدن
v|don't do much|کار زیادی نمی‌کنم
v|get up early|زود بیدار شدن
v|feel my best|بهترین حال را داشتن
v|feel my worst|بدترین حال را داشتن
v|stay up late|تا دیروقت بیدار ماندن
v|employee|کارمند
v|colleague|همکار
v|time management|مدیریت زمان
@section Vocabulary | 40
@part Part 2 | داستان را کامل کنید
t|1|get up early|
t|2|go out with friends|
t|3|stay up late|
t|4|sleep in late|
t|5|don't do much;;do not do much|
t|6|feel my best|
t|7|feel my worst|
@part Part 3 | پاسخ شخصی
o|1 تا 9||نمونه: 1 I get up at 1 p.m. 2 I go to bed at 1 a.m. 5 I take a shower first.
@section Reading & Writing | 41
@part Part 1 | ایمیل کاری
o|توضیح||در فایل جواب‌های شما فقط توضیح کلی آمده؛ متن دقیق تطبیق داده نشده است.
@lesson 16 | DAILY LIFE | compiled
v|math|ریاضی
v|psychology|روان‌شناسی
v|management|مدیریت
v|literature|ادبیات
v|sociology|جامعه‌شناسی
v|statistics|آمار
v|history|تاریخ
v|marketing|بازاریابی
v|economics|اقتصاد
v|bungee jumping|بانجی‌جامپینگ
v|exciting|هیجان‌انگیز
v|dangerous|خطرناک
v|confident|با اعتمادبه‌نفس
@section Vocabulary | 42
@part Part 3 | چرا مردم این رشته‌ها را می‌خوانند؟
s|Economics|like to know how societies use money|
s|Statistics|like to see how two things are related|
s|History|like to understand when and why things happened in the past|
s|Management|want to help run a company in the future|
s|Literature|like reading and writing poems|
s|Psychology|like to understand why people think the way they do|
s|Sociology|like to understand why people act certain ways|
@section Reading & Writing | 43
@part Part 1 | ایمیل بانجی‌جامپینگ (T/F)
f|1|F|
f|2|T|
f|3|F|
f|4|T|
f|5|F|
@lesson 17 | MY HOMETOWN | compiled
v|living room|اتاق نشیمن
v|dining room|اتاق غذاخوری
v|laundry room|اتاق لباس‌شویی
v|bedroom|اتاق خواب
v|yard|حیاط
v|bathroom|حمام
v|kitchen|آشپزخانه
v|hometown|زادگاه، شهر محل زندگی
v|convenient|راحت، در دسترس
v|noisy|پرسروصدا
v|quiet|آرام
v|comfortable|راحت
v|wall|دیوار
v|rent|اجاره کردن
@section Vocabulary | 47
@part Part 1 | اتاق‌ها را نام‌گذاری کنید
t|1|living room|
t|2|dining room|
t|3|laundry room|
t|4|bedroom|
t|5|yard|
t|6|bathroom|
t|7|kitchen|
@part Part 4 | توصیف خانه
o|1 تا 4||نمونه: My apartment isn't big, but it isn't small. / My place is convenient. I can walk to school.
@section Reading & Writing | 48
@part Part 1 | ایمیل
t|1|kitchen|
t|2|wall|
t|3|five|
t|4|quieter|
t|5|rented|
''';
