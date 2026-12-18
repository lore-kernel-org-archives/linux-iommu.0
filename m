Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797581368;
	b=LQG/tSTKML/07zf4ljTr7LTq6dM7F7aAKZGx7Nll0en1hPQVk1uJ1IhYc0u8bG8zP8NA
	 Ko/mhh/dysC/3uQixYFo6W8qR6zg0+oSYzvUEDWibxgKjPw3ClYTYfRsPnOeAB0YHwhmb
	 WIMflF5Pkqn3pjmdJbCyhFgyJ69y1QzjYK5bNVQ+IiAocmnDuGv2/Vui+iwQyufX0Ib29
	 PnFfpRfTNy9PHnz6QXQEo0ov9No1Fxi1xAhqTxrZlupdO8wSxMZ+nUPhEg6pHxQQ4PSed
	 w48NcmUBVYNJazR5aRWVt/JCVzomZ5b40BHvulWROMxgv05/UpnZ5a3abzyQyC1sFHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581368;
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
	bh=oFR6WnsJ2d0pzcf9qqBECRiP2ncKifpIUdXHPE+baAc=;
	b=ILZ5sq9Ki4q9ONiBwYGraEfQ7coQTIqrxyIUMfE8izNk1s7YwTUFIsUDv6rwUeHXpe4A
	 kH5cQAia7OdCXkXJq+CJAzx5VOfIx9h/U2a0YUrzxczS3GpvYo+norhGcIB2TLyP5kWXD
	 hIARLPtnWqeBIy6lKDEcexyrTCODJnyIt3MyK7zDP+QGnHNcTe+x59XfGv4Lul7TsxESy
	 i5F+de2H2enTOIp/WE2Ni9/Gyp67nZM+TDWq2f4HbooWrmKBGal+7JCZQsREr6lmpAkCY
	 dnO53fh5owjTgBYq0w9865lfM3I/aeAQsqygu/asYd8QfnZ22fWMajGuAOIqQztokYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QrDLbC84;
	arc=fail smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D26606A32D;
	Fri, 18 Dec 2026 08:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QrDLbC84
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797581369; x=1829117369;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=oFR6WnsJ2d0pzcf9qqBECRiP2ncKifpIUdXHPE+baAc=;
  b=QrDLbC84KRqPtmhp8IuA6L8S6Js/TEazkvGdwyqYaFUAwkX10GJF4y3h
   FQ0TJ2lm7Ncz6AcenHEXrbAj/UF4aa9dy6QW3fXPY00CpCnto9BGolXzR
   gnCjLtz64wjoqU4mVPHqfa9MWyaMrMqeAckpQ3euGjmRBAlUPmXwoe5Yw
   VPuWTFmZ8kd7nFY3oDGQKO0rgn0n7ZZluKC7QA1GmnJFX1/WfFRId+GoG
   g9hjyDm1RpQm74SO2FsGYwfIf3mKJZY2AmlCuktuXpUg0PfwNCrdSO8Sk
   ldczj9mSdUJ9MN2mkXgg1MaZhdDL/ZhRyCq1wWMhuYWN/FqzyE2CgQNQG
   Q==;
X-CSE-ConnectionGUID: mAB/f18FSOCbAtQ7FxUYsw==
X-CSE-MsgGUID: MYJtYLy6RYqjQD3/hWPotQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6740535"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6740535"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:09:28 -0800
X-CSE-ConnectionGUID: 9GCfRkXRSIi5uJrovDs7Og==
X-CSE-MsgGUID: IhI19yIqTpOvg2uf+b5foA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17948806"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:09:27 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:09:26 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 00:09:26 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.17) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:09:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vcK838vqVklhyPI3wCx+8J/aCt90qCNLS2VtoIlIgiu6x+VLPWjIw8iyJgJzwYCS6dJPo64kqLO8zfz/YSlRjpFGaBA3+/R7rcEq0KJkN6pWtYsSLQIf7+S5m9z3SUOEKfowQ1+baBwd/7oYJlfuJtUjYceqLQoqv+S6AD9+lTPYrjww9qWneOev1/B393E1ty4xvOjfqsbvAIFAxLRRaHYgxTCHCeeku3IjY1qnr0ET1aOWr358TR8/2q8kKrgoRb6o5lVXgKVQk7tVvLAuRUODtFdN0GQ544cy5nQxsGTAbwfVELbsCBiK1jpEglvj304mTNlN3ZP2TacoaFrYNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oFR6WnsJ2d0pzcf9qqBECRiP2ncKifpIUdXHPE+baAc=;
 b=ssJ+sNNx5YqXpBVnZ+DZ238w80xjlNM6cWoqwCnlOUxJ1B3haZa0SgecCqkfT3RrnTMXwsh9w4Npiva3I2cFYtQHnAowUljc0b7yuGSBwuCwC7NvvnAbMcJ4sV1hqfdVIHT4XC8jKkS9uCDIn7P/ZHBP1ezVK729AiCSWrrhLFtSznsdLLTGh6Yr5HN5RRtnBtWP0f11AZo6xcH/r38HwpgQYOBFy2NF2q0w+eJ6XO1MkEikGArlapEqGTdpsqckvp0GHA+5aIFyQUJKUStRc8ToauCndtVYU6gv0gmNkeL+57RTePO5j6sT/u0I/eY93NzOYIZC5wNlxdChN1x/qA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB4844.namprd11.prod.outlook.com (2603:10b6:806:f9::6)
 by DS7PR11MB8784.namprd11.prod.outlook.com (2603:10b6:8:257::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 08:09:20 +0000
Received: from SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb]) by SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 08:09:20 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Lu Baolu <baolu.lu@linux.intel.com>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "x86@kernel.org" <x86@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Kiryl Shutsemau <kas@kernel.org>,
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>, "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Gao, Chao"
	<chao.gao@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Joerg Roedel
	<joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>
