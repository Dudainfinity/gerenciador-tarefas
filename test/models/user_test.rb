require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "downcases and strips email_address" do
    user = User.new(email_address: " DOWNCASED@EXAMPLE.COM ")
    assert_equal("downcased@example.com", user.email_address)
  end

  test "é válido com e-mail e senha adequados" do
    user = User.new(email_address: "novo@example.com", password: "secret123", password_confirmation: "secret123")
    assert user.valid?
  end

  test "rejeita senha menor que 6 caracteres" do
    user = User.new(email_address: "curto@example.com", password: "123", password_confirmation: "123")
    assert_not user.valid?
    assert_not_empty user.errors[:password]
  end

  test "rejeita e-mail em formato inválido" do
    user = User.new(email_address: "sem-arroba", password: "secret123", password_confirmation: "secret123")
    assert_not user.valid?
    assert_not_empty user.errors[:email_address]
  end

  test "rejeita e-mail duplicado" do
    duplicado = User.new(email_address: users(:one).email_address, password: "secret123", password_confirmation: "secret123")
    assert_not duplicado.valid?
    assert_not_empty duplicado.errors[:email_address]
  end

  test "possui muitas tarefas" do
    assert_respond_to users(:one), :tasks
  end
end
