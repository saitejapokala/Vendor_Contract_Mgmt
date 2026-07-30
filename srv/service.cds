using { vendor.contract as db } from '../db/schema';

@requires: 'authenticated-user'
service VendorContractService {

    @restrict: [
        { grant: 'READ', to: ['ProcurementManager', 'Legal', 'Admin'] }
    ]
    entity Vendors as projection on db.Vendors;

    @restrict: [
        { grant: 'READ', to: ['ProcurementManager', 'Legal', 'Admin'] }
    ]
    entity ProcurementOrganizations
        as projection on db.ProcurementOrganizations;

    @restrict: [
        { grant: 'READ', to: ['ProcurementManager', 'Legal', 'Admin'] }
    ]
    entity Contracts
        as projection on db.Contracts;

    @restrict: [
        { grant: 'READ', to: ['Legal', 'Admin'] }
    ]
    entity ApprovalHistory
        as projection on db.ApprovalHistory;

}