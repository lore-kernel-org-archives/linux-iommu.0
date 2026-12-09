Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795467;
	b=VTZOTN5XXCXwUbz2SLwgD64liX8plMY/pzbG2pZxcN8YmoPrXi3m5vRvve1j64A3Rw69
	 mEZt4wwjREpL+2ZCq6FAExcmFY1A7zICmOUw5p/g6n4WpTlxVByR+fLS6elAAL7Nqf0e5
	 5wZedatRhZxE6/Mwr2gXbvr9rdAUsldvWi2ASRzJKEAzy/xUqrKZK4PMKI8u6AuZMUwx7
	 K1IWnVBV2fXB4KNJ0daFcwCo0HNdGeN7ZhGxueaSwjqnO/3ObDCqtf9i8gQA/isxDmvwX
	 0appro2i85tEa/XWCo2D2yAs4EMjjizXC5q3RlVBfjtHZmmOb1IO1BGJ2o0ChQ19LAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795467;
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
	bh=F4+3Qof4y8CGXPZQ+F/4FEWnGIQYn/+KNOPiyQzVNyY=;
	b=Y5C2ZjL/kkTS9mWTC8QZsQdwDh3MxAWIRLpuvk5LiQ4s9a4b2XdvZAD7O3vvn7e5BUPM
	 vCAG3DicBciU6LizSjcE4tSGjEk8G1OZ/m7H8iXl60mP4ccvvSex4IE6+cqkcHvWyOi1q
	 DnX+bF6eEoiZqiWaT7OcF0RpLhDgANlE57ASLOAuP+3H58k2oqge5HrR4zwXhzqnm+qDA
	 IzOD343m8+Lqy52Y9GYCUcYY9tqH4jGs+zVm2WWaRQNhXurFHexwjbFgSyEDgKKIAa3mQ
	 u7V8QYGEXzOd4o9pxjmQ0MevnyLP/F+EOenaher49EicKaN0iQgd3AIExXgXWQpPHOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X268taSs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889E6606A31D;
	Wed,  9 Dec 2026 05:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 889E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X268taSs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796795468; x=1828331468;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=F4+3Qof4y8CGXPZQ+F/4FEWnGIQYn/+KNOPiyQzVNyY=;
  b=X268taSs1OPXJMyhQK/iIZ8DRsUPI211Y5GW1weTZDcsOvhrzveZUdO3
   yaKSJtzjUklD4MUeQOaZJt2rSbPWxssu3FNVfzJK5b7GVC3Ttd2tYDuMI
   x744Q5TR4gfw4rqtujANbX+9ckPR1Ds/owfrZ2A7cRfEmHsdfojlTZ/zP
   mdvOQX13NNkBclGeSanaRkaeXoArs/VjfxpizdJq7XOVE1dWJwQY+fwOq
   INQ8wqQrP/24jNsXH5uCXDrytLb8HhZEWX/G+s+9+PnjfRMNmlj4AlqOO
   Y6BOwDKWeMn8ww8dPAd12akrzTR4C4fnnZOIrYx1Cqi6LWv7GAltvrXOi
   w==;
