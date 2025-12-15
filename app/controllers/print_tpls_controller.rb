class PrintTplsController < ApplicationController
  before_action :set_print_tpl, only: %i[show edit update destroy]

  # GET /print_tpls
  def index
    @print_tpls = PrintTpl.all.order(:name)
  end

  # GET /print_tpls/1
  def show
    # @print_tpl 由 set_print_tpl 載入
  end

  # GET /print_tpls/new
  def new
    @print_tpl = PrintTpl.new
  end

  # GET /print_tpls/1/edit
  def edit
    # @print_tpl 由 set_print_tpl 載入
  end

  # POST /print_tpls
  def create
    @print_tpl = PrintTpl.new(print_tpl_params)

    if @print_tpl.save
      redirect_to @print_tpl, notice: "列印模板已成功創建。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /print_tpls/1
  def update
    if @print_tpl.update(print_tpl_params)
      redirect_to @print_tpl, notice: "列印模板已成功更新。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /print_tpls/1
  def destroy
    @print_tpl.destroy
    redirect_to print_tpls_url, notice: "列印模板已成功刪除。"
  end

  private

  def set_print_tpl
    @print_tpl = PrintTpl.find(params[:id])
  end

  # 強參數：允許傳遞的欄位
  def print_tpl_params
    params.require(:print_tpl).permit(
      :name,
      :template_type,
      :image_url,
      :content,
      :description,
      # 允許 fields_config 傳遞一個 JSON 字串或 hash
      :fields_config
    )
  end
end
