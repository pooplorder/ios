UYANIK — YENI REPO / iOS IPA OLUSTURMA PAKETI (CAPACITOR v6)
===========================================================

Bu ZIP, yeni bir GitHub deposuna dogrudan yukleyip iOS (.ipa) dosyasi
uretmek icin hazirlanmis bagimsiz, temiz bir projedir.

YONTEM 1: Mac Olmadan Bulutta IPA Uretme (GitHub Actions - Onerilen)
1. GitHub uzerinde tamamen yeni bir repo olusturun.
2. Bu ZIP icerigini yeni reponun ana dizinine (main) yukleyin.
   (.github/workflows/build-ios-ipa.yml hazirdir.)
3. GitHub > Actions sekmesinde "Build Uyanik iOS IPA" is akisini calistirin.
4. Is tamamlaninca Artifacts altindan "uyanik-ios-ipa" (Uyanik-unsigned.ipa)
   dosyasini indirin.
5. Imzasiz IPA dosyasini Sideloadly veya AltStore ile kendi iPhone cihazina
   imzalayip kurabilirsiniz.

YONTEM 2: macOS + Xcode ile Yerel / App Store / TestFlight IPA
1. ZIP dosyasini bir klasore cikartin.
2. Imzasiz IPA icin terminalde calistirin:
   chmod +x build-ios-ipa.sh && ./build-ios-ipa.sh
3. Apple Developer hesabiyla imzali IPA / TestFlight / App Store icin:
   npx cap open ios
   Xcode icinde Signing & Capabilities alanindan Team secin, sonra
   Product > Archive > Distribute App adimlarini izleyin.
   (ExportOptions.plist sablonu pakete eklenmistir.)

NOTLAR:
- Tum yerel ozellikler (gunluk, kalip isaretleyici, nefes/erteleme, obsesyon
  takibi, olcekler, PDF/CSV) iOS icinde tamamen internetsiz calisir.
- Uzak yapay zeka analizi icin uygulama icinde Settings > tubitak3784
  sekmesinden uzak API sunucu URL adresinizi kontrol edebilirsiniz.
