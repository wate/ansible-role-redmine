redmine
=================

Setup redmine

OS Platform
-----------------

### Debian

- trixie

Role Variables
--------------

### [defaults/main.yml](defaults/main.yml)

設定方法の詳細については[defaults/main.yml](defaults/main.yml)のサンプルコードなどを参照してください。

#### `redmine_repo`

Redmineのリポジトリ

#### `redmine_version`

Redmineのバージョン(ブランチ名)

#### `redmine_additional_environment`

追加の環境設定

#### `redmine_gemfile_local_packages`

追加インストールするgemパッケージ

#### `redmine_mode`

Redmineの動作モード

#### `redmine_db_cfg`

Redmineのデータベース設定(config/database.yml)  
データベースと利用者は、次のときだけ作ります。

- `host`が`localhost`か`127.0.0.1`(省略時は`localhost`)で、データベースのサーバーが同じホストにあるとき
- 別のサーバーのMariaDB・MySQLで、`redmine_db_admin_user`を指定したとき

別のサーバーのPostgreSQLは作りません。データベースと利用者はPostgreSQLの側で用意してください。  
データベースのサーバーは、このロールでは入れません。`mariadb`・`postgresql`などのロールで入れてください。

#### `redmine_db_server_type`

データベースのサーバーの種類(`mariadb`・`mysql`・`postgresql`)  
既定は`redmine_db_cfg`の`adapter`から決めます(`mysql2`は`mariadb`)。MySQLを使うときは`mysql`を指定してください。

#### `redmine_db_admin_user`

別のサーバーのMariaDB・MySQLに、データベースと利用者を作るための管理者のユーザー名  
指定したときだけ作ります。接続先は`redmine_db_cfg`の`host`と`port`(省略時は3306)です。  
値はAnsible Vaultなどで渡してください。

#### `redmine_db_admin_password`

`redmine_db_admin_user`のパスワード  
値はAnsible Vaultなどで渡してください。

#### `redmine_db_user_host`

別のサーバーのMariaDB・MySQLに作る利用者の接続元(既定は`%`)

#### `redmine_cfg`

config/configuration.ymlの設定

#### `redmine_puma_extra_cfg`

Pumaの追加設定

#### `redmine_gem_path`

Gemパッケージのインストール先

#### `redmine_bundler_job`

bundle install/update実行時の並列ジョブ数

#### `redmine_lang`

Redmineの標準の言語設定

#### `redmine_themes`

インストールするテーマ

#### `redmine_plugins`

インストールするプラグイン

#### `redmine_admin`

デフォルトの「システム管理者」の設定

#### `redmine_statuses`

「チケットのステータス」の設定

#### `redmine_trackers`

「トラッカー」の設定

#### `redmine_roles`

「ロール」の設定

#### `redmine_priorities`

「チケットの優先度」の設定

#### `redmine_document_categories`

「文書カテゴリ」」の設定

#### `redmine_time_entry_activities`

「作業分類」」の設定

#### `redmine_issue_custom_fields`

「チケット」の「カスタムフィールド」の設定

#### `redmine_project_custom_fields`

「プロジェクト」の「カスタムフィールド」の設定

#### `redmine_user_custom_fields`

「ユーザー」の「カスタムフィールド」の設定

#### `redmine_settings`

Redmineの設定

#### `redmine_workflows`

「ワークフロー」の設定

#### `redmine_field_permissions`

「フィールドの権限」の設定

#### `redmine_users`

「ユーザー」の設定

#### `redmine_groups`

「グループ」の設定

#### `redmine_issue_queries`

「チケット」の「カスタムクエリ」の設定

#### `redmine_project_queries`

「プロジェクト」の「カスタムクエリ」の設定

#### `redmine_projects`

「プロジェクト」の設定

#### `redmine_attachments`

「添付ファイル」の設定

#### `redmine_view_customize`

「view customizeプラグイン」に登録するデータ

#### `redmine_issue_templates`

「グローバルチケットテンプレート」に登録するデータ

#### `redmine_note_templates`

「グローバルノートテンプレート」に登録するデータ

#### `redmine_cron_vars`

Redmineのcron用変数

#### `redmine_cron_jobs`

Redmineのcron設定

#### `redmine_skip_load_default_data`

インストール時にデフォルトデータのロードをスキップするか否か

#### `redmine_envs`

