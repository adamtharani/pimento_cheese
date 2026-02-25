defmodule PimentoCheese.Accounts.User.ContextVerificationChange do
  @moduledoc """
  A change that records the actor from the change context into a process dictionary
  entry, so tests can verify whether the actor was properly propagated.
  """
  use Ash.Resource.Change

  @impl true
  def change(changeset, _opts, context) do
    Process.put(:last_change_context_actor, context.actor)
    changeset
  end
end
