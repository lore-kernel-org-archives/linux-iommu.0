Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796800360;
	b=Ir0QgyRikk96Rz8PBitInAoPMmb8QM9jh3NQJghQomFfuMMfwkWC9MAp08pplC4aNeR5
	 3qjQ7vXeeSNlSL7qXVeuW1h0lK3pxdYXTtu24k3h5XZIR+SUmN6KHBrPzr71nTIx4asAu
	 VneAf965YeJbqQmRZ5O4+uP2rylKxJ9O1ytQAQF1J5JaBXq7nugHXuSM5+La5FUB7B4/o
	 hGlv1llk+j/OOBIvF1MqO7o1J8rj/FzeSvcIziUDGMDJKm2+pZI6uYqJ+4mea/vtYfIG/
	 W8qeky55QO55OyIK2XWsr3nn5Cd4RH/OulUQPmAbaTQSjnnoyC+qfWSugumSdMeiUJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800360;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=oW5CVO8FFWFePhYs0Db788dBRb2vCRui2hpJ0w4Ixko=;
	b=opwFPtEAJivnRhThhpTetHvVIU93+9wqF7FaX8S03OaPwTSXTHjGCGe/zYpz2aBNt2Fv
	 Kntq4y6TycNQ3wcfeAz+LhhmmVupAe/bIjJsxBVrECbLf90KzSjU48lH5S8NxF0AoygRN
	 EvgVAk2XFfI1yxCfxCRE9+Meb3vCmOGxnbZ/YU935/whX6vdir8mWL/oBgQEXifX3v2f+
	 sjJmpc+Opgh/VH3jKbj9PPpHvbhHriubszsKw/2QkY57erBIHjRRvAU5dEMyWuuzrXj/S
	 PKCdvxgsgaCD3JY0yMyxzTL6cYxK8xvcrLvCBbBH918lPpONLhklnaOSbSIOiN6dfVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mLn8DWyu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2674606A32D
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 07:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2674606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mLn8DWyu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796800361; x=1828336361;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=oW5CVO8FFWFePhYs0Db788dBRb2vCRui2hpJ0w4Ixko=;
  b=mLn8DWyu1zOUzjaZ7v3ypMe7xeYX8mvWpq71m+tmkR2rTUldJgKn3Zte
   Y98312SDrdY5Lqfu6drtzlVANKu/DdszdkFFUB1oS+CHiGZ2keu0Loge5
   0pJwa5eJq7nvSBZG+na8bFrqAcKSKaMslMco1Tfh+7UwA3X6HvE75jWVx
   g8EFjSuIUFLe+vjh04Wi0ccZQckMW8vJ9tzUotHtd35k25ExtI1/8LcyN
   Ztmzdb01bEWlado0/RhWmn8COCo3rMhKGGWFdV5of3MpHCy8oSuzyd2Gu
   bu04COFCXlMhWlIyJTRvRSeP72CrrstXQFh8GsvL2SuPFGQBo494/H4v0
   g==;
