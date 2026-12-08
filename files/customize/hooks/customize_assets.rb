# frozen_string_literal: true

# アセットの自動読み込み
# assets/ の javascripts/ と stylesheets/ から、表示中の画面に合う名前のファイルを <head> に読み込む
#
# 名前の決まり(.js・.css)
#   all                         全ページ
#   input                       全画面の新規作成・編集(new・edit)
#   {コントローラー}/all         その機能の全画面
#   {コントローラー}/input       その機能の新規作成・編集
#   {コントローラー}/{アクション} その画面だけ
#
# ファイルは public/{カスタマイズ用のディレクトリの名前} のシンボリックリンク(assets/ を指す)から配る
# アセットのコンパイルを通らないため、置く・消す・書き換えるのにRedmineの再起動は要らない
# URLに更新日時をクエリで付け、書き換えたファイルをブラウザに読み直させる
#
# このファイルはカスタマイズ用のディレクトリの hooks/ に置く
# assets/ の場所とURLは、このファイルの置き場所から求める
# リスナーはRedmine::Hook::ViewListenerを継承した時点で自動で登録される
class RedmineCustomizeAssetsHookListener < Redmine::Hook::ViewListener
  CUSTOMIZE_DIR = Pathname.new(__dir__).parent
  ASSETS_DIR = CUSTOMIZE_DIR.join('assets')
  ASSETS_URL = "/#{CUSTOMIZE_DIR.basename}"

  def view_layouts_base_html_head(context = {})
    controller = context[:controller]
    return '' unless controller

    tags = []
    asset_names(controller.controller_name, controller.action_name).each do |name|
      # 1つのファイルで失敗しても、ほかのファイルのタグは出す
      begin
        js_file = ASSETS_DIR.join('javascripts', "#{name}.js")
        css_file = ASSETS_DIR.join('stylesheets', "#{name}.css")
        if js_file.file?
          tags << javascript_include_tag("#{ASSETS_URL}/javascripts/#{name}.js?#{js_file.mtime.to_i}")
        end
        if css_file.file?
          tags << stylesheet_link_tag("#{ASSETS_URL}/stylesheets/#{name}.css?#{css_file.mtime.to_i}")
        end
      rescue StandardError => e
        Rails.logger.warn("Customize assets hook failed for #{name}: #{e.message}")
      end
    end
    tags.join.html_safe
  end

  private

  def asset_names(controller_name, action_name)
    input_action = %w[new edit].include?(action_name)
    [
      'all',
      ('input' if input_action),
      "#{controller_name}/all",
      ("#{controller_name}/input" if input_action),
      "#{controller_name}/#{action_name}"
    ].compact
  end
end
