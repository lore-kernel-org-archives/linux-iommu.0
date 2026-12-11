Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796959132;
	b=36GvGougVyJbrNy9wESu+KLPLV5jIitKvCewlInZ/PGOpy65wWywgWQzbPdtmxQGfGx9
	 Cmpk0tDwY2s7K0C41xtv4u4IXddh3wdyyZmuhlxhXwP4jifK7NlFh5h7V9F/zeRwcAJlU
	 pjLhX+c+hHIaAkS/w5FZZ/aCICVGsooJIiUfMVN5B0SYunR5vn70wRVbZbuCd8NrpwS/Q
	 2RuNwDmgDYCUZJ0dTovBjc7Dl80OUydGTbWSOy77ZRrG2Uv15C1fRMejrlCVT8wwB3CSz
	 72PvtB+ZYc3+AkFKZrfKFAwdjrf8+CRqAVrI+9+vVwUH39ATHNPExbXF/rkduhkFbIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959132;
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
	bh=BRJ8MfKFKgcnoJfwfhtfDixCbOF7PrTdP4ikAMDPZvE=;
	b=BQqgg2ETdKmEVs3CwZQDKjv3sm3EIiXNeM0o8OA3rRbEtSJd3jhyXk6/7uZbtiG79CMj
	 zOys/zMUTV02TWnVOxWgrZ8AoxGrDr1qzG8Zu5Ebh2v/IVo8HHTloomOMm5nLfaeWY4z9
	 tAUO5h54rLEOVgXeSWVfaME4cDwgLZ4Xclsobcj9zuIwIdzriqK/r5yz8SinZRYRmCAR2
	 s9N7H2j0SkrOsIByyKoeOkWEzyzb57gYHs6+jUovDQhVSl7T/FcC4UPKLaxu7PfvZNx9x
	 nvXzXkJswkXOuTLZVvX13x+If7bDuhdMuP1t+x4srn3MGYjIt8RkipiBkMq7o9FTnmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gVNENt8N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CF6606A31D;
	Fri, 11 Dec 2026 03:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CF6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gVNENt8N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796959131; x=1828495131;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=BRJ8MfKFKgcnoJfwfhtfDixCbOF7PrTdP4ikAMDPZvE=;
  b=gVNENt8N5HehGQwSNgJbas1+68OEqij9RqkF6Yioly1qjTYAvkyWiSYv
   kwn/cCfEThZ2syLhRMUX5TXlclYAaDzm9nUV5XxzczN7BTpD6CHgyhsEQ
   vEjBhqbaIcNJ5cJh3pkZo1d1oLkxsi2Gl3/H12cnjhceNz1nkWJJECBvE
   TPWJgOb6/i7GxHUiqlL8q57vEa2+XFtEEin9uHICpzIRNhibb5q7BRe42
   Hhdx7wMErSf4tN7/XJzkhEmcM6egsq+Ly20CX61aoSdH+DZecFf8HyVf/
   Dezy7NnNym7JeH9H3k30BxIqWdEKjcZEwyS1mpzhQxjUG2pnJGPZ6X/Yi
   w==;
X-CSE-ConnectionGUID: SAEuBWrgQ2Sd30peikGNYg==
X-CSE-MsgGUID: xz6SGBKYS9ypLKWgobvk/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6002832"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6002832"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:18:50 -0800
X-CSE-ConnectionGUID: ex8qpZMCT52j7A3zCIAllg==
X-CSE-MsgGUID: YtjbGNDsTuysdLYBy1reiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17401142"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:18:49 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:18:48 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:18:48 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.41) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:18:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U9yLHdDUn0LYO880smZstW2JevSycQ1PkgMiidOXelSIylHAqY+CbIUoGJyMD881SpVNeGlSPznabMcLy1uVlqGXjG/Lk8KOccSIV5eBWahRvIWZAKWZrGju4BHg3W4qDzoZgY/kQ/SZW0uABejyS/d45x7Po7o2cQPPOg055KUVIeYY4HYmhe5z8U7skz3vVK6QP/E7eCnKjP91t3zOpmp8cL+FlbDiWKjNwPMCvPxzWEAgzOEE70Px0Sa5jcw77imofu0R/3GObW7MEDyVZTmgUUaEPpyaT5cANBEy2IAihLkPUem9dj9ikFuZcpUXUvTbMr2rw4ui0Vuc4KjI+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BRJ8MfKFKgcnoJfwfhtfDixCbOF7PrTdP4ikAMDPZvE=;
 b=P+p0FsI5YnnQ6ULHNnY1JPgYZVTa8rf3X5A4UediSfoOr/ciZQbvDOhzbs8Tma07NATb4laee0AZ/AVqht1j8ve9My9uCAQq/o/yUuh+ieUhYM8PtBNDPzIoN4aRkEY+LnBEBWgeis2APYS3AcCLKmnc6v+QwSPbEG6TWp6um77pSlx9TgtYu899BtynuvZ5LbgWRVFUettREG0vO71X7T3CqSqJ+aEvcag7b9ipKuKTlEKZ6rUn0tDT0cUmkmMXOHeJi01SvUvVuxOQnlGR6NimNb9eL6s1NByoNj+1gzs04iYfeUrXOJ5a9oYueMdmR92Bt8a0iP2pdXf1q9FN1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SJ5PPF37792A6D2.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::820) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 03:18:45 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 03:18:45 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Nicolin Chen <nicolinc@nvidia.com>
