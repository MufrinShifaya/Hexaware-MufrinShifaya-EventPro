// Set 3 – Retail Returns and Refunds

// Pipeline 1: Returns with Customers and Products

db.returns.aggregate([
  {
    $lookup: {
      from: "customers",
      localField: "customer_id",
      foreignField: "customer_id",
      as: "customer_details"
    }
  },
  {
    $lookup: {
      from: "products",
      localField: "product_id",
      foreignField: "product_id",
      as: "product_details"
    }
  },
  {
    $project: {
      _id: 0,
      return_id: 1,
      return_quantity: 1,
      reason: 1,
      customer_details: 1,
      product_details: 1
    }
  }
]);

// Pipeline 2: Returns with Refunds and Feedback

db.returns.aggregate([
  {
    $lookup: {
      from: "refunds",
      localField: "return_id",
      foreignField: "return_id",
      as: "refund_details"
    }
  },
  {
    $lookup: {
      from: "returns_feedback",
      localField: "return_id",
      foreignField: "return_id",
      as: "feedback_details"
    }
  },
  {
    $project: {
      _id: 0,
      return_id: 1,
      return_date: 1,
      refund_details: 1,
      feedback_details: 1
    }
  }
]);

// Pipeline 3: Returns with Stores and Feedback

db.returns.aggregate([
  {
    $lookup: {
      from: "stores",
      localField: "store_id",
      foreignField: "store_id",
      as: "store_details"
    }
  },
  {
    $lookup: {
      from: "returns_feedback",
      localField: "return_id",
      foreignField: "return_id",
      as: "feedback_details"
    }
  },
  {
    $project: {
      _id: 0,
      return_id: 1,
      store_id: 1,
      store_details: 1,
      feedback_details: 1
    }
  }
]);