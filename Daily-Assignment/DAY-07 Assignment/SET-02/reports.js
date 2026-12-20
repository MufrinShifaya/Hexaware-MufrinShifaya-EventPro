
db = db.getSiblingDB("bank_loan_db");

 //Query 1: Loans with customer and repayment details
db.loans.aggregate([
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
      from: "repayments",
      localField: "loan_id",
      foreignField: "loan_id",
      as: "repayment_details"
    }
  }
]).forEach(printjson);

 //Query 2: Customers with their loan details
db.customers.aggregate([
  {
    $lookup: {
      from: "loans",
      localField: "customer_id",
      foreignField: "customer_id",
      as: "loan_details"
    }
  }
]).forEach(printjson);

 //Query 3: Latest repayment for each loan
db.loans.aggregate([
  {
    $lookup: {
      from: "repayments",
      localField: "loan_id",
      foreignField: "loan_id",
      pipeline: [
        {
          $sort: {
            repayment_date: -1
          }
        },
        {
          $limit: 1
        }
      ],
      as: "latest_repayment"
    }
  }
]).forEach(printjson);
