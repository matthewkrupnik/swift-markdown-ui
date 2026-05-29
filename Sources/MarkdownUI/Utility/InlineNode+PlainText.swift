import Foundation

extension Sequence where Element == InlineNode {
  func renderPlainText() -> String {
    self.collect { inline in
      switch inline {
      case .text(let content):
        return [content]
      case .softBreak:
        return [" "]
      case .lineBreak:
        return ["\n"]
      case .code(let content):
        return [content]
      case .html(let content):
        return [content]
      case .spoiler(_, let children):
        return [children.renderPlainText()]
      case .superscript(_, let children):
        return [children.renderPlainText()]
      default:
        return []
      }
    }
    .joined()
  }
}
