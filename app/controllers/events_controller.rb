class EventsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]
  def index
    @events = Event.all
  end

  def new
      @event = Event.new
  end

  def create
    @event = Event.new(event_params)
    @event.creator = current_user
    if @event.save
        redirect_to events_path
    else
        render :new, status: :unprocessable_entity
    end
  end

  def show
    @event = Event.find(params[:id])
  end

private
  def event_params
    params.require(:event).permit(:title, :start_at, :location)
  end
end
