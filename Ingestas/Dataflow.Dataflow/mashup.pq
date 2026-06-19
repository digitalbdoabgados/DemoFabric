[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "clientes_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "@odata.etag", DestinationColumnName = "@odata.etag"], [SourceColumnName = "id", DestinationColumnName = "id"], [SourceColumnName = "number", DestinationColumnName = "number"], [SourceColumnName = "displayName", DestinationColumnName = "displayName"], [SourceColumnName = "type", DestinationColumnName = "type"], [SourceColumnName = "addressLine1", DestinationColumnName = "addressLine1"], [SourceColumnName = "addressLine2", DestinationColumnName = "addressLine2"], [SourceColumnName = "city", DestinationColumnName = "city"], [SourceColumnName = "state", DestinationColumnName = "state"], [SourceColumnName = "country", DestinationColumnName = "country"], [SourceColumnName = "postalCode", DestinationColumnName = "postalCode"], [SourceColumnName = "phoneNumber", DestinationColumnName = "phoneNumber"], [SourceColumnName = "email", DestinationColumnName = "email"], [SourceColumnName = "website", DestinationColumnName = "website"], [SourceColumnName = "salespersonCode", DestinationColumnName = "salespersonCode"], [SourceColumnName = "balanceDue", DestinationColumnName = "balanceDue"], [SourceColumnName = "creditLimit", DestinationColumnName = "creditLimit"], [SourceColumnName = "taxLiable", DestinationColumnName = "taxLiable"], [SourceColumnName = "taxAreaId", DestinationColumnName = "taxAreaId"], [SourceColumnName = "taxAreaDisplayName", DestinationColumnName = "taxAreaDisplayName"], [SourceColumnName = "taxRegistrationNumber", DestinationColumnName = "taxRegistrationNumber"], [SourceColumnName = "currencyId", DestinationColumnName = "currencyId"], [SourceColumnName = "currencyCode", DestinationColumnName = "currencyCode"], [SourceColumnName = "paymentTermsId", DestinationColumnName = "paymentTermsId"], [SourceColumnName = "shipmentMethodId", DestinationColumnName = "shipmentMethodId"], [SourceColumnName = "paymentMethodId", DestinationColumnName = "paymentMethodId"], [SourceColumnName = "blocked", DestinationColumnName = "blocked"], [SourceColumnName = "lastModifiedDateTime", DestinationColumnName = "lastModifiedDateTime"], [SourceColumnName = "empresa", DestinationColumnName = "empresa"], [SourceColumnName = "entorno", DestinationColumnName = "entorno"], [SourceColumnName = "grupo", DestinationColumnName = "grupo"]}], DynamicSchema = false, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared clientes = let
  Origen = Lakehouse.Contents(null),
  Navegación = Origen{[workspaceId = "a2f02171-1e60-4d8b-9137-3da1e24fc5a0"]}[Data],
  #"Navegación 1" = Navegación{[lakehouseId = "e79d7ef7-101f-486b-93ad-221345863669"]}[Data],
  #"Navegación 2" = #"Navegación 1"{[Id = "clientes", ItemKind = "Table"]}[Data]
in
  #"Navegación 2";
shared clientes_DataDestination = let
  Pattern = Fabric.Warehouse([CreateNavigationProperties = false, HierarchicalNavigation = true]),
  Navigation_1 = Pattern{[workspaceId = "."]}[Data],
  Navigation_2 = Navigation_1{[displayName = "WHData"]}[Data],
  Navigation_3 = Navigation_2{[Schema = "dbo"]}[Data],
  TableNavigation = Navigation_3{[Name = "clientes"]}?[Data]?
in
  TableNavigation;
