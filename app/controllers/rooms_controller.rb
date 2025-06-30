class RoomsController < ApplicationController
  def index
  @rooms = Room.all

  render json: @rooms
  end

  def show
    @room = Room.find(params[:id])

    render json: @room
  end

  def create
    @room = Room.create!(
      user_id: params["user_id"],
      address: params["address"],
      city: params["city"],
      state: params["state"],
      price: params["price"],
      description: params["description"],
      home_type: params["home_type"],
      room_type: params["room_type"],
      total_occupancy: params["total_occupancy"],
      total_bedrooms: params["total_bedrooms"],
      total_bathrooms: params["total_bathrooms"]
    )

    if @room.valid?
      render json: { message: "Room Created!" }
    else
      render json: { error: @room.errors.full_messages }
    end
  end

  def update
    @room = Room.find(params[:id])
    @room.update(
      user_id: params["user_id"] || @room.user_id,
      address: params["address"] || @room.address,
      city: params["city"] || @room.city,
      state: params["state"] || @room.state,
      price: params["price"] || @room.price,
      description: params["description"] || @room.description,
      home_type: params["home_type"] || @room.home_type,
      room_type: params["room_type"] || @room.room_type,
      total_occupancy: params["total_occupancy"] || @room.total_occupancy,
      total_bedrooms: params["total_bedrooms"] || @room.total_bedrooms,
      total_bathrooms: params["total_bathrooms"] || @room.total_bathrooms
    )

    if @room.valid?
      render json: { message: "Room Updated!" }
    else
      render json: { error: @room.errors.full_messages }
    end
  end

  def destroy
    @room = Room.find(params[:id])
    @room.destroy

    if @room.valid?
      render json: { message: "Room Deleted!" }
    else
      render json: { error: @room.errors.full_messages }
    end
  end
end
