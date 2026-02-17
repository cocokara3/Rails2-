def index
  @reservations = current_user.reservations.includes(:room)
end