Subject: RE: [PATCH v4 5/6] coco/tdx-host: Add skeleton to support PCI link
 encryption
Thread-Topic: [PATCH v4 5/6] coco/tdx-host: Add skeleton to support PCI link
 encryption
Thread-Index: AQHdifA9syIMfVwOP0mG+pqumSUb7bdieNfg
Date: Fri, 18 Dec 2026 08:09:19 +0000
Message-ID: <SA2PR11MB4844685096F3EC7949A03EA68C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-6-baolu.lu@linux.intel.com>
In-Reply-To: <20261212035940.504658-6-baolu.lu@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB4844:EE_|DS7PR11MB8784:EE_
x-ms-office365-filtering-correlation-id: 11f1b637-aa96-4290-c77e-08df5cde37dd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|11063799006|56012099006|4143699003|38070700021|18002099003|22082099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: tjSBFGApQtiY6F6hd23q9GYvM7d48oxc9FVXMYRqSDy1sPZoV8eiyxiTn4gQ5Xz9+JEVFG+gqx642vrxmXfTBHn2tJLYhHIL8Y7Ngznw21nbnoAaEB0q9gHBf+ebbntY3nt1IJ82aGDhVZbcUVTOk/7RpIa4HrinW+q2sb3J0Ok/UiFgHc1Gd9PaVByamc4dfZuphqzTsS6P7EkOFYtVB9cF3ABV5TssVyLrssh7arx4dOKtuJBIjN2aEvxczAkJfad4j2Ypz7BvSTtdzHzvjt3iL41iooNL/0GgsADOZPQhKNHWe2wb6Z04fP/ysQlPi/PHd4kQzaQ6l2qUL+JgH3ayFfHNMkP5khyTwJ52nKE2sFqDisAMoDEz2cMcyyLfqddGVPqb5g7b1hgkjMqBS7kfmRFJuiPzcYSzZk6XYC2vAlLS07HOrZJe8mU7bEMXwJyZ6vK7vnVYgrO1M93LmKnTG2b4dgnOg8qgBauAsyn7jliNT1ALiywLneZBWO4vdc1dYcb1dMDTDIB4XpoWllF6ewzncRFDxPeF2S/s9te8YQIEy1LI55KLFDaM+MZSsahGTf6I5colxlMQiOQZpwBIMx+ks9ALWEkgZayabSG2pjmBMlgLe7P6UR73hI/NP2+ncSQ5uQ0n78h4Y5tkWtnA0QXn4AiArp51UCRoHrS7UBQZMMN2Htb+8uWhZBKZKjHZCaCOa55u+3o5rCY/k39W7A+Cg7Ye9r6Ty6jFOk4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB4844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(11063799006)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?QV6PHKIpqEZQN/fTu6rTwtMG2ViQ/VSUNOGvF016WpMhFF+o8Le/BaJXw6S/?=
 =?us-ascii?Q?xWr+KvaXPnBwJ57S0ZFqHXbVU8P6WDxsqp0KZsZgf6I3kGMNndSPiw3DHM62?=
 =?us-ascii?Q?eLmvDuO/aEIaQJsarGG5cs8JwsDn1R4+5ppUmG+QEnbQAfUp2lYQ/oBgI9jH?=
 =?us-ascii?Q?wwSq5VatfWBSu6r6Y+BuWxZLq1FU5rOuTBk3SKAi2FWdqmm48F5xJLb+qmhI?=
 =?us-ascii?Q?vyz0PERWEPb3YRruyLEyYz7lM4QrKop5Hy0M2ERz3fEmFUUJBwSK0I3EJCld?=
 =?us-ascii?Q?MY3I8wfSJc98m2DB/5Yeray2j057DAKoTWXSZOXyUA/U8GKNzuIX81/n2qn5?=
 =?us-ascii?Q?n0RFr46JTanQWs5XKA31qrcnxOH/IrxTo2KCRjSLMqnoRsspgl8DNOezbAd3?=
 =?us-ascii?Q?iNAS7ExWQFPgidPGtmp4JPWi++pKEWYp5SKdtwi+traaucHmwKueygTswFAT?=
 =?us-ascii?Q?sCcdzdWZQxejt+rCMItQKJuN6giBcF+s8EjRLYb89+hoHJyChwSfGqFP3sLs?=
 =?us-ascii?Q?pWfQWjd/t3vJ+wOgQM7a+32qI+mw0mFUV64ZBxeHoKeZfU+q+yCDRwlh+HSi?=
 =?us-ascii?Q?6E3V78i4gaZagDqfDzxwyiETfyIN/uKNMJSqZJvoAdkbMQP73ZasO9NCp5Zp?=
 =?us-ascii?Q?TKmRvlUsFZVquUJxnqiFsp0vQaw4XKqqrWqrsyGWEMhiZOjOChjhG6Vj2Crj?=
 =?us-ascii?Q?D2GIBJ/k4HP6TFThOzqEarSZobTSgYJEaKzvDQAV7pMvzAPFVWrvbS0mS5Ku?=
 =?us-ascii?Q?xrLkM1PHgL5lX5rI0LUosj4UJVIPp6VfbYrLmlYi5IzjPf56TAc0g/mIQdCJ?=
 =?us-ascii?Q?fSaVBz3b7AQlUskGIvEuyso0nCnROIYOaOvd9+FAlTHTpZUSwp9onsnX1UGt?=
 =?us-ascii?Q?SBuTLmGatPaldH8jOMk0OwItOAqMU9Z4Xh2BMqgxvWgRFuV+U/GSrL08JuWG?=
 =?us-ascii?Q?Kzm9bHtA9YUvegjeUp19h3tJ18DKSfy4RYaMiByFJs/JR1Cx6sJhCvISsuf2?=
 =?us-ascii?Q?gnk1XBKIHI2FDRL/Gd3J5BjnNchkY3iUsBXK+B4b3CswGUwF3ovrLVQ0HrmU?=
 =?us-ascii?Q?owl2Jg9XiIpJSZeKMH6BgKxNM2ymuAsZbG2MWgDyzPlu/7vra7jetHKk4WSx?=
 =?us-ascii?Q?lpz6rv5XVe8to/Gb0glNQPFt+cI+dMvcipdF4C3BXPaZA7EsTY4hFXqNVbVh?=
 =?us-ascii?Q?+UQEIwf3pozCCGgUF6iE4SFd9oxYqv5sEG1HmEhSL8M8vRnoz61cR+mzBLb4?=
 =?us-ascii?Q?sBARpheIcE6Vz9CRdtXXxyv2ZW4k2jV0J3qjWvzkfQ+XcXE4vlcZe22fKJGj?=
 =?us-ascii?Q?kYT+YbVWt5JI2af4I7otGeMB6ov9rK0KO/elxKBl2VhgEj/mBZv1xtQIOx12?=
 =?us-ascii?Q?fuy45hAsjxJONlEyOcF7GpiWEZXbUelXEzDByjow18PxNxynWA8QOVWlAWp8?=
 =?us-ascii?Q?R8ih5iInHYXesWnJLgQGXWWeXF1WQH9RcJa6eNkvBp549tK1DHKLYEAxya9r?=
 =?us-ascii?Q?/IulufKvBvg/9Xh76UfFJ4HEancP42CcUtqlMR3mV7PV+7mpN3s3xC7a3f/v?=
 =?us-ascii?Q?GpmGqnmsQA8vmo8JDqIjWbhSjAI02KlneRSnT4I9KQrezq0N86QYPaK6c4Ov?=
 =?us-ascii?Q?somAb3VP8K1HJ4e9vKPbLj5uC3krDGJTjKqhPuS0+J+NVDH9L7AioNBOcFp7?=
 =?us-ascii?Q?CnbzcXIGqED14fHl5PZIdYxrGLa3EjiA0e3QuXwG5CtoVnGlKZAM67avPs7H?=
 =?us-ascii?Q?oVRIQa4orQ=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: LnbJ7egNXy6+vdAo+b5XI7yjoy+fteGW8xcaxW5mplPyGj86spWhwZmoyu1QY9diMIP+o8PZeYNs6jqigNQpoUtByWN2EaYkD6S+F/UiiCMA5GseCbr75qO4kWTDVAuLSho/gFrbXkraRgYAtHGw7YlPM75ypIh17CHAXMN4NWMrCDTnY+M7EduvstA/5Qyi4bQofQn8UZwhWW4OsY+ss1siy5/3WY1YKiWIMvJdcBIP5iM+fqu+CeW9XLd2r+JwdQ67SzxqvxstOQIYeAIA9+P0CdRRo6SX1oWGiwjii4erjq1Q/49O6uq4ee7RZBCDXDGKFWgJlFxeqLCRFGJ88w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 11f1b637-aa96-4290-c77e-08df5cde37dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 08:09:19.9484
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xIcrWktDzXnTH1c7whFsJSVPxfbw1meDbURNwnXX/PzJyY0XHqQWf1VyyfG6UNQV2zvStZlrz3B38BiG0Nigrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB8784
X-OriginatorOrg: intel.com

> From: Lu Baolu <baolu.lu@linux.intel.com>
> Sent: Saturday, December 12, 2026 12:00 PM
>=20
> +static bool tdx_supports_tdisp(const struct tdx_sys_info *sysinfo)
> +static void tdx_tdisp_init(struct device *dev)

why 'tdisp'? it's never mentioned or explained in any patch...
