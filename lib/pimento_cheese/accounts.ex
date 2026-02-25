defmodule PimentoCheese.Accounts do
  use Ash.Domain

  resources do
    resource PimentoCheese.Accounts.User
  end
end
