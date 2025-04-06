class RenameArticleTitleInArticlesToTitle < ActiveRecord::Migration[8.0]
  def change
    rename_column :articles, :article_title, :title
  end
end
