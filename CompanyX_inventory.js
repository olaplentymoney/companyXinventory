// CREATE COLLECTIONS

// Creates a collection to store user data
db.createCollection("users");

// Creates a collection to store user roles (Admin, User)
db.createCollection("roles");

// Creates a collection to store product categories
db.createCollection("categories");

// Creates a collection to store products
db.createCollection("products");

// Creates a collection to store orders
db.createCollection("orders");

// INSERT DATA

// Insert roles into roles collection
db.roles.insertMany([
  { _id: 1, role: "Admin", description: "System administrator" },
  { _id: 2, role: "User", description: "Standard user" },
]);

// Insert a user document
db.users.insertOne({
  _id: 1,
  name: "John Doe",
  email: "john.doe@email.com",
  password: "pass123",
  gender: "male",
  roles: [1], // assigns Admin role to user
  created_at: new Date(),
});

// Insert a product category
db.categories.insertOne({
  _id: 1,
  name: "Beverages",
  description: "Drinks and refreshments",
});

// Insert a product linked to a category
db.products.insertOne({
  _id: 1,
  name: "Coca Cola",
  size: "Small",
  description: "Soft drink bottle",
  expiration: new Date("2026-01-10"),
  category_id: 1, // references Beverages category
});

// Insert an order with embedded order items
db.orders.insertOne({
  _id: 1,
  user_id: 1, // references users collection
  approval: "Approved",
  created_at: new Date(),
  items: [{ product_id: 1, quantity: 3, unit_price: 500 }],
});

// UPDATE DATA

// Update a product's name and description
db.products.updateOne(
  { _id: 1 },
  { $set: { name: "Milk", description: "Dairy product" } }
);

// DELETE DATA

// Delete an order by its ID
db.orders.deleteOne({ _id: 1 });

// QUERY DATA

// Find a single user by ID
db.users.findOne({ _id: 1 });

// Find all products in a specific category
db.products.find({ category_id: 1 });

// QUERY MULTIPLE COLLECTIONS (lookup)

// Get orders together with user details using $lookup
db.orders.aggregate([
  {
    $lookup: {
      from: "users",
      localField: "user_id",
      foreignField: "_id",
      as: "user",
    },
  },
  { $unwind: "$user" },
]);

// Get products together with their categories
db.products.aggregate([
  {
    $lookup: {
      from: "categories",
      localField: "category_id",
      foreignField: "_id",
      as: "category",
    },
  },
]);
