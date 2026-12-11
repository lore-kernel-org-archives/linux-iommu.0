Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796974934;
	b=FrOl19avI1QmcQPj6ZEEVC770/wfUZUS02X4HsMBfR5Zzt2klljS4wN3D/L92OOBdmXa
	 YqhVBjhY527YDDxZ8+QRp1SyqehOEmDunteD4j5kmY9OoyHO7K/uIVW0FsWsa8KwuVGOq
	 hGb4BB2VtQ31iNBiunMn4XdpdAd9+gKNYczDmizfDqNcffIdGijBCW+1zy5GPn51poKY2
	 ZexEHopjGi+F/z//8AnWKnazAg3G0DhbwmgSBO9mAS7K1xLq44O0CWx7lIKRFSKhPBtBS
	 c7Uv1xENq5cU/RNkQDLEKsDXW6Y2bwchHl3+UhSEOS2x6OiKZ9LkYnNGC5pxrElQYwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974934;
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
	bh=CeHU4KHgklilB1r6tWzTPrBYEiqP0FdV6oi4oNPadCA=;
	b=iJYM6h40XjD+q83tFJ962/Lxr9ixtD91OF9U8xuZAibmS2s6VnA7l9K1TIt8ETT4xPys
	 0pZCv9LDmopRxk7/KemPY5MfQVV9rgAgwVm0e2y3Yt6/uF1YP6hUgGMTSY1jMRJaURsEa
	 ruse9SUVqtN4fq0HpUufX6OI8oJVYIxfI0EMoWAUMmDEreOeS+Ggprt2igZh0k7HHBiJD
	 cfuzkZS3tH3OsXOWg0VWNKnvCorTIdx3Xexyxed/jUlLhdYVwulkb92O8jAryndJHm1kC
	 /e01a4PbUUoqLOd0NeYXaG/GqPwNN2gQiU4xxMevrsINZOsFES/5yV8j7fKEskz6MBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e41ywicC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1F0606A31A
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 07:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B1F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e41ywicC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796974934; x=1828510934;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=CeHU4KHgklilB1r6tWzTPrBYEiqP0FdV6oi4oNPadCA=;
  b=e41ywicCBmtnVzFZGgqzm3ZylhI9Fj//uBMFMCOkyDVFTkL+LUAHQuyO
   YgI1RMwOgGxeGD7f9DalXajKk1tcEOn4XMI1BC2CJVLrLTUjuv2oe1jFC
   mHd/o6F4Gu4obsRc5cBWffU1S467EibmkZGt/z/2MqG/B2opc3hNw250q
   UHadz5c82Cmgej9bJ3+QcNFlTBsNw3PBFnjt09tIM8G+l2lwfkElOvTme
   1tJAMAHaOW1JDnoZMH2tzLc2JUdN92SWKxyyWkoaLfGIyJ0oYPgSru0e7
   CcWT5ByIKyEpMlElbs9xGx88Eo9r3HL3bYi83oLNzfMCpD6U3vfk+wt5U
   w==;
