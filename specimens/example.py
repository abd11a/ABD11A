"""Generate a summary of completed orders."""

from dataclasses import dataclass
from decimal import Decimal

# ============================================================================
# CONSTANTS AND DEFAULTS
# ============================================================================

APP_NAME     = "Order Manager"
MIN_QUANTITY = 1
UNIT_PRICE   = Decimal("25.00")


@dataclass
class Order:
    reference: str
    quantity: int = MIN_QUANTITY
    completed: bool = False

    def total(self) -> Decimal:
        """Calculate the total value of this order."""
        if self.quantity < MIN_QUANTITY:
            raise ValueError("Invalid quantity")
        return self.quantity * UNIT_PRICE


def main() -> None:
    orders = [Order("ORD-001", 3, True), Order("ORD-002", 2)]
    completed = [order for order in orders if order.completed]

    # Display completed orders and their combined value.
    for order in completed:
        print(f"{order.reference}: ${order.total():,.2f}")

    total = sum(order.total() for order in completed)
    print(f"\nTotal: ${total:,.2f}")


if __name__ == "__main__":
    main()