X-CSE-ConnectionGUID: 3wLMk8kpR6+pyy749kIwbA==
X-CSE-MsgGUID: 0J82A4euQjOQce3/+3VDuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5770398"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5770398"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:12:08 -0800
X-CSE-ConnectionGUID: Sarlly3qQcSzUPH6zkdEKA==
X-CSE-MsgGUID: D/dPFEo5SCSMII8p6P9bcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16822219"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:12:06 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:12:05 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 23:12:05 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.10) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:12:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s0dg70crUbwZRums1mdral5GkblumQeG/WNc1NYuGBFiknENZt0ht19qiY0/eV9zB0Gj6VLwdbalRj8y3RIFgddcp4JvhSpd6wmT4l+R8qOw4cFmSx7PqHM6I+YGlp25yahff3u7J1MdqAjMxXVvQGDxcuseBGCFEsZ3h991l/7NdAF4tcY2p4gE3rxZ6ak4s+EXM87nDG5j/8EPuOhuoaENM+udeawr2aREG4pkemBqO2sqTN+BvwR70615xn+vqIatkhN/E4/vD70pa/vk9HRGHVS/+Uu26DZLIBZJWJd88FvN/cJDMOccH8D7QBpfTT2GZZxG4dsKw//Wt8jL4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oW5CVO8FFWFePhYs0Db788dBRb2vCRui2hpJ0w4Ixko=;
 b=xTHtzvUHIvTWVy5qxitxeF1T63TZMT6zqbkhxS6SBgoBXiBNLiWBfBl+tTgBC6vl9gBRcEEKEHYedDrey1EhTURzPLz7asA2eMXnA4yfqvGJS6PVOyZsgaNT6iwN8RKBDlO8fnbBmUQMgyMbLHzoH8d98hC5+zCCu+iVOMmlY7v511ofpkzv7LmYYpRJNEFR+GZLESnSwwcgiYy5V/kzsotaJnAwBGGLJ1jJWUjRBSRl+brwRQpT0aAr+ufgk5Caxano2SeUMR1vD57qMoXxKhtNkoWIUJnOFZgtkk9g3muSHFUlktDphSJglHSeyW9Pb+ALBtQFrptpFFsyxGlOGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SA2PR11MB4906.namprd11.prod.outlook.com (2603:10b6:806:fa::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:11:57 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 07:11:57 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Danny Gonzalez <digonzal@google.com>, Bjorn Helgaas <bhelgaas@google.com>,
	Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>
CC: "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>, Nicolin Chen <nicolinc@nvidia.com>, "Lu
 Baolu" <baolu.lu@linux.intel.com>, "decot@google.com" <decot@google.com>,
	"praan@google.com" <praan@google.com>, "sheenamo@google.com"
	<sheenamo@google.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3 1/2] iommu: Track whether pci_dev_reset_iommu_done()
 needs to restore state
Thread-Topic: [PATCH v3 1/2] iommu: Track whether pci_dev_reset_iommu_done()
 needs to restore state
Thread-Index: AQHdeIVgb8EVcdEmoU2wYWaVR0Buh7dUZxXQ
Date: Wed, 9 Dec 2026 07:11:57 +0000
Message-ID: <CO1PR11MB4835BDD86A5FB6CFEA5B249A8C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261120002311.394649-1-digonzal@google.com>
 <20261120002311.394649-2-digonzal@google.com>
