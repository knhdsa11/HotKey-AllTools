import ast
import operator
import re

OPS = {
    ast.Add: operator.add,
    ast.Sub: operator.sub,
    ast.Mult: operator.mul,
    ast.Div: operator.truediv,
    ast.FloorDiv: operator.floordiv,
    ast.Pow: operator.pow,
}

def calc(expr):
    # ⭐ อนุญาตให้พิมพ์ ,
    expr = expr.replace(",", "")
    expr = re.sub(r"\s+", "", expr)

    def eval_(node):
        if isinstance(node, ast.BinOp):
            if type(node.op) not in OPS:
                raise ValueError("operator ไม่รองรับ")
            return OPS[type(node.op)](eval_(node.left), eval_(node.right))

        elif isinstance(node, ast.Constant):
            return node.value

        elif isinstance(node, ast.Num):
            return node.n

        else:
            raise ValueError("รูปแบบไม่ถูกต้อง")

    tree = ast.parse(expr, mode="eval")
    return eval_(tree.body)

while True:
    expr = input("Calculator: ")

    if expr.lower() in ("exit", "quit"):
        break

    result = calc(expr)

    # ⭐ ใส่ , ตอนแสดงผล
    if isinstance(result, int):
        print(f"{result:,}")
    else:
        print(f"{result:,.2f}")
