
Material Stock OData Service (ABAP Cloud)

This project implements a complete OData V4 service for retrieving material stock information using the SAP BTP ABAP Environment. It demonstrates modern ABAP Cloud development practices including CDS modeling, service exposure, and RESTful API design.



Project Overview

The service exposes material stock data stored in a custom database table. It is built using:

- ABAP Cloud syntax
- CDS Views
- Service Definition
- Service Binding (OData V4)
- ABAP class for logic
- abapGit for version control



 Repository Structure
/src
├── CDS View (ZI_MATERIALSTOCKS)
├── ABAP Class
├── Service Definition (ZSD_MAT_STOCKS)
├── Service Binding (ZSB_MAT_STOCKS)
├── Database Table + Data Elements

Components

1. Database Table
Stores material stock data including:
- Material Number
- Plant
- Storage Location
- Quantity
- Unit of Measure

2. CDS View
`ZI_MATERIALSTOCKS` exposes the table data for OData consumption.

### **3. ABAP Class**
Handles data retrieval and processing.

4. Service Definition
`ZSD_MAT_STOCKS` exposes the CDS entity.

 5. Service Binding
`ZSB_MAT_STOCKS` activates the OData V4 endpoint.



 Authentication Note

The SAP BTP ABAP trial environment uses OAuth/XSUAA authentication.  
Direct access to the OData URL may fail without proper tokens.



Version Control

This project was exported using **abapGit** from Eclipse ADT.





