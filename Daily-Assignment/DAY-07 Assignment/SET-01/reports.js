
const logisticsDB = db.getSiblingDB("logistics_db");

// 1. Shipments with Delivery Events
print("1. Shipments with Delivery Events");

printjson(
    logisticsDB.shipments.aggregate([
        {
            $lookup: {
                from: "deliveryEvents",
                localField: "shipment_id",
                foreignField: "shipment_id",
                as: "delivery_events"
            }
        }
    ]).toArray()
);

// 2. Customers with Their Shipments
print("2. Customers with Their Shipments");

printjson(
    logisticsDB.customers.aggregate([
        {
            $lookup: {
                from: "shipments",
                localField: "customer_id",
                foreignField: "customer_id",
                as: "customer_shipments"
            }
        }
    ]).toArray()
);

// 3. Carriers with Delay Statistics
print("3. Carriers with Delay Statistics");

printjson(
    logisticsDB.shipments.aggregate([
        {
            $addFields: {
                expectedDate: {
                    $dateFromString: {
                        dateString: "$expected_date"
                    }
                },
                deliveredDate: {
                    $dateFromString: {
                        dateString: "$delivered_date"
                    }
                }
            }
        },
        {
            $group: {
                _id: "$carrier_id",
                average_delay_days: {
                    $avg: {
                        $dateDiff: {
                            startDate: "$expectedDate",
                            endDate: "$deliveredDate",
                            unit: "day"
                        }
                    }
                },
                total_shipments: {
                    $sum: 1
                }
            }
        },
        {
            $lookup: {
                from: "carriers",
                localField: "_id",
                foreignField: "carrier_id",
                as: "carrier_details"
            }
        },
        {
            $unwind: "$carrier_details"
        },
        {
            $project: {
                _id: 0,
                carrier_id: "$_id",
                carrier_name: "$carrier_details.carrier_name",
                average_delay_days: 1,
                total_shipments: 1
            }
        }
    ]).toArray()
);
