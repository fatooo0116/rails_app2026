class ProductsController < ApplicationController
  def index
    @products = Product.available.page(params[:page])
  end

  def show
    @product = Product.find(params[:id])
    @cart_item = CartItem.new
  end


    # # For edit product form
    # def edit
    #   @product = Product.find(params[:id])
    # end
end
