use("retail_order_db");

db.orders.insertMany([
    { orderId: 1001, orderStatus: "Pending" },
    { orderId: 1002, orderStatus: "Completed" },
    { orderId: 1003, orderStatus: "Pending" },
    { orderId: 1004, orderStatus: "Pending" },
    { orderId: 1005, orderStatus: "Completed" }
]);

db.createView(
    "order_status_summary",
    "orders",
    [
        {
            $group: {
                _id: "$orderStatus",
                totalOrders: { $sum: 1 }
            }
        }
    ]
);

db.order_status_summary.find().forEach(printjson);