
import 'story.dart';

class StoryBrain {
  int _storyNumber = 0;


  List<Story> _storyData = [
    Story(
      storyTitle: "تو یک دختر افغان هستی. امروز صبح وقتی از خواب بیدار شدی، کتابت کنار بالشت است.\nدر دل خود می‌گویی:\n«اگر امروز درس نخوانم، فردا چه می‌شود؟»",
      choice1: "کتابم را باز می‌کنم و شروع می‌کنم",
      choice2: "خسته‌ام… امروز درس نمی‌خوانم",
    ),
    Story(
      storyTitle: "امروز را درس نخواندی. شب که شد، یک حس سنگین در دلت آمد.\nیادت آمد که تو رویا داری… اما رویا بدون تلاش خاموش می‌شود.",
      choice1: "فردا را جدی می‌گیرم و برنامه می‌سازم",
      choice2: "با خود می‌گویم: “من نمی‌توانم…”",
    ),
    Story(
      storyTitle: "تو شروع کردی. فقط ۲۰ دقیقه…\nاما همان ۲۰ دقیقه، تو را قوی‌تر ساخت.\nیک جمله را در کتاب دیدی:\n«یک دختر باسواد، یک نسل را نجات می‌دهد.»",
      choice1: "هر روز ۲۰ دقیقه می‌خوانم",
      choice2: "می‌خواهم خیلی زیاد بخوانم، اما نمی‌دانم از کجا",
    ),
    Story(
      storyTitle: "تو گفتی: “من نمی‌توانم…”\nاما حقیقت این است:\nتو می‌توانی… فقط هنوز راهش را پیدا نکردی.\nامید همیشه از یک تصمیم کوچک شروع می‌شود.",
      choice1: "دوباره امتحان کن",
      choice2: "",
    ),
    Story(
      storyTitle: "تو تصمیم گرفتی برنامه بسازی.\nاما مشکل این است که وقت، برق، و شرایط همیشه خوب نیست.\nپس تو یک برنامه ساده ساختی: هر روز فقط ۳۰ دقیقه، اما ثابت.",
      choice1: "یک دفترچه برنامه‌ریزی می‌سازم",
      choice2: "درس را به بخش‌های کوچک تقسیم می‌کنم",
    ),
    Story(
      storyTitle: "تو گفتی: «هر روز ۲۰ دقیقه.»\nبعد از یک هفته، دیدی که ذهن تو قوی‌تر شده.\nو حالا تو می‌فهمی: درس خواندن مثل ورزش است، باید ادامه بدهی.",
      choice1: "یک جای آرام برای درس پیدا می‌کنم",
      choice2: "گوشی را دور می‌گذارم و تمرکز می‌کنم",
    ),
    Story(
      storyTitle: "تو دفترچه برنامه‌ریزی ساختی.\nهر روز که تیک می‌زنی، اعتماد به نفس تو زیاد می‌شود.\nاما یک روز ناامید می‌شوی چون درس سخت است…",
      choice1: "از یک دوست کمک می‌گیرم",
      choice2: "ویدیوهای آموزشی می‌بینم و یاد می‌گیرم",
    ),
    Story(
      storyTitle: "تو درس را بخش‌بخش کردی.\nفهمیدی لازم نیست همه چیز را یک روزه تمام کنی.\nتو گفتی: «من آهسته می‌روم… اما توقف نمی‌کنم.»",
      choice1: "هر روز یک هدف کوچک تعیین می‌کنم",
      choice2: "هر شب مرور کوتاه می‌کنم",
    ),
    Story(
      storyTitle: "تو ادامه دادی… حتی وقتی شرایط سخت بود.\nیک روز، یک نفر از تو پرسید:\n«چطور در این شرایط درس می‌خوانی؟»\nتو گفتی:\n«چون آینده من ارزشش را دارد.» 💙✨\nو تو تبدیل به امید برای دختران دیگر شدی.",
      choice1: "دوباره امتحان کن",
      choice2: "",
    ),
    Story(
      storyTitle: "تو کمک گرفتی و یاد گرفتی.\nتو فهمیدی: درس خواندن فقط کتاب نیست…\nدرس خواندن یعنی “تسلیم نشدن”. 🌿\nو این بزرگ‌ترین پیروزی تو بود.",
      choice1: "دقیقا که همین گونه است",
      choice2: "نه نشاید فکر‌نکنم",
    ),
  ];



  String getStory() {
    return _storyData[_storyNumber].storyTitle;
  }


  String getChoice1() {
    return _storyData[_storyNumber].choice1;
  }



  String getChoice2() {
    return _storyData[_storyNumber].choice2;
  }


  void nextStory(int choiceNumber) {


    if (_storyNumber == 0 && choiceNumber == 1) {
      _storyNumber = 1;
    } else if (_storyNumber == 0 && choiceNumber == 2) {
      _storyNumber = 2;
    }

    else if (_storyNumber == 1 && choiceNumber == 1) {
      _storyNumber = 3;
    } else if (_storyNumber == 1 && choiceNumber == 2) {
      _storyNumber = 4;
    }

    else if (_storyNumber == 2 && choiceNumber == 1) {
      _storyNumber = 4;
    } else if (_storyNumber == 2 && choiceNumber == 2) {
      _storyNumber = 5;
    }

    else if (_storyNumber == 3 && choiceNumber == 1) {
      _storyNumber = 6;
    } else if (_storyNumber == 3 && choiceNumber == 2) {
      _storyNumber = 7;
    }

    else if (_storyNumber == 4 && choiceNumber == 1) {
      _storyNumber = 7;
    } else if (_storyNumber == 4 && choiceNumber == 2) {
      _storyNumber = 8;
    }

    else if (_storyNumber == 5 && choiceNumber == 1) {
      _storyNumber = 8;
    } else if (_storyNumber == 5 && choiceNumber == 2) {
      _storyNumber = 9;
    }

    else if (_storyNumber == 6 && choiceNumber == 1) {
      _storyNumber = 9;
    } else if (_storyNumber == 6 && choiceNumber == 2) {
      _storyNumber = 9;
    }

    else if (_storyNumber == 7 && choiceNumber == 1) {
      _storyNumber = 9;
    } else if (_storyNumber == 7 && choiceNumber == 2) {
      _storyNumber = 9;
    }

    else if (_storyNumber == 8 && choiceNumber == 1) {
      _storyNumber = 9;
    } else if (_storyNumber == 8 && choiceNumber == 2) {
      _storyNumber = 9;
    }


    else if (_storyNumber == 3 || _storyNumber == 4  || _storyNumber == 5 ) {
      restart();
    }
  }
  void restart(){
    _storyNumber=0;
  }



  bool buttonShouldBeVisible() {

    return _storyNumber<9;
  }
  bool isFinished(){
    return _storyNumber>=9 ;

  }
}