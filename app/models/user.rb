class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :events, class_name: "Event",
            foreign_key: "id"

  has_many :event_attendances, foreign_key: :attendee_id
  has_many :attended_events, through: :event_attendances

  has_many :event_invitations
  has_many :invited_events, through: :event_invitations, source: :event
end
