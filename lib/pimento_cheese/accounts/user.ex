defmodule PimentoCheese.Accounts.User do
  use Ash.Resource,
    domain: PimentoCheese.Accounts,
    data_layer: Ash.DataLayer.Ets

  actions do
    defaults [:read, :destroy]

    create :create do
      accept [:email, :name]
    end

    update :update do
      require_atomic? false
      accept [:email, :name]

      change __MODULE__.ContextVerificationChange
    end
  end

  attributes do
    uuid_primary_key :id

    attribute :email, :string do
      allow_nil? false
      public? true
    end

    attribute :name, :string do
      allow_nil? false
      public? true
    end

    timestamps()
  end
end
