class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  

  protect_from_forgery with: :exception
  before_action :authenticate_member!
  before_action :configure_permitted_parameters, if: :devise_controller?




  # 防止 CSRF 攻擊
  protect_from_forgery with: :exception
  
  # 設定 Devise 允許的參數
  before_action :configure_permitted_parameters, if: :devise_controller?
  
  private
  
  def configure_permitted_parameters
    # 註冊時允許的參數
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :phone])
    # 更新帳戶時允許的參數
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :phone])
  end
  
  # 登入後重導向
  def after_sign_in_path_for(resource)
    members_dashboard_path
  end
  
  # 登出後重導向
  def after_sign_out_path_for(resource_or_scope)
    root_path
  end

end
