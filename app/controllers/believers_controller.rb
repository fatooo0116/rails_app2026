class BelieversController < ApplicationController
  # 在 Show, Edit, Update, Destroy 動作前載入信徒物件
  before_action :set_believer, only: %i[show edit update destroy]
  before_action :set_form_data, only: %i[new edit] # 新增此行

  # GET /believers
  def index
    # 取得所有信徒，並分頁 (如果需要)
    @believers = Believer.all
  end

  # GET /believers/1
  def show
    # @believer 已經由 set_believer 載入
  end

  # GET /believers/new
  def new
    # 建立一個新的信徒實例以供表單使用
    @believer = Believer.new
  end

  # POST /believers
  def create
    @believer = Believer.new(believer_params)

    if @believer.save
      # 成功：重定向到 show 頁面
      redirect_to @believer, notice: "信徒新增成功！"
    else
      # 失敗：重新渲染 new 頁面，顯示錯誤
      render :new, status: :unprocessable_entity
    end
  end

  # GET /believers/1/edit
  def edit
    # @believer 已經由 set_believer 載入
  end

  # PATCH/PUT /believers/1
  def update
    if @believer.update(believer_params)
      # 成功：重定向到 show 頁面
      redirect_to @believer, notice: "信徒資料更新成功！"
    else
      # 失敗：重新渲染 edit 頁面，顯示錯誤
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /believers/1
  def destroy
    @believer.destroy!
    # 成功：重定向到 index 頁面
    redirect_to believers_url, notice: "信徒已刪除！"
  end





  private

  # 通用方法：在動作開始前載入信徒
  def set_believer
    # 使用 find 找尋 ID，如果找不到會拋出 ActiveRecord::RecordNotFound
    @believer = Believer.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    # 找不到記錄時的錯誤處理
    redirect_to believers_path, alert: "找不到該信徒資料。"
  end


  # 新增一個 private 方法來準備表單所需的集合資料
  def set_form_data
    # 選擇所有被標記為戶主的信徒作為可選戶主列表
    @household_heads = Believer.where(is_household_head: true).order(:name)

    # 選擇所有關係類型
    @relationship_types = RelationshipType.all.order(:name)

    # 假設您也有 Temple Model
    @temples = Temple.all.order(:name)
  end


  # 強參數：定義允許傳遞給 Model 的欄位
  def believer_params
      # ... (使用修正後的強參數) ...
      params.require(:believer).permit(
        :temple_id, :name, :gender, :id_number, :solar_birthday, :lunar_birthday,
        :lunar_birthday_year, :birth_hour, :zodiac, :phone, :mobile, :address,
        :notes, :is_household_head,
        :household_head_id,     # <-- 選擇戶主的外鍵
        :relationship_type_id   # <-- 選擇關係類型的外鍵
      )
    end
end
