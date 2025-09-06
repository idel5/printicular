CREATE TABLE "Users" (
    "Id" SERIAL PRIMARY KEY,
    "Name" VARCHAR(100) NOT NULL,
    "Email" VARCHAR(255) UNIQUE NOT NULL,
    "PasswordHash" VARCHAR(255) NOT NULL,
    "Phone" VARCHAR(20),
    "Role" VARCHAR(20) DEFAULT 'customer',
    "CreatedAt" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "Products" (
    "Id" SERIAL PRIMARY KEY,
    "Name" VARCHAR(100) NOT NULL,
    "Description" TEXT,
    "Category" VARCHAR(50),
    "BasePrice" NUMERIC(10, 2) NOT NULL,
    "ImageUrl" VARCHAR(255),
    "Active" BOOLEAN DEFAULT TRUE,
    "CreatedAt" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "ProductVariants" (
    "Id" SERIAL PRIMARY KEY,
    "ProductId" INT NOT NULL,
    "Size" VARCHAR(20),
    "Color" VARCHAR(30),
    "Material" VARCHAR(50),
    "Stock" INT DEFAULT 0,
    "PriceModifier" NUMERIC(10, 2) DEFAULT 0.00,
    
    CONSTRAINT fk_product FOREIGN KEY ("ProductId") REFERENCES "Products"("Id") ON DELETE CASCADE
);

CREATE INDEX idx_productvariant_productid ON "ProductVariants" ("ProductId");

CREATE TABLE "Orders" (
    "Id" SERIAL PRIMARY KEY,
    "UserId" INT NOT NULL,
    "Status" VARCHAR(30) DEFAULT 'pending',
    "TotalPrice" NUMERIC(10, 2),
    "PaymentStatus" VARCHAR(20) DEFAULT 'pending',
    "DeliveryMethod" VARCHAR(20),
    "DeliveryAddress" TEXT,
    "CreatedAt" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_user FOREIGN KEY ("UserId") REFERENCES "Users"("Id") ON DELETE CASCADE
);

CREATE INDEX idx_order_userid ON "Orders" ("UserId");

CREATE TABLE "OrderItems" (
    "Id" SERIAL PRIMARY KEY,
    "OrderId" INT NOT NULL,
    "ProductId" INT NOT NULL,
    "ProductVariantId" INT NOT NULL,
    "Quantity" INT NOT NULL,
    "UnitPrice" NUMERIC(10, 2) NOT NULL,

    CONSTRAINT fk_order FOREIGN KEY ("OrderId") REFERENCES "Orders"("Id") ON DELETE CASCADE,
    CONSTRAINT fk_product_item FOREIGN KEY ("ProductId") REFERENCES "Products"("Id"),
    CONSTRAINT fk_variant FOREIGN KEY ("ProductVariantId") REFERENCES "ProductVariants"("Id")
);

CREATE INDEX idx_orderitem_orderid ON "OrderItems" ("OrderId");
CREATE INDEX idx_orderitem_variantid ON "OrderItems" ("ProductVariantId");

CREATE TABLE "Customizations" (
    "Id" SERIAL PRIMARY KEY,
    "OrderItemId" INT NOT NULL,
    "UploadedFileUrl" VARCHAR(255),
    "CustomText" VARCHAR(255),
    "TextPosition" VARCHAR(50),
    "Notes" TEXT,

    CONSTRAINT fk_orderitem FOREIGN KEY ("OrderItemId") REFERENCES "OrderItems"("Id") ON DELETE CASCADE
);

CREATE INDEX idx_customizations_orderitem ON "Customizations" ("OrderItemId");

CREATE TABLE "Payments" (
                            "Id" SERIAL PRIMARY KEY,
                            "OrderId" INT NOT NULL,
                            "Provider" VARCHAR(50),
                            "Status" VARCHAR(20),
                            "Amount" NUMERIC(10, 2) NOT NULL,
                            "TransactionId" VARCHAR(100),
                            "PaidAt" TIMESTAMP,

                            CONSTRAINT fk_payment_order FOREIGN KEY ("OrderId") REFERENCES "Orders"("Id") ON DELETE CASCADE
);

CREATE INDEX idx_payment_orderid ON "Payments" ("OrderId");

CREATE TABLE "AddOns" (
                          "Id" SERIAL PRIMARY KEY,
                          "Name" VARCHAR(100) NOT NULL,
                          "Description" TEXT,
                          "Price" NUMERIC(10, 2) NOT NULL,
                          "Active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "OrderAddOns" (
                               "Id" SERIAL PRIMARY KEY,
                               "OrderId" INT NOT NULL,
                               "AddOnId" INT NOT NULL,

                               CONSTRAINT fk_orderaddon_order FOREIGN KEY ("OrderId") REFERENCES "Orders"("Id") ON DELETE CASCADE,
                               CONSTRAINT fk_orderaddon_addon FOREIGN KEY ("AddOnId") REFERENCES "AddOns"("Id") ON DELETE CASCADE
);

CREATE INDEX idx_orderaddon_orderid ON "OrderAddOns" ("OrderId");
CREATE INDEX idx_orderaddon_addonid ON "OrderAddOns" ("AddOnId");


INSERT INTO "Users" ("Name", "Email", "PasswordHash", "Phone", "Role")
VALUES
    ('John Doe', 'john@example.com', 'hashedpassword123', '1234567890', 'customer'),
    ('Admin User', 'admin@example.com', 'adminhashedpass456', '9876543210', 'admin');
INSERT INTO "Products" ("Name", "Description", "Category", "BasePrice", "ImageUrl")
VALUES
    ('Custom T-Shirt', 'High-quality cotton shirt perfect for custom designs.', 'Apparel', 10.00, 'https://example.com/images/tshirt.jpg'),
    ('Personalized Mug', 'Ceramic mug that can be personalized with your own design.', 'Drinkware', 8.50, 'https://example.com/images/mug.jpg');
-- Variants for T-Shirt (ProductId = 1)
INSERT INTO "ProductVariants" ("ProductId", "Size", "Color", "Material", "Stock", "PriceModifier")
VALUES
    (1, 'M', 'Black', 'Cotton', 100, 0.00),
    (1, 'L', 'White', 'Cotton', 80, 0.50);

-- Variants for Mug (ProductId = 2)
INSERT INTO "ProductVariants" ("ProductId", "Size", "Color", "Material", "Stock", "PriceModifier")
VALUES
    (2, 'Standard', 'White', 'Ceramic', 50, 0.00);
INSERT INTO "Orders" ("UserId", "Status", "TotalPrice", "PaymentStatus", "DeliveryMethod", "DeliveryAddress")
VALUES
    (1, 'processing', 25.00, 'paid', 'delivery', '123 Main St, Accra, Ghana');
-- OrderId = 1, ProductVariantId = 1 (T-Shirt M Black)
INSERT INTO "OrderItems" ("OrderId", "ProductId", "ProductVariantId", "Quantity", "UnitPrice")
VALUES
    (1, 1, 1, 2, 10.00),
    (1, 2, 3, 1, 8.50); -- Mug

-- Attach customizations to first OrderItem
INSERT INTO "Customizations" ("OrderItemId", "UploadedFileUrl", "CustomText", "TextPosition", "Notes")
VALUES
    (1, 'https://example.com/uploads/design1.png', 'Hello World!', 'Front', 'Please use bold text.'),
    (2, NULL, 'Best Dad Ever', 'Center', 'Use dark font on light mug.');

INSERT INTO "Payments" ("OrderId", "Provider", "Status", "Amount", "TransactionId", "PaidAt")
VALUES
    (1, 'Stripe', 'completed', 25.00, 'txn_123ABC', CURRENT_TIMESTAMP);

INSERT INTO "AddOns" ("Name", "Description", "Price")
VALUES
    ('Gift Wrap', 'Wrap your item in gift packaging.', 2.00),
    ('Rush Order', 'Prioritized production and shipping within 24 hours.', 5.00);

INSERT INTO "OrderAddOns" ("OrderId", "AddOnId")
VALUES
    (1, 1),  -- Gift Wrap
    (1, 2);  -- Rush Order

