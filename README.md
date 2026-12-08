# Diet Tracker

食事・体重・運動・Todo・買い物をまとめて記録する、個人利用向けPWAです。

## 現在の構成

- 静的Webアプリ（HTML/CSS/JavaScript）
- PWA manifest / Service Worker
- Supabase Auth（メールアドレス・パスワード）
- Supabase Database（ユーザー単位のRow Level Security）

## 1. Supabaseプロジェクトを作成

1. https://supabase.com/ にアクセスしてアカウントを作成・ログインします。
2. New project を選び、プロジェクト名を `diet-tracker` にします。
3. データベースのパスワードを設定し、リージョンは利用者に近い地域を選びます。
4. プロジェクト作成完了まで待ちます。

## 2. データベースを作成

1. Supabaseの対象プロジェクトを開きます。
2. 左側の SQL Editor を開きます。
3. リポジトリ内の `supabase-schema.sql` の内容を貼り付けます。
4. Run を実行します。
5. Table Editor に `tracker_records` テーブルが作成されたことを確認します。

このSQLはRow Level Security（RLS）を有効にし、ログインユーザーが自分のレコードだけを読み書きできるポリシーを設定します。

## 3. アプリの接続情報を設定

Supabaseの Project Settings → API（または Data API / API Keys）で次を確認します。

- Project URL
- anon / publishable key（公開用キー）

アプリにはProject URLと公開用キーを設定します。**service_role / secret keyは絶対にアプリやGitHubに登録しないでください。**

ログイン画面の「Supabase接続設定」を開き、Project URLとanon / publishable keyを入力して保存します。設定値はこのブラウザのlocalStorageに保存されます。iPhoneとPCの両方で同じ接続設定を行ってください。

## 4. 自分専用にする

1. Supabaseの Authentication → Sign In / Providers（または User Signups）を開きます。
2. 最初に自分のアカウントを登録し、メール確認を完了します。
3. 自分のアカウントでログインできることを確認してから、一般ユーザーの新規登録（Allow new users to sign up）を無効にします。
4. これにより、以後は自分のアカウントだけが利用できます。RLSも有効なので、ユーザー間でデータは分離されます。

## 5. GitHub Pagesで公開

1. GitHubで `zono-1/diet-tracker` を開きます。
2. Settings → Pages を開きます。
3. Build and deployment の Source を Deploy from a branch にします。
4. Branch を `main`、フォルダーを `/ (root)` にして Save します。
5. 公開処理が終わると `https://zono-1.github.io/diet-tracker/` で開けます。

## 6. iPhoneに追加

1. iPhoneのSafariで公開URLを開きます。
2. 共有ボタンを押します。
3. 「ホーム画面に追加」を選びます。
4. 追加後はホーム画面のアイコンから起動できます。

## セキュリティ

- リポジトリには個人の体重・食事記録を保存しません。
- 個人データはSupabaseに保存します。
- RLSでログインユーザー自身の行だけにアクセスを許可します。
- GitHub Pagesの画面自体は公開URLでアクセス可能です。データへのアクセスはSupabase認証とRLSで保護します。

## 現在の開発段階

初期画面・記録フォーム・認証UI・PWAファイル・RLS用SQLを配置した初期版です。Supabase接続情報の登録UI、記録編集、グラフ、献立・レシピ・在庫機能などは今後の実装対象です。