その他の環境変数  
※「RAILS_ENV」にはredmine_mode変数の値が、「REDMINE_LANG」にはredmine_lang変数の値が設定されます

#### `redmine_register_sidekiq_service`

sidekiqのサービス化を行うか否か

#### `redmine_sidekiq_service_dependencies`

sidekiqサービスの依存関係  
※SystemdのユニットファイルのAfter句に定義する依存サービスを指定します

#### `redmine_customize_base_dir`

カスタマイズ用のディレクトリ(Redmineのルートからの名前)  
Redmineのルートの下に作り、Redmine本体とプラグインを変えずに本体の設定を上書きします  
既定は有効(`custom`)です。`false`か空文字を指定すると無効になり、ディレクトリを作らず、config/additional_environment.rbにも読み込みを書きません  
config/additional_environment.rbが、下の5つのフォルダーを読み込みます  
views/(ビューの差し替え)、locales/(言語ファイル)、assets/(CSS・JS)、hooks/(フック)、tasks/(rakeタスク)  
ロールが作るのは、このディレクトリと、locales/・assets/・hooks/・tasks/です

hooks/の下の.rbは、Redmineの起動時に名前順にすべて読み込みます。  
`Redmine::Hook::ViewListener`などを継承したクラスは、Redmineが自動で登録します。`Redmine::Hook.add_listener`は呼ばないでください(二重に登録されます)。  
ロールは、アセットを読み込むフックリスナーをhooks/customize_assets.rbに置きます。

assets/のjavascripts/とstylesheets/に、次の名前でJS・CSSを置くと、その画面で自動で読み込みます。  
ファイルは、public/の下に作るシンボリックリンク(public/{redmine_customize_base_dirの値})から配ります。  
アセットのコンパイルを通らないため、置く・消す・書き換えるのに、Redmineの再起動は要りません。  
URLには更新日時をクエリで付けるため、書き換えたファイルはブラウザが読み直します。

- `all.js`・`all.css`: 全ページ
- `input.js`・`input.css`: 全画面の新規作成・編集(new・edit)
- `{コントローラー}/all.js`・`{コントローラー}/all.css`: その機能の全画面(例: `issues/all.css`)
- `{コントローラー}/input.js`・`{コントローラー}/input.css`: その機能の新規作成・編集(例: `issues/input.js`)
- `{コントローラー}/{アクション}.js`・`{コントローラー}/{アクション}.css`: その画面だけ(例: `issues/new.js`)

設定を流し込むrakeタスク(import.rake)は、有効ならこのディレクトリのtasks/に、無効ならRedmine本体のlib/tasks/に置きます。  
lib/tasks/のimport.rakeは、RedmineのGitの管理外のファイルです。

#### `redmine_customize_message`

メッセージのカスタマイズ設定  
言語ごとに、カスタマイズ用ベースディレクトリのlocales/へ言語ファイルを作ります  
Redmine本体の言語ファイルの同じキーの表記を上書きします  
`redmine_customize_base_dir`が`false`か空文字のときは使いません

#### `redmine_restore`

Redmineのバックアップデータのリストア  
新規設置時または変数「redmine_restore」にtrueが設定されており、  
変数「redmine_restore_files_archive_file」または「redmine_restore_database_dump_file」に  
リストアデータのパスが設定されている場合のみ実行されます。  
※変数のパスにファイルが存在しない場合、リストア処理はスキップされます。

### [vars/main.yml](vars/main.yml)

設定値については[vars/main.yml](vars/main.yml)を参照してください。

#### `redmine_dependency_packages`

#### `redmine_db_local`

#### `redmine_mariadb_dependency_packages`

#### `redmine_mysql_dependency_packages`

#### `redmine_postgresql_dependency_packages`

#### `redmine_user`

#### `redmine_group`

#### `redmine_root`

#### `redmine_tmp_dir`

#### `redmine_config_dir`

#### `redmine_theme_dir`

#### `redmine_plugin_dir`

#### `redmine_bin_dir`

#### `redmine_customize_enabled`

#### `redmine_customize_dir`

#### `redmine_customize_views_dir`

#### `redmine_customize_locales_dir`

#### `redmine_customize_assets_dir`

#### `redmine_customize_hooks_dir`

#### `redmine_customize_tasks_dir`

#### `redmine_import_rake_dir`

Example Playbook
--------------

```yaml
- hosts: servers
  roles:
    - role: redmine
```

License
--------------

Apache License 2.0
