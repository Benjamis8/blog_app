class CommentsController < ApplicationController
  before_action :set_article

  def index
   		@comments = @article.comments
  end

  def show
   		@comment = @article.comments.find(params[:id])
  end 

  def create
   		@comment = @article.comments.new(comment_params)
  
    if @comment.save
       redirect_to article_path(@article), notice: "comment saved!"
    else
     	flash.alert = "failed saving comment min.10"
     	render "articles/show", status: :unprocessable_entity
    end
  end

  def edit 
   		@comment = @article.comments.find(params[:id])
  end

  def update
    	@comment = @article.comments.find(params[:id])

			if @comment.update(comment_params)
				redirect_to @article, notice: "comment updated!"
			else
				render :edit, status: :unprocessable_entity
			end
 	end

  def destroy
			@comment = @article.comments.find(params[:id])
			@comment.destroy
			redirect_to @article, status: :see_other, notice: "comment deleted"
	end

  private

  def comment_params
   		params.require(:comment).permit(:commenter, :body)
  end

  def set_article 
    	@article = Article.find(params[:article_id])
    end
	end