
// Set 2 - Insurance Premium Processing
// Task 5 - MongoDB View

// 1. Select Database
db = db.getSiblingDB("insurance_db");

// 2. Insert or Update Customer Communications

const communications = [
    {
        communicationId: 1,
        customerId: 101,
        customerName: "Arun",
        communicationType: "Complaint",
        message: "Premium payment issue",
        status: "Unresolved"
    },
    {
        communicationId: 2,
        customerId: 102,
        customerName: "Priya",
        communicationType: "Complaint",
        message: "Policy renewal problem",
        status: "Resolved"
    },
    {
        communicationId: 3,
        customerId: 103,
        customerName: "Rahul",
        communicationType: "Complaint",
        message: "Incorrect premium amount",
        status: "Unresolved"
    },
    {
        communicationId: 4,
        customerId: 104,
        customerName: "Meena",
        communicationType: "Enquiry",
        message: "Policy coverage details",
        status: "Unresolved"
    },
    {
        communicationId: 5,
        customerId: 105,
        customerName: "Kumar",
        communicationType: "Complaint",
        message: "Claim processing delay",
        status: "Unresolved"
    }
];

communications.forEach(function(record) {
    db.customer_communications.updateOne(
        { communicationId: record.communicationId },
        { $set: record },
        { upsert: true }
    );
});

// 3. Create MongoDB View

const existingView = db.getCollectionInfos({
    name: "unresolved_complaints"
})[0];

if (existingView && existingView.type === "view") {
    db.unresolved_complaints.drop();
}

db.createView(
    "unresolved_complaints",
    "customer_communications",
    [
        {
            $match: {
                communicationType: "Complaint",
                status: "Unresolved"
            }
        }
    ]
);

// 4. Display Original Collection

print("Customer Communications:");

db.customer_communications.find().forEach(printjson);

// 5. Display Unresolved Complaints View

print("Unresolved Complaints:");

db.unresolved_complaints.find().forEach(printjson);

// 6. Display Total Counts

print("Total Communications: " +
    db.customer_communications.countDocuments());

print("Total Unresolved Complaints: " +
    db.unresolved_complaints.countDocuments());
