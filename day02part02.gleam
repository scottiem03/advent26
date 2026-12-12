import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

fn get_instructions() -> String {
  let assert Ok(instructions) = simplifile.read(from: "src/data.txt")
  instructions |> string.trim
}

fn next_color(c: String) -> String {
  case c {
    "r" -> "o"
    "o" -> "y"
    "y" -> "g"
    "g" -> "b"
    "b" -> "v"
    "v" -> "r"
    _ -> "invalid"
  }
}

fn dist_to_next(this_color: String, target: String) -> Int {
  case this_color == target {
    True -> 6
    False -> 1 + dist_helper(next_color(this_color), target)
  }
}

fn dist_helper(this_color: String, target: String) -> Int {
  case this_color == target {
    True -> 0
    False -> 1 + dist_helper(next_color(this_color), target)
  }
}

fn sort_remaining_by_dist(instructions: List(String)) -> List(String) {
  let assert [first, ..rest] = instructions
  // only gets called when list has enough in it
  rest
  |> list.map(fn(x) { #(x, dist_to_next(first, x)) })
  |> list.sort(fn(x, y) { int.compare(y.1, x.1) })
  |> list.map(fn(x) { x.0 })
  |> list.prepend(first)
  |> echo
}

fn traverse(instructions: List(String)) -> Int {
  case instructions {
    [] -> 0
    [_] -> 0
    [a, b] -> dist_to_next(a, b)
    [a, b, ..rest] ->
      dist_to_next(a, b) + traverse(sort_remaining_by_dist([b, ..rest]))
  }
}

pub fn main() -> Nil {
  let t = get_instructions()

  string.to_graphemes(t)
  |> list.prepend("r")
  |> sort_remaining_by_dist
  |> traverse
  |> int.to_string
  |> io.println
}
