defmodule Raylixir do
  @moduledoc """
  A simple game
  Documentation for `Raylixir`.
  """
  import Bitwise

  import Exray.Core.Window
  import Exray.Core.Drawing
  import Exray.Core.Timing
  import Exray.Core.Input.Keyboard
  import Exray.Core.KeyCodes
  import Exray.Core.Misc

  def run(width \\ 800, height \\ 600) do

    init_window(width, height, "Raylixir")

    set_target_fps(60)
    main_loop()

    close_window()
    :ok
  end

  defp main_loop() do
    unless window_is_ready?(), do: main_loop()
    unless window_should_close?() do
      ev = handle_keys()
      case ev do
        :quit -> :ok
        _ ->
          update()
          draw()
          main_loop()
      end
    end
  end

  defp handle_keys() do
    q = key_q()
    case get_key_pressed() do
      ^q -> :quit
      _  -> :ignore
    end
  end


  defp update() do
  end

  defp draw() do
    clear_background(Exray.Utils.Colors.green())
    begin_drawing()
    end_drawing()
  end

end
