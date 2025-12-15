class UserMailer < ApplicationMailer
  default from: 'fatooo0116@gmail.com'

  def welcome_email(user)
    @user = user
    @url = 'http://yourdomain.com/login'
    mail(to: @user.email, subject: 'Welcome to My App')
  end
end