X-CSE-ConnectionGUID: G5ztSe1XSs6iDquwRx1OAw==
X-CSE-MsgGUID: DEl+VITxSVORX0bw9MRpRw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5916006"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5916006"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:42:13 -0800
X-CSE-ConnectionGUID: Tt/OIsLCQCq96RZPJ23Nyg==
X-CSE-MsgGUID: 3h5nTqOoSVGozd9mwk/h+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15715201"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:42:14 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 23:42:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 23:42:12 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.34) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 23:42:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YIEmYJU4AGlMJ2GJ+sgcVSPD940xlXiTO6Iq2JsGp4qSU3kpEgjuBtiBC5vDlzuwmtHD406t8t4aREAOgEbpEoH+1GXsGC7jF5KArHBB06J7wsbr/AeAlGY4aiYo3MnA3U8gezRwMfA3GsejDF0yvf0cPUxnrlk4HfaJDtYgYeFxJEEFTxWR2o/xeFkVT5T15Qkak6CavnWa/kFWE70ILeeYuCrpLtMz/9dFXEk0ZztV1DRUjF2Pvrddq3nVSePx+D860HFz+JZEVWVzkXXqPUr6KSmDbpzOXgR/7SikfTOWl+z0Ti4HHtvxGZtnxtEdxouSO/lndzNDUHvnpLtUBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CeHU4KHgklilB1r6tWzTPrBYEiqP0FdV6oi4oNPadCA=;
 b=a0BNPpxhRs233VPP5bM6ULGRBGxfZ66LyPbF0AXOBps0942Ge3hkdxlv2iw4E8hTbmMc2kaipp0w9fuFl2EsFUhxQRL5xT94RO44Wi/+ZJE/8nqiE2OJNfE/8FkddNUJNymXpKQ9xBqOx5a5ACQN+XNseCfowrNhJGpWLiO0jmnP+O2DsS7DpRCabsY43iX9we/5bjoMTCua6BkafBPAGPU5WixqUOZdiyrgbiIJRxdrrs0D4Vy80/YazF08ac0TnCRgAONaKTIPS3f8cHnOi/72pgbVd95/0FZBC6A4uICk0COfHLSFp1sN3UHzMRXVYcOUezeVdnUQIWgmap5H6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by IA1PR11MB8197.namprd11.prod.outlook.com (2603:10b6:208:446::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 07:42:03 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 07:42:03 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: David Matlack <dmatlack@google.com>, Jason Gunthorpe <jgg@nvidia.com>
CC: Pranjal Shrivastava <praan@google.com>, Danny Gonzalez
	<digonzal@google.com>, Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel
	<joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, "Rafael J . Wysocki" <rafael@kernel.org>, Len Brown
	<lenb@kernel.org>, Nicolin Chen <nicolinc@nvidia.com>, Lu Baolu
	<baolu.lu@linux.intel.com>, "decot@google.com" <decot@google.com>,
	"sheenamo@google.com" <sheenamo@google.com>, "linux-pci@vger.kernel.org"
	<linux-pci@vger.kernel.org>, "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-acpi@vger.kernel.org" <linux-acpi@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"skhawaja@google.com" <skhawaja@google.com>
Subject: RE: [PATCH v3 0/2] PCI/ATS: Disable ATS when ACS TB is set upstream
Thread-Topic: [PATCH v3 0/2] PCI/ATS: Disable ATS when ACS TB is set upstream
Thread-Index: AQHdeIVfiM4uPUnaH0u8QyOVGVY6CbdGvhmAgABbuQCAAdb6AIALdaOggAKHX4CAAKWmcA==
Date: Fri, 11 Dec 2026 07:42:03 +0000
Message-ID: <CO1PR11MB48351BDA53C683E040C550628C532@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261120002311.394649-1-digonzal@google.com>
 <aw2I5deMbjmUbs2G@google.com> <20261130200022.GX114472@nvidia.com>
 <CALzav=fu3gb+rZvFR3vUxL2+OTS=U-AKMPytwUg9i9qh9WD5Hw@mail.gmail.com>
 <CO1PR11MB483573877552E8BA44DAF9AE8C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <DNHDPF0LE3U4.LPD4QTS68T0T@google.com>
In-Reply-To: <DNHDPF0LE3U4.LPD4QTS68T0T@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|IA1PR11MB8197:EE_
x-ms-office365-filtering-correlation-id: 6a8510fe-684d-46b5-ea71-08df575a3f4b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|261026121527099003|38070700021|261028144727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261021135927099003|10067099003|261026140227099003|5023799004|11063799006|56012099006|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info: cYZkIhn4JIm7N3c6XpEcjufyBUpBw0astbQ3Kly/E7QdHFNRUUpMKu2AQsYeM9riBX6Tj1qXN3gNYAY2zmNP9i4Z69Ac80+HWnqm4hHomgpG3LSLx/CK0AceIzXZW/VVSQ8OnzfhG5Z19mSYTn87YDgcVqHe18CMHBpTHdM603T4nm2yyHdbHxgJYgdTOzyD40AhYlF5tW6zKYmF+6flQ4ZSdFFsBsvArUTF6cYKjfNdP0GDiwVKsK0oKjFowov7ShtLAsPC+nNhKfhq1DUobWLIHcCKzjkCMuZDu2HN39g2gqXQeSwP5EH2aEsnpZL43IVIJmi7rpoulIsbzAJtA4qQZENHT0/mQagZvLdRL/AnLUQvEYFxNpJ3ethWFsvc647EGchkWmIIX7yUZaRNkupnWgjng1TV102Of0I4j4PEqR4tY4qa4s7z6A+ttdB92/uDONtFOnb3s9An8+ATpZ1TkLSponNlo50wETBmEx0RcLpTY0SEvnZkYxlkCUcWN2F8oqUJN6lkDU8UWrzWfrqPegaL9gEWsEaWCUI3D5LdHBMzHSuliUh0YyGJpnv57iIyOdjsnpEkyPTwfiPyQHY26GmPcHWT5iairWGQubaawABkARqvx6UhcyDme0UQC1GDiUEpoRKyEawM/GAQ/9rO3HRSIiGf9+9+Ze3VWJ4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(261026121527099003)(38070700021)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021135927099003)(10067099003)(261026140227099003)(5023799004)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NTNHeXgydVRGTlNFZHUwTGxDTmVkbGZJUDQvY3VyM1hmYjh3MXIvR2ZkaGs0?=
 =?utf-8?B?MFduaDBlL2tKY2pCVWZwV1Zva3kwK2xUNk1NMEFpNTNqSmg3WVROUjlBRURj?=
 =?utf-8?B?eTc5Q2NmYytKVVYzeGg0LzdRalN4Y3VUZ2JjdEJqUU0zZDVoejluSTcyVFVo?=
 =?utf-8?B?UHAzUUdQWGhLZzBjNVFxUHU0OVdQNUJ0b1pZWmswVkxUZTlualN2M2Y3NUpt?=
 =?utf-8?B?eTlZMnpYR1dVZExBekNKT0F0eTRDbnVkekJiOGRxRzNYSkZSWkYwOW5QY2Fx?=
 =?utf-8?B?bnE4U3JKNW5xRC9aeG1SYUp3WXVuVDNMMTAvcE5IN1RDb1M5cFMyeXNvcHhy?=
 =?utf-8?B?RnJva1ZCS0lWVlU0anFJcWdtOGNpNmczdS9xVUNOK2k1blVYcVBuWWZpa0l2?=
 =?utf-8?B?UDZQcXpKYlRtWHNWRzNYV1RWeXhaem1iWG5zWjFMN1dZSmU3VjJrSm8yN3pj?=
 =?utf-8?B?ZTFLb2VGWFQzMFo4aGpScFBNWXpuc1U1MUFMWVp3Y08zSWpSeWZzZUtXOTZz?=
 =?utf-8?B?WXE2WGpzTlBqc0FlYkJlZzJQOWNFeWMrS0dicVZwdDhHRW14UGFuWXlWakZk?=
 =?utf-8?B?RXNHZWZJdGRrSzFpcnFsK2pkekpCb3R0cHYrWmdyVjRkQWpyQjNQVnYyMER4?=
 =?utf-8?B?WFFnUXJMYld5NmtNb1dibThoYnN0aFA2dEhKNGpaby9KUmdqRjZCMEx0aS9Y?=
 =?utf-8?B?S1VBenVKTTVLWWJ6M2ozdnNTQzM5cjQ4SkgzQ0dCdnZXWGVTcDMvcVRSM3VK?=
 =?utf-8?B?MlUyVkE2dDlJaUFyRC81eEYxbXNzYk5XdTNyNEdId1BFRDZhUW5IY04xN0hL?=
 =?utf-8?B?c1I5TU1nYzVSWkN5KzI4ZU1ySEkrTzZCSGU3dHZNU1RiYVZNNzhLN0RlTmZu?=
 =?utf-8?B?Szk4Q2ZZdkdzaXZiVUVwRGVaRmFYZ3MyL25DN2orbnc1MkV6NDZncXQ2S1ZB?=
 =?utf-8?B?ZzNnMWF0amcvMHNWRXRRMEVKeFRDSjBLMEY3K2lSNXdsb3FhZlNLWWd4NlpI?=
 =?utf-8?B?VGhSNjdrQXNsQXZWNjkydjMwNzZWbDFYY0dWYTRYVXZBL1RncThoU0VvS0w4?=
 =?utf-8?B?am81QUFzTjYwWG0vanVJdC9PZ0xSdVMrNnU4KzFscDA4MnJLOG5FVFhTVUtm?=
 =?utf-8?B?MXoxTVFYZ2FXbVVGVE9ZTG9jRmtPQTdrMUtDeW5PUU9SNXpKVytWV3QrbzBo?=
 =?utf-8?B?dXhmcHNUUjFFN3U0d3E3VTZBSU5BblRRWnhLWHVCaFRQdzlXQk9qWTV4emcz?=
 =?utf-8?B?c09MVmIrT1VIN1ZHRGlpKzN2Q1gwaGEyUWV3TWVkNlV4aWl6SWNYTzN6M1BU?=
 =?utf-8?B?cHdkWEJYQklJUXhDN0o0a0JEdHhtTVBtUmhvWS81Z0Zodk5FelZXWm1CZ20x?=
 =?utf-8?B?eFZNLzc5VTd6YVUwbHcyblVVeGRSTXdpV1dnbVpkeFM3UFpUWDBRNHhMcGpl?=
 =?utf-8?B?a3ZYaFBPbjJQM3VPaGtZd09zTTNNRzhhS0t0N0I4elhCRHAzYzd4NkQzL0JK?=
 =?utf-8?B?STRpa3JRSEZqNFdWNU5XMnpQbG1wOWJuQUw3NnhsQlF3N3EwNkx3N3c3RnFB?=
 =?utf-8?B?bjRYWGQ3TExtSFgwaDYzVXVXS3BENFM0bktjdjJDYzhreVJpbjhhemxGRHBx?=
 =?utf-8?B?M0xxQVpOalFvYjE4L0tzaGR4RFZZcXlkSzNyRFBlWENuTURNTjBNRTU3YWJn?=
 =?utf-8?B?R0o3UFdYekcvMXJvWEFDYXRMZzVMMDhKQXRzOTdRd2RrQW9XbDRXSWhZMVdM?=
 =?utf-8?B?ZXJ6RGtzL21aNEFWSDJhZzF3Y0pINFVVcWNiQ0sremtXVEZRUUJYU3hiMUpU?=
 =?utf-8?B?WVVnb1Q2SFZYMXE3aUNGL1RIQm5nbWJJeGhWbjlNdHBmaGU4eHhtSGpoakJM?=
 =?utf-8?B?eVZ4UmRHMUE5T3NVSGRIMk50V2dsR1hUeUhXR2h0aUNqVFRFeWp6T0ZwdnhT?=
 =?utf-8?B?R0FsWFZ3YUE4THpMTSs4SHp4VWdKSWZKeW8zdkZJRzlQY1pkVzB5VjZ6NHBr?=
 =?utf-8?B?aTU2VS9IcU1ES0NVR3VmbFVNTGhtOE5tWTRMbUl6aUNmUllHMUk2dWR0SHdq?=
 =?utf-8?B?UEFWYWVTa0Z6VmZ0Y0VJSm4vbUFpenpSYUFrcFpoU21SSDdzaVYrUG1OSUNP?=
 =?utf-8?B?QmdSeGF0UFF4eXRLVW9XaS96UmxwbmpoZGdSZ1IzUFFyNjJQMjZxVGl2WmxB?=
 =?utf-8?B?UlZwOWdzZnRpUGI3S2F0U1NPQ016VGlaWnF3QmZQUEI1SldsakJ0bWdFbEoz?=
 =?utf-8?B?WXZrNFpEaXh6d05FQUFjdllwc2d2U3VLVFlYeXM1WTIvaWxMTmJjc0dpZGM3?=
 =?utf-8?B?UktaVU5xcHAxS0Fra256bFNWUGw3ZjJLcWpDMjJoNGcwNFN0VzJVUT09?=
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
X-Exchange-RoutingPolicyChecked: izcvPBXIE3cTySylf4Dx5al4VUC9W6QQA6yRrhDuXJjSDPybgyMN1FoQ9cqemmm2RkX3a02eu3iVsmZ6H2v4xqrvDBtE8Q3FPKHcSkuppMAAQ4bFovVIFONyD6kMUV2HdhsfhbjwtT6NPxi6kIzcGdMtxMDuviHrbfTt+WdhvKTKaWyvavBpKNRg8qPppsCk/uqmU7zVqCtMAnHAlrVVlpj0fPQOydi6ALyhqzofwj02fWIevRDwQHnzt+WKYjRyBez+BrPfqtBiMT//01t3DMg1pGHqlPsTfGoViZ8QREA40Rvjtkgxsj6dmNhuvGjk1BMMDNjjAGoLUsQ0IUjXrg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a8510fe-684d-46b5-ea71-08df575a3f4b
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 07:42:03.0282
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5naRRNewtoIe8I2kZ+Kc0ug/prbKI5/ZmQafKlE5ri4yPcthhLmCmYzRwTkrD5AYtqlV/uhlhnXqqsb2eL3dXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8197
X-OriginatorOrg: intel.com

