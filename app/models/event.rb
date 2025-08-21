class Event < ApplicationRecord
    belongs_to :creator, class_name: "User", optional: true

    has_many :event_attendances, foreign_key: :attended_event_id
    has_many :attendees, through: :event_attendances, source: :attendee

    scope :past, -> { where("start_at <= ?", Time.current).order(start_at: :desc) }
    scope :upcoming, -> { where("start_at > ?", Time.current).order(start_at: :asc) }

    scope :public_events, -> { where(private: false) }
    scope :private_events, -> { where(private: true) }

    has_many :event_invitations
    has_many :invited_users, through: :event_invitations, source: :user
end
