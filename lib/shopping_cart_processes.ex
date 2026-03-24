defmodule ShoppingCartProcesses do
  @moduledoc """
  Documentation for `ShoppingCartProcesses`.
  """

  def start_cart do
    Task.start(fn -> listen([]) end)
  end

  defp listen(cart) do
    receive do
      {:add_item, item} ->
        IO.puts("Item added to cart: #{item}")
        new_cart = [item | cart]
        listen(new_cart)

      {:remove_item, item} ->
        case item in cart do
          true ->
            IO.puts("Item removed from cart: #{item}")
            new_cart = List.delete(cart, item)
            listen(new_cart)

          false ->
            IO.puts("Item not found in cart: #{item}")
            listen(cart)
        end

      # {:remove_item, item} ->
      #   IO.puts("Item removed from cart: #{item}")
      #   listen()

      # {:checkout} ->
      #   IO.puts("Checkout process started.")
      #   listen()

      :show_cart ->
        IO.puts("Cart: #{inspect(cart)}")
        listen(cart)

        # {:exit} ->
        #   IO.puts("Exiting shopping cart process.")
        #   :ok
    end
  end
end
