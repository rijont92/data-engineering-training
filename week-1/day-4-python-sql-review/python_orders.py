orders = [
    {
        "order_id": 1,
        "customer_name": "Arta",
        "city": "Vushtrri",
        "product": "Laptop",
        "category": "Electronics",
        "quantity": 1,
        "price": 700,
        "status": "completed",
        "order_date": "2026-07-01"
    },
    {
        "order_id": 2,
        "customer_name": "Blend",
        "city": "Prishtina",
        "product": "Mouse",
        "category": "Accessories",
        "quantity": 2,
        "price": 15,
        "status": "completed",
        "order_date": "2026-07-01"
    },
    {
        "order_id": 3,
        "customer_name": "Arta",
        "city": "Vushtrri",
        "product": "Keyboard",
        "category": "Accessories",
        "quantity": 1,
        "price": 40,
        "status": "cancelled",
        "order_date": "2026-07-02"
    },
    {
        "order_id": 4,
        "customer_name": "Dren",
        "city": "Mitrovica",
        "product": "Monitor",
        "category": "Electronics",
        "quantity": 1,
        "price": 180,
        "status": "completed",
        "order_date": "2026-07-02"
    },
    {
        "order_id": 5,
        "customer_name": "Elira",
        "city": "Prishtina",
        "product": "Mouse",
        "category": "Accessories",
        "quantity": 1,
        "price": 15,
        "status": "completed",
        "order_date": "2026-07-03"
    },
    {
        "order_id": 6,
        "customer_name": "Dren",
        "city": "Mitrovica",
        "product": "Laptop",
        "category": "Electronics",
        "quantity": 1,
        "price": 700,
        "status": "pending",
        "order_date": "2026-07-03"
    },
    {
        "order_id": 7,
        "customer_name": "Nora",
        "city": "Vushtrri",
        "product": "Headphones",
        "category": "Accessories",
        "quantity": 1,
        "price": 50,
        "status": "completed",
        "order_date": "2026-07-04"
    },
    {
        "order_id": 8,
        "customer_name": "Leart",
        "city": "Peja",
        "product": "Monitor",
        "category": "Electronics",
        "quantity": 2,
        "price": 180,
        "status": "completed",
        "order_date": "2026-07-04"
    },
    {
        "order_id": 9,
        "customer_name": "Faton",
        "city": "Prizren",
        "product": "Desk Chair",
        "category": "Office",
        "quantity": 1,
        "price": 120,
        "status": "completed",
        "order_date": "2026-07-05"
    },
    {
        "order_id": 10,
        "customer_name": "Gresa",
        "city": "Prishtina",
        "product": "USB Cable",
        "category": "Accessories",
        "quantity": 3,
        "price": 8,
        "status": "completed",
        "order_date": "2026-07-05"
    },
    {
        "order_id": 11,
        "customer_name": "Rina",
        "city": "Vushtrri",
        "product": "Laptop",
        "category": "Electronics",
        "quantity": 1,
        "price": 650,
        "status": "cancelled",
        "order_date": "2026-07-06"
    },
    {
        "order_id": 12,
        "customer_name": "Arben",
        "city": "Ferizaj",
        "product": "Desk",
        "category": "Office",
        "quantity": 1,
        "price": 220,
        "status": "pending",
        "order_date": "2026-07-06"
    },
    {
        "order_id": 13,
        "customer_name": "Blerina",
        "city": "Prishtina",
        "product": "Phone",
        "category": "Electronics",
        "quantity": 1,
        "price": 900,
        "status": "completed",
        "order_date": "2026-07-07"
    },
    {
        "order_id": 14,
        "customer_name": "Valon",
        "city": "Peja",
        "product": "Notebook",
        "category": "Office",
        "quantity": 5,
        "price": 10,
        "status": "completed",
        "order_date": "2026-07-08"
    }
]


def print_basic_data(orders):
    print(f"\nTotal orders: {len(orders)}")
    print("\nCustomer names:")
    for order in orders:
        print(order.get("customer_name"))
    print("\nOrder details:")
    for order in orders:
        print(
            f"{order.get('customer_name')} ordered {order.get('product')} "
            f"from {order.get('city')} and the status is {order.get('status')}"
        )


def filter_by_status(orders, status):
    result = []
    for order in orders:
        if order["status"] == status:
            result.append(order)
    return result


def filter_by_price(orders, price):
    result = []
    for order in orders:
        if order["price"] > price:
            result.append(order)
    return result


def filter_by_category(orders, category):
    result = []
    for order in orders:
        if order["category"] == category:
            result.append(order)
    return result


def calculate_totals(orders):
    result = []
    for order in orders:
        total_amount = order["quantity"] * order["price"]
        result.append({
            "customer_name": order["customer_name"],
            "product": order["product"],
            "quantity": order["quantity"],
            "price": order["price"],
            "total_amount": total_amount,
            "status": order["status"]
        })
    return result


def status_summary(orders):
    counts = {}
    for order in orders:
        status = order["status"]
        counts[status] = counts.get(status, 0) + 1
    return counts


