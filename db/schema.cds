namespace vendor.contract;

type ContractStatus : String enum {
    Draft;
    Pending;
    Approved;
    Rejected;
}

entity Vendors {
    key VendorID   : Integer;
        VendorName : String(100);
        Country    : String(2);
        contracts  : Association to many Contracts
                         on contracts.vendor = $self;
}

entity ProcurementOrganizations {
    key OrgID       : Integer;
        OrgCode     : String(10);
        Description : String(100);
        contracts   : Association to many Contracts
                          on contracts.procurementOrg = $self;
}

entity Contracts {
    key ContractID     : Integer;
        Title          : String(150);
        Amount         : Decimal(15, 2);
        Currency       : String(3);
        Status         : ContractStatus;
        vendor         : Association to Vendors;
        procurementOrg : Association to ProcurementOrganizations;
        CreatedBy      : String(50);
        CreatedAt      : Timestamp;
}

entity ApprovalHistory {
    key ApprovalID : Integer;
        contract   : Association to Contracts;
        ApprovedBy : String(50);
        Action     : String(20);
        Remarks    : String(255);
        ActionDate : Timestamp;
}