CC: Jason Gunthorpe <jgg@nvidia.com>, "joro@8bytes.org" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, "rafael@kernel.org" <rafael@kernel.org>, Danilo
 Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "aneesh.kumar@kernel.org"
	<aneesh.kumar@kernel.org>, Mark Rutland <mark.rutland@arm.com>, "Pranjal
 Shrivastava" <praan@google.com>, Mostafa Saleh <smostafa@google.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	"shameerali.kolothum.thodi@huawei.com" <shameerali.kolothum.thodi@huawei.com>
Subject: RE: [PATCH v4 2/6] dma-mapping: Let a device declare that it reaches
 private memory
Thread-Topic: [PATCH v4 2/6] dma-mapping: Let a device declare that it reaches
 private memory
Thread-Index: AQHdgWZ4OXwg0VBuOUixVnFj4k+rJ7dUP9OQgADW8oCAAiG3kA==
Date: Fri, 11 Dec 2026 03:18:44 +0000
Message-ID: <CO1PR11MB4835093106EDF101482167D28C532@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <53daeafc85d0476b3add7cbaf897db1e935b658a.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB483500FCCBAA5A8C6EA103F48C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axmgpw2mGQTuc8ER@nvidia.com>
In-Reply-To: <axmgpw2mGQTuc8ER@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SJ5PPF37792A6D2:EE_
x-ms-office365-filtering-correlation-id: 1a64ce81-8ee3-48e6-3495-08df573576ff
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|38070700021|22082099003|261022075727099003|261102123227099003|261021135927099003|10067099003|261026121527099003|261021121427099003|18002099003|4143699003|56012099006|11063799006|6133799003;
x-microsoft-antispam-message-info: YmwF4CMstGgy06RDOKjdzZDSKO6nS8FNmg+XaYWHACdbbm7afiTKEbju1y5O92IsZjRQO6DztVFfrR8i628/2kvjfVEP+l5H9E4PcUznKSi2WKZaxtleTbEUfLBrHQutjpkks8ToioQtN6yysxra8Wh9fEZMBxeiGOvlJZvjzB0WUduWe7pfT+6eVdhhaJ/d/pbN1dBic1/sl7WD4MgShhsXXADrW/KFicuMJG17z/jVQG44jdW2DVFn3a2b1Q1ycQn59SsVeytf3/iSs1d6JJH99PbEeZgnF4bvAVG4af60SUfO+NAIQEpZHTMFPQJvshg+tQZkR9Dpar4zTHL1dOo2tSb9XCzYARuU+/Cpde9MR6icjcbH6fa96QMTd/7EVyyLbd3pPme8/zuz50J4E5qjil8JAvVuY8NekToHIXn0RNfXNrg1Yn9he2A8yKG70qOMKetnw/QIoFe44yLetkGQVP/MXmpcMDBu7eZLq6AMrWdcqpVput0GRxgO3LJ+q1f22ArM/hhzTQ7l4FNQdnNDdCnp1Za2halj5gGvGdksC3BWdf1sePEpmVb4XabhOL6gzgMmQrjm1SK8XhSuvMrAML28EmaqurWVA0uaJSEXIpJnQwbx/2jSkZGXKXnYQX9vaWO+7xEXkZ44s9S1ulPrMY1J+rlHwiw7UeEp2qPlIYKLyoAFbx38wMNG/c5Os/xW3cTs+r+pJ5TPTiKu+qIVL/RIHfExkiYCngxU11s=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(38070700021)(22082099003)(261022075727099003)(261102123227099003)(261021135927099003)(10067099003)(261026121527099003)(261021121427099003)(18002099003)(4143699003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?1IQZfnTQ2/tC5lPtWJanxTHC9eEDbXvJyJcpW35fT7HIwDS5RrI8t9E3P75d?=
 =?us-ascii?Q?lxRwj044FuOVIfb6uFoQBPPHYmSeFXtOJyw9PBT8Lb/XZjeotRidJN6eCKEc?=
 =?us-ascii?Q?WM8JivPxgCvqAdPe8lNveSnJSTcyhWQI1TRfB0ZD+GMStzWlo/JYqItwtDDY?=
 =?us-ascii?Q?l3YjcVRtXYBn2DlEn4cICww+tR9K5qczZHB51Gkw2UTgmt+cdnKI5H/28Y0c?=
 =?us-ascii?Q?KJgZpCWUJBuVMhM5xMbqKut1OEHhC30Puz9dGHi0dSY2H0KHTxh+9T30ocEG?=
 =?us-ascii?Q?Ctc5ApQb7ONjR7isIGzGenmYNSa6M50Q6cxgGoxtGvtfn32smU+Q7QQh1GKd?=
 =?us-ascii?Q?Jh/YFAPzPmPcnEAp1VSKCQIgsmY9f+J4R/nzcxq9NYdVjtXZQcjiulzSPKjL?=
 =?us-ascii?Q?t0TU4/irwoyct0h4zDeVm3BAaaNV/7CTFiWnO98Eaik/CTrcUyVJ2/itldOC?=
 =?us-ascii?Q?iCgPcA8kH3T8fD++0aiYnJCz/M3zOH04vFlNTSFm0m6JP/JX+0SLEAhb8aJY?=
 =?us-ascii?Q?92Wi5cpetjR5nFWyFr/qODftt8/sJJtv0HiM0STxrfoYDqghauhVOlPgX6zV?=
 =?us-ascii?Q?yNR+DuUr5Q6kRkPGenRTvS8mCuLLf9mR6VjU2/3NzT1TiKD/SLFc1ZJO53/V?=
 =?us-ascii?Q?JTNk0VQ2d60UBid39TiwVvWiJ44QKw48Fye90wfDTfahsC9q1z+17N4/ruIZ?=
 =?us-ascii?Q?e2Y/8bXy9/1A7s3jp1wXNfLu2YqbMisi2fyjKGLC5YXTwq/cVnhaiMyReIfj?=
 =?us-ascii?Q?g1IFLAsqixmiC9QwKy9/G27EovUxAj41D4Iz9G8PBoJgKxspUXN4gMWOiT+E?=
 =?us-ascii?Q?1jSS0c5tZTAT/18eMHRvZ0xLRVBmOKB9T/rK3lhsXQ+LJes0X4mnzGPorano?=
 =?us-ascii?Q?jjQq3EShyV/QBHzmjaD3ePjCv7AYhk9P+eV7udOUyQZPxyn4RKVxFYZWqSa2?=
 =?us-ascii?Q?i1JIU38rU4XY2QMw4rXDz9hmAoznTGKYYnYkXGOJWn843t97iPe1Fruvc3G5?=
 =?us-ascii?Q?cTmrnoMoU6vXnDybCwDeOh40+qG9kxVMkbtvPkLGiCXHalTPdPug+2kqGxFz?=
 =?us-ascii?Q?Y3UCkf6VP+ntAI4A2c8Pnucb+Fa1H6pNJw/1z1Ue4r9FRqq7zShZO1WYsrBI?=
 =?us-ascii?Q?KmdjOU4hwL8AGX//CBUKPSnbQFDRVXGSfOMlEnzxfFxVSh/7vVQteKjEUX5k?=
 =?us-ascii?Q?WVOV0HZI5fRrglDQdQyEm0pURx2IAxTaWynXTyng3pwSUl9/dLz6yulIglbZ?=
 =?us-ascii?Q?C1D/Q1RwDF3LllTZ8ZJK0TmdiBIC6EP8uGHvsYPOcygLhVIVmHWKcPmHtPmH?=
 =?us-ascii?Q?Sz+SYD/kQ7LnCO0xgmNADjNK0jPl+Ar1CmO5/JJ8MgRq2yjv7XStLSpEWx0W?=
 =?us-ascii?Q?oeXA4QwVYswQM0ZAZkqd5ixMUfk2QrKvDDEJPvSVp9I41IvQ4TA8KdH2WwLP?=
 =?us-ascii?Q?IkAWElNVQ+bkinlVfpMkhSw2EtODd7t9m2ait10vuBlQ0Bn5lIFz37EjPYF0?=
 =?us-ascii?Q?1zToHFFVGdmM0OIerY88Ib323dewLFvyO6d8sV93ALqLg+ael//P1ddFisc9?=
 =?us-ascii?Q?LmbZk7Mhuq4n+qXlAKi1AQvvUGNkoQovy4vzHYwrnQOIppMHmV8O4saVGRuQ?=
 =?us-ascii?Q?8s81csJrMoNdVsMFDikmjo0jSQgdBy7k1FsGfL178XPcG/KhRSBPR4CgW8r+?=
 =?us-ascii?Q?ea5EH1QJhv74u0o2HM/sN3+qEF8RWdXEqHNUf7UTPOtOQEPVLRui1qtV9x49?=
 =?us-ascii?Q?Ato/wHHWlg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: P2+9cTDTvB6HeQ/0oiFnc2sJAsms33qpkrxMZAvxDbxUsfvzPRRWHIDZMc/xpDcz3XPbl/4P5sMfPynSyag24+hG9EAhLyE8Yp4B06GMDm9Mn3x3/yBjNKHct2vCkiWniPUSSdgvOJ6eCuNmwoF8FvWEYywggkH5z5N6QypTWDSNHzTX85gFMS/Mi5bsvC/P4SqmI5dUHMpEo2/Vr85ro0pEjPv0zX4EzUZk95NQYIkb2fifMD2NwL6cepHrLeUGZnSn6/BgV4JcN028c8/Cgmj4IV6uXo4/xw5IRXyFYdmODVa9pH4AVzGg57DrYt1mN8jYwRDpRHuk7y2fg5dNZQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a64ce81-8ee3-48e6-3495-08df573576ff
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 03:18:45.0413
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eQqleJ/+qlXr23vDckbnqwfVnQ/rUZ5ocv6M9uaTNSDZsnuKdIYugIxe/RUruBohf74VMm+GZWz4Ujbu/25aow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF37792A6D2
X-OriginatorOrg: intel.com

> From: Nicolin Chen <nicolinc@nvidia.com>
> Sent: Thursday, December 10, 2026 2:41 AM
>=20
> On Wed, Dec 09, 2026 at 06:00:21AM +0000, Tian, Kevin wrote:
> > > From: Nicolin Chen <nicolinc@nvidia.com>
> > > Sent: Tuesday, December 1, 2026 3:34 PM
> > >
> > > Inside a confidential VM the HW controls how the DMA translation work=
s.
> It
> >
> > which HW?
>=20
> Hmm, it's just the confidential HW. I think it's quite clear by
> reading through the entire paragraph?
>=20
>  "The state of this HW control varies ..."
>  "It reflects the current HW configuration ..."
>  "True, if the HW allows the device to DMA ..."

HW is too broad. Can we just use pIOMMU (though there may be more HW
pieces involved in root port) given the latter part is about DMA translatio=
n?

> > > + * @private: whether the device can DMA to private memory
> > > + *
> > > + * Called when a device is known to be able to DMA to private memory=
.
> > > + * For architected CPU integrated devices their kernel drivers will
> >
> > still no idea what 'architected' implies here and why CPU integrated
> > devices are special here.
> >
> > > + * self-accept using a driver specific validation. Other devices wil=
l
> > > + * have a userspace managed process.
> >
> > 'userspace managed process' is vague.
> >
> > > + *
> > > + * DMA mapping must not be active when this flag is changed. For CPU
> > > + * integrated devices the driver should self accept early during pro=
be
> > > + * after validation. Other devices have this flag set automatically
> > > + * before probing.
> >
> > does 'other' include *non-architected* CPU integrated devices?
>=20
> I reworded to:
>=20
>  * Called when a device is known to be able to DMA to the private memory.=
 A
> CPU
>  * integrated device, such as the IOMMU itself, does not go through an
> IOMMU for
>  * its own DMA. Its kernel driver will self-accept with a driver specific=
 check.
>  * Every other device, like a TDISP PCIe device, must be accepted into T=
=3D1.
>  *
>  * DMA mapping must not be active when this flag is changed. So the drive=
r
> of a
>  * CPU integrated device should self-accept early during probe, after the
> check.
>  * The driver of any other device never sets it. Once such a device is ac=
cepted
>  * into T=3D1, the core sets this flag for it before its driver probes.
>=20

I think we really need to find a better name for CPU integrated device. The=
re
are many devices integrated in CPU going through IOMMU.
