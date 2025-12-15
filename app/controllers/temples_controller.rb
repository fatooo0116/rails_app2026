class TemplesController < ApplicationController

  before_action :set_temple, only: %i[show edit update destroy]
  
  def index
     @temples = Temple.all
  end

  def show
  end

  def new
    @temple = Temple.new
  end

  def create
    @temple = Temple.new(temple_params)

    if @temple.save
      redirect_to @temple, notice: "Temple was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end



  def edit
  end

  def update
    if @temple.update(temple_params)
      redirect_to @temple, notice: "Temple was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @temple.destroy
    redirect_to temples_path, notice: "Temple was successfully deleted."
  end



  private
  def set_temple
    @temple = Temple.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = "找不到該寺廟記錄"
    redirect_to temples_path
  end

  def temple_params
    params.require(:temple).permit(:name, :address, :phone, :man_dei)
  end

end
