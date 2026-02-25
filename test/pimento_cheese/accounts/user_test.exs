defmodule PimentoCheese.Accounts.UserTest do
  use ExUnit.Case, async: true

  alias PimentoCheese.Accounts.User

  setup do
    user =
      User
      |> Ash.Changeset.for_create(:create, %{email: "test@example.com", name: "Test User"})
      |> Ash.create!()

    %{user: user}
  end

  test "actor is visible in change context when passed to for_update", %{
    user: user
  } do
    actor = %{id: 1000}

    updated_user =
      user
      |> Ash.Changeset.for_update(:update, %{name: "Updated User"}, actor: actor)
      |> Ash.update!()

    assert updated_user.name == "Updated User"
    assert Process.get(:last_change_context_actor) == actor
  end

  test "actor is nil in change context when passed only to update!, not for_update", %{
    user: user
  } do
    actor = %{id: 1000}

    # BUG: actor is passed to Ash.update! but NOT to Ash.Changeset.for_update.
    # The change's context.actor ends up nil even though an actor was provided.
    updated_user =
      user
      |> Ash.Changeset.for_update(:update, %{name: "Updated User"})
      |> Ash.update!(actor: actor)

    assert updated_user.name == "Updated User"

    # This demonstrates the bug: the actor SHOULD be %{id: 1000} but is nil
    assert Process.get(:last_change_context_actor) == actor
  end
end
