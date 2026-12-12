# frozen_string_literal: true

# moleculeのテスト用のrakeタスク(verify.ymlで、rake -Tに出ることを確かめる)
namespace :redmine do
  namespace :molecule do
    desc 'molecule: customize task'
    task :customize do
      puts 'molecule: customize task'
    end
  end
end
