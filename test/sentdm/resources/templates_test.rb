# frozen_string_literal: true

require_relative "../test_helper"

class Sentdm::Test::Resources::TemplatesTest < Sentdm::Test::ResourceTest
  def test_create
    skip("Mock server tests are disabled")

    response = @sent.templates.create

    assert_pattern do
      response => Sentdm::APIResponseTemplate
    end

    assert_pattern do
      response => {
        data: Sentdm::Template | nil,
        error: Sentdm::ErrorDetail | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @sent.templates.retrieve("7ba7b820-9dad-11d1-80b4-00c04fd430c8")

    assert_pattern do
      response => Sentdm::APIResponseTemplate
    end

    assert_pattern do
      response => {
        data: Sentdm::Template | nil,
        error: Sentdm::ErrorDetail | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_update
    skip("Mock server tests are disabled")

    response = @sent.templates.update("7ba7b820-9dad-11d1-80b4-00c04fd430c8")

    assert_pattern do
      response => Sentdm::APIResponseTemplate
    end

    assert_pattern do
      response => {
        data: Sentdm::Template | nil,
        error: Sentdm::ErrorDetail | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @sent.templates.list

    assert_pattern do
      response => Sentdm::Internal::TemplatesPage
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Sentdm::TemplateListItem
    end

    assert_pattern do
      row => {
        customer_id: String,
        id: String | nil,
        auto_reply_action: String | nil,
        auto_reply_channel: String | nil,
        auto_reply_keywords: ^(Sentdm::Internal::Type::ArrayOf[String]) | nil,
        auto_reply_number_type: String | nil,
        auto_reply_sender: String | nil,
        category: String | nil,
        channel_statuses: ^(Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateChannelStatus]) | nil,
        channels: ^(Sentdm::Internal::Type::ArrayOf[String]) | nil,
        content_format: String | nil,
        created_at: Time | nil,
        created_by_agent_id: String | nil,
        definition: Sentdm::AnyTemplateDefinition | nil,
        is_published: Sentdm::Internal::Type::Boolean | nil,
        language: String | nil,
        name: String | nil,
        slug: String | nil,
        status: String | nil,
        updated_at: Time | nil,
        variables: ^(Sentdm::Internal::Type::ArrayOf[String]) | nil
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @sent.templates.delete("7ba7b820-9dad-11d1-80b4-00c04fd430c8")

    assert_pattern do
      response => nil
    end
  end
end
