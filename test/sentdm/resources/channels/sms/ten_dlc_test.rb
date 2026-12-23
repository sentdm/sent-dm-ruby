# frozen_string_literal: true

require_relative "../../../test_helper"

class Sentdm::Test::Resources::Channels::SMS::TenDlcTest < Sentdm::Test::ResourceTest
  def test_add_campaign_required_params
    skip("Mock server tests are disabled")

    response =
      @sent.channels.sms.ten_dlc.add_campaign(
        description: "Appointment reminders for patients who opted in when booking.",
        help_keywords: "HELP",
        help_message: "Example Clinic: Call +12125550100 for help. Reply STOP to opt out.",
        message_flow: "Patients opt in on the booking form by checking a consent box.",
        opt_in_keywords: "START",
        opt_in_message: "Example Clinic: You are subscribed to reminders. Reply STOP to opt out.",
        opt_out_keywords: "STOP",
        opt_out_message: "Example Clinic: You have unsubscribed from reminders.",
        privacy_policy_link: "https://example.com/privacy",
        terms_and_conditions_link: "https://example.com/terms",
        use_cases: [
          {
            sample_messages: ["Reminder: your appointment is tomorrow at 10:00. Reply STOP to opt out."],
            use_case: :ACCOUNT_NOTIFICATION
          }
        ],
        volume: "1000",
        idempotency_key: "req_abc123_retry1"
      )

    assert_pattern do
      response => Sentdm::Channels::APIResponseOfChannelMarket
    end

    assert_pattern do
      response => {
        data: Sentdm::Channels::APIResponseOfChannelMarket::Data | nil,
        error: Sentdm::Channels::APIResponseOfChannelMarket::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_list_campaigns
    skip("Mock server tests are disabled")

    response = @sent.channels.sms.ten_dlc.list_campaigns

    assert_pattern do
      response => Sentdm::Models::Channels::SMS::TenDlcListCampaignsResponse
    end

    assert_pattern do
      response => {
        data: ^(Sentdm::Internal::Type::ArrayOf[Sentdm::Internal::Type::HashOf[Sentdm::Internal::Type::Unknown]]) | nil,
        error: Sentdm::Models::Channels::SMS::TenDlcListCampaignsResponse::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_update_campaign
    skip("Mock server tests are disabled")

    response = @sent.channels.sms.ten_dlc.update_campaign("3f2a6c1e-8b4d-4e2a-9c7f-1d5b0a9e4c21")

    assert_pattern do
      response => Sentdm::Channels::APIResponseOfChannelMarket
    end

    assert_pattern do
      response => {
        data: Sentdm::Channels::APIResponseOfChannelMarket::Data | nil,
        error: Sentdm::Channels::APIResponseOfChannelMarket::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end
end
