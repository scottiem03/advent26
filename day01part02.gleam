import gleam/int
import gleam/io
import gleam/list
import gleam/result as rs
import gleam/string as str
import simplifile as fs

fn get_nums_list() -> List(Int) {
  let assert Ok(records) = fs.read(from: "src/data.txt")
  records
  |> str.split("\r\n")
  |> list.map(fn(x) { rs.unwrap(int.parse(x), 0) })
}

fn freqs(nums: List(Int)) -> List(#(Int, Int)) {
  list.map(nums, fn(x) { #(x, list.count(nums, fn(y) { y == x })) })
  |> list.unique
}

pub fn main() -> Nil {
  let nums = get_nums_list()

  freqs(nums)
  |> list.sort(fn(x, y) { int.compare(x.1, y.1) })
  |> list.take(3)
  |> list.fold(1, fn(n, t) { n * t.0 })
  |> int.to_string
  |> io.println
}
