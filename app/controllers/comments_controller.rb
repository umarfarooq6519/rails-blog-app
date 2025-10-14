class CommentsController < ApplicationController
  before_action :authenticate_user!, only: :destroy

  def create
    @article = Article.find(params[:article_id])
    attrs = comment_params
    # Ensure a valid status if the model validates it but the form doesn't send it
    attrs[:status] ||= "public"

    @comment = @article.comments.build(attrs)

    if @comment.save
      # enqueue mail to article creator whenever comment is successfully saved
      CommentMailer.with(comment: @comment).notify_article_author.deliver_later
      redirect_to article_path(@article)
    else
      # render the article show so validation errors are displayed
      render 'articles/show', status: :unprocessable_entity
    end
  end

  def destroy
    @article = Article.find(params[:article_id])
    @comment = @article.comments.find(params[:id])
    @comment.destroy
    redirect_to article_path(@article), status: :see_other
  end

  private
    def comment_params
      params.require(:comment).permit(:commenter, :body, :status)
    end
end
