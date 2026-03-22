defmodule ExTurnstileTest do
  use ExUnit.Case

  describe "verify/2" do
    test "returns error for nil token" do
      assert {:error, "Token is required"} = ExTurnstile.verify(nil)
    end

    test "returns error for empty token" do
      assert {:error, "Token is required"} = ExTurnstile.verify("")
    end

    test "returns error when secret_key not configured" do
      Application.delete_env(:ex_turnstile, :secret_key)
      assert {:error, "Turnstile secret_key not configured"} = ExTurnstile.verify("some_token")
    end
  end
end
