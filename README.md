# Gleam Result 类型

## 简介

本 Demo 展示 Gleam 语言中 Result 类型的用法。

Result 是 Gleam 中用于处理错误的核心类型，它表示一个操作可能成功或失败。

## 基本原理

Result 类型有两个变体：
- `Ok(value)` - 操作成功，包含成功值
- `Error(reason)` - 操作失败，包含错误原因

## 启动和使用

### 运行环境

- Gleam 1.0+

### 运行

```bash
gleam run
```

## 教程

### 定义返回 Result 的函数

```gleam
fn safe_divide(a: Int, b: Int) -> Result(Int, String) {
  case b {
    0 -> Error("不能除以零")
    _ -> Ok(a / b)
  }
}
```

### 使用模式匹配处理

```gleam
let result = safe_divide(10, 2)
case result {
  Ok(value) -> io.println("成功: " <> int.to_string(value))
  Error(reason) -> io.println("失败: " <> reason)
}
```

### 常用操作

- `result.map` - 转换成功值
- `result.unwrap` - 获取值或默认值
- `result.try` - 链式操作

## 关键代码详解

```gleam
import gleam/io
import gleam/int
import gleam/result

pub fn main() -> Nil {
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

  // 使用 result.unwrap 获取值或默认值
  let unwrapped = result.unwrap(division_result, 0)
}

fn safe_divide(a: Int, b: Int) -> Result(Int, String) {
  case b {
    0 -> Error("不能除以零")
    _ -> Ok(a / b)
  }
}
```

## 总结

- Result 类型表示操作可能成功或失败
- `Ok(value)` 表示成功，`Error(reason)` 表示失败
- 使用模式匹配处理不同情况
- 提供丰富的标准库函数进行操作
