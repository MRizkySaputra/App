import 'package:app_abs/fitur/notifikasi/models/notification_type.dart';

class NotificationRepository {
  List<NotificationItem> getNotifications(){
    return [
      NotificationItem(
        title: 'Konfimasi Pesanan', 
        massage: 'Pesanan Anda #12345 telah di konfimasi dan sedang di proses', 
        time: '15 menit lalu', 
        type: NotificationType.order,
        isRead: true,
      ),
      NotificationItem(
        title: 'Penawaran Special!!', 
        massage: 'Dapatkan diskon sampai dengan 30%', 
        time: '3 menit lalu', 
        type: NotificationType.promo,
        isRead: true,
      ),
      NotificationItem(
        title: 'Dalam pengiriman', 
        massage: 'Pesanan kamu #1232345 sedang dalam pengiriman', 
        time: '3 menit lalu', 
        type: NotificationType.delivery,
        isRead: true,
      ),
      NotificationItem(
        title: 'Pembayaran Berhasil', 
        massage: 'Pembayaran #121278 Berhasil', 
        time: '1 menit lalu', 
        type: NotificationType.payment,
        isRead: true,
      ),
    ];
  }
}