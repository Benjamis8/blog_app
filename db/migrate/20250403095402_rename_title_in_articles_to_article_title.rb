class RenameTitleInArticlesToArticleTitle < ActiveRecord::Migration[8.0]
  def change
    rename_column :articles, :title, :article_title
  end
end
