const cds = require('@sap/cds');

class VendorContractService extends cds.ApplicationService {

    async init() {

        this.before('READ', 'Contracts', this.beforeReadContracts);

        return super.init();
    }

    async beforeReadContracts(req) {

        console.log("User ID      :", req.user.id);
        console.log("User ID      :", JSON.stringify(req.user.attr.CustomAttribute1));
        console.log("User ID      :", JSON.stringify(req.user.attr.ProcurementOrg));
        console.log("User ID      :", JSON.stringify(req.user.attr.Country));

        // Admin and Legal can see everything
        if (req.user.is('Admin') || req.user.is('Legal')) {
            return;
        }

        // Apply ABAC for Procurement Managers
        if (req.user.is('ProcurementManager')) {

            req.query.where([
                { ref: ['vendor', 'Country'] },
                '=',
                { val: req.user.attr.Country },

                'and',

                { ref: ['procurementOrg', 'OrgCode'] },
                '=',
                { val: req.user.attr.ProcurementOrg }
            ]);

        }
    }

}

module.exports = VendorContractService;