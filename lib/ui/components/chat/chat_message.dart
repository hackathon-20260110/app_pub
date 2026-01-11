/// チャットメッセージのUI表示用データ構造
///
/// オンボーディングや通常チャットなど、異なるデータモデルから
/// チャットUIコンポーネントで使用するための共通形式に変換する際に使用します。
typedef ChatMessageView = ({
  /// メッセージの一意識別子
  String id,

  /// メッセージ本文
  String content,

  /// メッセージの作成日時
  DateTime createdAt,

  /// このメッセージが現在のユーザーからのものかどうか
  bool isFromCurrentUser,

  /// メッセージ送信者の名前（オプション）
  String? senderName,

  /// メッセージ送信者のアバターURL（オプション）
  String? avatarUrl,
});
