class EventsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]
  before_action :set_event, only: [:show, :edit, :update, :destroy]
  before_action :authorize_event!, only: [:edit, :update, :destroy]
  def index
    @events = Event.all
    # past events
    @past_events = Event.past
                        .left_joins(:invited_users)
                        .where("events.private = ? OR users.id = ?", false, current_user.id)
                        .distinct
    # upcoming events
    @upcoming_events = Event.upcoming
                            .left_joins(:invited_users)
                            .where("events.private = ? OR users.id = ?", false, current_user.id)
                            .distinct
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

  def edit; end

  def update
    if @event.update(event_params)
      redirect_to @event, notice: "Event updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy
    redirect_to events_path, notice: "Event deleted."
  end

  def set_event
    @event = Event.find(params[:id])
  end

  def toggle_visibility
    @event = Event.find(params[:id])
    if @event.creator == current_user
      @event.update(private: !@event.private)
      redirect_to @event, notice: "Visibility changed."
    else
      redirect_to @event, alert: "Not authorized."
    end
  end

  private

  def authorize_event!
    redirect_to events_path, alert: "Not authorized" unless @event.creator == current_user
  end

  def event_params
    params.require(:event).permit(:title, :start_at, :location)
  end
end
