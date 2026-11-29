defmodule ShelleyPlants.EmailLayoutTest do
  use ExUnit.Case, async: true

  alias ShelleyPlants.EmailLayout

  @content %{subject: "Hi", preheader: "Hi", heading: "Hi", greeting: "Hi,"}

  describe "build/2" do
    test "drops BCC addresses that are already recipients (case-insensitive)" do
      email =
        EmailLayout.build(@content,
          to: {"Nursery", "Nursery@Example.com"},
          bcc: ["nursery@example.com ", "scott@example.com"]
        )

      assert email.to == [{"Nursery", "Nursery@Example.com"}]
      assert email.bcc == [{"", "scott@example.com"}]
    end

    test "allows no BCC" do
      email = EmailLayout.build(@content, to: "a@example.com")
      assert email.bcc == []
    end
  end
end
