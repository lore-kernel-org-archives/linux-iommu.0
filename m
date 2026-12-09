Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796798355;
	b=plefIfASR4PX94fqHx40y93/YJ1kZmEp9bpaqkCmGg0EsgbuD4nbzQ0/mDFSZgaQrblI
	 +FyFKEw7PXl3hnEDIdCFF1LbGaQQiv2kOy2XT9T3/lQ6k73Kzf7KFAmVvBys77c+KhC0M
	 uig2ncEAOBvnSiILFfPImmwCCGJbepOSMaHCscWfbPRSOwt1CcsmtuGKcjwg4BKvD9S/t
	 nvq29DKGuJJqtsAFBK7+y7DoAh/Eb77kbvBQ67eAfnJJmIUudve/R+JLs0ihohI3JyzcP
	 pCLx1So/lOUX93tsqXbXspFa2ti6jI2EWjB5lutT0AzMcv4D6Lv2B6oJfZtlcduLjDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798355;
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
	bh=nKD+4IIlqV9hexLmZpReaRpAIwEs9yRHAPzEqJJoWPY=;
	b=qjvir76LJ+P6+98yAkXoK+UPHUtjYWMubh5JuEUhKmvqhUj65N62k7z1UhirrH0U+3/P
	 4a2WPY9sv4iBx+I+tcAkzPHXGMCg0FUkBEAsimqBvObuqePCeDHUOYPB1SdZLe4ejbh1F
	 juJrE2Ana1DRGFFo6H/jaB0LS8OhwsXY6KIJQ2kS58uQLbjfCMFbhb+xeLgnOUmPgyLWV
	 MStAaGyvg2UE0HsRWpwvFu1XOZFiffg4RVrVTfgZQ5/iQp6tcYFtpfrbcazu4OZ5iPgeB
	 TLG/Ss1BP+VaStNmSWLfyfF5WTj8YHear9hn7nGzEAVAbNaMTXm9+WwjpTkjR3ngcaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HoHW2FS8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9725D606A31D;
	Wed,  9 Dec 2026 06:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9725D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HoHW2FS8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796798355; x=1828334355;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=nKD+4IIlqV9hexLmZpReaRpAIwEs9yRHAPzEqJJoWPY=;
  b=HoHW2FS8PtlsyADpLesXMHyOQExZMyatDOmuR5jnJyQB3mPAsz2y9vOl
   3rFAoFXoqnE4wRDfv/DwoauV9UugFR4YX5XBRxVe8N0AOo+D9BLsK/nfb
   1y3isf/s3uCtT5eNQ1s2oOOLMn7BTl3kNLNe9fjAWwyRuxNlj1ZQ1u9hi
   ZmHMd1cNhfsXn/IlIVNfoP8GaDe/RFy17KPhFdZAbYy+dtg7ALnmlbB7k
   IK1H8jroojl9YWQNueEf/da2fTS8P0MzWE/FQ9TZ5MBn1GszazxYtXMDD
   Y8+HhHdaj2JY5Xe2NnGLm1PxVTAXoGAVTUhylWNVqTNIg2+SQE1mYxOV1
   g==;
