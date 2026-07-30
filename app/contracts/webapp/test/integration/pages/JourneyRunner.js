sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/personal/contracts/test/integration/pages/ContractsList.gen",
	"com/personal/contracts/test/integration/pages/ContractsObjectPage.gen"
], function (JourneyRunner, ContractsListGenerated, ContractsObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/personal/contracts') + '/test/flp.html#app-preview',
        pages: {
			onTheContractsListGenerated: ContractsListGenerated,
			onTheContractsObjectPageGenerated: ContractsObjectPageGenerated
        },
        async: true
    });

    return runner;
});

