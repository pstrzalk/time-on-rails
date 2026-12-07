require "test_helper"

class WorksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @work = works(:one)
    sign_in users(:one)
  end

  test "should get index" do
    get works_url
    assert_response :success
  end

  test "index lists works by date, newest first, with id as tie-breaker" do
    Work.delete_all
    project = projects(:one)
    user = users(:one)

    newer = Work.create!(project: project, user: user, date: Date.new(2025, 3, 10))
    same_date_later = Work.create!(project: project, user: user, date: Date.new(2025, 3, 10))
    older_created_later = Work.create!(project: project, user: user, date: Date.new(2025, 3, 1))

    get works_url(format: :json)
    assert_response :success

    ids = response.parsed_body.map { |work| work["id"] }
    assert_equal [ same_date_later.id, newer.id, older_created_later.id ], ids
  end

  test "should get new" do
    get new_work_url
    assert_response :success
  end

  test "should create work" do
    assert_difference("Work.count") do
      post works_url, params: { work: { project_id: @work.project_id, date: @work.date } }
    end

    assert_redirected_to works_url
  end

  test "should show work" do
    get work_url(@work, format: :json)
    assert_response :success
  end

  test "should get edit" do
    get edit_work_url(@work)
    assert_response :success
  end

  test "should update work" do
    patch work_url(@work), params: { work: { project_id: @work.project_id, date: @work.date } }
    assert_redirected_to works_url
  end

  test "should destroy work" do
    assert_difference("Work.count", -1) do
      delete work_url(@work)
    end

    assert_redirected_to works_url
  end
end
