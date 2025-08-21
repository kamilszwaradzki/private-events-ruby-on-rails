class EventAttendancesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event

  def create
    attendance = @event.event_attendances.build(attendee: current_user)

    if attendance.save
      redirect_to @event, notice: "You are now attending this event."
    else
      redirect_to @event, alert: "Something went wrong, please try again."
    end
  end

  def destroy
    attendance = @event.event_attendances.find_by(attendee: current_user)
    if attendance&.destroy
      redirect_to @event, notice: "You are no longer attending this event."
    else
      redirect_to @event, alert: "Something went wrong, please try again."
    end
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end
end
