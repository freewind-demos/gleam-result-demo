import gleam/io
import gleam/int
import gleam/result

pub fn main() -> Nil {
  // Result 类型表示可能成功或失败的操作
  // Ok(value) 表示成功，Error(reason) 表示失败

  // 使用 Result 进行错误处理
  let division_result = safe_divide(10, 2)
  io.println(case division_result {
    Ok(value) -> "10 / 2 = " <> int.to_string(value)
    Error(reason) -> "错误: " <> reason
  })

  let div_zero = safe_divide(10, 0)
  io.println(case div_zero {
    Ok(value) -> "10 / 0 = " <> int.to_string(value)
    Error(reason) -> "错误: " <> reason
  })

  // 使用 result.map 转换成功值
  let doubled = result.map(division_result, fn(x) { x * 2 })
  io.println(case doubled {
    Ok(value) -> "翻倍: " <> int.to_string(value)
    Error(reason) -> "错误: " <> reason
  })

  // 使用 result.unwrap 获取值或默认值
  let unwrapped = result.unwrap(division_result, 0)
  io.println("unwrap 结果: " <> int.to_string(unwrapped))

  // 使用 result.try 链式操作
  let chained = result.try(division_result, fn(x) { Ok(x + 5) })
  io.println(case chained {
    Ok(value) -> "链式操作: " <> int.to_string(value)
    Error(reason) -> "错误: " <> reason
  })

  io.println("=== Demo 完成 ===")
}

fn safe_divide(a: Int, b: Int) -> Result(Int, String) {
  case b {
    0 -> Error("不能除以零")
    _ -> Ok(a / b)
  }
}
