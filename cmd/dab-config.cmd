@echo off

del /q dab-config.json 2>nul

dab init --database-type mssql --connection-string "Server=localhost,1433;Database=AdventureWorks;User Id=sa;Password=Test123Test*;Encrypt=false" --config dab-config.json --host-mode development

dab add Address --source Person.Address --source.type table --permissions "anonymous:*"
dab update Address  --fields.name AddressID  --fields.primary-key True
dab update Address  --fields.name AddressLine1  --fields.primary-key False
dab update Address  --fields.name AddressLine2  --fields.primary-key False
dab update Address  --fields.name City  --fields.primary-key False
dab update Address  --fields.name StateProvinceID  --fields.primary-key False
dab update Address  --fields.name PostalCode  --fields.primary-key False
dab update Address  --fields.name rowguid  --fields.primary-key False
dab update Address  --fields.name ModifiedDate  --fields.primary-key False
dab add AddressType --source Person.AddressType --source.type table --permissions "anonymous:*"
dab update AddressType  --fields.name AddressTypeID  --fields.primary-key True
dab update AddressType  --fields.name Name  --fields.primary-key False
dab update AddressType  --fields.name rowguid  --fields.primary-key False
dab update AddressType  --fields.name ModifiedDate  --fields.primary-key False
dab add BillOfMaterials --source Production.BillOfMaterials --source.type table --permissions "anonymous:*"
dab update BillOfMaterials  --fields.name BillOfMaterialsID  --fields.primary-key True
dab update BillOfMaterials  --fields.name ProductAssemblyID  --fields.primary-key False
dab update BillOfMaterials  --fields.name ComponentID  --fields.primary-key False
dab update BillOfMaterials  --fields.name StartDate  --fields.primary-key False
dab update BillOfMaterials  --fields.name EndDate  --fields.primary-key False
dab update BillOfMaterials  --fields.name UnitMeasureCode  --fields.primary-key False
dab update BillOfMaterials  --fields.name BOMLevel  --fields.primary-key False
dab update BillOfMaterials  --fields.name PerAssemblyQty  --fields.primary-key False
dab update BillOfMaterials  --fields.name ModifiedDate  --fields.primary-key False
dab add BusinessEntity --source Person.BusinessEntity --source.type table --permissions "anonymous:*"
dab update BusinessEntity  --fields.name BusinessEntityID  --fields.primary-key True
dab update BusinessEntity  --fields.name rowguid  --fields.primary-key False
dab update BusinessEntity  --fields.name ModifiedDate  --fields.primary-key False
dab add BusinessEntityAddress --source Person.BusinessEntityAddress --source.type table --permissions "anonymous:*"
dab update BusinessEntityAddress  --fields.name BusinessEntityID  --fields.primary-key True
dab update BusinessEntityAddress  --fields.name AddressID  --fields.primary-key True
dab update BusinessEntityAddress  --fields.name AddressTypeID  --fields.primary-key True
dab update BusinessEntityAddress  --fields.name rowguid  --fields.primary-key False
dab update BusinessEntityAddress  --fields.name ModifiedDate  --fields.primary-key False
dab add BusinessEntityContact --source Person.BusinessEntityContact --source.type table --permissions "anonymous:*"
dab update BusinessEntityContact  --fields.name BusinessEntityID  --fields.primary-key True
dab update BusinessEntityContact  --fields.name PersonID  --fields.primary-key True
dab update BusinessEntityContact  --fields.name ContactTypeID  --fields.primary-key True
dab update BusinessEntityContact  --fields.name rowguid  --fields.primary-key False
dab update BusinessEntityContact  --fields.name ModifiedDate  --fields.primary-key False
dab add ContactType --source Person.ContactType --source.type table --permissions "anonymous:*"
dab update ContactType  --fields.name ContactTypeID  --fields.primary-key True
dab update ContactType  --fields.name Name  --fields.primary-key False
dab update ContactType  --fields.name ModifiedDate  --fields.primary-key False
dab add CountryRegion --source Person.CountryRegion --source.type table --permissions "anonymous:*"
dab update CountryRegion  --fields.name CountryRegionCode  --fields.primary-key True
dab update CountryRegion  --fields.name Name  --fields.primary-key False
dab update CountryRegion  --fields.name ModifiedDate  --fields.primary-key False
dab add CountryRegionCurrency --source Sales.CountryRegionCurrency --source.type table --permissions "anonymous:*"
dab update CountryRegionCurrency  --fields.name CountryRegionCode  --fields.primary-key True
dab update CountryRegionCurrency  --fields.name CurrencyCode  --fields.primary-key True
dab update CountryRegionCurrency  --fields.name ModifiedDate  --fields.primary-key False
dab add CreditCard --source Sales.CreditCard --source.type table --permissions "anonymous:*"
dab update CreditCard  --fields.name CreditCardID  --fields.primary-key True
dab update CreditCard  --fields.name CardType  --fields.primary-key False
dab update CreditCard  --fields.name CardNumber  --fields.primary-key False
dab update CreditCard  --fields.name ExpMonth  --fields.primary-key False
dab update CreditCard  --fields.name ExpYear  --fields.primary-key False
dab update CreditCard  --fields.name ModifiedDate  --fields.primary-key False
dab add Culture --source Production.Culture --source.type table --permissions "anonymous:*"
dab update Culture  --fields.name CultureID  --fields.primary-key True
dab update Culture  --fields.name Name  --fields.primary-key False
dab update Culture  --fields.name ModifiedDate  --fields.primary-key False
dab add Currency --source Sales.Currency --source.type table --permissions "anonymous:*"
dab update Currency  --fields.name CurrencyCode  --fields.primary-key True
dab update Currency  --fields.name Name  --fields.primary-key False
dab update Currency  --fields.name ModifiedDate  --fields.primary-key False
dab add CurrencyRate --source Sales.CurrencyRate --source.type table --permissions "anonymous:*"
dab update CurrencyRate  --fields.name CurrencyRateID  --fields.primary-key True
dab update CurrencyRate  --fields.name CurrencyRateDate  --fields.primary-key False
dab update CurrencyRate  --fields.name FromCurrencyCode  --fields.primary-key False
dab update CurrencyRate  --fields.name ToCurrencyCode  --fields.primary-key False
dab update CurrencyRate  --fields.name AverageRate  --fields.primary-key False
dab update CurrencyRate  --fields.name EndOfDayRate  --fields.primary-key False
dab update CurrencyRate  --fields.name ModifiedDate  --fields.primary-key False
dab add Customer --source Sales.Customer --source.type table --permissions "anonymous:*"
dab update Customer  --fields.name CustomerID  --fields.primary-key True
dab update Customer  --fields.name PersonID  --fields.primary-key False
dab update Customer  --fields.name StoreID  --fields.primary-key False
dab update Customer  --fields.name TerritoryID  --fields.primary-key False
dab update Customer  --fields.name AccountNumber  --fields.primary-key False
dab update Customer  --fields.name rowguid  --fields.primary-key False
dab update Customer  --fields.name ModifiedDate  --fields.primary-key False
dab add Department --source HumanResources.Department --source.type table --permissions "anonymous:*"
dab update Department  --fields.name DepartmentID  --fields.primary-key True
dab update Department  --fields.name Name  --fields.primary-key False
dab update Department  --fields.name GroupName  --fields.primary-key False
dab update Department  --fields.name ModifiedDate  --fields.primary-key False
dab add EmailAddress --source Person.EmailAddress --source.type table --permissions "anonymous:*"
dab update EmailAddress  --fields.name BusinessEntityID  --fields.primary-key True
dab update EmailAddress  --fields.name EmailAddressID  --fields.primary-key True
dab update EmailAddress  --fields.name EmailAddress  --fields.primary-key False
dab update EmailAddress  --fields.name rowguid  --fields.primary-key False
dab update EmailAddress  --fields.name ModifiedDate  --fields.primary-key False
dab add Employee --source HumanResources.Employee --source.type table --permissions "anonymous:*"
dab update Employee  --fields.name BusinessEntityID  --fields.primary-key True
dab update Employee  --fields.name NationalIDNumber  --fields.primary-key False
dab update Employee  --fields.name LoginID  --fields.primary-key False
dab update Employee  --fields.name OrganizationLevel  --fields.primary-key False
dab update Employee  --fields.name JobTitle  --fields.primary-key False
dab update Employee  --fields.name BirthDate  --fields.primary-key False
dab update Employee  --fields.name MaritalStatus  --fields.primary-key False
dab update Employee  --fields.name Gender  --fields.primary-key False
dab update Employee  --fields.name HireDate  --fields.primary-key False
dab update Employee  --fields.name SalariedFlag  --fields.primary-key False
dab update Employee  --fields.name VacationHours  --fields.primary-key False
dab update Employee  --fields.name SickLeaveHours  --fields.primary-key False
dab update Employee  --fields.name CurrentFlag  --fields.primary-key False
dab update Employee  --fields.name rowguid  --fields.primary-key False
dab update Employee  --fields.name ModifiedDate  --fields.primary-key False
dab add EmployeeDepartmentHistory --source HumanResources.EmployeeDepartmentHistory --source.type table --permissions "anonymous:*"
dab update EmployeeDepartmentHistory  --fields.name BusinessEntityID  --fields.primary-key True
dab update EmployeeDepartmentHistory  --fields.name DepartmentID  --fields.primary-key True
dab update EmployeeDepartmentHistory  --fields.name ShiftID  --fields.primary-key True
dab update EmployeeDepartmentHistory  --fields.name StartDate  --fields.primary-key True
dab update EmployeeDepartmentHistory  --fields.name EndDate  --fields.primary-key False
dab update EmployeeDepartmentHistory  --fields.name ModifiedDate  --fields.primary-key False
dab add EmployeePayHistory --source HumanResources.EmployeePayHistory --source.type table --permissions "anonymous:*"
dab update EmployeePayHistory  --fields.name BusinessEntityID  --fields.primary-key True
dab update EmployeePayHistory  --fields.name RateChangeDate  --fields.primary-key True
dab update EmployeePayHistory  --fields.name Rate  --fields.primary-key False
dab update EmployeePayHistory  --fields.name PayFrequency  --fields.primary-key False
dab update EmployeePayHistory  --fields.name ModifiedDate  --fields.primary-key False
dab add Illustration --source Production.Illustration --source.type table --permissions "anonymous:*"
dab update Illustration  --fields.name IllustrationID  --fields.primary-key True
dab update Illustration  --fields.name Diagram  --fields.primary-key False
dab update Illustration  --fields.name ModifiedDate  --fields.primary-key False
dab add JobCandidate --source HumanResources.JobCandidate --source.type table --permissions "anonymous:*"
dab update JobCandidate  --fields.name JobCandidateID  --fields.primary-key True
dab update JobCandidate  --fields.name BusinessEntityID  --fields.primary-key False
dab update JobCandidate  --fields.name Resume  --fields.primary-key False
dab update JobCandidate  --fields.name ModifiedDate  --fields.primary-key False
dab add Location --source Production.Location --source.type table --permissions "anonymous:*"
dab update Location  --fields.name LocationID  --fields.primary-key True
dab update Location  --fields.name Name  --fields.primary-key False
dab update Location  --fields.name CostRate  --fields.primary-key False
dab update Location  --fields.name Availability  --fields.primary-key False
dab update Location  --fields.name ModifiedDate  --fields.primary-key False
dab add Password --source Person.Password --source.type table --permissions "anonymous:*"
dab update Password  --fields.name BusinessEntityID  --fields.primary-key True
dab update Password  --fields.name PasswordHash  --fields.primary-key False
dab update Password  --fields.name PasswordSalt  --fields.primary-key False
dab update Password  --fields.name rowguid  --fields.primary-key False
dab update Password  --fields.name ModifiedDate  --fields.primary-key False
dab add Person --source Person.Person --source.type table --permissions "anonymous:*"
dab update Person  --fields.name BusinessEntityID  --fields.primary-key True
dab update Person  --fields.name PersonType  --fields.primary-key False
dab update Person  --fields.name NameStyle  --fields.primary-key False
dab update Person  --fields.name Title  --fields.primary-key False
dab update Person  --fields.name FirstName  --fields.primary-key False
dab update Person  --fields.name MiddleName  --fields.primary-key False
dab update Person  --fields.name LastName  --fields.primary-key False
dab update Person  --fields.name Suffix  --fields.primary-key False
dab update Person  --fields.name EmailPromotion  --fields.primary-key False
dab update Person  --fields.name AdditionalContactInfo  --fields.primary-key False
dab update Person  --fields.name Demographics  --fields.primary-key False
dab update Person  --fields.name rowguid  --fields.primary-key False
dab update Person  --fields.name ModifiedDate  --fields.primary-key False
dab add PersonCreditCard --source Sales.PersonCreditCard --source.type table --permissions "anonymous:*"
dab update PersonCreditCard  --fields.name BusinessEntityID  --fields.primary-key True
dab update PersonCreditCard  --fields.name CreditCardID  --fields.primary-key True
dab update PersonCreditCard  --fields.name ModifiedDate  --fields.primary-key False
dab add PersonPhone --source Person.PersonPhone --source.type table --permissions "anonymous:*"
dab update PersonPhone  --fields.name BusinessEntityID  --fields.primary-key True
dab update PersonPhone  --fields.name PhoneNumber  --fields.primary-key True
dab update PersonPhone  --fields.name PhoneNumberTypeID  --fields.primary-key True
dab update PersonPhone  --fields.name ModifiedDate  --fields.primary-key False
dab add PhoneNumberType --source Person.PhoneNumberType --source.type table --permissions "anonymous:*"
dab update PhoneNumberType  --fields.name PhoneNumberTypeID  --fields.primary-key True
dab update PhoneNumberType  --fields.name Name  --fields.primary-key False
dab update PhoneNumberType  --fields.name ModifiedDate  --fields.primary-key False
dab add Product --source Production.Product --source.type table --permissions "anonymous:*"
dab update Product  --fields.name ProductID  --fields.primary-key True
dab update Product  --fields.name Name  --fields.primary-key False
dab update Product  --fields.name ProductNumber  --fields.primary-key False
dab update Product  --fields.name MakeFlag  --fields.primary-key False
dab update Product  --fields.name FinishedGoodsFlag  --fields.primary-key False
dab update Product  --fields.name Color  --fields.primary-key False
dab update Product  --fields.name SafetyStockLevel  --fields.primary-key False
dab update Product  --fields.name ReorderPoint  --fields.primary-key False
dab update Product  --fields.name StandardCost  --fields.primary-key False
dab update Product  --fields.name ListPrice  --fields.primary-key False
dab update Product  --fields.name Size  --fields.primary-key False
dab update Product  --fields.name SizeUnitMeasureCode  --fields.primary-key False
dab update Product  --fields.name WeightUnitMeasureCode  --fields.primary-key False
dab update Product  --fields.name Weight  --fields.primary-key False
dab update Product  --fields.name DaysToManufacture  --fields.primary-key False
dab update Product  --fields.name ProductLine  --fields.primary-key False
dab update Product  --fields.name Class  --fields.primary-key False
dab update Product  --fields.name Style  --fields.primary-key False
dab update Product  --fields.name ProductSubcategoryID  --fields.primary-key False
dab update Product  --fields.name ProductModelID  --fields.primary-key False
dab update Product  --fields.name SellStartDate  --fields.primary-key False
dab update Product  --fields.name SellEndDate  --fields.primary-key False
dab update Product  --fields.name DiscontinuedDate  --fields.primary-key False
dab update Product  --fields.name rowguid  --fields.primary-key False
dab update Product  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductCategory --source Production.ProductCategory --source.type table --permissions "anonymous:*"
dab update ProductCategory  --fields.name ProductCategoryID  --fields.primary-key True
dab update ProductCategory  --fields.name Name  --fields.primary-key False
dab update ProductCategory  --fields.name rowguid  --fields.primary-key False
dab update ProductCategory  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductCostHistory --source Production.ProductCostHistory --source.type table --permissions "anonymous:*"
dab update ProductCostHistory  --fields.name ProductID  --fields.primary-key True
dab update ProductCostHistory  --fields.name StartDate  --fields.primary-key True
dab update ProductCostHistory  --fields.name EndDate  --fields.primary-key False
dab update ProductCostHistory  --fields.name StandardCost  --fields.primary-key False
dab update ProductCostHistory  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductDescription --source Production.ProductDescription --source.type table --permissions "anonymous:*"
dab update ProductDescription  --fields.name ProductDescriptionID  --fields.primary-key True
dab update ProductDescription  --fields.name Description  --fields.primary-key False
dab update ProductDescription  --fields.name rowguid  --fields.primary-key False
dab update ProductDescription  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductDocument --source Production.ProductDocument --source.type table --permissions "anonymous:*"
dab update ProductDocument  --fields.name ProductID  --fields.primary-key True
dab update ProductDocument  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductInventory --source Production.ProductInventory --source.type table --permissions "anonymous:*"
dab update ProductInventory  --fields.name ProductID  --fields.primary-key True
dab update ProductInventory  --fields.name LocationID  --fields.primary-key True
dab update ProductInventory  --fields.name Shelf  --fields.primary-key False
dab update ProductInventory  --fields.name Bin  --fields.primary-key False
dab update ProductInventory  --fields.name Quantity  --fields.primary-key False
dab update ProductInventory  --fields.name rowguid  --fields.primary-key False
dab update ProductInventory  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductListPriceHistory --source Production.ProductListPriceHistory --source.type table --permissions "anonymous:*"
dab update ProductListPriceHistory  --fields.name ProductID  --fields.primary-key True
dab update ProductListPriceHistory  --fields.name StartDate  --fields.primary-key True
dab update ProductListPriceHistory  --fields.name EndDate  --fields.primary-key False
dab update ProductListPriceHistory  --fields.name ListPrice  --fields.primary-key False
dab update ProductListPriceHistory  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductModel --source Production.ProductModel --source.type table --permissions "anonymous:*"
dab update ProductModel  --fields.name ProductModelID  --fields.primary-key True
dab update ProductModel  --fields.name Name  --fields.primary-key False
dab update ProductModel  --fields.name CatalogDescription  --fields.primary-key False
dab update ProductModel  --fields.name Instructions  --fields.primary-key False
dab update ProductModel  --fields.name rowguid  --fields.primary-key False
dab update ProductModel  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductModelIllustration --source Production.ProductModelIllustration --source.type table --permissions "anonymous:*"
dab update ProductModelIllustration  --fields.name ProductModelID  --fields.primary-key True
dab update ProductModelIllustration  --fields.name IllustrationID  --fields.primary-key True
dab update ProductModelIllustration  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductModelProductDescriptionCulture --source Production.ProductModelProductDescriptionCulture --source.type table --permissions "anonymous:*"
dab update ProductModelProductDescriptionCulture  --fields.name ProductModelID  --fields.primary-key True
dab update ProductModelProductDescriptionCulture  --fields.name ProductDescriptionID  --fields.primary-key True
dab update ProductModelProductDescriptionCulture  --fields.name CultureID  --fields.primary-key True
dab update ProductModelProductDescriptionCulture  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductPhoto --source Production.ProductPhoto --source.type table --permissions "anonymous:*"
dab update ProductPhoto  --fields.name ProductPhotoID  --fields.primary-key True
dab update ProductPhoto  --fields.name ThumbNailPhoto  --fields.primary-key False
dab update ProductPhoto  --fields.name ThumbnailPhotoFileName  --fields.primary-key False
dab update ProductPhoto  --fields.name LargePhoto  --fields.primary-key False
dab update ProductPhoto  --fields.name LargePhotoFileName  --fields.primary-key False
dab update ProductPhoto  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductProductPhoto --source Production.ProductProductPhoto --source.type table --permissions "anonymous:*"
dab update ProductProductPhoto  --fields.name ProductID  --fields.primary-key True
dab update ProductProductPhoto  --fields.name ProductPhotoID  --fields.primary-key True
dab update ProductProductPhoto  --fields.name Primary  --fields.primary-key False
dab update ProductProductPhoto  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductReview --source Production.ProductReview --source.type table --permissions "anonymous:*"
dab update ProductReview  --fields.name ProductReviewID  --fields.primary-key True
dab update ProductReview  --fields.name ProductID  --fields.primary-key False
dab update ProductReview  --fields.name ReviewerName  --fields.primary-key False
dab update ProductReview  --fields.name ReviewDate  --fields.primary-key False
dab update ProductReview  --fields.name EmailAddress  --fields.primary-key False
dab update ProductReview  --fields.name Rating  --fields.primary-key False
dab update ProductReview  --fields.name Comments  --fields.primary-key False
dab update ProductReview  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductSubcategory --source Production.ProductSubcategory --source.type table --permissions "anonymous:*"
dab update ProductSubcategory  --fields.name ProductSubcategoryID  --fields.primary-key True
dab update ProductSubcategory  --fields.name ProductCategoryID  --fields.primary-key False
dab update ProductSubcategory  --fields.name Name  --fields.primary-key False
dab update ProductSubcategory  --fields.name rowguid  --fields.primary-key False
dab update ProductSubcategory  --fields.name ModifiedDate  --fields.primary-key False
dab add ProductVendor --source Purchasing.ProductVendor --source.type table --permissions "anonymous:*"
dab update ProductVendor  --fields.name ProductID  --fields.primary-key True
dab update ProductVendor  --fields.name BusinessEntityID  --fields.primary-key True
dab update ProductVendor  --fields.name AverageLeadTime  --fields.primary-key False
dab update ProductVendor  --fields.name StandardPrice  --fields.primary-key False
dab update ProductVendor  --fields.name LastReceiptCost  --fields.primary-key False
dab update ProductVendor  --fields.name LastReceiptDate  --fields.primary-key False
dab update ProductVendor  --fields.name MinOrderQty  --fields.primary-key False
dab update ProductVendor  --fields.name MaxOrderQty  --fields.primary-key False
dab update ProductVendor  --fields.name OnOrderQty  --fields.primary-key False
dab update ProductVendor  --fields.name UnitMeasureCode  --fields.primary-key False
dab update ProductVendor  --fields.name ModifiedDate  --fields.primary-key False
dab add PurchaseOrderDetail --source Purchasing.PurchaseOrderDetail --source.type table --permissions "anonymous:*"
dab update PurchaseOrderDetail  --fields.name PurchaseOrderID  --fields.primary-key True
dab update PurchaseOrderDetail  --fields.name PurchaseOrderDetailID  --fields.primary-key True
dab update PurchaseOrderDetail  --fields.name DueDate  --fields.primary-key False
dab update PurchaseOrderDetail  --fields.name OrderQty  --fields.primary-key False
dab update PurchaseOrderDetail  --fields.name ProductID  --fields.primary-key False
dab update PurchaseOrderDetail  --fields.name UnitPrice  --fields.primary-key False
dab update PurchaseOrderDetail  --fields.name LineTotal  --fields.primary-key False
dab update PurchaseOrderDetail  --fields.name ReceivedQty  --fields.primary-key False
dab update PurchaseOrderDetail  --fields.name RejectedQty  --fields.primary-key False
dab update PurchaseOrderDetail  --fields.name StockedQty  --fields.primary-key False
dab update PurchaseOrderDetail  --fields.name ModifiedDate  --fields.primary-key False
dab add PurchaseOrderHeader --source Purchasing.PurchaseOrderHeader --source.type table --permissions "anonymous:*"
dab update PurchaseOrderHeader  --fields.name PurchaseOrderID  --fields.primary-key True
dab update PurchaseOrderHeader  --fields.name RevisionNumber  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name Status  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name EmployeeID  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name VendorID  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name ShipMethodID  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name OrderDate  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name ShipDate  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name SubTotal  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name TaxAmt  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name Freight  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name TotalDue  --fields.primary-key False
dab update PurchaseOrderHeader  --fields.name ModifiedDate  --fields.primary-key False
dab add SalesOrderDetail --source Sales.SalesOrderDetail --source.type table --permissions "anonymous:*"
dab update SalesOrderDetail  --fields.name SalesOrderID  --fields.primary-key True
dab update SalesOrderDetail  --fields.name SalesOrderDetailID  --fields.primary-key True
dab update SalesOrderDetail  --fields.name CarrierTrackingNumber  --fields.primary-key False
dab update SalesOrderDetail  --fields.name OrderQty  --fields.primary-key False
dab update SalesOrderDetail  --fields.name ProductID  --fields.primary-key False
dab update SalesOrderDetail  --fields.name SpecialOfferID  --fields.primary-key False
dab update SalesOrderDetail  --fields.name UnitPrice  --fields.primary-key False
dab update SalesOrderDetail  --fields.name UnitPriceDiscount  --fields.primary-key False
dab update SalesOrderDetail  --fields.name LineTotal  --fields.primary-key False
dab update SalesOrderDetail  --fields.name rowguid  --fields.primary-key False
dab update SalesOrderDetail  --fields.name ModifiedDate  --fields.primary-key False
dab add SalesOrderHeader --source Sales.SalesOrderHeader --source.type table --permissions "anonymous:*"
dab update SalesOrderHeader  --fields.name SalesOrderID  --fields.primary-key True
dab update SalesOrderHeader  --fields.name RevisionNumber  --fields.primary-key False
dab update SalesOrderHeader  --fields.name OrderDate  --fields.primary-key False
dab update SalesOrderHeader  --fields.name DueDate  --fields.primary-key False
dab update SalesOrderHeader  --fields.name ShipDate  --fields.primary-key False
dab update SalesOrderHeader  --fields.name Status  --fields.primary-key False
dab update SalesOrderHeader  --fields.name OnlineOrderFlag  --fields.primary-key False
dab update SalesOrderHeader  --fields.name SalesOrderNumber  --fields.primary-key False
dab update SalesOrderHeader  --fields.name PurchaseOrderNumber  --fields.primary-key False
dab update SalesOrderHeader  --fields.name AccountNumber  --fields.primary-key False
dab update SalesOrderHeader  --fields.name CustomerID  --fields.primary-key False
dab update SalesOrderHeader  --fields.name SalesPersonID  --fields.primary-key False
dab update SalesOrderHeader  --fields.name TerritoryID  --fields.primary-key False
dab update SalesOrderHeader  --fields.name BillToAddressID  --fields.primary-key False
dab update SalesOrderHeader  --fields.name ShipToAddressID  --fields.primary-key False
dab update SalesOrderHeader  --fields.name ShipMethodID  --fields.primary-key False
dab update SalesOrderHeader  --fields.name CreditCardID  --fields.primary-key False
dab update SalesOrderHeader  --fields.name CreditCardApprovalCode  --fields.primary-key False
dab update SalesOrderHeader  --fields.name CurrencyRateID  --fields.primary-key False
dab update SalesOrderHeader  --fields.name SubTotal  --fields.primary-key False
dab update SalesOrderHeader  --fields.name TaxAmt  --fields.primary-key False
dab update SalesOrderHeader  --fields.name Freight  --fields.primary-key False
dab update SalesOrderHeader  --fields.name TotalDue  --fields.primary-key False
dab update SalesOrderHeader  --fields.name Comment  --fields.primary-key False
dab update SalesOrderHeader  --fields.name rowguid  --fields.primary-key False
dab update SalesOrderHeader  --fields.name ModifiedDate  --fields.primary-key False
dab add SalesOrderHeaderSalesReason --source Sales.SalesOrderHeaderSalesReason --source.type table --permissions "anonymous:*"
dab update SalesOrderHeaderSalesReason  --fields.name SalesOrderID  --fields.primary-key True
dab update SalesOrderHeaderSalesReason  --fields.name SalesReasonID  --fields.primary-key True
dab update SalesOrderHeaderSalesReason  --fields.name ModifiedDate  --fields.primary-key False
dab add SalesPerson --source Sales.SalesPerson --source.type table --permissions "anonymous:*"
dab update SalesPerson  --fields.name BusinessEntityID  --fields.primary-key True
dab update SalesPerson  --fields.name TerritoryID  --fields.primary-key False
dab update SalesPerson  --fields.name SalesQuota  --fields.primary-key False
dab update SalesPerson  --fields.name Bonus  --fields.primary-key False
dab update SalesPerson  --fields.name CommissionPct  --fields.primary-key False
dab update SalesPerson  --fields.name SalesYTD  --fields.primary-key False
dab update SalesPerson  --fields.name SalesLastYear  --fields.primary-key False
dab update SalesPerson  --fields.name rowguid  --fields.primary-key False
dab update SalesPerson  --fields.name ModifiedDate  --fields.primary-key False
dab add SalesPersonQuotaHistory --source Sales.SalesPersonQuotaHistory --source.type table --permissions "anonymous:*"
dab update SalesPersonQuotaHistory  --fields.name BusinessEntityID  --fields.primary-key True
dab update SalesPersonQuotaHistory  --fields.name QuotaDate  --fields.primary-key True
dab update SalesPersonQuotaHistory  --fields.name SalesQuota  --fields.primary-key False
dab update SalesPersonQuotaHistory  --fields.name rowguid  --fields.primary-key False
dab update SalesPersonQuotaHistory  --fields.name ModifiedDate  --fields.primary-key False
dab add SalesReason --source Sales.SalesReason --source.type table --permissions "anonymous:*"
dab update SalesReason  --fields.name SalesReasonID  --fields.primary-key True
dab update SalesReason  --fields.name Name  --fields.primary-key False
dab update SalesReason  --fields.name ReasonType  --fields.primary-key False
dab update SalesReason  --fields.name ModifiedDate  --fields.primary-key False
dab add SalesTaxRate --source Sales.SalesTaxRate --source.type table --permissions "anonymous:*"
dab update SalesTaxRate  --fields.name SalesTaxRateID  --fields.primary-key True
dab update SalesTaxRate  --fields.name StateProvinceID  --fields.primary-key False
dab update SalesTaxRate  --fields.name TaxType  --fields.primary-key False
dab update SalesTaxRate  --fields.name TaxRate  --fields.primary-key False
dab update SalesTaxRate  --fields.name Name  --fields.primary-key False
dab update SalesTaxRate  --fields.name rowguid  --fields.primary-key False
dab update SalesTaxRate  --fields.name ModifiedDate  --fields.primary-key False
dab add SalesTerritory --source Sales.SalesTerritory --source.type table --permissions "anonymous:*"
dab update SalesTerritory  --fields.name TerritoryID  --fields.primary-key True
dab update SalesTerritory  --fields.name Name  --fields.primary-key False
dab update SalesTerritory  --fields.name CountryRegionCode  --fields.primary-key False
dab update SalesTerritory  --fields.name Group  --fields.primary-key False
dab update SalesTerritory  --fields.name SalesYTD  --fields.primary-key False
dab update SalesTerritory  --fields.name SalesLastYear  --fields.primary-key False
dab update SalesTerritory  --fields.name CostYTD  --fields.primary-key False
dab update SalesTerritory  --fields.name CostLastYear  --fields.primary-key False
dab update SalesTerritory  --fields.name rowguid  --fields.primary-key False
dab update SalesTerritory  --fields.name ModifiedDate  --fields.primary-key False
dab add SalesTerritoryHistory --source Sales.SalesTerritoryHistory --source.type table --permissions "anonymous:*"
dab update SalesTerritoryHistory  --fields.name BusinessEntityID  --fields.primary-key True
dab update SalesTerritoryHistory  --fields.name TerritoryID  --fields.primary-key True
dab update SalesTerritoryHistory  --fields.name StartDate  --fields.primary-key True
dab update SalesTerritoryHistory  --fields.name EndDate  --fields.primary-key False
dab update SalesTerritoryHistory  --fields.name rowguid  --fields.primary-key False
dab update SalesTerritoryHistory  --fields.name ModifiedDate  --fields.primary-key False
dab add ScrapReason --source Production.ScrapReason --source.type table --permissions "anonymous:*"
dab update ScrapReason  --fields.name ScrapReasonID  --fields.primary-key True
dab update ScrapReason  --fields.name Name  --fields.primary-key False
dab update ScrapReason  --fields.name ModifiedDate  --fields.primary-key False
dab add Shift --source HumanResources.Shift --source.type table --permissions "anonymous:*"
dab update Shift  --fields.name ShiftID  --fields.primary-key True
dab update Shift  --fields.name Name  --fields.primary-key False
dab update Shift  --fields.name StartTime  --fields.primary-key False
dab update Shift  --fields.name EndTime  --fields.primary-key False
dab update Shift  --fields.name ModifiedDate  --fields.primary-key False
dab add ShipMethod --source Purchasing.ShipMethod --source.type table --permissions "anonymous:*"
dab update ShipMethod  --fields.name ShipMethodID  --fields.primary-key True
dab update ShipMethod  --fields.name Name  --fields.primary-key False
dab update ShipMethod  --fields.name ShipBase  --fields.primary-key False
dab update ShipMethod  --fields.name ShipRate  --fields.primary-key False
dab update ShipMethod  --fields.name rowguid  --fields.primary-key False
dab update ShipMethod  --fields.name ModifiedDate  --fields.primary-key False
dab add ShoppingCartItem --source Sales.ShoppingCartItem --source.type table --permissions "anonymous:*"
dab update ShoppingCartItem  --fields.name ShoppingCartItemID  --fields.primary-key True
dab update ShoppingCartItem  --fields.name ShoppingCartID  --fields.primary-key False
dab update ShoppingCartItem  --fields.name Quantity  --fields.primary-key False
dab update ShoppingCartItem  --fields.name ProductID  --fields.primary-key False
dab update ShoppingCartItem  --fields.name DateCreated  --fields.primary-key False
dab update ShoppingCartItem  --fields.name ModifiedDate  --fields.primary-key False
dab add SpecialOffer --source Sales.SpecialOffer --source.type table --permissions "anonymous:*"
dab update SpecialOffer  --fields.name SpecialOfferID  --fields.primary-key True
dab update SpecialOffer  --fields.name Description  --fields.primary-key False
dab update SpecialOffer  --fields.name DiscountPct  --fields.primary-key False
dab update SpecialOffer  --fields.name Type  --fields.primary-key False
dab update SpecialOffer  --fields.name Category  --fields.primary-key False
dab update SpecialOffer  --fields.name StartDate  --fields.primary-key False
dab update SpecialOffer  --fields.name EndDate  --fields.primary-key False
dab update SpecialOffer  --fields.name MinQty  --fields.primary-key False
dab update SpecialOffer  --fields.name MaxQty  --fields.primary-key False
dab update SpecialOffer  --fields.name rowguid  --fields.primary-key False
dab update SpecialOffer  --fields.name ModifiedDate  --fields.primary-key False
dab add SpecialOfferProduct --source Sales.SpecialOfferProduct --source.type table --permissions "anonymous:*"
dab update SpecialOfferProduct  --fields.name SpecialOfferID  --fields.primary-key True
dab update SpecialOfferProduct  --fields.name ProductID  --fields.primary-key True
dab update SpecialOfferProduct  --fields.name rowguid  --fields.primary-key False
dab update SpecialOfferProduct  --fields.name ModifiedDate  --fields.primary-key False
dab add StateProvince --source Person.StateProvince --source.type table --permissions "anonymous:*"
dab update StateProvince  --fields.name StateProvinceID  --fields.primary-key True
dab update StateProvince  --fields.name StateProvinceCode  --fields.primary-key False
dab update StateProvince  --fields.name CountryRegionCode  --fields.primary-key False
dab update StateProvince  --fields.name IsOnlyStateProvinceFlag  --fields.primary-key False
dab update StateProvince  --fields.name Name  --fields.primary-key False
dab update StateProvince  --fields.name TerritoryID  --fields.primary-key False
dab update StateProvince  --fields.name rowguid  --fields.primary-key False
dab update StateProvince  --fields.name ModifiedDate  --fields.primary-key False
dab add Store --source Sales.Store --source.type table --permissions "anonymous:*"
dab update Store  --fields.name BusinessEntityID  --fields.primary-key True
dab update Store  --fields.name Name  --fields.primary-key False
dab update Store  --fields.name SalesPersonID  --fields.primary-key False
dab update Store  --fields.name Demographics  --fields.primary-key False
dab update Store  --fields.name rowguid  --fields.primary-key False
dab update Store  --fields.name ModifiedDate  --fields.primary-key False
dab add TransactionHistory --source Production.TransactionHistory --source.type table --permissions "anonymous:*"
dab update TransactionHistory  --fields.name TransactionID  --fields.primary-key True
dab update TransactionHistory  --fields.name ProductID  --fields.primary-key False
dab update TransactionHistory  --fields.name ReferenceOrderID  --fields.primary-key False
dab update TransactionHistory  --fields.name ReferenceOrderLineID  --fields.primary-key False
dab update TransactionHistory  --fields.name TransactionDate  --fields.primary-key False
dab update TransactionHistory  --fields.name TransactionType  --fields.primary-key False
dab update TransactionHistory  --fields.name Quantity  --fields.primary-key False
dab update TransactionHistory  --fields.name ActualCost  --fields.primary-key False
dab update TransactionHistory  --fields.name ModifiedDate  --fields.primary-key False
dab add TransactionHistoryArchive --source Production.TransactionHistoryArchive --source.type table --permissions "anonymous:*"
dab update TransactionHistoryArchive  --fields.name TransactionID  --fields.primary-key True
dab update TransactionHistoryArchive  --fields.name ProductID  --fields.primary-key False
dab update TransactionHistoryArchive  --fields.name ReferenceOrderID  --fields.primary-key False
dab update TransactionHistoryArchive  --fields.name ReferenceOrderLineID  --fields.primary-key False
dab update TransactionHistoryArchive  --fields.name TransactionDate  --fields.primary-key False
dab update TransactionHistoryArchive  --fields.name TransactionType  --fields.primary-key False
dab update TransactionHistoryArchive  --fields.name Quantity  --fields.primary-key False
dab update TransactionHistoryArchive  --fields.name ActualCost  --fields.primary-key False
dab update TransactionHistoryArchive  --fields.name ModifiedDate  --fields.primary-key False
dab add UnitMeasure --source Production.UnitMeasure --source.type table --permissions "anonymous:*"
dab update UnitMeasure  --fields.name UnitMeasureCode  --fields.primary-key True
dab update UnitMeasure  --fields.name Name  --fields.primary-key False
dab update UnitMeasure  --fields.name ModifiedDate  --fields.primary-key False
dab add vAdditionalContactInfo --source Person.vAdditionalContactInfo --source.type table --permissions "anonymous:*"
dab update vAdditionalContactInfo  --fields.name BusinessEntityID  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name FirstName  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name MiddleName  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name LastName  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name TelephoneNumber  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name TelephoneSpecialInstructions  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name Street  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name City  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name StateProvince  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name PostalCode  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name CountryRegion  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name HomeAddressSpecialInstructions  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name EMailAddress  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name EMailSpecialInstructions  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name EMailTelephoneNumber  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name rowguid  --fields.primary-key False
dab update vAdditionalContactInfo  --fields.name ModifiedDate  --fields.primary-key False
dab add vEmployee --source HumanResources.vEmployee --source.type table --permissions "anonymous:*"
dab update vEmployee  --fields.name BusinessEntityID  --fields.primary-key False
dab update vEmployee  --fields.name Title  --fields.primary-key False
dab update vEmployee  --fields.name FirstName  --fields.primary-key False
dab update vEmployee  --fields.name MiddleName  --fields.primary-key False
dab update vEmployee  --fields.name LastName  --fields.primary-key False
dab update vEmployee  --fields.name Suffix  --fields.primary-key False
dab update vEmployee  --fields.name JobTitle  --fields.primary-key False
dab update vEmployee  --fields.name PhoneNumber  --fields.primary-key False
dab update vEmployee  --fields.name PhoneNumberType  --fields.primary-key False
dab update vEmployee  --fields.name EmailAddress  --fields.primary-key False
dab update vEmployee  --fields.name EmailPromotion  --fields.primary-key False
dab update vEmployee  --fields.name AddressLine1  --fields.primary-key False
dab update vEmployee  --fields.name AddressLine2  --fields.primary-key False
dab update vEmployee  --fields.name City  --fields.primary-key False
dab update vEmployee  --fields.name StateProvinceName  --fields.primary-key False
dab update vEmployee  --fields.name PostalCode  --fields.primary-key False
dab update vEmployee  --fields.name CountryRegionName  --fields.primary-key False
dab update vEmployee  --fields.name AdditionalContactInfo  --fields.primary-key False
dab add vEmployeeDepartment --source HumanResources.vEmployeeDepartment --source.type table --permissions "anonymous:*"
dab update vEmployeeDepartment  --fields.name BusinessEntityID  --fields.primary-key False
dab update vEmployeeDepartment  --fields.name Title  --fields.primary-key False
dab update vEmployeeDepartment  --fields.name FirstName  --fields.primary-key False
dab update vEmployeeDepartment  --fields.name MiddleName  --fields.primary-key False
dab update vEmployeeDepartment  --fields.name LastName  --fields.primary-key False
dab update vEmployeeDepartment  --fields.name Suffix  --fields.primary-key False
dab update vEmployeeDepartment  --fields.name JobTitle  --fields.primary-key False
dab update vEmployeeDepartment  --fields.name Department  --fields.primary-key False
dab update vEmployeeDepartment  --fields.name GroupName  --fields.primary-key False
dab update vEmployeeDepartment  --fields.name StartDate  --fields.primary-key False
dab add vEmployeeDepartmentHistory --source HumanResources.vEmployeeDepartmentHistory --source.type table --permissions "anonymous:*"
dab update vEmployeeDepartmentHistory  --fields.name BusinessEntityID  --fields.primary-key False
dab update vEmployeeDepartmentHistory  --fields.name Title  --fields.primary-key False
dab update vEmployeeDepartmentHistory  --fields.name FirstName  --fields.primary-key False
dab update vEmployeeDepartmentHistory  --fields.name MiddleName  --fields.primary-key False
dab update vEmployeeDepartmentHistory  --fields.name LastName  --fields.primary-key False
dab update vEmployeeDepartmentHistory  --fields.name Suffix  --fields.primary-key False
dab update vEmployeeDepartmentHistory  --fields.name Shift  --fields.primary-key False
dab update vEmployeeDepartmentHistory  --fields.name Department  --fields.primary-key False
dab update vEmployeeDepartmentHistory  --fields.name GroupName  --fields.primary-key False
dab update vEmployeeDepartmentHistory  --fields.name StartDate  --fields.primary-key False
dab update vEmployeeDepartmentHistory  --fields.name EndDate  --fields.primary-key False
dab add Vendor --source Purchasing.Vendor --source.type table --permissions "anonymous:*"
dab update Vendor  --fields.name BusinessEntityID  --fields.primary-key True
dab update Vendor  --fields.name AccountNumber  --fields.primary-key False
dab update Vendor  --fields.name Name  --fields.primary-key False
dab update Vendor  --fields.name CreditRating  --fields.primary-key False
dab update Vendor  --fields.name PreferredVendorStatus  --fields.primary-key False
dab update Vendor  --fields.name ActiveFlag  --fields.primary-key False
dab update Vendor  --fields.name PurchasingWebServiceURL  --fields.primary-key False
dab update Vendor  --fields.name ModifiedDate  --fields.primary-key False
dab add vIndividualCustomer --source Sales.vIndividualCustomer --source.type table --permissions "anonymous:*"
dab update vIndividualCustomer  --fields.name BusinessEntityID  --fields.primary-key False
dab update vIndividualCustomer  --fields.name Title  --fields.primary-key False
dab update vIndividualCustomer  --fields.name FirstName  --fields.primary-key False
dab update vIndividualCustomer  --fields.name MiddleName  --fields.primary-key False
dab update vIndividualCustomer  --fields.name LastName  --fields.primary-key False
dab update vIndividualCustomer  --fields.name Suffix  --fields.primary-key False
dab update vIndividualCustomer  --fields.name PhoneNumber  --fields.primary-key False
dab update vIndividualCustomer  --fields.name PhoneNumberType  --fields.primary-key False
dab update vIndividualCustomer  --fields.name EmailAddress  --fields.primary-key False
dab update vIndividualCustomer  --fields.name EmailPromotion  --fields.primary-key False
dab update vIndividualCustomer  --fields.name AddressType  --fields.primary-key False
dab update vIndividualCustomer  --fields.name AddressLine1  --fields.primary-key False
dab update vIndividualCustomer  --fields.name AddressLine2  --fields.primary-key False
dab update vIndividualCustomer  --fields.name City  --fields.primary-key False
dab update vIndividualCustomer  --fields.name StateProvinceName  --fields.primary-key False
dab update vIndividualCustomer  --fields.name PostalCode  --fields.primary-key False
dab update vIndividualCustomer  --fields.name CountryRegionName  --fields.primary-key False
dab update vIndividualCustomer  --fields.name Demographics  --fields.primary-key False
dab add vJobCandidate --source HumanResources.vJobCandidate --source.type table --permissions "anonymous:*"
dab update vJobCandidate  --fields.name JobCandidateID  --fields.primary-key False
dab update vJobCandidate  --fields.name BusinessEntityID  --fields.primary-key False
dab update vJobCandidate  --fields.name Name.Prefix  --fields.primary-key False
dab update vJobCandidate  --fields.name Name.First  --fields.primary-key False
dab update vJobCandidate  --fields.name Name.Middle  --fields.primary-key False
dab update vJobCandidate  --fields.name Name.Last  --fields.primary-key False
dab update vJobCandidate  --fields.name Name.Suffix  --fields.primary-key False
dab update vJobCandidate  --fields.name Skills  --fields.primary-key False
dab update vJobCandidate  --fields.name Addr.Type  --fields.primary-key False
dab update vJobCandidate  --fields.name Addr.Loc.CountryRegion  --fields.primary-key False
dab update vJobCandidate  --fields.name Addr.Loc.State  --fields.primary-key False
dab update vJobCandidate  --fields.name Addr.Loc.City  --fields.primary-key False
dab update vJobCandidate  --fields.name Addr.PostalCode  --fields.primary-key False
dab update vJobCandidate  --fields.name EMail  --fields.primary-key False
dab update vJobCandidate  --fields.name WebSite  --fields.primary-key False
dab update vJobCandidate  --fields.name ModifiedDate  --fields.primary-key False
dab add vJobCandidateEducation --source HumanResources.vJobCandidateEducation --source.type table --permissions "anonymous:*"
dab update vJobCandidateEducation  --fields.name JobCandidateID  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.Level  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.StartDate  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.EndDate  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.Degree  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.Major  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.Minor  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.GPA  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.GPAScale  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.School  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.Loc.CountryRegion  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.Loc.State  --fields.primary-key False
dab update vJobCandidateEducation  --fields.name Edu.Loc.City  --fields.primary-key False
dab add vJobCandidateEmployment --source HumanResources.vJobCandidateEmployment --source.type table --permissions "anonymous:*"
dab update vJobCandidateEmployment  --fields.name JobCandidateID  --fields.primary-key False
dab update vJobCandidateEmployment  --fields.name Emp.StartDate  --fields.primary-key False
dab update vJobCandidateEmployment  --fields.name Emp.EndDate  --fields.primary-key False
dab update vJobCandidateEmployment  --fields.name Emp.OrgName  --fields.primary-key False
dab update vJobCandidateEmployment  --fields.name Emp.JobTitle  --fields.primary-key False
dab update vJobCandidateEmployment  --fields.name Emp.Responsibility  --fields.primary-key False
dab update vJobCandidateEmployment  --fields.name Emp.FunctionCategory  --fields.primary-key False
dab update vJobCandidateEmployment  --fields.name Emp.IndustryCategory  --fields.primary-key False
dab update vJobCandidateEmployment  --fields.name Emp.Loc.CountryRegion  --fields.primary-key False
dab update vJobCandidateEmployment  --fields.name Emp.Loc.State  --fields.primary-key False
dab update vJobCandidateEmployment  --fields.name Emp.Loc.City  --fields.primary-key False
dab add vPersonDemographics --source Sales.vPersonDemographics --source.type table --permissions "anonymous:*"
dab update vPersonDemographics  --fields.name BusinessEntityID  --fields.primary-key False
dab update vPersonDemographics  --fields.name TotalPurchaseYTD  --fields.primary-key False
dab update vPersonDemographics  --fields.name DateFirstPurchase  --fields.primary-key False
dab update vPersonDemographics  --fields.name BirthDate  --fields.primary-key False
dab update vPersonDemographics  --fields.name MaritalStatus  --fields.primary-key False
dab update vPersonDemographics  --fields.name YearlyIncome  --fields.primary-key False
dab update vPersonDemographics  --fields.name Gender  --fields.primary-key False
dab update vPersonDemographics  --fields.name TotalChildren  --fields.primary-key False
dab update vPersonDemographics  --fields.name NumberChildrenAtHome  --fields.primary-key False
dab update vPersonDemographics  --fields.name Education  --fields.primary-key False
dab update vPersonDemographics  --fields.name Occupation  --fields.primary-key False
dab update vPersonDemographics  --fields.name HomeOwnerFlag  --fields.primary-key False
dab update vPersonDemographics  --fields.name NumberCarsOwned  --fields.primary-key False
dab add vProductAndDescription --source Production.vProductAndDescription --source.type table --permissions "anonymous:*"
dab update vProductAndDescription  --fields.name ProductID  --fields.primary-key False
dab update vProductAndDescription  --fields.name Name  --fields.primary-key False
dab update vProductAndDescription  --fields.name ProductModel  --fields.primary-key False
dab update vProductAndDescription  --fields.name CultureID  --fields.primary-key False
dab update vProductAndDescription  --fields.name Description  --fields.primary-key False
dab add vProductModelCatalogDescription --source Production.vProductModelCatalogDescription --source.type table --permissions "anonymous:*"
dab update vProductModelCatalogDescription  --fields.name ProductModelID  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Name  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Summary  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Manufacturer  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Copyright  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name ProductURL  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name WarrantyPeriod  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name WarrantyDescription  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name NoOfYears  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name MaintenanceDescription  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Wheel  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Saddle  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Pedal  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name BikeFrame  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Crankset  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name PictureAngle  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name PictureSize  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name ProductPhotoID  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Material  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Color  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name ProductLine  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name Style  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name RiderExperience  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name rowguid  --fields.primary-key False
dab update vProductModelCatalogDescription  --fields.name ModifiedDate  --fields.primary-key False
dab add vProductModelInstructions --source Production.vProductModelInstructions --source.type table --permissions "anonymous:*"
dab update vProductModelInstructions  --fields.name ProductModelID  --fields.primary-key False
dab update vProductModelInstructions  --fields.name Name  --fields.primary-key False
dab update vProductModelInstructions  --fields.name Instructions  --fields.primary-key False
dab update vProductModelInstructions  --fields.name LocationID  --fields.primary-key False
dab update vProductModelInstructions  --fields.name SetupHours  --fields.primary-key False
dab update vProductModelInstructions  --fields.name MachineHours  --fields.primary-key False
dab update vProductModelInstructions  --fields.name LaborHours  --fields.primary-key False
dab update vProductModelInstructions  --fields.name LotSize  --fields.primary-key False
dab update vProductModelInstructions  --fields.name Step  --fields.primary-key False
dab update vProductModelInstructions  --fields.name rowguid  --fields.primary-key False
dab update vProductModelInstructions  --fields.name ModifiedDate  --fields.primary-key False
dab add vSalesPerson --source Sales.vSalesPerson --source.type table --permissions "anonymous:*"
dab update vSalesPerson  --fields.name BusinessEntityID  --fields.primary-key False
dab update vSalesPerson  --fields.name Title  --fields.primary-key False
dab update vSalesPerson  --fields.name FirstName  --fields.primary-key False
dab update vSalesPerson  --fields.name MiddleName  --fields.primary-key False
dab update vSalesPerson  --fields.name LastName  --fields.primary-key False
dab update vSalesPerson  --fields.name Suffix  --fields.primary-key False
dab update vSalesPerson  --fields.name JobTitle  --fields.primary-key False
dab update vSalesPerson  --fields.name PhoneNumber  --fields.primary-key False
dab update vSalesPerson  --fields.name PhoneNumberType  --fields.primary-key False
dab update vSalesPerson  --fields.name EmailAddress  --fields.primary-key False
dab update vSalesPerson  --fields.name EmailPromotion  --fields.primary-key False
dab update vSalesPerson  --fields.name AddressLine1  --fields.primary-key False
dab update vSalesPerson  --fields.name AddressLine2  --fields.primary-key False
dab update vSalesPerson  --fields.name City  --fields.primary-key False
dab update vSalesPerson  --fields.name StateProvinceName  --fields.primary-key False
dab update vSalesPerson  --fields.name PostalCode  --fields.primary-key False
dab update vSalesPerson  --fields.name CountryRegionName  --fields.primary-key False
dab update vSalesPerson  --fields.name TerritoryName  --fields.primary-key False
dab update vSalesPerson  --fields.name TerritoryGroup  --fields.primary-key False
dab update vSalesPerson  --fields.name SalesQuota  --fields.primary-key False
dab update vSalesPerson  --fields.name SalesYTD  --fields.primary-key False
dab update vSalesPerson  --fields.name SalesLastYear  --fields.primary-key False
dab add vSalesPersonSalesByFiscalYears --source Sales.vSalesPersonSalesByFiscalYears --source.type table --permissions "anonymous:*"
dab update vSalesPersonSalesByFiscalYears  --fields.name SalesPersonID  --fields.primary-key False
dab update vSalesPersonSalesByFiscalYears  --fields.name FullName  --fields.primary-key False
dab update vSalesPersonSalesByFiscalYears  --fields.name JobTitle  --fields.primary-key False
dab update vSalesPersonSalesByFiscalYears  --fields.name SalesTerritory  --fields.primary-key False
dab update vSalesPersonSalesByFiscalYears  --fields.name 2002  --fields.primary-key False
dab update vSalesPersonSalesByFiscalYears  --fields.name 2003  --fields.primary-key False
dab update vSalesPersonSalesByFiscalYears  --fields.name 2004  --fields.primary-key False
dab add vStateProvinceCountryRegion --source Person.vStateProvinceCountryRegion --source.type table --permissions "anonymous:*"
dab update vStateProvinceCountryRegion  --fields.name StateProvinceID  --fields.primary-key False
dab update vStateProvinceCountryRegion  --fields.name StateProvinceCode  --fields.primary-key False
dab update vStateProvinceCountryRegion  --fields.name IsOnlyStateProvinceFlag  --fields.primary-key False
dab update vStateProvinceCountryRegion  --fields.name StateProvinceName  --fields.primary-key False
dab update vStateProvinceCountryRegion  --fields.name TerritoryID  --fields.primary-key False
dab update vStateProvinceCountryRegion  --fields.name CountryRegionCode  --fields.primary-key False
dab update vStateProvinceCountryRegion  --fields.name CountryRegionName  --fields.primary-key False
dab add vStoreWithAddresses --source Sales.vStoreWithAddresses --source.type table --permissions "anonymous:*"
dab update vStoreWithAddresses  --fields.name BusinessEntityID  --fields.primary-key False
dab update vStoreWithAddresses  --fields.name Name  --fields.primary-key False
dab update vStoreWithAddresses  --fields.name AddressType  --fields.primary-key False
dab update vStoreWithAddresses  --fields.name AddressLine1  --fields.primary-key False
dab update vStoreWithAddresses  --fields.name AddressLine2  --fields.primary-key False
dab update vStoreWithAddresses  --fields.name City  --fields.primary-key False
dab update vStoreWithAddresses  --fields.name StateProvinceName  --fields.primary-key False
dab update vStoreWithAddresses  --fields.name PostalCode  --fields.primary-key False
dab update vStoreWithAddresses  --fields.name CountryRegionName  --fields.primary-key False
dab add vStoreWithContacts --source Sales.vStoreWithContacts --source.type table --permissions "anonymous:*"
dab update vStoreWithContacts  --fields.name BusinessEntityID  --fields.primary-key False
dab update vStoreWithContacts  --fields.name Name  --fields.primary-key False
dab update vStoreWithContacts  --fields.name ContactType  --fields.primary-key False
dab update vStoreWithContacts  --fields.name Title  --fields.primary-key False
dab update vStoreWithContacts  --fields.name FirstName  --fields.primary-key False
dab update vStoreWithContacts  --fields.name MiddleName  --fields.primary-key False
dab update vStoreWithContacts  --fields.name LastName  --fields.primary-key False
dab update vStoreWithContacts  --fields.name Suffix  --fields.primary-key False
dab update vStoreWithContacts  --fields.name PhoneNumber  --fields.primary-key False
dab update vStoreWithContacts  --fields.name PhoneNumberType  --fields.primary-key False
dab update vStoreWithContacts  --fields.name EmailAddress  --fields.primary-key False
dab update vStoreWithContacts  --fields.name EmailPromotion  --fields.primary-key False
dab add vStoreWithDemographics --source Sales.vStoreWithDemographics --source.type table --permissions "anonymous:*"
dab update vStoreWithDemographics  --fields.name BusinessEntityID  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name Name  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name AnnualSales  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name AnnualRevenue  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name BankName  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name BusinessType  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name YearOpened  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name Specialty  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name SquareFeet  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name Brands  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name Internet  --fields.primary-key False
dab update vStoreWithDemographics  --fields.name NumberEmployees  --fields.primary-key False
dab add vVendorWithAddresses --source Purchasing.vVendorWithAddresses --source.type table --permissions "anonymous:*"
dab update vVendorWithAddresses  --fields.name BusinessEntityID  --fields.primary-key False
dab update vVendorWithAddresses  --fields.name Name  --fields.primary-key False
dab update vVendorWithAddresses  --fields.name AddressType  --fields.primary-key False
dab update vVendorWithAddresses  --fields.name AddressLine1  --fields.primary-key False
dab update vVendorWithAddresses  --fields.name AddressLine2  --fields.primary-key False
dab update vVendorWithAddresses  --fields.name City  --fields.primary-key False
dab update vVendorWithAddresses  --fields.name StateProvinceName  --fields.primary-key False
dab update vVendorWithAddresses  --fields.name PostalCode  --fields.primary-key False
dab update vVendorWithAddresses  --fields.name CountryRegionName  --fields.primary-key False
dab add vVendorWithContacts --source Purchasing.vVendorWithContacts --source.type table --permissions "anonymous:*"
dab update vVendorWithContacts  --fields.name BusinessEntityID  --fields.primary-key False
dab update vVendorWithContacts  --fields.name Name  --fields.primary-key False
dab update vVendorWithContacts  --fields.name ContactType  --fields.primary-key False
dab update vVendorWithContacts  --fields.name Title  --fields.primary-key False
dab update vVendorWithContacts  --fields.name FirstName  --fields.primary-key False
dab update vVendorWithContacts  --fields.name MiddleName  --fields.primary-key False
dab update vVendorWithContacts  --fields.name LastName  --fields.primary-key False
dab update vVendorWithContacts  --fields.name Suffix  --fields.primary-key False
dab update vVendorWithContacts  --fields.name PhoneNumber  --fields.primary-key False
dab update vVendorWithContacts  --fields.name PhoneNumberType  --fields.primary-key False
dab update vVendorWithContacts  --fields.name EmailAddress  --fields.primary-key False
dab update vVendorWithContacts  --fields.name EmailPromotion  --fields.primary-key False
dab add WorkOrder --source Production.WorkOrder --source.type table --permissions "anonymous:*"
dab update WorkOrder  --fields.name WorkOrderID  --fields.primary-key True
dab update WorkOrder  --fields.name ProductID  --fields.primary-key False
dab update WorkOrder  --fields.name OrderQty  --fields.primary-key False
dab update WorkOrder  --fields.name StockedQty  --fields.primary-key False
dab update WorkOrder  --fields.name ScrappedQty  --fields.primary-key False
dab update WorkOrder  --fields.name StartDate  --fields.primary-key False
dab update WorkOrder  --fields.name EndDate  --fields.primary-key False
dab update WorkOrder  --fields.name DueDate  --fields.primary-key False
dab update WorkOrder  --fields.name ScrapReasonID  --fields.primary-key False
dab update WorkOrder  --fields.name ModifiedDate  --fields.primary-key False
dab add WorkOrderRouting --source Production.WorkOrderRouting --source.type table --permissions "anonymous:*"
dab update WorkOrderRouting  --fields.name WorkOrderID  --fields.primary-key True
dab update WorkOrderRouting  --fields.name ProductID  --fields.primary-key True
dab update WorkOrderRouting  --fields.name OperationSequence  --fields.primary-key True
dab update WorkOrderRouting  --fields.name LocationID  --fields.primary-key False
dab update WorkOrderRouting  --fields.name ScheduledStartDate  --fields.primary-key False
dab update WorkOrderRouting  --fields.name ScheduledEndDate  --fields.primary-key False
dab update WorkOrderRouting  --fields.name ActualStartDate  --fields.primary-key False
dab update WorkOrderRouting  --fields.name ActualEndDate  --fields.primary-key False
dab update WorkOrderRouting  --fields.name ActualResourceHrs  --fields.primary-key False
dab update WorkOrderRouting  --fields.name PlannedCost  --fields.primary-key False
dab update WorkOrderRouting  --fields.name ActualCost  --fields.primary-key False
dab update WorkOrderRouting  --fields.name ModifiedDate  --fields.primary-key False
