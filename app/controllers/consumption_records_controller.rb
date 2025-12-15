class ConsumptionRecordsController < ApplicationController
  # 1. 確保在所有動作前都載入父級 Believer
  before_action :set_believer

  # 2. 在 Show, Edit, Update, Destroy 動作前載入 ConsumptionRecord
  before_action :set_consumption_record, only: %i[show edit update destroy]

  # GET /believers/1/consumption_records
  def index
    @consumption_records = @believer.consumption_records.order(consumed_at: :desc)
  end

  # GET /believers/1/consumption_records/1
  def show
    # @consumption_record 已經由 set_consumption_record 載入
  end

  # GET /believers/1/consumption_records/new
  def new
    @consumption_record = @believer.consumption_records.new
  end

  # POST /believers/1/consumption_records
  def create
    # 透過父級物件建立消費記錄
    @consumption_record = @believer.consumption_records.new(consumption_record_params)

    if @consumption_record.save
      redirect_to believer_consumption_record_path(@believer, @consumption_record), notice: "消費記錄新增成功！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /believers/1/consumption_records/1/edit
  def edit
    # @consumption_record 已經由 set_consumption_record 載入
  end

  # PATCH/PUT /believers/1/consumption_records/1
  def update
    if @consumption_record.update(consumption_record_params)
      redirect_to believer_consumption_record_path(@believer, @consumption_record), notice: "消費記錄更新成功！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /believers/1/consumption_records/1
  def destroy
    @consumption_record.destroy
    redirect_to believer_consumption_records_url(@believer), notice: "消費記錄已刪除！"
  end

  private

  # 載入父級 Believer 物件
  def set_believer
    @believer = Believer.find(params[:believer_id])
  rescue ActiveRecord::RecordNotFound
    redirect_to believers_path, alert: "找不到對應的信徒。"
  end

  # 載入 ConsumptionRecord 物件
  def set_consumption_record
    @consumption_record = @believer.consumption_records.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to believer_consumption_records_path(@believer), alert: "找不到該消費記錄。"
  end

  # 強參數：允許傳遞的欄位
  def consumption_record_params
    params.require(:consumption_record).permit(
      :item_name,
      :amount,
      :notes,
      :consumed_at
    )
    # 注意：這裡不需要 permit :believer_id，因為我們在 create 中是透過 @believer.consumption_records.new 來設定的。
  end
end
