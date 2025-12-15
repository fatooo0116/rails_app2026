class Temple < ApplicationRecord
    has_many :staff, dependent: :destroy  # optional: deletes staff when temple is deleted
end
