#!/bin/bash

echo "firebaseCLIを確認"
if ! command -v firebase &> /dev/null; then
    echo "firebaseCLIをインストールしてください"
    echo "https://firebase.google.com/docs/cli?hl=ja#setup_update_cli"
    exit 1
fi

echo "flutterfire_cliを確認"
if ! command -v flutterfire &> /dev/null; then
    echo "flutterfire_cliがインストールされていません"
    echo "dart pub global activate flutterfire_cli を実行してください"
    exit 1
fi


echo "firebase関連パッケージをインストール"
flutter pub add firebase_core \
firebase_auth \
firebase_analytics \
cloud_firestore \
cloud_functions \
firebase_crashlytics \
firebase_remote_config
echo "💡firebase関連パッケージのビルド高速化のためにios/Podfileに以下を追加する事を推奨します"
echo "pod 'FirebaseFirestore', :git => 'https://github.com/invertase/firestore-ios-sdk-frameworks.git', :tag => 'x.y.z'"
echo "参考: https://github.com/invertase/firestore-ios-sdk-frameworks"

echo "✅ firebaseの環境確認と依存関係のインストールが完了しました"