def completed_revenue(orders):
    total = 0
    for order in orders:
        if order["status"] == "completed":
            total += order["quantity"] * order["price"]
    return total


def customer_orders_count(orders):
    customers = {}
    for order in orders:
        name = order["customer_name"]
        customers[name] = customers.get(name, 0) + 1
    return customers


def highest_total_amount(orders):
    highest_order = orders[0]
    for order in orders:
        current_total = order["quantity"] * order["price"]
        highest_total = (
            highest_order["quantity"] * highest_order["price"]
        )
        if current_total > highest_total:
            highest_order = order
    return highest_order


def find_tied_highest_orders(orders):
    """Return all orders tied for the highest total_amount."""
    max_total = max(o["quantity"] * o["price"] for o in orders)
    tied = [o for o in orders if o["quantity"] * o["price"] == max_total]
    return max_total, tied


def not_real_revenue(orders):
    result = []
    for order in orders:
        if order["status"] in ("pending", "cancelled"):
            result.append(order)
    return result


def main():
    original_orders = [o for o in orders if o["order_id"] <= 12]
    full_orders = orders  # includes bonus rows 13-14

    print("=" * 50)
    print("ORIGINAL DATASET (12 orders)")
    print("=" * 50)

    print_basic_data(original_orders)

    print("\nCompleted orders:")
    for order in filter_by_status(original_orders, "completed"):
        print(order["order_id"], "-", order["customer_name"], "-", order["product"])

    print("\nPending orders:")
    for order in filter_by_status(original_orders, "pending"):
        print(order["order_id"], "-", order["customer_name"], "-", order["product"])

    print("\nCancelled orders:")
    for order in filter_by_status(original_orders, "cancelled"):
        print(order["order_id"], "-", order["customer_name"], "-", order["product"])

    print("\nPrice greater than 100:")
    for order in filter_by_price(original_orders, 100):
        print(order["customer_name"], "-", order["product"], "-", order["price"])

    print("\nAccessories:")
    for order in filter_by_category(original_orders, "Accessories"):
        print(order["customer_name"], "-", order["product"])

    totals = calculate_totals(original_orders)
    print("\nOrder totals:")
    for order in totals:
        print(
            f"{order['customer_name']} - {order['product']} - "
            f"{order['quantity']} x {order['price']} = {order['total_amount']}"
        )

    # Clean sorting with sorted() and key=
    sorted_by_price = sorted(original_orders, key=lambda o: o["price"], reverse=True)
    print("\nOrders sorted by price (sorted with key=):")
    for order in sorted_by_price:
        print(order["customer_name"], "-", order["product"], "-", order["price"])

    sorted_by_total = sorted(totals, key=lambda o: o["total_amount"], reverse=True)
    print("\nOrders sorted by total amount:")
    for order in sorted_by_total:
        print(f"{order['customer_name']} - {order['product']} - ${order['total_amount']}")

    print("\nTop 3 orders by total amount:")
    for order in sorted_by_total[:3]:
        print(order["customer_name"], "-", order["product"], "-", order["total_amount"])

    # Tie note for original dataset (Laptop 700 and Monitor 360 are not tied;
    # two 700 totals: Arta Laptop and Dren pending Laptop - mention if tie exists)
    max_total, tied = find_tied_highest_orders(original_orders)
    if len(tied) > 1:
        print(f"\nNote: There is a tie at total_amount={max_total}:")
        for order in tied:
            print(
                order["customer_name"], "-", order["product"], "-",
                order["quantity"] * order["price"], "-", order["status"]
            )
    else:
        print(f"\nHighest total amount (no tie): {tied[0]['customer_name']} - "
              f"{tied[0]['product']} - {max_total}")

    print("\nStatus counts:")
    for status, count in status_summary(original_orders).items():
        print(status, ":", count)

    print("\nCompleted revenue (original 12):", completed_revenue(original_orders))

    print("\nCustomers with more than one order:")
    for customer, count in customer_orders_count(original_orders).items():
        if count > 1:
            print(customer, "-", count, "orders")

    print("\nOrders NOT counted as revenue:")
    for order in not_real_revenue(original_orders):
        print(order["customer_name"], "-", order["product"], "-", order["status"])

    highest = highest_total_amount(original_orders)
    print("\nBusiness Answer (original 12-row dataset):")
    print(
        f"The most valuable order is {highest['product']} from "
        f"{highest['customer_name']} with total_amount "
        f"{highest['quantity'] * highest['price']}."
    )
    print("Cancelled/pending orders should not be counted as completed revenue.")

    print("\n" + "=" * 50)
    print("BONUS DATASET (14 orders - synced with SQL bonus inserts)")
    print("=" * 50)
    print("Total orders after bonus:", len(full_orders))
    print("Completed revenue (bonus 14):", completed_revenue(full_orders))

    bonus_highest = highest_total_amount(full_orders)
    print("\nBusiness Answer (bonus 14-row dataset):")
    print(
        f"The most valuable order is {bonus_highest['product']} from "
        f"{bonus_highest['customer_name']} with total_amount "
        f"{bonus_highest['quantity'] * bonus_highest['price']}."
    )


if __name__ == "__main__":
    main()
