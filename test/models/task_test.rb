require "test_helper"

class TaskTest < ActiveSupport::TestCase
  setup { @user = users(:one) }

  test "é válida com título e usuário" do
    task = @user.tasks.build(title: "Estudar Rails")
    assert task.valid?
  end

  test "é inválida sem título" do
    task = @user.tasks.build(title: nil)
    assert_not task.valid?
    assert_includes task.errors[:title], "não pode ficar em branco"
  end

  test "nasce como pendente por padrão" do
    task = @user.tasks.create!(title: "Nova tarefa")
    assert_not task.done?
  end

  test "prioridade padrão é baixa" do
    task = @user.tasks.create!(title: "Sem prioridade definida")
    assert_equal "baixa", task.priority
  end

  test "enum de prioridade aceita os três níveis" do
    assert_equal({ "baixa" => 1, "media" => 2, "alta" => 3 }, Task.priorities)
  end

  test "atrasada? é verdadeiro para prazo vencido ainda não concluído" do
    task = @user.tasks.build(title: "Atrasada", due_date: Date.current - 1, done: false)
    assert task.atrasada?
  end

  test "atrasada? é falso quando concluída" do
    task = @user.tasks.build(title: "Concluída no prazo", due_date: Date.current - 1, done: true)
    assert_not task.atrasada?
  end

  test "atrasada? é falso sem prazo" do
    task = @user.tasks.build(title: "Sem prazo", due_date: nil)
    assert_not task.atrasada?
  end

  test "scope pendentes retorna apenas não concluídas" do
    @user.tasks.create!(title: "Pendente", done: false)
    @user.tasks.create!(title: "Feita", done: true)
    assert @user.tasks.pendentes.all? { |t| !t.done? }
  end
end
