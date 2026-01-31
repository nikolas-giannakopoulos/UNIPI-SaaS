class JsonWebToken
  HMAC_SECRET = Rails.application.secret_key_base

  # Encode - δημιουργία JWT token
  def self.encode(payload, exp = 24.hours.from_now)
    # Ορίζουμε expiry στις 24 ώρες από τώρα
    payload[:exp] = exp.to_i
    # puts "Creating token for user: #{payload[:user_id]}" # debug
    # Υπογράφουμε το token με το application secret
    JWT.encode(payload, HMAC_SECRET)
  end

  # Decode - ανάγνωση JWT token
  def self.decode(token)
    # Παίρνουμε το payload (πρώτο στοιχείο του decoded array)
    body = JWT.decode(token, HMAC_SECRET)[0]
    HashWithIndifferentAccess.new body
  rescue JWT::DecodeError => e
    # Αν υπάρχει πρόβλημα στο decode πετάμε custom error
    raise ExceptionHandler::InvalidToken, e.message
  end
end
