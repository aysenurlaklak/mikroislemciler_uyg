Mikroislemciler Dersi Uygulamalari

Bu repository, Mikroislemciler dersi kapsaminda Atmel/Microchip Studio kullanilarak
gelistirilen mikrodenetleyici (Atmega2560 kullanılmıştır) uygulamalarını içermektedir.

Projeler Assembly dili ile yazılmış olup, mikrodenetleyicilerin
düşük seviyeli donanım kontrolünü, port işlemlerini, sayaçları, zamanlayıcıları
ve çevresel birimleri anlamaya yönelik çalışmalardan oluşmaktadır.


Proje Listesi

Mikro-PORTA-sola-sinyal
- LED’lerin sola doğru kaydırılması

deneme
- Temel mikrodenetleyici yapılandırması
- Basit giriş/çıkış (I/O) işlemleri

karasimsek
- LED kaydırma 
- Sıralı port kontrolü
- Zamanlamaya dayalı LED animasyonu

lcd_kod
- LCD ile haberleşme
- LCD başlatma (initialization) ve veri gösterimi
- `lcd.inc` dosyası ile modüler yapı

mikro18_12
- Genel mikroişlemci uygulaması
- Register ve port kullanımı

sayac
- Sayaç uygulaması
- Artan sayma işlemleri

sevenSegment / seven_segment3
- Seven segment display kontrolü
- Sayısal gösterim uygulamaları
- seven_segment3--> ekrana end yazdıran kod
-sevenSeg301--> ekrana 3 0 1 değerlerini yazdırır.

terstensayac
- Azalan sayma işlemleri

uyg1
- Temel mikrodenetleyici uygulaması
- Port ve register işlemleri

yeniden
- Pekiştirme amaçlı uygulama
- Proje yapısının doğru kurulmasına odaklanılmıştır


NOT:
Sadece kaynak kodlar ve gerekli proje dosyaları paylaşılmıştır. Gereksiz dosyalar gitignore kullanılarak özellikle repository dışında bırakılmıştır.