In-Reply-To: <20261120002311.394649-2-digonzal@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SA2PR11MB4906:EE_
x-ms-office365-filtering-correlation-id: cf06a62f-d4c7-43a5-1592-08df55c3b60c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|4143699003|261009223027099003|3023799007|22082099003|18002099003|38070700021|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003;
x-microsoft-antispam-message-info: VpMHe2uxvhUyyyvACeRFum7DmGsqMn+rGuD4G2q9b9xjMmFOk9TWSHM1IoZAgz/dIYDgL0bnFaMP6gfdBTfyxUSYnHuAqzEgOPHiGrPViZ3dsVdmi7MkRfLjiCsRUPLlx5PzvHawIpfaeTHzAzu5a3ZHkPKqbIk0+TefylLEzEcOZj96h2XgjZJZcIytiyiRDtb4Lpw3eHtAkfKtmS0Y3paJu9T9WHlvDNvMEbJVBNcvzpePBq+9e+N+BfoOQUuNpuJIIkoLfzWR8taCP3GQdrqm7zj07hRmGhhbXNSQyrguanA0dauwmt9BW+ynyOe45mZ8eN1yYX4vebYZHvxe7IPUAyrXPlxhdh+ymvVXBQPkYKIT96fXS3JlZizQ+94DuNYE5wb6JCP0aGeJLd4FZdd94Wt3VGYab9YDChZbOsR+kF+xF6trRQS+du1S5GBalgnGH3rvgLN4JMGHN059Jq1QlMulKXfwMPA4X1MsrgSoHrXnoqQ6jAzlnd4UijlMw8TdLj0scWD9FV0PsNu8LaBL8TQlBIE3hsZFBdsyXOq8P5o6OzizJ2o3csFW4gvukPZWJSSVd9AGGMDk+1TVMFndRmqcJLvBkmqD4ZvZNOuLMWwvETkjXHW8fvsAxmmuPJmGl0235dFa4dqxABFxOKwI/mMlYHy3NvHRr6UCFh9RlhekOsJc6ypF879SE4JMJA7N+rQBb6veKXWVGh7XCvaOnI9WYLisQD0sjpJrwcU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(4143699003)(261009223027099003)(3023799007)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?anZnM3Viak1Udkt5czhOdm5mV1Uvd01lMFhzWDUzNHkwL3JoTFdhOUxRdGlw?=
 =?utf-8?B?bGx0akYxZ2hFbkt2VnBkNEdmTGVUcEVCMHpybWZaem5PbUNQV1ZxMDNZY0x0?=
 =?utf-8?B?YXFOWGhETFdxdExYNk5FTy95WWZkcjVCVjEwQm9KRGIyRTd2cExndDAvYm9q?=
 =?utf-8?B?MU42OEJQeVVueUQxSHFFcitpR2JUZ3hQWTZVQjlXNXRjQzlkTFpaT1F1YjdZ?=
 =?utf-8?B?SHA5Z2pac2pHN2xSb0l1cjRHT2dqbi9lOUpWM21ySTVrT0lzeU5vOUZUQWNm?=
 =?utf-8?B?QUVMbFo2NTNhYzdnL0JhWlNnV3NmNW1VKzlIbHo2RTFkbWlLd0JTUFZoSml4?=
 =?utf-8?B?QURxNFZCV3FBQWtWZ2x4Q3BVeFkwQ1NhYitYajRKL0MwNDRRbTdEY3NBSk1q?=
 =?utf-8?B?d0lOL2thSkNnbzVjRzJLem0raENOMllHWXAxTVJNandpdG1zWUxaOW5jUVZX?=
 =?utf-8?B?VTJaYUhrWGVobjlCbnhLbCtyallOSC9mTnZhVkxRWlJVaTl6WTNxNkpFQ1ZQ?=
 =?utf-8?B?OXFXNzlsMk1NcjN3NGo3K3JDSkI2UmpPUVNUSU83RVIvSzN5MlJpeHU2Zlhy?=
 =?utf-8?B?QUo3Rm1UcHJFcE5OYWc3d08yc0hxMjVqSXB5M1ZNaXFiV0g5WDBkcXpqUExN?=
 =?utf-8?B?NllUTDIybTlXTWtQVTBkN3czS1duRXlJQUlNeVhJQ255NFBRUFFWbEFnekRN?=
 =?utf-8?B?cWtEaDRwZ2RqbU9GY1crblZoRDNkbTkvd3NWNzNURWwvZVd2dktsZWYzYXRl?=
 =?utf-8?B?WHlWUjdBTEUxb1BNYkw4aVZlU0dWNTRNS0dySFN6eGJPRE1GWXVXdGlJc0VW?=
 =?utf-8?B?djQvOEVvdmozQm9xaDMxWjRQcGEyaWQ5d0l0VFpPaXJkc2FGamJuTjVCWm9m?=
 =?utf-8?B?bEwvNkdaeDJIQW1iTmJZZlg0MzY4TGJYcFcrRlNoeEVrZW5wS2FLUGZ3VE1l?=
 =?utf-8?B?R2JvcXc0WllBYXdCbFZBT0pLdXVwMWhJc20vVW9zU2NaT2d0OHZnOTJMSjVN?=
 =?utf-8?B?YnllbEFzSFBqQnZlZUdtandTS0JaNkQwdUZNR2E5bHZZZndjMFRaSW4ycG40?=
 =?utf-8?B?OG9IUGRqLytoSTBROG9kZEdjbHZQVm9lZ2VvLzg3bitEVm5ldXZ5M3BSYTFo?=
 =?utf-8?B?blVrU2QrcVFYWTJZanhuYjZXSkRWaThBZ0hkbVNqOUY0MDJOMEFtdVNRN25L?=
 =?utf-8?B?UnVEekdwU1ovWWJKRlZlUzF5eVlJc0dhRTNYeXJ4dGxzOFBZRUpXcU9wNXRz?=
 =?utf-8?B?K0l5MDExNk4zdDJRdVpnTEs1cFA1NlNjZHBoZ0E0VGp5RkJ1TVN1Y1p6ZERH?=
 =?utf-8?B?YUtqNk5PT0Mrb01mQmZWZjREZkZ1ank4ekFYL1gzV1JaM21uNGZxeVkvZVRW?=
 =?utf-8?B?REtWUmJlZzdqZ3BxVms5V0dXNCs5US9HbHY0U3ErLzkwNXJTcXQwcFAxRG5i?=
 =?utf-8?B?UzN1MjhscmY1Mk8wUTV4alB2Vmo0QnhvZmNFOThqOEZpMVdBMjJtaFBFb1dp?=
 =?utf-8?B?S0ttcmNHSG9WUklYWURWVkFXRU5Qa003a29KRWhqT002b2dzUUQ1cjFQY0xZ?=
 =?utf-8?B?TEF3YzlVRW5JZmhxYmMrcDdqbTJFU2RnMmFLM2gwTmhoWlBUVW5pNGJQVkJH?=
 =?utf-8?B?OC9HbzJuZ3FTbXE0aEdncm0zV000ZC8xUWI3NndlWXZtaEk0eHhUNlBCcEJB?=
 =?utf-8?B?S1hjYlRjcVltMnBMT3dMSjFMbjE1S1hoRXFyd2JVVkhXWGtOd3BGZkpYbzFV?=
 =?utf-8?B?UHgzc2xJT09TTzQ1U0VscmV4eE5PeFBjTWNzbEdqck82cGlYalBibEJYaytT?=
 =?utf-8?B?YzlMVTlGK1R1Z0d4d1A5N0N1encyOUNOM3BsUjBkdjNUR21ZeTQ5amIvZlcw?=
 =?utf-8?B?ZzNPTmU0b2c3YWVXV3FkSjRrdnBLVTBsSUgyU21BRWg0aDc2SkxialRIbElC?=
 =?utf-8?B?MHZLS0I5K0ZmNmpLc2tBSFFUR2kxc2hhTEYwY1RPN1N0L0hxYWZrdnRKRnZ2?=
 =?utf-8?B?ODhnRUhMODdKa3NlZHlqSDZieXorQy9zdzNOdU9aWTNwWVhpVXdYc0hCenRT?=
 =?utf-8?B?MXlUMVpTek82eWhsc1Vkb1JPRkRoSGszY0J1emxmTGo4bjBiYUFsZXZmLzZy?=
 =?utf-8?B?TzNzOVBVYkJ4OTNPZ0hLdzhKbHRQNTVKcWhUNDlUTXl5QjVOekRFUDRUeGxQ?=
 =?utf-8?B?TkgySjRBN3NvUUNLZ3JPWWkzRFg2ZjZFMVNZUUNlUkt6aVo4dkVnUHZ0d09V?=
 =?utf-8?B?eldLNmQ5UXpnUjBnUWtDNkRLYWg2WXk2RGN3VkxocnFGUVlXM0NISFZ0eGtJ?=
 =?utf-8?Q?nmrA6Hc0I5lH/SnMRY?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hrfFIraUAtHraW9R6HSI6VIKlveg0WkUWDIXqcw41fDuey6GSdQjy8Ga1PSNmGuKZ4dHkFjnojhccaOz5/9TCqGJAwNqZsQ8oeLhQGwobK7iSidlrdGfrR8prEV37W2zoLM6qW8g7NuxIBa6yYX+javi92itK1aX2eoHdfWkY2BHqNxsYRm+9LsHGIECfSWfLfTi3csOAjwa4NwvhmdDBBBMTPlfqDxjVRfRR0KbAeB/9EpEiIADIEXtANTYgS0h+bcuWKZHZpPQoia2NjCYuvRlSus54e8qUe3UWMs+2tcJmBHWYMBHoR3j39gnoSXWbRL+VG7eTOL/mc621vjbIg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf06a62f-d4c7-43a5-1592-08df55c3b60c
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 07:11:57.0663
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /ML5veIn5epSFkcf+RiXPAGsFJDTIr62Ql+hYx5k3gof4FH2uAh9vm0Mnr9OG2Oo8wQFDJy9icFptF125jQmtA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4906
X-OriginatorOrg: intel.com

