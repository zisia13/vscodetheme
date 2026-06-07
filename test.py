import sys

from typing import (
    TypeAlias,
    List,
    Union,
    TypeVar
)

Number: TypeAlias = int

class C:
    def __init__(self, x: int, y: int, name: str):
        self.x = x
        self.y = y
        self.name = name

    def add(n1: Number, n2: Number) -> Number:
        return n1 + n2
    
    @staticmethod
    def hello() -> str:
        return "Hello, World!" 

