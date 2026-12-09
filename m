Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796800037;
	b=j1893BsxdNGX746dKQCRJ1oK/lCIhmEueqE0n6Ac20ui2iM2Fwwau3Rc0JKr7Oz/9g3F
	 TAljTorYvnlQWjOFrezX4zFHOHdGblNDDAqY35aghHOGHwJjTnmfhDA1Ti7yEByKHfelI
	 zm+Rf+ong4fQhUFUQ0dS6ZQK7/oFU8uC4brmQX46WkArzK7xc6W+4Zlz4RubX6DNc+8Ld
	 E1cGR2EqTYO97A3OMTVObgRRKr/QUTa30NRrYBOpv3HOGQGbKMDeYXRdfch/+Zg/65TF9
	 WjcHpEzFu8eQTgA0cWMnMTvDq/VS6ybjbcqX+NmZImW8kMG+Tp2Rsr7K3B6HaJEf74w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800037;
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
	bh=k0vxcDYo4qX26pJfASPEbZgeVX58dnVX3FCX66hwh8g=;
	b=3M64IfJ6T870HIs4YShVwpWhk0ME/U1p9WOGaY9EvbgoJQk3Gcuv/k8uL6xjXonBL4wm
	 KUx1YlkzMaFx04yrUnVLoSkwJ+bOSxScrA2kcL813n1X4z1K0bmsZpel2uLikuBBdGSUh
	 msCWyY+OxJZefpOTA22WHyDojM/ob88hMiPkhJJKMadT8do3Ru1Z1oMQ3q9I6rL8u+ui9
	 75QZ+PmTxAvhw7Jd+Q9/9ar1/CSObklrUC3f/69ffpHMk/rQF0ayRpWf2igDgTW0Yzsu8
	 yk6vr6ZoERAyThQiI9RLqoW3WZSZkI0OkaPpqrtI2FPQ3y6GaaQg2In1qk5epUwpLdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HdfId8Qw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5A9606A334
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 07:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5A9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HdfId8Qw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796800037; x=1828336037;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=k0vxcDYo4qX26pJfASPEbZgeVX58dnVX3FCX66hwh8g=;
  b=HdfId8QwGfhi1A0MFov0FqRMgNTSpmS2dxSlA8RxnEF+XMf9GpKhNnOi
   KicyY5cEDm2u6PJlPFZ265iJ7jeDyJah5MKavnK53aDK45PWvD/ApRBwO
   +Uxxj6bQP8Rt9qk9ks8Zjo1B2+gv3n83HSm0bsEiQRRJAV3HtAIF+ZDy/
   w0ijriYSXAhmCeSJki3IzrvKMHI0dHdHDDPMjLmiGimVWuohGuEiX0wRr
   weDPdNFedT/jdXx4rgygk/FYSbL7rzeGzqScYGq8d5wXm4/F5A2S+ji8t
   kdKKg9EyG451QzZYop6wLS1FHqJvP7qKxfrweb3pCMVNGlRX+6TbmuOpH
   w==;
