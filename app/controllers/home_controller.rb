class HomeController < ApplicationController
  def index
    @products = Product.available.limit(8)
  end
end