X-CSE-ConnectionGUID: LI7mNDWqTBKKtXso0UbUSg==
X-CSE-MsgGUID: 22ZpcUVzQY6IydSRsYBVLA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5741022"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5741022"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:37:22 -0800
X-CSE-ConnectionGUID: BeUKb2BERhO6e9KiyUDRTA==
X-CSE-MsgGUID: S7KP0M+UQ7SG8hpWxSoH7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16930644"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:37:21 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:37:21 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 22:37:21 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.3) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:37:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ia2AFeUoUW7AE/wE7JQ0kBkFv3ViALCwYlQObnEIcBYvgVntA9PRhrypDzq66FDZSF/a5Ci5jAVToebMrBfrNVo4SZ1kbbHW/uhTBt78W7BaTxsQHXEWnb1BI+bJa+C+cJH9owMHRdH21Kejndvee7t1iL84cNHodEH4fIN7QLf8vwOepmREO8alKyvsU/ZPnwyiHb9O65FNXCP/onk0gsfhUYP4QfaLudW7c2NgfPhu2SHDIyiIl8pl1r1jNJ7z3eX0eAuAYyGmF0VYQB5v+gxIwkBYXBKbXdGaewcNYEZf8RddBesNbZwcYxnB7zMoalZUXvci4EQsj68B/WccTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nKD+4IIlqV9hexLmZpReaRpAIwEs9yRHAPzEqJJoWPY=;
 b=Vx6Px10RTn3hjrsugX/O0N/uQBGbazAcRcqGimjcNXeDdqENnT7NTqyVQ6kDwfALQ2rxIp7QPqrhTPqdbde0ERmM3NkX1QAw2Y+C+CjxLcEZFCudDJ5uCfWsEsuhu655x/KWf5FmaGp2VWLEDJfkWXXWkdxJ08Kkui4xCFsFy6lqpS9NbhfpoHFqi364UTHScRzODGgRWfPWG1UdWq7dLl521m6pWn4KkQ1l31CsTGBGBo4EV31t+/IzZADrdc0ylaf/KCtx30kGq3DrdcQLsevjwRCKt3Q15OjQLEqT2eWRu1VEyiIzj0Q/6t82AHsFrROT+ffbvjDCKQO3CIOThw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SA1PR11MB6616.namprd11.prod.outlook.com (2603:10b6:806:257::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 06:37:18 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 06:37:18 +0000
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
Subject: RE: [PATCH v4 3/6] dma-mapping: Keep DMA memory private for capable
 devices
Thread-Topic: [PATCH v4 3/6] dma-mapping: Keep DMA memory private for capable
 devices
Thread-Index: AQHdgWZ7bLgDXnIjIkusn3nnZMiq+rdUS46g
Date: Wed, 9 Dec 2026 06:37:18 +0000
Message-ID: <CO1PR11MB483569F52FA5BF2896719B028C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
In-Reply-To: <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SA1PR11MB6616:EE_
x-ms-office365-filtering-correlation-id: 10d04ab0-f17f-4bb0-480b-08df55bedf19
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|56012099006|11063799006|4143699003|18002099003|921020|22082099003|10067099003|261026140227099003|261028144727099003|261021121427099003|261021135927099003|261022105027099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: QIlDwn9JsSEstaeqUgmtB5nGlXM7d5Pip9EdhHbfRT5FxF7TPVRkUUKSzsxEW93/IgeSB65GYgR3otol9Ks2nM7uig7lOp9KMjVceW5kkB8e5gwqWH2KdsvJ6KJlM0Zk722QzKwOTNBupNnlWyvmdZwnAxdl16/lP3xUjiIb/25k0Slo0o8gZbBPkJqYXqqagVWq7UXD1e6/tjiiLvqmi65bbosCEI9HIIDj7MluBdhLaj2C3NfxthTOSucskbvaCWGidH29hKdr9nelAkxJksnFpoEBXpvi6sjWguS9qje0f7fiLfqz4Lb5YUsFK89mn7SV3TGMH8YW2XH331L4tgWpQLvz5fh9xjuPJsrukIaAdiDPv1zePVq3Od0ufhipDJVtgXZnHDLMNvBtTlw9IfbGVPOP2yrlCMbyKchzdEVQdjXxCrCAy++K1qIQ4g60TOpc0boSW8OltElTr+LMt0kxnav5iEZRB9Oc++MtqirUOlrusOJuhBw+kEb2rXZ811VEBQMM2S+/wUtK5+fo9O3g7h+jtJv6M8Jxc79V0GPsZzPRqfevoFSvp72yEQyNLoe24JEjBjRdPRJbMh/twnNGUkFnhmIuhjTwhwFDuHPR5wKc9ZNgRuC3nbm8mWEH5OchOg2gfZER/3Xn1g/koIxjCZXunJrq59fTVss98rEzyKfKZRouplloBcka+6ygCRaR8yRmNiW014fWlnS5YipxuZ+w0vFbYnsBh+qOA86zLpHMEd7oElX/EFrksClI
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(18002099003)(921020)(22082099003)(10067099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021135927099003)(261022105027099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?MliWoTCBFeobNLa+zadR90v9qlGNQr2+1B2KgvdEi6XI8LQQ9fXkvgzvrBQ6?=
 =?us-ascii?Q?vryeqVpIxvS0bjOB2pIXOX40y6r8sSzeM9hfBtHM9DWdBqzJPdtHqCZlup+C?=
 =?us-ascii?Q?gv21fKQ1U4hF8dNMF5Hx1CHR14Rhu0DP4vWG72qtNovOx3GYM1LS1hFI1gn+?=
 =?us-ascii?Q?nalJfbeArRPMQ2vPYo3TnuIGH1AwYsESD2/5R+beFY9Q2Hsph4dCd6aUfJWL?=
 =?us-ascii?Q?jzKiB+HCH9OOA7MvjbvYeRWJ2dZ2AemCuQGobtXthsCMN1TKZI09hqXzzmZ+?=
 =?us-ascii?Q?jEpM3FWwPc5LA0i8JJttIFaScDnbhMfZN88TJxG6/mXCEufWZcZZLM/bybOr?=
 =?us-ascii?Q?ko6cdzaBPJ85aTRHA5Jf8x20ewEUPXUO+bjSPQlE78z7mt7LzR7Ie0zfnqic?=
 =?us-ascii?Q?VFmWQDVZYZl2k/EkIg/V77wovghVXMhKNCAsZiTrX1R0CkE+kknHdO5mou3o?=
 =?us-ascii?Q?LCBbeknBsTtyp8fokdwWGy03maz47VwUz+kqtQeS8aAuLL330nt8CvF5Ufkw?=
 =?us-ascii?Q?Du01f5Xmm0HwcBnLN09NJz3wP0WFboavvTu0n5ETztZ23RE0KRby4yB1hkRD?=
 =?us-ascii?Q?UGKJW0NkbnkW2HKPYY2oHx8Fit+xUGF7940zRbGbcafOt7kxrFZgG6jEUbQz?=
 =?us-ascii?Q?eSm/R/VMDH6XnDUS3uPwHy0ZEVXZKw90jgNqjpBNohgIU49kDhaGo+80a7AM?=
 =?us-ascii?Q?EB25WuQVlb9CQFG77WToLDNJflfl/n1cEpAJds/y4OL/eubY2eICR9TIYAsu?=
 =?us-ascii?Q?TodzyTyhcjH1IKQ8U/lzX8LDSyTQ7I31KBKx28p0NXOFrk5DtGhf1FyWJ8Gl?=
 =?us-ascii?Q?1TLzEsujKgaVenzLmXcjvs7zc44Q2h2E2ceSdXmLq5N0so83WVUozwAR7viS?=
 =?us-ascii?Q?YzS6zxIxVvsfki7GShNEK4ej7ew5/k/8cOBItcQIymWnvlLo5moQFJaDJwAv?=
 =?us-ascii?Q?ft0gU2AR4kJ8gm/X1/7T6la1uHKCIsW0LdyyjLfl8vaVGgahsLDrEePF4nEf?=
 =?us-ascii?Q?8O1BcMw91f4enNq/aWUeXtCay761jdSJ/RWUGEt8MF02UgDP98R8byW8G7R9?=
 =?us-ascii?Q?9Nw+6RtWG0qV+PSUIJ9Z5HxqUxzPNYLvkENWETPhhgGjOmXrLTHLKZcE0bcv?=
 =?us-ascii?Q?pUqOZrBHiq98CtPL1ekWGmD2lxC4Ma9iJab3aFZcm4CkBkvYv4lmLzTzx/JQ?=
 =?us-ascii?Q?qV9aqUSpsbz4geDH/Mr7OXh0PbjJzVkx8atCNN4BZvAIC5h+AC/UcgU7sjSt?=
 =?us-ascii?Q?NON0yHMUEa9nJbFi7x+3PmecAEldbVPeCrJHIFUL8EE66JqBNzspzGoRgSPl?=
 =?us-ascii?Q?/Q10fSAsMSvu2+tpQElJ+QLwRfdsrjQjgKdG5U2XU75BDNQwjLs5HB6k8UGq?=
 =?us-ascii?Q?huPwUOKvAimM18yug/RVY2OxPtD8lqURGIHOPVX+Xb2XSBU4vjAj4EcMt/JB?=
 =?us-ascii?Q?DPsmbWKySkItWRwCsx/CNgwuzlm2vqdwNYxMVDXPPp2qqchM8BAvH5hbqDRp?=
 =?us-ascii?Q?e0ekE6vy5EJ2HZ85X8vj6xy70Pbs4aCs3rK7FFH+ICWnSVxYxAIrMU/GwQrG?=
 =?us-ascii?Q?B337GOIyDq8LauqTgiPkgbypMcEO/SweFNiQqlvJutOjqDZysb1ib+USTVct?=
 =?us-ascii?Q?t3JcZMD+Yxtnn0IU+coRunXDMhrNq/s5M30hwiMRtCsP5FktKGLFQThqpPC2?=
 =?us-ascii?Q?5zaQImpSZemM3geO1uVaU3CeSM7Ruxi7dMwqm8wKX1tsCDb8?=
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
X-Exchange-RoutingPolicyChecked: EXwQB4Wp4gkZLqA0xl2KcN//iV2g0nuedx3K2i8ww3x0mTggH9rvJFwYthKrJsG0NACLZNpt/yJPpk8uaK/pMEPm+piYi6Ks0TACOGj1JFYi95nyiBezCbDDIOnXMg1ISy0BMix9rCDxSdh+jRGCHwd6Oo1luqk8Z6PHt9mh/gEf+84q6asD4A0PjodvSnjGfN8bHgfmnFOrp32As4V4IFWyVHckXSnEN9HqKScaWeccalHqv2UmfOmldkqVN5usVxeKmoYAvV6ib1ahC9FprARm/oSBYwE+/GYw+xMLGzciFEmJxszdzfJaevicfxchgP2Z3kyRqK/oA6ZaGsAQUA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 10d04ab0-f17f-4bb0-480b-08df55bedf19
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 06:37:18.4413
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fEEb2CRoD6bGVVjeXFp4tB0lK6QedYz3OotjvJ9ZQEEsX19v8wbhailFi1pnSRmNnxAr/aqxh788kbYtYU/HGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6616
X-OriginatorOrg: intel.com

> From: Nicolin Chen <nicolinc@nvidia.com>
> Sent: Tuesday, December 1, 2026 3:34 PM
>=20
> Architecture code can require devices to use unencrypted memory. This
> makes
> the DMA API use shared memory for coherent allocations and bounce
> streaming
> mappings through SWIOTLB.
>=20
> A device marked with DEV_FLAG_DMA_CC_PRIVATE is able to reach the
> private
> memory directly. Add dma_require_unencrypted() that combines the new
> flag
> with force_dma_unencrypted(), and use it in the generic DMA code. Also us=
e
> "unencrypted" in the local variables that hold its result, to avoid mixin=
g
> the "unencrypted" and "decrypted" terms.
>=20

this and patch2 seems not specific to VSMMU. It's also required for
basic T=3D1 transition w/o VSMMU when dma is accepted in the guest.=20

means they should go with the guest series implementing dma accept,
which is a dependency to this series?