PiBGcm9tOiBEYW5ueSBHb256YWxleiA8ZGlnb256YWxAZ29vZ2xlLmNvbT4NCj4gU2VudDogRnJp
ZGF5LCBOb3ZlbWJlciAyMCwgMjAyNiA4OjIzIEFNDQo+IA0KPiBDdXJyZW50bHksIHBjaV9kZXZf
cmVzZXRfaW9tbXVfZG9uZSgpIHJlbGllcyBvbiB0aGUgYXNzdW1wdGlvbiB0aGF0DQo+IHBjaV9h
dHNfc3VwcG9ydGVkKCkgYW5kIGRldl9oYXNfaW9tbXUoKSBhbHdheXMgcmV0dXJuIHRoZSBzYW1l
IHZhbHVlcw0KPiB0aGV5IHJldHVybmVkIGluIHBjaV9kZXZfcmVzZXRfaW9tbXVfcHJlcGFyZSgp
LiBXaGlsZSB0aGF0IG1heSBiZSB0cnVlDQo+IHRvZGF5LCByZWx5aW5nIG9uIGJvdGggY2FsbHMg
ZXZhbHVhdGluZyBpZGVudGljYWxseSBpcyBmcmFnaWxlOiBpZiB0aGV5DQo+IGV2ZXIgcmV0dXJu
IGRpZmZlcmVudCB2YWx1ZXMsIGdkZXYtPnJlc2V0X2RlcHRoLCBncm91cC0+cmVjb3ZlcnlfY250
LA0KPiBncm91cC0+ZG9tYWluLCBhbmQgZ2Rldi0+YmxvY2tlZCB3aWxsIGdldCBvdXQgb2Ygc3lu
Yy4NCj4gDQo+IEhhdmUgcGNpX2Rldl9yZXNldF9pb21tdV9wcmVwYXJlKCkgdHJhY2sgd2hldGhl
cg0KPiBwY2lfZGV2X3Jlc2V0X2lvbW11X2RvbmUoKSBuZWVkcyB0byByZXN0b3JlIElPTU1VIHN0
YXRlIHZpYSBhIEByZXN0b3JlDQo+IG91dHB1dCBmbGFnLCBhbmQgcGFzcyBAcmVzdG9yZSB0byBw
Y2lfZGV2X3Jlc2V0X2lvbW11X2RvbmUoKSBpbnN0ZWFkIG9mDQo+IHJlLWV2YWx1YXRpbmcgcGNp
X2F0c19zdXBwb3J0ZWQoKSBhbmQgZGV2X2hhc19pb21tdSgpLg0KDQpBcmUgdGhlcmUgcmVhbC13
b3JsZCBleGFtcGxlcyB3aHkgdGhleSBtYXkgYmUgZXZhbHVhdGVkIGRpZmZlcmVudGx5DQpiZXR3
ZWVuIHByZXBhcmUoKSBhbmQgZG9uZSgpPyBBcyBkaXNjdXNzZWQgaW4gcGF0Y2gyLCB0aGVyZSBh
cmUgcGxhY2VzDQphc3N1bWluZyBwY2lfYXRzX3N1cHBvcnRlZCgpIHJlc3VsdCBuZXZlciBjaGFu
Z2VkLiBpZiB0aG9zZSBhc3N1bXB0aW9uDQpzdGlsbCBob2xkIHRoZW4gbm90IHN1cmUgd2h5IGRv
IHdlIG5lZWQgY2hhbmdlIGhlcmUuLi4NCg==