X-CSE-ConnectionGUID: crTWrmaWTHefOGUVt5UrFA==
X-CSE-MsgGUID: 5NjxWaRqSDe7RmG9/xU9DQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5840402"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5840402"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:07:15 -0800
X-CSE-ConnectionGUID: KOEFaTihRSGu4/0Tk+bZpQ==
X-CSE-MsgGUID: lYORrlrLRv6QeLJSKpbhVg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14970139"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:07:15 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:07:13 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 23:07:13 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.67) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:07:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fXFMHGqavnzvRs1G/nCS2eWBIEmRxdvG7N53mnB7XCAG1itsgms7yIIpA1LHfGBYrG7x38vVpsL1CBA3e5Hb5FZ2L/xHG37He9PBd+GRfEZUBUFAnpOMzjFYyqhPtWRd2PwbuoGQB63fHMbcP5TfZDQVthp94NVC5/5FvdLQz5KXCLTr1AsaUwhsC9ql/ybv3H/NxMlAMkVM9IZOP5Lg4vS7pfw80fNcSE30znbcom7S6KQ23n0UVqzQqu8OJzm4ukVHCIxAbzCnJmFpCBzVtBZllFsAxAtp0oUPZm3BB19zf2FUlfaZzNA/IOrNDf1+7Id3JmexKdtc64gLgYflOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k0vxcDYo4qX26pJfASPEbZgeVX58dnVX3FCX66hwh8g=;
 b=oBsycLP69ebjPO0+yebTLdkvdjW0edI0uYX1xlSVGrohZ5ai0TxizZP3Ixpc91130C5QDM76lBdlvVamIJ72HFOZS1Vy6CQS1o8OTa56WijemaNpCStJBUPoFRzj8Rlft3b5KzcbKnO37isFOrld1acWKTch1AXwR7YiXwuIJsm96k0X+obexBmcHz1N8+CcgzL25SghcbrMoLxqPWPVnCXbJcrDwIsPMk13WPl9n2CZ/1aQI0Xxjh0wZ5otamtYGM4ATAcICRuRaL7vDTI2TgSPaRH74mv3Vq8STmNonCqQb1vRxtqT7MJpzKCk8GwC6RJjJfWMdyheU3iMFHJjdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SA2PR11MB4906.namprd11.prod.outlook.com (2603:10b6:806:fa::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:07:04 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 07:07:03 +0000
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
Thread-Index: AQHdeIVfiM4uPUnaH0u8QyOVGVY6CbdGvhmAgABbuQCAAdb6AIALdaOg
Date: Wed, 9 Dec 2026 07:07:03 +0000
Message-ID: <CO1PR11MB483573877552E8BA44DAF9AE8C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261120002311.394649-1-digonzal@google.com>
 <aw2I5deMbjmUbs2G@google.com> <20261130200022.GX114472@nvidia.com>
 <CALzav=fu3gb+rZvFR3vUxL2+OTS=U-AKMPytwUg9i9qh9WD5Hw@mail.gmail.com>
In-Reply-To: <CALzav=fu3gb+rZvFR3vUxL2+OTS=U-AKMPytwUg9i9qh9WD5Hw@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SA2PR11MB4906:EE_
x-ms-office365-filtering-correlation-id: 22292720-dfd3-44ab-6c6f-08df55c30721
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|5023799004|4143699003|6133799003|3023799007|22082099003|18002099003|38070700021|261021135927099003|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003;
x-microsoft-antispam-message-info: NtdaNtdNS7sjbXxjAN8ocdPHzqSZ9o/Ea/VmCRG8pJS88ipIZ8sqXECUFVb7TUbfYi3j5jRrgZSDXk6i3Ppffri3IP7J3/k0HiFboy6/3d0CT/Hj4rVUWiZnVZVD3CWwiTejGCICMu1+bw1KyJPWIRFxelDVOHWx2rJ1UHgqMIE8xJ1Mo3+8O17o1OUyqKXJjbhBoL/U44SUPrwEMMlp8tfR4PhXae1KehpEePprxIeRp1HmvMMGd2jjBNHtWOVFjxCjwKv71D387ls3dHD4RiKAi8xzA4jHvHvH071h70yuXOpVJUavmNMOXJgyAGiu23wx+hlF3guBQvY5vMuRM0D1mWITiSRDfU3s1qjR+SkdTGW6o4zb3AM2WToeZ/n2nInwTN7whhnwfxKk8Kzt7P2X1sWZmnC195hrDuS0/y2rFBt0u1h2Zh84uWDLq4MFVXW8Bq3H22rJdguslLPzooicJ/Lgm/2wZxnxfsbTiEg7iro/dXHJ6pVjJYomGPFZo1zF8RfDukKzvKUUbIdNxvQeTtRoRAXN0BvDFjfzmDJEhxoYKGGxApjHGF0HExhpChiHiI7S8LwykPfS4cB/nOyvMfeHx0Kc9hqQdCvXJs7BjUfGx4hzIRQ7w7Uet5Cmc67snvEXSZfhIL3iPQOWXHD0AziGnlwu9JEZUXIju470F/JraT7i2mL1diRANgKepssvyA1Me5VrALoWMV1JqL+qHGJqHztTZCJ45qPePGo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(5023799004)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(38070700021)(261021135927099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?REZNQlFvNmlMNHdMV0l5TkhjRHorb2RjZFlDN3h3dWgzVFJ2MHlwdzFxVkcw?=
 =?utf-8?B?TlFqZHcvT0dqcUprT245aVd3aU9UNlFNS1BkdnBuVTQyMmhiclBkMVI1bkJm?=
 =?utf-8?B?OExYR0hoOFVDRGRwR0N0RFAvRVo1MUhuemZTajlxV0tjL0g3YVdXSjNwUzZw?=
 =?utf-8?B?NGFnZC8rV2ZkbjVGb0NMWDgrYUk0UkhxeE9wa3BIVDBXd1NWVEt2Qk9QUFFq?=
 =?utf-8?B?ZkZKV1JWVXlTRHppZmhGY3BYbXBJUmQ3QlA3dFoxRU51RjUyYjNudkZ0aVhX?=
 =?utf-8?B?UTNNaHZhSjJzdEl3enhWVzg1WC9tMmNJU25BVlo5aUh6NFJLTVh2M2U2QkRj?=
 =?utf-8?B?K1k2UzAybWt6VHNodnJVOTZUREU0SXQwTi9ObVVlNW5sWGpBMDNiNGUyOVFh?=
 =?utf-8?B?N2RZL1Rjd2ZTUldxRFVWTk9rSlBDM0NIYVVRN01BNFhiYnRVMHZBSGh4T29x?=
 =?utf-8?B?R0tNQlJrYTR4OUZKUHpBei9xeXd4Q3M4S3JKc2NtVmN4TjEvcEN6NnNkY1N6?=
 =?utf-8?B?a2trOXBaNUNtNEo4cU93YnJ0b2JYbWNIWW9Yc3lpT0JYRmllNnNPeHRzYy9l?=
 =?utf-8?B?eU1JeWRid05XMjdEajFZZFZqS01NK01GTFlEbmQ0YWVsZEdWc09hNjdmYlQ0?=
 =?utf-8?B?U3M5MkQveWhkV0wvRDhqYkpoU2QwSTh3N2ZtQUhVeEd6M1RjM3ZLVS9pbG5B?=
 =?utf-8?B?TEowZFQwWUdBOHpmVDFBMjlmZDgvbEVjdWdUcGNFWHFNbzN2cmo3TGxRWUls?=
 =?utf-8?B?cit3SlM3dTRNbGhOdU42L2ZIZjF2T3N6L1JtSTZyZFRYdFFKWkp5UmhmZTdu?=
 =?utf-8?B?aENNOVk3Qy9KL011MUh6UTNUeFRSS2ZtamI5Zk5IVDJ2NWZLdTZaWnlkOEhX?=
 =?utf-8?B?TFZSUWc5VW93c3RiRTM5VXRDWEowQ2xMc3lzNkpiQmRZNXMvV3Z3TEtMTGNs?=
 =?utf-8?B?TjUxVzNDME9RdzdWZFREZ1V0aVAzZGo5Smx1ZlRyeTIwalNZQjkyaldNRCsy?=
 =?utf-8?B?dU80MG1ocWdST2YvK2Z3d0gwY0VrbzZTWVgyNmc2VUZrVDRYZEJKd1ZmNm8z?=
 =?utf-8?B?TktkbjZSZ0p5WjUvVzBCeXBJaldENEsyNlBEOG5UUnpLTnl2U0IyMFhib3h4?=
 =?utf-8?B?QzlabGlESTV0Sm1Dd1grRnlvNFZHZnNMT2tMTHBmbDVCSU1IckFvcUl4Umdo?=
 =?utf-8?B?M3orc1R4d29CMkIyczV4RjJiL2VKelZUb0ppVlhQYzBDa3ZEeW1vQ0FaaFdS?=
 =?utf-8?B?Vi9xYXVUQTVpSjBzU3dZcDhIL3V2REdvcCsyUHJwdWRtQk9CTUVXdUpVdEFU?=
 =?utf-8?B?VnI1NlRLNURDeXl3SVcwR1ZwYUU4dDJJcFpLcHp4VHVGNlZaQUtsOHZHMmt0?=
 =?utf-8?B?WmVUSWR0MHZzRDV1YUVXNStDeHZmVzI0cVJ5TE10V1lQcnV4TFJ6YXlrT0Yv?=
 =?utf-8?B?QTlFU0paY0U2Vk1SSGh2VFlMODdnUGQxdWNVNVpsUWpuUHV2L1V5cGxRUXZC?=
 =?utf-8?B?R1RHQ2ROaDVFcDVRSFprZEZPYUU0U3JHZmQ2K0k3RTFrVHdlUjcrVG1PeDVB?=
 =?utf-8?B?MFRGMFhGMDhUWTh1d21kbjNkNWgvdThPRnVEaVI3V3ViVFVOcjhjS2Z0UElq?=
 =?utf-8?B?UFBzZXJzazRRdHNkcTErS0tRT0swMzd6QVBSM1VVeHBLV09wSFZiQU9uOS9n?=
 =?utf-8?B?SFVVZW5tT2hOYW5GOTN1NEhzSkErVVhiTndTWkF6cG1BcjVxN1VhNUJMZUl4?=
 =?utf-8?B?V2pUQlVxWi9SYVFlTkJEY3VIbGp3eVdCM0Zodmd6S0kvV20vRG9sUnR3UUVk?=
 =?utf-8?B?SlVIK25sdnV0WC9RNk1FK0J2T3V2QWRFL0ZPWUovTXZJQWVCUkxGVnRSQTlC?=
 =?utf-8?B?Y3MwMlFVWGVmUW1jc2ZEQ0tGZnRlcEFNNnZPTVdaSitmLzVleEdqODRsZWUv?=
 =?utf-8?B?ME5KODNCc3BKY0xhQUc3N1NmdFVYSGxQQlhrL2l1eHBMY0xSVTM0K2YvaU5l?=
 =?utf-8?B?Qk1Na3ZOVHRVYTRuUTlJR1l4eVFWbmhoa2xkbnB5NkkweFJyYm1adW5wL0tt?=
 =?utf-8?B?SWcvTE1lZDZrV01lR1F1ZHdua3BTNlYzN1RoeEk4NTgzMWRyQjhwN1JxR3J3?=
 =?utf-8?B?bzNqb2JYa2NEOXcwSFcxaTd1ODJwV2EwVzBVZWc3eDluTTBYMkRiWnRuM2h0?=
 =?utf-8?B?K0RnSVpxanB6QkpVYWY2c2hyR2xTWnJDdmdtM0R2VjZOZUR5ZUVBTHdpbUND?=
 =?utf-8?B?bys4TnQ5NkJUKzQ1SEdTSXNGVXE5aFhaL1ltZFB5YUdUYzZFaDJKQktVTUZF?=
 =?utf-8?Q?KPE1mme232/MSawi6w?=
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
X-Exchange-RoutingPolicyChecked: oHZpAtY+OklJsLEEl6nAOebC7XYellyPJ8WSygz9BXkx7N/KS7Pa3G22XB5+gfcVQqzeUl60lyp6MfwebWE3pWm6doBC6P6wWxMzazFa7R3Y59MI630AigSbCpEQyYk/Eup+Ri/O41hDY5tMDIbOco88YbeR6kwjHHrk2z75puAHVNx87ev0MiMAEqQA7E6Z744B2b1P3Eu6VUcfSa7Trat9Iu2Lcnz+raMvAJ/bnrM01r9G28T60+JdGaIw8utdpXQ1bub9A1li873OkMrVOHZ94aHihaWy62z/feMMMyeoBNwreTyEhSr1oDYnCRhjQag2LpCiKLjzRmnGoG6rGQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22292720-dfd3-44ab-6c6f-08df55c30721
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 07:07:03.6462
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hgN66LrgLDkrnpimqZ7j/L5UgQFGxON2IQZq3BPIummyz04ZVqCxHpoYtSOiN8e+YM+cdIOl6UKuswWHz0GzfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4906
X-OriginatorOrg: intel.com

PiBGcm9tOiBEYXZpZCBNYXRsYWNrIDxkbWF0bGFja0Bnb29nbGUuY29tPg0KPiBTZW50OiBXZWRu
ZXNkYXksIERlY2VtYmVyIDIsIDIwMjYgODowNiBBTQ0KPiANCj4gT24gTW9uLCBOb3YgMzAsIDIw
MjYgYXQgMTI6MDDigK9QTSBKYXNvbiBHdW50aG9ycGUgPGpnZ0BudmlkaWEuY29tPg0KPiB3cm90
ZToNCj4gPg0KPiA+IE9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDAyOjMyOjA1UE0gKzAwMDAsIFBy
YW5qYWwgU2hyaXZhc3RhdmEgd3JvdGU6DQo+ID4gPiBPbiBGcmksIE5vdiAyMCwgMjAyNiBhdCAx
MjoyMzowOUFNICswMDAwLCBEYW5ueSBHb256YWxleiB3cm90ZToNCj4gPiA+DQo+ID4gPiBIaSBE
YW5ueSwNCj4gPiA+DQo+ID4gPiA+IFRoaXMgc2VyaWVzIGRpc2FibGVzIEFUUyBvbiBlbmRwb2lu
dHMgd2hlbiBhbiB1cHN0cmVhbSBicmlkZ2UgaGFzIEFDUw0KPiA+ID4gPiBUcmFuc2xhdGlvbiBC
bG9ja2luZyAoUENJX0FDU19UQikgZW5hYmxlZCwgcHJldmVudGluZyBBQ1MgVmlvbGF0aW9ucw0K
PiBvbg0KPiA+ID4gPiB0cmFuc2xhdGVkIERNQSByZXF1ZXN0cy4NCj4gPiA+ID4NCj4gPiA+DQo+
ID4gPiArRGF2aWQsIFNhbWkNCj4gPiA+DQo+ID4gPiBJJ2QgbGlrZSB0byBkaXNjdXNzIGEgdGFu
Z2VudGlhbCBwcm9ibGVtIGhlcmUuDQo+ID4gPg0KPiA+ID4gQUZBSVUsIHRvZGF5IG5vdGhpbmcg
Y2hlY2tzIHRoZSB1cHN0cmVhbSBwb3J0cycgVEIgYmVmb3JlIGVuYWJsaW5nIEFUUywNCj4gPiA+
IHNvIG9uY2UgVEIgaXMgc2V0LCBldmVyeSBUcmFuc2xhdGlvbiBSZXF1ZXN0IGFuZCBUcmFuc2xh
dGVkIFRMUCBmcm9tIHRoZQ0KPiA+ID4gZW5kcG9pbnQgaXMgYmxvY2tlZCBhcyBhbiBBQ1MgVmlv
bGF0aW9uLiBUQiBjYW4gbGVnaXRpbWF0ZWx5IGJlIHNldCBieQ0KPiA+ID4gZmlybXdhcmUgb3Ig
YnkgInBjaT1jb25maWdfYWNzPSIgaW4gdGhlIGN1cnJlbnQga2VybmVsLCBoZW5jZSBBVFMNCj4g
PiA+IGVuYWJsZW1lbnQgaGFzIHRvIHJlc3BlY3QgaXQgcmVnYXJkbGVzcywgYW5kIEkgYWdyZWUg
d2l0aCBjaGVja2luZyBpdC4NCj4gPiA+DQo+ID4gPiBIb3dldmVyLCBhIGNhc2Ugd2hlcmUgd2Ug
a2V4ZWMgKG5vdCBMaXZlIFVwZGF0ZSkgaW50byBhIG5ldyBrZXJuZWwNCj4gbG9va3MNCj4gPiA+
IGxpa2UgYSBzZXBhcmF0ZSBwcm9ibGVtIHRob3VnaDogdGhlIHByZXZpb3VzIGtlcm5lbCBzZXQg
VEIgKGUuZy4gaXQNCj4gPiA+IGJvb3RlZCB3aXRoIHBjaT1ub2F0cywgd2hpY2ggbWFrZXMgcGNp
X3N0ZF9lbmFibGVfYWNzKCkgc2V0IGl0KSwNCj4gPiA+IGFuZCBzaW5jZSBwY2lfZW5hYmxlX2Fj
cygpIGtlZXBzIGV4aXN0aW5nIGJpdHMsIHRoZSBuZXh0IGtlcm5lbCBpbmhlcml0cw0KPiA+ID4g
aXQgYW5kIGNhbid0IHRlbGwgaXQgYXBhcnQgZnJvbSBhIGZpcm13YXJlIHNldHRpbmcuIEkgZG9u
J3QgdGhpbmsgYQ0KPiA+ID4gcGxhaW4gKG5vbiBMaXZlIFVwZGF0ZSkga2V4ZWMgc2hvdWxkIGhh
bmQgaXRzIEFDUyBwb2xpY3kgdG8gdGhlIG5leHQNCj4gPiA+IGtlcm5lbC4NCj4gPiA+DQo+ID4g
PiBJJ20gd29uZGVyaW5nIGl0IHRoZSBvdXRnb2luZyBrZXJuZWwgc2hvdWxkIHJlc3RvcmUgdGhl
IEFDUyBjb250cm9sIGl0DQo+ID4gPiBmb3VuZCBhdCBib290IHdoZW4gc2h1dHRpbmcgZG93biBm
b3Iga2V4ZWM/IFRoYXQgbWlnaHQgbmVlZA0KPiA+ID4gcGNpX2VuYWJsZV9hY3MoKSB0byByZW1l
bWJlciB0aGUgdmFsdWUgaXQgZm91bmQsIGJ1dCB0aGVuIHRoZSBuZXh0DQo+ID4gPiBrZXJuZWwg
d291bGQgc3RhcnQgZnJvbSB0aGUgZmlybXdhcmUncyBzZXR0aW5ncywgYXMgb24gYSBjb2xkIGJv
b3QuDQo+ID4NCj4gPiBJIHRoaW5rIGtleGVjIHdpdGhvdXQgbGl2ZSB1cGRhdGUgaXMgZmluZSB0
byBjb25zaWRlciB0aGUgcHJlZGVjZXNzb3INCj4gPiBrZXJuZWwgImZpcndtYXJlIiBhbmQgaW5o
ZXJlbnQgdGhlIEFDUyBzZXR0aW5ncy4uIFRoaXMgc2VlbXMgc28gbmljaGUNCj4gPiBJIHdvdWxk
bid0IGludmVzdCBhbnkgY29kZSBpbiB0cnlpbmcgdG8gZG8gYW55dGhpbmcgYWJvdXQgaXQgYXQg
bGVhc3QuDQo+IA0KPiBJIGFncmVlIHdpdGggSmFzb24uIEkgdGhpbmsgaXQncyBvayBpbmhlcml0
IHNldHRpbmdzIGFjcm9zcyBhIGtleGVjDQo+IHdoZW4gdGhlcmUgaXNuJ3QgYSBzcGVjaWZpYyBv
dmVycmlkZSBsaWtlIHBjaT1ub2F0cy4NCg0KY3VyaW91cyAtIGhvdyBpcyBBQ1MgY29uZmlndXJl
ZCB3aXRoIGxpdmUgdXBkYXRlPw0K
