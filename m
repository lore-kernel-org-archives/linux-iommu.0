Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796798514;
	b=gh0SAiJ7sK0D6jKs0A2wEYxAB+sBMWrEDC3rW0Aab+/xbRjpPrCw9bWf2KFuzV55DgXV
	 atMhgIE8JLkAVEtTZ89iKvgLxl2kqDtlLt/jeVvp06KpCpjox0jQPs4/ZXDRNfutySzlN
	 LchYYacTwuUU0Kh6PajXzBJ/IlQdC56/vOQijthPucAXJejm1LVM13W/mtWvO2oprm8AR
	 yb3nrClG5VTuDL1a0glEr5hZMvoEp80xMXxpVXTAH5/lY1ZGUbAtsVSO55DeX7Dxatg+N
	 i9u0V6HmzC5O/dheigZ1Q3ZOKDk/KYGK3sKlt8MYx77ts4SmxxOaxQ6IKpYWOshGvug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798514;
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
	bh=hYs3qIfAbb/8q9a0gz1V9JMqIBwODRIH5VeayvbXbEA=;
	b=wROKsFn5w/IAb+CYWA6EaB6ZnecbUzTWtLwmlM1VSjvsTotBLxJx9GPx5RT1Spoe2PEw
	 UxfkBy+6/+6lAqkocfn0EL28QFWEhNTfBj8AEa43YZfzFLzrMRNDlTDvW5B3m+tg94X+f
	 HKk2KBnnZECrXBi1xdsddKGKGUNNy4J4SDBEoCjkuJNXzXJSXFIuyL6M4o6JwjAklQ88b
	 3uV6U4xJFIigd7yyWPNFz18C84ACDR7kbazAknEe19ZVnu/FiBMbHpRce6ny0azZaWiki
	 6C+NTn0NNuhTf2ed0YCt2ItUfpeSYLx5hARg9DuVsv6QSKH+8u0AkdwA2glvaE0fzfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="FGKv92k/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F36606A31D;
	Wed,  9 Dec 2026 06:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FGKv92k/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796798513; x=1828334513;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=hYs3qIfAbb/8q9a0gz1V9JMqIBwODRIH5VeayvbXbEA=;
  b=FGKv92k/41YK3J0EiFoOE53n5TpqtrKtH3VcpOTD6Lm6swmnEM0oe7f1
   tIc7bwEi94IBKMYKJbFFlfp8OZymZvhRVO4vxdjMFOFfu/DIBjhs0pBWZ
   +iiW+gT74sEu1w5JXzQEZjcIe7GP4TA90w7oCWoUCTLFStQfyMptzYcYz
   8g6eBLlcTisIbzfHyG2vMAave/jqt1pqAaTWTjMJDoXVAGy67MNCqEbDu
   mw8y89VCgTBzo7zRMn5NfLijT1uiofiK1K/SY23wTXKZWUbLCiWT8j6gP
   J0oFm0Zx4+SPRQE2aSMswl/bqq6CHzoiBkPkqs3LZO9UF81Ldvl87Arbm
   A==;