X-CSE-ConnectionGUID: buXUvzfmQ1aJhK5UEBrL8Q==
X-CSE-MsgGUID: FABBVKm2T4OQTeQQAajvcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5761169"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5761169"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:51:07 -0800
X-CSE-ConnectionGUID: FYwvZ1iTQbOsaZLooWJC2A==
X-CSE-MsgGUID: I/VifoiXRMC2uAyuKZLRjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16920923"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:51:07 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:51:06 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 21:51:06 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.51)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:51:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pza3V38vtDQTuY6xBeLEAI7pEKYOsmSr/66YyQ0sbP7uOWsBYHr64Q+ats/CMJwW2RsjMuPBJYuVaezKHJKsXKUCYmRV/JoChYyVVF5V+3fciSi+9Q+TDPdqzbc8ntMAw4xiVmC0CxGy+8tP2zCg82Wnwax3zl7F32rRywMAf8aN3cViJAf9QcRkMbtPaZJbt9StWhccjTlO+yo2rzDnPxEjT0VKE2nCXcng63tl0Sfoz518qzXCcq1/9PYkkhs70JO8a1GLMCdKpMm3X5BdHAnB7tA/HzWSioA+TYaMEOg2IRI/lCunEQPCsTA9jxmR7OcHgUCU1U/+5eGf9sfPow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F4+3Qof4y8CGXPZQ+F/4FEWnGIQYn/+KNOPiyQzVNyY=;
 b=KxBd23KRjdwaEN8XDkJnVE07tnlVtM99owKQpTtG5oJLZgucyQGhczziybq9SPMLsXPqiTDcXujgy8L5o2mr2R4GTQHOMRIZpy4E85eLmv3yHuHfPhXHGKwqmBUmuKAfrN2OKEcO8gjipPn0ZrZxpQzoRCHzm2DULZcw5k5dRPDWbevDcfUwfI06Spv5w4uenpGJXTNgaMliQ6RjTT+0aq2jedwaMoR9OxbScrXBxQNPDPydVzF5t+P82CsFnRCE+Sdg9flMlkVxc2wrv1xyYRPE/wiBLjkD3WTRmf9GJuOUyIWQVdSlzvezNWQdlmrZrZVWdaDkAdoTxOLFQ9TTaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SJ5PPFED9C9AC99.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::85d) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 9 Dec
 2026 05:51:02 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 05:51:02 +0000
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
Subject: RE: [PATCH v4 1/6] firmware: arm_rmm: Add VSMMU commands and fields
Thread-Topic: [PATCH v4 1/6] firmware: arm_rmm: Add VSMMU commands and fields
Thread-Index: AQHdgWZ6wiqE5/6P8E+WbI86bBNOibdUPu+Q
Date: Wed, 9 Dec 2026 05:51:02 +0000
Message-ID: <CO1PR11MB4835AB309250C071D387DBE38C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b108c19c8c144eb5e52846f9d4c623f9a53ea85b.1796069375.git.nicolinc@nvidia.com>
In-Reply-To: <b108c19c8c144eb5e52846f9d4c623f9a53ea85b.1796069375.git.nicolinc@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SJ5PPFED9C9AC99:EE_
x-ms-office365-filtering-correlation-id: 7a7eca95-bbee-43cb-cdcf-08df55b86849
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|921020|38070700021|56012099006|261021135927099003|10067099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: 13EMKTJJEUaKnvkivq9QqemV575ys9wMaJHrUFHtM26zyGOuyiOk+ebduWdeUyXSmBsfUfuLeqe4SUVWTnVUT0ipO4agPWA6M5ZLU2h4f4VxpUL3i5RqbUjWqj7nMhiymWGeUC1l9SiG97dPuLzc3lZ+a8jhIi1uPFPIsFfdk2wbD+Ihx1f/u1lO7pGPVN7wKkpxkMWcp4V8QnEeANMBmkZ4ACRUEoXWtI8LUgTssfNfElbRMwi4SrHCXcD+Wq5YGaDdh9jHYaPLHiLZaFMUjeS0cHqumO8I1t3rSl92YqogzhKj2HuiMVzlz/YqIrjbTHQ7Q1WlQyQXvpCWSVzwhq51iWlaWGQ2RG6p9ib4U5+zSaLeGzd/XMgw8hMoH22qWJ9Y7MVDr8jfbTu/CVqV6PDDMZLfGlMq9jAF+guwElK3tUFpGVHEZ3wynxPYSwZNCeyMFY5sSbagG5XU9dgwIDTZlrFDMxNlfcC2VpkjlhAJXZ90LiOydj3cmJVqfZYFmXFyNWOBDM0yG8RXlrfsiGGmr7N4vcv9aRdsL/64h6Fos1hteZw4NVe2IRdYMjDvK8Kaxeim5kHbti/tUXs7M8nl0AwK4BStHGSE4DfsyO3XkLyFwhzS7pnasxDc5ulnIoeDQvl1ltykWQLpYOln4+anUwuQ5wh3GnkuaZ4iQepEbXhB3je7s0PS72CUtEBdaN3JQ39tS5yrOJc7eTML5bRieMkcBRsKU4KT1Lf+AD4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(921020)(38070700021)(56012099006)(261021135927099003)(10067099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?8om7wpr7zxdXpL8AhmprR6kWIaV6CUAHLwg2kc5bQNyVI+H1VKe7DrgckiJd?=
 =?us-ascii?Q?XvtJLuPb4yAMmDINS/SpMUcDF0qSeEWsPVYK5YC6LhWDxeISn0fLdMs9arGJ?=
 =?us-ascii?Q?Wd88YkRwTf//kcOgI9zrXyzDrnUGSmtbxYGN9MZviR1H0N9cMJZE+QnwAsR5?=
 =?us-ascii?Q?5/4WtrELqcT5eQH32BeuCIA3//4Xx+EaMopIsTqjOc8cG321RYjenzTitLO7?=
 =?us-ascii?Q?kQTcIHR7vOrdFa2bjZZzSm5JWOdxmLvCnKtcPQq9tBOCAy21ION1Is5qNmTv?=
 =?us-ascii?Q?xvYLjJKwDdQ1ncF7Ucp/n8gDcrRke+owec4wgYEhPPSEPIl6ll+TSzpjs+HI?=
 =?us-ascii?Q?buGKIc+CGJAE/2UUMtl4rETt+gM5wX2WZz83KwuJ5y9u24SaH9PFJJhBKr+N?=
 =?us-ascii?Q?03a3w1eeBAK5X0PX9NSFKDqUMr9/Bb9LyhA5D79N/OkCMTmWy3FqK1MsKwRK?=
 =?us-ascii?Q?7AraRz84lDpbvaXc+oUho545yn/b+Ry4YXjA/oMwm9S5voMpQ439iunXYGsI?=
 =?us-ascii?Q?cS0XCt64NwzoVkqXLZAYDF3x6Ps3YioNkirGnIr2wcUE47986mL/6rnRFflW?=
 =?us-ascii?Q?JM0lPfWgGg9dQMEQA4bwDLzERU73UwsCkO4ivDtUk03Y6jKSUOjQHhRV78Gb?=
 =?us-ascii?Q?5iVKR74PzjeWgMQbN06OKxNcIzbYhYP4PgQ0K6JMRQBs9DHuMG89YM4z7SBR?=
 =?us-ascii?Q?fIGKoJJ+M4n3xgPZm0kJLJCfOLge63h29LhG2CB//glpTdKICFYIpLg17mJ/?=
 =?us-ascii?Q?im/fC8YWJkzmclSJHtlZfXPvUWJhvZZ+4C/ht7KPLdwW3ke1NFDvlYeIWYV1?=
 =?us-ascii?Q?pN7/mVby6pJxnQ0dbd/tEjTz3p56QCd+uXB0AIoxLYDRvf/mDfN/zTcEeIlH?=
 =?us-ascii?Q?UUaXj3axZqHSRRRH8t/72qrQMvlVyRscFqVqOzerFRbmEJ1uURH0bXZrPAEy?=
 =?us-ascii?Q?QORyeMU1x4fw6DI6X9P9cXm7yqEQ7kYk5ShQg+mkVBahEzivoSriCT3wW1td?=
 =?us-ascii?Q?FysKnhbPbSL4ni/lCB6GGuc7EUv8NCF6CgDPvAG8/OlVotBck55Ff7yGxPz8?=
 =?us-ascii?Q?seIPZ+KyYE2Z44liJQQD4TIoofI+1oo22oQAjHQbMXq2BWtIcpbTwRQ7mt8y?=
 =?us-ascii?Q?FMFTXL+1DPZ4OWK6kIJQAsHRWVLu/KJCCBsBLZ2sr0ukBrdZ+ZRLfqDlF1Po?=
 =?us-ascii?Q?0QzvG0Nn5EPjZix6db2QF5OQxAwIomltN2JpM+J39rNdQRh3+Cq98uPwin5L?=
 =?us-ascii?Q?9wOa50jbtoHHgXnuId1cmParM3L20XJL+CGOi4Sj/N3SjMNb3dyqVxyD3I4Q?=
 =?us-ascii?Q?OaQxW8uJUm0wVEcjQ8MhtBWvsqMCDe50BUCrR8DVMR3KoLaOXvlf+l82NZU9?=
 =?us-ascii?Q?ppX6QCIdjyDQ7aQ+1h2VPJSwClNg7x7IoQYF9aB+U65L+MejfM7/pVfIBvVk?=
 =?us-ascii?Q?DY/kfPAkFtI+JJG8oB00MY9AsrXzR8M+92hhsSI9M11WowpT52FR6o/QA3vG?=
 =?us-ascii?Q?zXip32MBCCIiRbXZF5ghbVmo3M0f4Dk9LyBofKQo6/22UDRxmeeKxrB1K8GU?=
 =?us-ascii?Q?LKcAAEuh5rZW+ZBWJyfgltG7/3cE8EVAjOKPEcDvRFY97BKalu8ZLXVmskfw?=
 =?us-ascii?Q?6k5wKU+c+rOsNJ4rGuv8zAP0f83yQb1KdMZU2ACNlAhkZ/T8KQnYCI/dokdM?=
 =?us-ascii?Q?Tn9Wa8VsWSDKtockSNHN0flUeZlTrmds0XU/gaifzlUcJSqi?=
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
X-Exchange-RoutingPolicyChecked: LcW4oF/UZrvffavXl49OKIURl74/O9jJ2oPLO6R4PjEm11Ahq9/cvW6TV0sfpxEf7WVOg6agkH7fPM0KmGO8AUoEi1MKdvgbDJIxEx5fJuASGQSR+RPvcCkr7PGZrX1mz4SDFwDD/5LKmPWel60gR2qpqj9tcFp+eIgoXdyP20B8UHERhmKnoZO2IPNAGTPDqw0c5p1X3rAXW5u+wwvRP0DUB63S1pYiXEe0obU07G5j9kuIztAosuG2NVDSDdcpq+dQ7GAKL7yr4VBOOuLEeEXgSTrDaDN0Am2mU7gHNpeXz2/FpwIpxXWTPGh86qMelY6eGgjPH8/UAAv8NOkt8A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a7eca95-bbee-43cb-cdcf-08df55b86849
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 05:51:02.1861
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 41LWkDqkfSMpxKka3D5VAAw5F267viYAkWTu45bXB/9YSfmmG3/u+qZ8VwHgUNsegbr1L5SQABALSH/0v8RTiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFED9C9AC99
X-OriginatorOrg: intel.com

> From: Nicolin Chen <nicolinc@nvidia.com>
> Sent: Tuesday, December 1, 2026 3:34 PM
>=20
> DEN0137 2.0-bet3 adds the RSI_VSMMU_GET_INFO command and replaces
> the old
> RSI_VSMMU_ACTIVATE command with RSI_ARCH_DEV_ACTIVATE.

No need to mention the old one which is not referenced in any existing code=
.

> +
> +/*
> + * Activate an architectural device.
> + *
> + * arg1 =3D=3D Base IPA of the architectural device
> + * arg2 =3D=3D Architectural device type
> + * ret0 =3D=3D Status / error
> + */
> +#define SMC_RSI_ARCH_DEV_ACTIVATE		SMC_RSI_FID(0x19B)

what is the definition of 'architectural' here?=20

btw this better be patch5 to come together with its user in patch6. Other f=
our
patches are core changes so should go first.
