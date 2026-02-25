# PimentoCheese

A minimal reproduction of a bug in the [Ash Framework](https://ash-hq.org/) where the `actor` is not propagated to a change's context when it is passed to `Ash.update!/2`

## The Bug

When an actor is provided to `Ash.Changeset.for_update/4` it is correctly available in `context.actor` inside a change:

```elixir
user
|> Ash.Changeset.for_update(:update, %{name: "New Name"}, actor: actor)
|> Ash.update!()
# context.actor == actor ✓
```

But when the actor is passed **only** to `Ash.update!/2`, `context.actor` is `nil` inside the change even though the actor was provided:

```elixir
user
|> Ash.Changeset.for_update(:update, %{name: "New Name"})
|> Ash.update!(actor: actor)
# context.actor == nil  ✗  (bug)
```

## Reproducing

```sh
mix deps.get
mix test
```

The second test in `test/pimento_cheese/accounts/user_test.exs` will fail, demonstrating the bug.