X-CSE-ConnectionGUID: sigOpOxmRl+JfFV2pi5K9g==
X-CSE-MsgGUID: 6cMy3X6WTo6/SX7oDW6W2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5674684"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5674684"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:41:53 -0800
X-CSE-ConnectionGUID: fvt9V01PRZCBFRl2TDup3Q==
X-CSE-MsgGUID: NadVrC8GTc2LWtyLQDAMnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15520608"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:41:52 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:41:52 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 22:41:52 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.57) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:41:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dOfNUXLHI3wCd9t1hj/HtyTDBwh6afN0yPDt6OAd5UUSQ6k/tRhSLSg9TBwVG1Lt6OpaUlw4ZgElAXdmoVQbBoLR4LQGEdqMsZ52kPVp/hfj2sx+ZX0nh8/Iv4Jl0ZIew65NvOB6VoJgT++8bEeMOBl4+M/e2dL3AkQq96cxkOpzwL7tDyFC5b5udPEcpQbUwT7yuk47Fx7uBnJPbWEcRjbnwY6ythaU9QM/VtYDCWkR7yH2QLsKZxq+k5GhNONvvuIdF2DUxZ3x/Y0zU8j/h0OwkCLSjsDa2Ev07gEFg1oJ+NMag8uiSULeAx4Vn9to71ooisDWGKuLv7rvN8uD3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hYs3qIfAbb/8q9a0gz1V9JMqIBwODRIH5VeayvbXbEA=;
 b=a8ELwfjyi6mqUirzelnt0nzxaTiddCaQrTkjrOzqmHDKTGm8sMeA5dW1giX/CO5Ua+vJRU5Yco6U2zy5/Gs+DRQH3yjgBvZYvw3sclRJIn8esWPTt12AATLLc/9B1SjwfxgxNPeRG+qyrxc8HI5VpMlxH8u86iiksxIEnvHbqDUHYgahctbBsOLv4vrMdpsexy7SmgMKUHHaIwPpohl2sFPbb0y2M/KG8zAQ8VLdkTZ/jLro+36tll2J4uFN2EPnr/gZ9MU2G9mqTPTkYrTfd4GC5Tu2dsnLiRq8ytcgVhKTQWXzyoPt/S7vDrSQooW8fMaebOLU2blz83k70K+ruw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SA1PR11MB6616.namprd11.prod.outlook.com (2603:10b6:806:257::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 06:41:43 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 06:41:43 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Nicolin Chen <nicolinc@nvidia.com>, Jason Gunthorpe <jgg@nvidia.com>,
	"joro@8bytes.org" <joro@8bytes.org>, Will Deacon <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "rafael@kernel.org"
	<rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold
	<johan@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>
CC: Mark Rutland <mark.rutland@arm.com>, Pranjal Shrivastava
	<praan@google.com>, Mostafa Saleh <smostafa@google.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	"shameerali.kolothum.thodi@huawei.com" <shameerali.kolothum.thodi@huawei.com>
Subject: RE: [PATCH v4 4/6] iommu: Let a driver mark an IOMMU as confidential
Thread-Topic: [PATCH v4 4/6] iommu: Let a driver mark an IOMMU as confidential
Thread-Index: AQHdgWZ1B57ypQjPWUyYvo4oc0lZzrdUTMpQ
Date: Wed, 9 Dec 2026 06:41:43 +0000
Message-ID: <CO1PR11MB4835E61A1C2FF25F0FCD45398C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <5a0ed39115c254c657f1dce68fcdf1c7d07df402.1796069375.git.nicolinc@nvidia.com>
In-Reply-To: <5a0ed39115c254c657f1dce68fcdf1c7d07df402.1796069375.git.nicolinc@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SA1PR11MB6616:EE_
x-ms-office365-filtering-correlation-id: 60e4a895-aa22-4227-fdb1-08df55bf7d07
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|56012099006|11063799006|4143699003|18002099003|921020|22082099003|10067099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021135927099003|261009223027099003|261022105027099003|261102130727099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: 0/+ZtlfbeY04GkqWQbCevGY6IHDutgXkT/V4HAD8LNXgBudvZygyXHNuT1Hs/BweWGZolBSoco3J46yzVDUb8t1pZnaVy4E1ejyNIp6R3Gu87AgdZ2U6CtxH6jCbC8oj/rFG217molok3n9e/+mvuUQdxGMdTyUmv7qvFMVSdQuT6OBornTWp2V53nUam0tHBmOwMqpsReNuQWjKaiL0nq9A7PWxajPpXaOk0iN6uELEnJ17vX1ga/ztWaILEoG5xiOj2d98OYgFBlVJElA15aEH68pkpm4qXDJ5if9WgWRuc3HIAfVsyFPg6qEDbMlfinr5mUz/yfG6fIjas3MxNdAVAfzjiotMsadSlXGdftCUSEwDTHWhjHOiVI7niOsWvfbkhgwICF1ctGU3/rgwNLiO2hNg+PM8/yzMWLa4ZPQD62LMTVHQhI6vSS3ni4+dHJnWpR/kK1VNuX4M43WuVc8ZALoiSIZR3EKuu0pAA6CPvGeXZGESsHu4Rq16VqnhPuSmWeT5mzJpb2tHJoQnAGS6tCloFQ9LMXfW+IyfLeAFBKA5sOMLlbnss6BzXf4V2J8Gt42ihAO06X00J2lJ97rfOjfeHZvUVC8DRip7VckyVmoob3VkMmdlfNCLP+beate4tukBRl3mZGQpLahG20cWKzhevlEnJAcyailpXPPvZuLEs+CJyzZrhiIFcc/7yRBOd21rwUFHP5FCDgQlyz4lYcW9en0/Z4kq+f2M26EIUli+vCOtXUN8W8M7JjEK
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(18002099003)(921020)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021135927099003)(261009223027099003)(261022105027099003)(261102130727099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?4STJlAlZx3Rre5OgpTreY19MiBSt5v3aK+K+b3BaldSmG/B/FP7E5k3hPYj/?=
 =?us-ascii?Q?uRvbOCTYNQeFjEbtxfjgg9+4IQE1tvFEHZ8VUni4s1r9uioPSF9ZIoeGAgeh?=
 =?us-ascii?Q?M13exrxcuVbUQAKuamx70YXEiv0eu2aP0NKjWVVechBORe4jsoPk1ROiYEYP?=
 =?us-ascii?Q?vSLzkG7Uf3I9e9P5b04Kv/UXRGrH5RZRMZ+MAHp2bed8QUzQwW2ZXtfas8q2?=
 =?us-ascii?Q?s4xmEuYCZhSKtDvrqMHWUh8N2dvxz6Cpogn9/RtSaBRu3BfrUzINKgUfFHJz?=
 =?us-ascii?Q?7Y6alNTs6A5PZrjHBSpW6zxLI1zEiHbkLPbyoeYKpd0EZQwwJqdXOe1zkbSL?=
 =?us-ascii?Q?UfOhyrkVG7uVUTIW1/IdMQApaD2aPvTnwDPhlOmXjeoHAJf3YUnIlMUGZJuO?=
 =?us-ascii?Q?HpzG8Kk0px3a6DmubBpU4X9gHtF7KhjXXPDO70M9OCoM+rRRDvmlNjbIs+ee?=
 =?us-ascii?Q?F1X+wTbJbi3rhcjJhzN9GkSImQt8Mf8a3yshik8uSE+XwZqhQzZhMF/cJa5S?=
 =?us-ascii?Q?ah4BbSiaDez5Yjh8yfv2KAFrQPJyRBcRT2iC78R/e6wwKmNqPpA1jUyi1wad?=
 =?us-ascii?Q?/75OUPd/6q9OPUqgFvyAexe+kten9HapzHGeqFg0/yHbqAvc19eC79yMQEQj?=
 =?us-ascii?Q?rS7ijToKsH2wP27BpTSptT7k+1cO5hIvBosN2jSKbgACLa6KQA7QorB06az3?=
 =?us-ascii?Q?BBWnCLomV3IVT49pVUpaDYIWnPSdsvWhTYFuKuPu43myJGbI7lrWNdvLvnRx?=
 =?us-ascii?Q?rOzlmQSZsJv9guqJSHLGwZjIwGyr7sXbS82SbcvVgX3rEsOG62NxRm7mDyZJ?=
 =?us-ascii?Q?fkljurVhfMojmiusg59clJd23OubGTqZNop2B3dz67ZCEc9QYZ72s/W3Rhdv?=
 =?us-ascii?Q?G5caWofxlFrbDhuZolp38Wg9R9fDL+e/8OpvSn+Pn9vSqmIlb4H0biycTlNK?=
 =?us-ascii?Q?STAT0OT/CBqTqzf05mnPzD+GVSy6kSLeD5mOnaZI88oWNTNGwg3n9rrqaQKQ?=
 =?us-ascii?Q?ybXAYRqO07qhvBDHyKE0/2vBYBylL0UINKwi15kQO/jyZ4Dhm8s2Vb56f23m?=
 =?us-ascii?Q?dAb7aQVm1e6ARd44PqCstVJYO2jf875qKd0f6jHHjAGIFIsI0iZou0Kj4Y6s?=
 =?us-ascii?Q?9X2WXsmAPckcRHSWtBU1j8HaQ9uIKaH1m4TJuCf19UJczJg5pSGcHcjtEblM?=
 =?us-ascii?Q?TunJVQObyOV79Ru0QFYlXgfyQatbP5nXiCBVXBAhwBCLOSNSFf6MYfqVJ0ih?=
 =?us-ascii?Q?gqXbSWGWbrtz6Qv9l0ZS7JKQgmu+TgoIL8bt7me+cDnSsLHbt4FGmQnv6Lk0?=
 =?us-ascii?Q?iqnlGocTyebY5G9u9l1qNREprrW6jsYVSKAtH1lcj6gMX6BFYroCI0UTLw1e?=
 =?us-ascii?Q?jssnB2UhnlYjMPEalRuSkpi4TVPIpVW2qyGXN3CzJHCQk9B/FMXglmc5JZcC?=
 =?us-ascii?Q?isUxLEnvN7DbP+d2D/AkdT6j+pSeDDIyzGrvPrs38il1m/B0LM6uuMvyGA8v?=
 =?us-ascii?Q?H3aksEmjrVBetZ7QiNFoZpEdvx7fgBJZenY318SZEoVZ2FV1KfuHNJlsCwdz?=
 =?us-ascii?Q?9RwJjQz9yKTcPV9qPdA3ihk1cMyugkdkC069k4uYGRN4CxbAP71Zd3SAdPV2?=
 =?us-ascii?Q?80VB0AoDRVlDWIOM4PshJlgfo+Rkarrydfsx9TbpjR7SYKQi0qaAQK7YZV6O?=
 =?us-ascii?Q?EcpjSWm++qmxfZpAlcmL2KkkxHBSIOe6IzzeUeB6baJYzuvP?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: A4OAjHM2cqkQ9d3/i+jFV9FzMBV8CVcV2pZcbvrvh9A1m9GleeHwmOfqQnp7nl9tYPpqHLxoClQsWrFP1hYaLNefjAOZMO7odgX0iYDfewdoClfWJntsL0BhPfd0pXdzDwwIfy/UAL0LgdAbh0N1gHjJkg/sX4OCWFoWRWU0pp/KLhpcjaxReRTguUP1vt8qeUIyX2LXaSg23z9CaSIoD7LuSKYOa2Lj1CsPWJmMY5byYbNMvOdQp7iAhgfKWsJ8Au9wCbHThlvqMsNsEK8GKrTSCSvM6JJ93phuta9b1mL54cxbQKN7rS45wl5BSHZ6DUDZdxaU7CD9aoMH7zq3Ag==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60e4a895-aa22-4227-fdb1-08df55bf7d07
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 06:41:43.4582
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gFrb8+b5P6a7MD4+wVzND3X7pUuOdLV4hJGQJWl81GuGsEuW0rzg4Lx0N3eTdeCva2HWR6iPk7eIuuJqPlwNdA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6616
X-OriginatorOrg: intel.com

> From: Nicolin Chen <nicolinc@nvidia.com>
> Sent: Tuesday, December 1, 2026 3:34 PM
>=20
> An IOMMU inside a confidential VM needs private memory for its queues
> and
> tables. Later changes also need to identify it when handling TDISP device=
s.
>=20
> Add a cc_private marker and a helper that IOMMU drivers use to set it. Th=
e
> helper also marks the IOMMU device as able to reach private memory
> through
> DMA. Drivers must call it before iommu_device_register().

it's inconsistent to the function comment:

 + * Call this before @iommu makes any DMA allocation of its own, and not
 merely
 + * before iommu_device_register().

>=20
> Make cc_private a bitfield, so that later flags can be packed next to it.
> But keep ready as a normal bool. Both READ_ONCE() and WRITE_ONCE()
> access
> the ready field, and they need its address. A bitfield has no address.
>=20
> Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> ---
>  include/linux/iommu.h | 10 ++++++++++
>  drivers/iommu/iommu.c | 20 ++++++++++++++++++++
>  2 files changed, 30 insertions(+)
>=20
> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a365..523ed588a4740 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -824,6 +824,8 @@ struct iommu_domain_ops {
>   * @singleton_group: Used internally for drivers that have only one grou=
p
>   * @max_pasids: number of supported PASIDs
>   * @ready: set once iommu_device_register() has completed successfully
> + * @cc_private: this instance runs inside a confidential VM. Set by the =
driver
> + *              before any dma allocation.
>   */
>  struct iommu_device {
>  	struct list_head list;
> @@ -833,6 +835,7 @@ struct iommu_device {
>  	struct iommu_group *singleton_group;
>  	u32 max_pasids;
>  	bool ready;
> +	bool cc_private : 1;
>  };
>=20
>  /**
> @@ -892,6 +895,8 @@ struct dev_iommu {
>  int iommu_device_register(struct iommu_device *iommu,
>  			  const struct iommu_ops *ops,
>  			  struct device *hwdev);
> +void iommu_device_set_cc_private(struct iommu_device *iommu,
> +				 struct device *hwdev);
>  void iommu_device_unregister(struct iommu_device *iommu);
>  int  iommu_device_sysfs_add(struct iommu_device *iommu,
>  			    struct device *parent,
> @@ -1423,6 +1428,11 @@ static inline int iommu_device_register(struct
> iommu_device *iommu,
>  	return -ENODEV;
>  }
>=20
> +static inline void iommu_device_set_cc_private(struct iommu_device
> *iommu,
> +					       struct device *hwdev)
> +{
> +}
> +
>  static inline struct iommu_device *dev_to_iommu_device(struct device *de=
v)
>  {
>  	return NULL;
> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b486b8bbd1fcd..5ddb37236da11 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -17,6 +17,7 @@
>  #include <linux/slab.h>
>  #include <linux/errno.h>
>  #include <linux/host1x_context_bus.h>
> +#include <linux/dma-mapping.h>
>  #include <linux/iommu.h>
>  #include <linux/iommufd.h>
>  #include <linux/idr.h>
> @@ -313,6 +314,25 @@ int iommu_device_register(struct iommu_device
> *iommu,
>  }
>  EXPORT_SYMBOL_GPL(iommu_device_register);
>=20
> +/**
> + * iommu_device_set_cc_private - Mark an IOMMU instance as confidential
> + * @iommu: the IOMMU instance
> + * @hwdev: the struct device of @iommu, whose own DMA reaches private
> memory
> + *
> + * Declare that @iommu runs inside a confidential VM

same as first line

> + *
> + * Call this before @iommu makes any DMA allocation of its own, and not
> merely
> + * before iommu_device_register(). Queues and tables allocated any earli=
er
> land
> + * in shared memory that the hypervisor can read.

not sure what the last sentence tries to say. is it a valid scenario?

> + */
> +void iommu_device_set_cc_private(struct iommu_device *iommu,
> +				 struct device *hwdev)
> +{
> +	iommu->cc_private =3D true;
> +	dma_set_cc_private(hwdev, true);

probably also check the ready flag, defensively.

> +}
> +EXPORT_SYMBOL_GPL(iommu_device_set_cc_private);
> +
>  void iommu_device_unregister(struct iommu_device *iommu)
>  {
>  	for (int i =3D 0; i < ARRAY_SIZE(iommu_buses); i++)
> --
> 2.43.0
>=20

