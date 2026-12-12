# frozen_string_literal: true

# moleculeのテスト用のフックリスナー(verify.ymlで、全ページの末尾に出ることを確かめる)
class MoleculeCustomizeHookListener < Redmine::Hook::ViewListener
  def view_layouts_base_body_bottom(_context = {})
    '<!-- molecule: customize hook -->'.html_safe
  end
end
