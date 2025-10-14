class CommentMailer < ApplicationMailer
    def notify_article_author
        @comment = params[:comment]
        @article = @comment.article
        author = @article.user
        commenter_email = params[:commenter_email] || "noreply@blog-app.com"

        return if author.nil? || author.email.blank?

        mail(
            to: author.email, 
            from: commenter_email,
            subject: "New comment on '#{@article.title}'"
        )
    end
end