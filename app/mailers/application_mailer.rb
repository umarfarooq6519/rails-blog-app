class ApplicationMailer < ActionMailer::Base
  default from: "no-reply@blog-app.com"
  layout "mailer"
end