PiBGcm9tOiBEYXZpZCBNYXRsYWNrIDxkbWF0bGFja0Bnb29nbGUuY29tPg0KPiBTZW50OiBGcmlk
YXksIERlY2VtYmVyIDExLCAyMDI2IDU6NDMgQU0NCj4gDQo+IE9uIFR1ZSBEZWMgOCwgMjAyNiBh
dCAxMTowNyBQTSBQU1QsIEtldmluIFRpYW4gd3JvdGU6DQo+ID4+IEZyb206IERhdmlkIE1hdGxh
Y2sgPGRtYXRsYWNrQGdvb2dsZS5jb20+DQo+ID4+IFNlbnQ6IFdlZG5lc2RheSwgRGVjZW1iZXIg
MiwgMjAyNiA4OjA2IEFNDQo+ID4+DQo+ID4+IE9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDEyOjAw
4oCvUE0gSmFzb24gR3VudGhvcnBlIDxqZ2dAbnZpZGlhLmNvbT4NCj4gPj4gd3JvdGU6DQo+ID4+
ID4NCj4gPj4gPiBPbiBNb24sIE5vdiAzMCwgMjAyNiBhdCAwMjozMjowNVBNICswMDAwLCBQcmFu
amFsIFNocml2YXN0YXZhIHdyb3RlOg0KPiA+PiA+ID4gT24gRnJpLCBOb3YgMjAsIDIwMjYgYXQg
MTI6MjM6MDlBTSArMDAwMCwgRGFubnkgR29uemFsZXogd3JvdGU6DQo+ID4+ID4gPg0KPiA+PiA+
ID4gSGkgRGFubnksDQo+ID4+ID4gPg0KPiA+PiA+ID4gPiBUaGlzIHNlcmllcyBkaXNhYmxlcyBB
VFMgb24gZW5kcG9pbnRzIHdoZW4gYW4gdXBzdHJlYW0gYnJpZGdlIGhhcw0KPiBBQ1MNCj4gPj4g
PiA+ID4gVHJhbnNsYXRpb24gQmxvY2tpbmcgKFBDSV9BQ1NfVEIpIGVuYWJsZWQsIHByZXZlbnRp
bmcgQUNTDQo+IFZpb2xhdGlvbnMNCj4gPj4gb24NCj4gPj4gPiA+ID4gdHJhbnNsYXRlZCBETUEg
cmVxdWVzdHMuDQo+ID4+ID4gPiA+DQo+ID4+ID4gPg0KPiA+PiA+ID4gK0RhdmlkLCBTYW1pDQo+
ID4+ID4gPg0KPiA+PiA+ID4gSSdkIGxpa2UgdG8gZGlzY3VzcyBhIHRhbmdlbnRpYWwgcHJvYmxl
bSBoZXJlLg0KPiA+PiA+ID4NCj4gPj4gPiA+IEFGQUlVLCB0b2RheSBub3RoaW5nIGNoZWNrcyB0
aGUgdXBzdHJlYW0gcG9ydHMnIFRCIGJlZm9yZSBlbmFibGluZw0KPiBBVFMsDQo+ID4+ID4gPiBz
byBvbmNlIFRCIGlzIHNldCwgZXZlcnkgVHJhbnNsYXRpb24gUmVxdWVzdCBhbmQgVHJhbnNsYXRl
ZCBUTFAgZnJvbQ0KPiB0aGUNCj4gPj4gPiA+IGVuZHBvaW50IGlzIGJsb2NrZWQgYXMgYW4gQUNT
IFZpb2xhdGlvbi4gVEIgY2FuIGxlZ2l0aW1hdGVseSBiZSBzZXQgYnkNCj4gPj4gPiA+IGZpcm13
YXJlIG9yIGJ5ICJwY2k9Y29uZmlnX2Fjcz0iIGluIHRoZSBjdXJyZW50IGtlcm5lbCwgaGVuY2Ug
QVRTDQo+ID4+ID4gPiBlbmFibGVtZW50IGhhcyB0byByZXNwZWN0IGl0IHJlZ2FyZGxlc3MsIGFu
ZCBJIGFncmVlIHdpdGggY2hlY2tpbmcgaXQuDQo+ID4+ID4gPg0KPiA+PiA+ID4gSG93ZXZlciwg
YSBjYXNlIHdoZXJlIHdlIGtleGVjIChub3QgTGl2ZSBVcGRhdGUpIGludG8gYSBuZXcga2VybmVs
DQo+ID4+IGxvb2tzDQo+ID4+ID4gPiBsaWtlIGEgc2VwYXJhdGUgcHJvYmxlbSB0aG91Z2g6IHRo
ZSBwcmV2aW91cyBrZXJuZWwgc2V0IFRCIChlLmcuIGl0DQo+ID4+ID4gPiBib290ZWQgd2l0aCBw
Y2k9bm9hdHMsIHdoaWNoIG1ha2VzIHBjaV9zdGRfZW5hYmxlX2FjcygpIHNldCBpdCksDQo+ID4+
ID4gPiBhbmQgc2luY2UgcGNpX2VuYWJsZV9hY3MoKSBrZWVwcyBleGlzdGluZyBiaXRzLCB0aGUg
bmV4dCBrZXJuZWwgaW5oZXJpdHMNCj4gPj4gPiA+IGl0IGFuZCBjYW4ndCB0ZWxsIGl0IGFwYXJ0
IGZyb20gYSBmaXJtd2FyZSBzZXR0aW5nLiBJIGRvbid0IHRoaW5rIGENCj4gPj4gPiA+IHBsYWlu
IChub24gTGl2ZSBVcGRhdGUpIGtleGVjIHNob3VsZCBoYW5kIGl0cyBBQ1MgcG9saWN5IHRvIHRo
ZSBuZXh0DQo+ID4+ID4gPiBrZXJuZWwuDQo+ID4+ID4gPg0KPiA+PiA+ID4gSSdtIHdvbmRlcmlu
ZyBpdCB0aGUgb3V0Z29pbmcga2VybmVsIHNob3VsZCByZXN0b3JlIHRoZSBBQ1MgY29udHJvbCBp
dA0KPiA+PiA+ID4gZm91bmQgYXQgYm9vdCB3aGVuIHNodXR0aW5nIGRvd24gZm9yIGtleGVjPyBU
aGF0IG1pZ2h0IG5lZWQNCj4gPj4gPiA+IHBjaV9lbmFibGVfYWNzKCkgdG8gcmVtZW1iZXIgdGhl
IHZhbHVlIGl0IGZvdW5kLCBidXQgdGhlbiB0aGUgbmV4dA0KPiA+PiA+ID4ga2VybmVsIHdvdWxk
IHN0YXJ0IGZyb20gdGhlIGZpcm13YXJlJ3Mgc2V0dGluZ3MsIGFzIG9uIGEgY29sZCBib290Lg0K
PiA+PiA+DQo+ID4+ID4gSSB0aGluayBrZXhlYyB3aXRob3V0IGxpdmUgdXBkYXRlIGlzIGZpbmUg
dG8gY29uc2lkZXIgdGhlIHByZWRlY2Vzc29yDQo+ID4+ID4ga2VybmVsICJmaXJ3bWFyZSIgYW5k
IGluaGVyZW50IHRoZSBBQ1Mgc2V0dGluZ3MuLiBUaGlzIHNlZW1zIHNvIG5pY2hlDQo+ID4+ID4g
SSB3b3VsZG4ndCBpbnZlc3QgYW55IGNvZGUgaW4gdHJ5aW5nIHRvIGRvIGFueXRoaW5nIGFib3V0
IGl0IGF0IGxlYXN0Lg0KPiA+Pg0KPiA+PiBJIGFncmVlIHdpdGggSmFzb24uIEkgdGhpbmsgaXQn
cyBvayBpbmhlcml0IHNldHRpbmdzIGFjcm9zcyBhIGtleGVjDQo+ID4+IHdoZW4gdGhlcmUgaXNu
J3QgYSBzcGVjaWZpYyBvdmVycmlkZSBsaWtlIHBjaT1ub2F0cy4NCj4gPg0KPiA+IGN1cmlvdXMg
LSBob3cgaXMgQUNTIGNvbmZpZ3VyZWQgd2l0aCBsaXZlIHVwZGF0ZT8NCj4gDQo+IEhpIEtldmlu
LA0KPiANCj4gRGV2aWNlcyB0aGF0IGFyZSBwcmVzZXJ2ZWQgYWNyb3NzIGEgTGl2ZSBVcGRhdGUg
YWRvcHQgdGhlIEFDUyBjb250cm9scw0KPiB0aGF0IHRoZSBwcmV2aW91cyBrZXJuZWwgcHJvZ3Jh
bW1lZCwgaW5zdGVhZCBvZiB0aGUgbmV3IGtlcm5lbA0KPiBjb25maWd1cmluZyBBQ1MgZnJvbSBz
Y3JhdGNoLiBUaGlzIGFwcGxpZXMgdG8gcHJlc2VydmVkIGVuZHBvaW50cyBhbmQgdG8NCj4gZXZl
cnkgYnJpZGdlIGJldHdlZW4gdGhlbSBhbmQgdGhlIHJvb3QgcG9ydC4NCg0KdGhpcyBpcyBjbGVh
ciwgdGhhbmtzIQ0KDQplYXJsaWVyIGRpc2N1c3Npb24gc2VlbXMgdG8gYWdyZWUgdGhhdCBrZXhl
YyB3aXRob3V0IGxpdmUgdXBkYXRlIGlzIG9rDQp0byBpbmhlcml0IGFjcyBzZXR0aW5nIGZyb20g
b2xkIGtlcm5lbCwgd2hpY2ggbWFrZXMgbWUgd29uZGVyIGhvdyBpdA0KaXMgZGlmZmVyZW50IGZy
b20gdGhlIHBvbGljeSBmb3Iga2V4ZWMgd2l0aCBsaXZlIHVwZGF0ZS4NCg0Kbm93IHdpdGggeW91
ciBleHBsYW5hdGlvbiBpdCdzIGNsZWFyIHRoYXQgd2UgZGlkIHRyeSB0byBpbmhlcml0IGFsbCBB
Q1MNCnNldHRpbmdzIGZyb20gdGhlIG9sZCBrZXJuZWwgaW4gbGl2ZSB1cGRhdGUuIEluc3RlYWQg
Zm9yIGtleGVjIHdpdGhvdXQNCmxpdmUgdXBkYXRlIHRoZSBuZXcga2VybmVsIHJlLWluaXRpYWxp
emVzIEFDUyB1c2luZyBwY2lfZW5hYmxlX2FjcygpLg0KSnVzdCBmb3IgdGhpcyBzcGVjaWZpYyBU
QiBiaXQgaXQncyBpbmhlcml0ZWQgYXMgcGNpX2VuYWJsZV9hY3MoKSBkb2Vzbid0DQp0b3VjaCBp
dCBidXQgd2UgdGhpbmsgaXQncyBvay4gQ2lyY2xlIGNsb3NlZC4gOikNCg0KPiANCj4gU3BlY2lm
aWNhbGx5OiBwY2lfZW5hYmxlX2FjcygpIHJldHVybnMgZWFybHkgZm9yIHByZXNlcnZlZCBkZXZp
Y2VzLCBzbw0KPiB0aGUgbmV3IGtlcm5lbCBkb2VzIG5vdCBhcHBseSBpdHMgZGVmYXVsdCBBQ1Mg
cG9saWN5LCBkZXZpY2Utc3BlY2lmaWMNCj4gQUNTIHF1aXJrcywgb3IgY29tbWFuZCBsaW5lIG92
ZXJyaWRlcy4gQSBkZXZpY2Uga2VlcHMgaXRzIGFkb3B0ZWQgQUNTDQo+IGNvbnRyb2xzIGZvciB0
aGUgbGlmZXRpbWUgb2YgaXRzIHN0cnVjdCBwY2lfZGV2LCBpLmUuIGV2ZW4gYWZ0ZXIgaXQNCj4g
ZmluaXNoZXMgcGFydGljaXBhdGluZyBpbiB0aGUgTGl2ZSBVcGRhdGUuDQo+IA0KPiBUbyBtYWtl
IHRoYXQgaG9sZCBhY3Jvc3MgZGV2aWNlIHJlc2V0cywgdGhlIHNlcmllcyBhbHNvIHNhdmVzIHRo
ZSBBQ1MNCj4gQ29udHJvbCByZWdpc3RlciBpbiBwY2lfc2F2ZV9zdGF0ZSgpIGFuZCB3cml0ZXMg
aXQgYmFjayBpbg0KPiBwY2lfcmVzdG9yZV9zdGF0ZSgpLCByYXRoZXIgdGhhbiByZWNvbXB1dGlu
ZyBBQ1Mgd2l0aCBwY2lfZW5hYmxlX2FjcygpDQo+IGFmdGVyIGEgcmVzZXQuIFRoYXQgY2hhbmdl
IGFwcGxpZXMgdG8gYWxsIGRldmljZXMsIG5vdCBqdXN0IHByZXNlcnZlZA0KPiBvbmVzLg0KPiAN
Cj4gRGV2aWNlcyB0aGF0IHJlbHkgb24gZGV2aWNlLXNwZWNpZmljIHF1aXJrcyB0byBlbmFibGUg
QUNTIGNhbm5vdCBiZQ0KPiBwcmVzZXJ2ZWQgYWNyb3NzIExpdmUgVXBkYXRlLg0KPiANCj4gRGV2
aWNlcyB0aGF0IGFyZSBub3QgcHJlc2VydmVkIGFyZSBoYW5kbGVkIHRoZSBzYW1lIGFzIG9uIGEg
cmVndWxhcg0KPiBrZXhlYy4NCj4gDQo+IFRoZSBzZXJpZXMgaXMgaGVyZToNCj4gDQo+ICAgaHR0
cHM6Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtcGNpLzIwMjYxMTE4MjIzNzA0LjMyODYwODUtMS0N
Cj4gZG1hdGxhY2tAZ29vZ2xlLmNvbS8NCj4gDQo+IFRoZSBwYXRjaGVzIHRoYXQgaW1wbGVtZW50
IHRoaXMgYXJlICJQQ0k6IFNhdmUgYW5kIHJlc3RvcmUgdGhlIEFDUw0KPiBDb250cm9sIHJlZ2lz
dGVyIGFuZCBFZ3Jlc3MgQ29udHJvbCBWZWN0b3IiIGFuZCAiUENJOiBsaXZldXBkYXRlOiBBZG9w
dA0KPiBBQ1MgY29udHJvbHMgaW4gaW5jb21pbmcgcHJlc2VydmVkIGRldmljZXMiLg0KDQo=
