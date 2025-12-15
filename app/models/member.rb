class Member < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :trackable


  validates :name, presence: true, if: :name_required?
  validates :phone, presence: true

  validates :phone, format: { 
    with: /\A09\d{8}\z/, 
    message: "請輸入有效的手機號碼格式 (例：0912345678)" 
  }


  after_create :send_welcome_email


  has_many :cart_items, dependent: :destroy
  has_many :orders, dependent: :destroy






  def cart_total
    cart_items.sum { |item| item.quantity * item.product.price }
  end

  def cart_count
    cart_items.sum(:quantity)
  end


  
  private
  
  def name_required?
    name.present?
  end

  def send_welcome_email
    UserMailer.welcome_email(self).deliver_now
  end


  


  

end
