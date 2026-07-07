```mermaid

erDiagram
    Customer only one to one or more Contact: has
    Customer only one to one or more Address: has
    CustomerGroup only one to one or more Customer: has
    Customer only one to only one Account: has
    Customer only one to zero or more Order: places

    Product only one to one or more ProductPrice: has
    Product only one to zero or more OrderItem: has
    PriceCode only one to one or more ProductPrice: has
    PriceCode only one to zero or more Customer: assigned

    Order only one to zero or more OrderItem: has
    Order only one to one or more Payment: has
    Payment zero or one to only one Account: has

    Customer {
        int id PK "autoincrement"
        string(128) name
    }

    CustomerGroup {
        int id PK "autoincrement"
        string(128) name
    }

    Contact {
        int id PK
        int customerId FK "customer id"
        string name
        string phone UK
        string email UK "nullable"
    }

    Address {
        int id PK
        int customerId FK "customer id"
        string buildingName "eg Westfield Sydney"
        string streetAddress "eg 1 Eddy Ave"
        string suburb "eg Sydney"
        int(4) postcode
        string country
    }

    Account {
        int id PK
        int customerId FK
        double totalBalance
        datetime lastUpdated
    }

    Order {
        int id PK
        int customerId FK
        datetime orderDate
        string status
    }

    OrderItem {
        int id PK
        int orderId FK
        int productId FK
        double quantity
        double unitPrice
    }

    Product {
        int id PK
        string name
        string desc

    }

    PriceCode {
        int id PK
        str name
    }

    ProductPrice {
        int id PK
        int productId FK
        int priceCodeId FK
        double price
    }

    Payment {
        int id PK
        int orderId FK
        int accountId FK
        double price
        string status
    }