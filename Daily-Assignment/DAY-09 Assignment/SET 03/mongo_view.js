```javascript
// Switch to database
use telecom_db;

// Insert notification records
db.notification_logs.insertMany([
    {
        notificationId: 1,
        subscriberId: 102,
        message: "Your balance is below 50. Please recharge.",
        isRead: false
    },
    {
        notificationId: 2,
        subscriberId: 104,
        message: "Your balance is below 50. Please recharge.",
        isRead: false
    },
    {
        notificationId: 3,
        subscriberId: 102,
        message: "Recharge reminder.",
        isRead: true
    },
    {
        notificationId: 4,
        subscriberId: 101,
        message: "Your balance is low.",
        isRead: false
    },
    {
        notificationId: 5,
        subscriberId: 104,
        message: "Recharge reminder.",
        isRead: false
    }
]);

// Drop existing view if it exists
if (db.getCollectionInfos({name: "unread_notification_summary"}).some(c => c.type === "view")) {
    db.unread_notification_summary.drop();
}

// Create view
db.createView(
    "unread_notification_summary",
    "notification_logs",
    [
        { $match: { isRead: false } },
        {
            $group: {
                _id: "$subscriberId",
                unreadCount: { $sum: 1 }
            }
        },
        {
            $project: {
                _id: 0,
                subscriberId: "$_id",
                unreadCount: 1
            }
        },
        { $sort: { subscriberId: 1 } }
    ]
);

// Display view
db.unread_notification_summary.find().forEach(printjson);
```