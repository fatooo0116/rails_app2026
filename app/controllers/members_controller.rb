class MembersController < ApplicationController
    # 確保只有登入的會員才能訪問
    before_action :authenticate_member!
    
    def dashboard
      # 會員專屬儀表板頁面
      @current_member = current_member
    end
  end