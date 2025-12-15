class StaffsController < ApplicationController
  before_action :set_staff, only: %i[show edit update]

  def index
    @staff = Staff.includes(:temple).all
  end

  def show
  end

  def new
    @staff = Staff.new
  end

  def create
    @staff = Staff.new(staff_params)
    if @staff.save
      redirect_to @staff, notice: "職員新增成功！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @staff.update(staff_params)
      redirect_to @staff, notice: "職員更新成功！"
    else
      render :edit, status: :unprocessable_entity
    end
  end


  def destroy
    @staff = Staff.find(params[:id])
    @staff.destroy
    redirect_to @staff, notice: "職員已刪除！"
  end





  private

  def set_staff
    @staff = Staff.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = "找不到該職員"
    redirect_to staff_path and return
  end

  def staff_params
    params.require(:staff).permit(:temple_id, :name, :role, :group)
  end
end
