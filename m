Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796958769;
	b=ZdKsqmAaBq3IrndCqSbc7k2f9kPVzDF5gjA9upBr0Sh2mRVcFwORBMXWa32xZsM1S9r8
	 +CSaE/UldYS9ABvRiIrx8vVd3iqaZwsxYSCEwn9CU0h2c7eMRKNx05gfQ7hqWgbJ53WbQ
	 2IfXg4zMFL5x/nLK3ZiowfcJ61mtdeoaM1L7B3lwu33G4374aiVwn8l8ieUf0oIvwswp2
	 TB2MgOpUUNwUT+a1AdswWD5uaQx0XqscGuSO3v/drW8dT8ARP275ORneY75zSbojeAhpd
	 3TAKvMGzaXjn6rzb08XISSiOFvFYlCsRrBVHtSloCfJBjegYL5Rx59+wm0XCYEkj8yA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958769;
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
	bh=2R6SYqLJcMWD0CBwn118JnyZmhAR29Y9rTasIR/V8Cs=;
	b=qgcbwWbvqdQliP/JJCVTq5gsoPkBg9rz5Uq4dekK8Zaha0kTtrbQ0Zil3aZfomco82CQ
	 OsWZEKLDLY/7JSOo4Dmo5XgIVFEI/+fGk6Oq9VMhsNhE64DN6HZLNIMfwsm1x+T7crtrw
	 FhXtMAT4Rehyz/plBxSYN0yec1ZGlVWr3748YD9PffkQ4s4aLWh7525stuW458tiKN5GF
	 MrsVwg/P0oSoEZGcu+I6Bd08Mlp6O82MVGg2WJUShcRb+uGpzqYznWOZ/P3vx8fmeppub
	 dvNR5FycNiI7E2cPqGq/cVBsP5Gyh/h75kcZgvf0e7s7AGDImeEdPPwlKyoR6S76IFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cT+bV0eJ;
	arc=fail smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652D8606A31D;
	Fri, 11 Dec 2026 03:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 652D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cT+bV0eJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796958769; x=1828494769;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=2R6SYqLJcMWD0CBwn118JnyZmhAR29Y9rTasIR/V8Cs=;
  b=cT+bV0eJ1rw1MCSK2gLboH6MxCQZemvCyt34DqhUArxKauX/hX2XiN3Q
   YyVWwS4t+VyYxyVTcly19fXTBFRzknvYSG+tKfh7viCNWcp34aH2GTrRJ
   PxXoyV6fbTjq+RZiughm2KrUVUgt3KO4sihcGdPCTlkKd9UgxnFPcw77v
   LqTtgx0ObpeYgCtoSpub7Zp1U1nRYENs/BXnVj82ttSxoa31K93VQAEj/
   mZCcdEisS2E/BSdr9X12uaXfyovb9Dth4X1BaSD9Afga1Aa41oUrWJJzP
   jhQZnob3OJMrllfxqsF0Qm3NNhOqSajNwHTUuA9bWZbSf6tjpElyDf/Id
   A==;
X-CSE-ConnectionGUID: nb1YjU9XSVe+fKh4PitqsA==
X-CSE-MsgGUID: GGu3VHX3RwOZN/b4GOeDew==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="732716"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="732716"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:12:49 -0800
X-CSE-ConnectionGUID: K9eaDRulRpquOM3SKTMzjg==
X-CSE-MsgGUID: 45EWn2XhQVCOIKFgcBC9nA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15872631"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:12:48 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:12:47 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:12:47 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.45) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:12:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ASK/I5xQG4egzO8w8jylYlm/S2mfVcwovOJK7L6am48K/qTc6ViNJA6apat8Ik3ZRDtDBUWAFaGBp7NMiSjvIg0ZtKsCkg/IR3oB0mZ3ly+UsMK85VVm5/J2Uoe6AXGBfJ4c11OM7cdwDY4WRIvM8wljRegvsEssEOqLDRqp5lKsv0kO6yJ1LWK4Z6w4UmI53ShnfFkAr/HKba+IDDlpbn0udi7bleB9ga1BF+27eaiRR2OVMzxFI/UdXcX2ThNvt0km4CpVIoWLcuEC1+7fxrOv0NmwWTJjGBnBrNFAUC/A2DCgVtT1yuAQikufG8hkDJUMLg18vfAc8KTFArNDaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2R6SYqLJcMWD0CBwn118JnyZmhAR29Y9rTasIR/V8Cs=;
 b=UV5BC/UeBGF/tqwrLKiRFe9I7AGUPuBLlqsgBuBhFk3VETOPZNOGV6rIkD1PeL6xoVqQXoXucvViFLIVezZmV+WBSyJ8J+jkZ/Cu71tiEpgOgPDYHCn6Mf38Gygah2kllYn+KMzvKStOpcrsdkkOGkbUslkj1ZfTVxadsIY4zzsJ8PgcaaStj83yFYJW0l46Hs1FkrUmEcu1PULXUeVCsYuDR0fGJ4a8e1TQvBAEy0yOS36TSFPp+l9qm0vAxJYpGLafed1B2qorAypwpumucQ/HIR7x3M+y3MU9O3Ue7IXXXf87owz2UdddL/L4gTq598l4ZFlYQ75eU77L11ICJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SJ5PPF37792A6D2.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::820) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 03:12:44 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 03:12:44 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Nicolin Chen <nicolinc@nvidia.com>, Jason Gunthorpe <jgg@nvidia.com>
CC: "joro@8bytes.org" <joro@8bytes.org>, Will Deacon <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "rafael@kernel.org"
	<rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold
	<johan@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>, Mark Rutland
	<mark.rutland@arm.com>, Pranjal Shrivastava <praan@google.com>, Mostafa Saleh
	<smostafa@google.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "driver-core@lists.linux.dev"
	<driver-core@lists.linux.dev>, Sonang Patel <sonangp@nvidia.com>, "Ankit
 Agrawal" <ankita@nvidia.com>, "shameerali.kolothum.thodi@huawei.com"
	<shameerali.kolothum.thodi@huawei.com>
Subject: RE: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm VSMMU
 (Part-1)
Thread-Topic: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm
 VSMMU (Part-1)
Thread-Index: AQHdgWZyjnnaDQ3bmEKIjJYHPnCAordUOvOwgACNwICAAFhoAIACFnPA
Date: Fri, 11 Dec 2026 03:12:44 +0000
Message-ID: <CO1PR11MB48353156D0F827ACE240F21F8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com> <axmpUpcg4rJB+oKJ@nvidia.com>
In-Reply-To: <axmpUpcg4rJB+oKJ@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SJ5PPF37792A6D2:EE_
x-ms-office365-filtering-correlation-id: 4ea7a929-e2f7-44fe-545b-08df57349fe5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|38070700021|22082099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|10067099003|18002099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: AyYLMoRHUYrtqZnyTARh6rJaeKMqJKFZ3fMLuGgXtb1AhrCn7BDyJvSGRSZEmgDm7Cn4oaN/gbAGHxx/TSiRD0soOlErAKT6FxwUiJufK+3tvmj62epIiRVOXB8Au4nYAN8De7ASVqcwM0PP/Awk/iJKHwUmRDIqUmI5V29r/KgQK4vIIIvcwdDG+mRBAvpe7+bnhlEo5vR5lN/9/r1GNYljVF6JCtj2L8BmHgx+KfjzDLyCUD1RV4tRDhDS/lyIXFwsXW7eD8MWtkC+8rjkUTzDeaIBUgSa3V3JHb2qH6eBlD28DbY90YRC/LkUOOcJ/lrN16lSOGMq/Klo7EMqz+9XDWJIil8JyCOdktdBLNoWqBkl0NUL5H9yEBmEpBL1JNaZjILRwN6djYI5G8ethZ5DesuEjRgNDpSWyxubkve2H3Y63Ff7umNUVEpBKu4txJFkqE8l8VY6h1Y11vdikfZPi18hPzP3ruCSf3u1DQeq5BzsC4sflTMZsm9baHK/3rbhv1a4cF3Xq1fqrvMmoeOy6o7xB+Yn6XSLfHj2CQanSxSkWwcdNdcaT4gVcosaSVVuwNvCAvtSZteVJNQ2ucFCdeOrvfckUgRUDeWnWIibyV8kC8LdIjeSU2++HWhc77bx/hu7Qhx4Dtg2jvLpRiTACVBnI9UyojAAy+2E0tNgc2KbgmbbD7QcUJGpMC7JK+kMeAk6fuCLNp+JnNa8aEbYouU5ObRtKitZMIp/Sdk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(38070700021)(22082099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(10067099003)(18002099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?XWv4sK6R1mjER0YcUvcndQkDGglF4HYAam3GYqNjP0S11TpfHy+Xy9sgMBru?=
 =?us-ascii?Q?n7Ghc8Xxi9V4ETr8mhxiXLVxVIpiNq+M3jjYA+wyTqN8Un+VJvbm44sBDFEx?=
 =?us-ascii?Q?MDhqE1ybSzRjckTzllwdj2UHjhi0xFLvzz5jXd2/bjnuX7g23D0YGzPcIt7k?=
 =?us-ascii?Q?ToerIyWv9Tbb/4b3MQU1d1KefeRfGrEwXNe5aK1zfkthWRId7kgF9anT/gYS?=
 =?us-ascii?Q?g4jAXRNaVWnMHnbBPakDd/r5FvBl+XRCe3o1BXDX6fnEAOvebXzNBopPBLOa?=
 =?us-ascii?Q?V8/LeU7qqrHcwo6vyjgWupWQIZiwtpPahraYCB/rINgfsMHlK2bUslFU+oX3?=
 =?us-ascii?Q?GPjbvzjdxsjYnbeIYelIPkPABtwioUUudEa9Y1lVgXPx2U92WFqY9HhCpnLY?=
 =?us-ascii?Q?B+9w/ZoWrQgR4UWkylry6N4JXLD0DoYWPEzXplu0NsQ33KhmuxIJ/MdVwyGf?=
 =?us-ascii?Q?sGlPDS1TNeFuWpaIAFORql8z/peWA4GpRZDgws3s4W18UPvnJrNZqf9HsQ5g?=
 =?us-ascii?Q?pX35nUBX2PeSpmucYmQuppx8boPzTn9Nfe5MZrxX3YpSPaZ00JK3M4pH6lal?=
 =?us-ascii?Q?h4qh4LaQcw6JQ1a71MjebuqMn5/Tc+CqXUDm1xZcz5gNOk8D2/86cJHrPw5D?=
 =?us-ascii?Q?7WX+/IQC+GmiA0mdEbEKVJSkZ2m9zTV/rAyIex8RRIjEmHuOPY1vr82+xdg4?=
 =?us-ascii?Q?48fSnoKZWB0zLPHzPnNY+wuQaFIm25kDo366EPeGV1/34RmqHAwONGfnePyi?=
 =?us-ascii?Q?2uBN/haYmTihgy8LWnt2zt2O5Vedh8HMeRHwtyfaIy+RIRZqV4SkihxiEh4I?=
 =?us-ascii?Q?7trPLg9X95yq+8YOk6h6J+1Qvm93CEVQ/fiaNIX+XoaFLnI8YyjdRE43c+np?=
 =?us-ascii?Q?yw/iBhB3pnoN2p6ZEkuk8eKwr/z5DKQCYwKVnmDwVlwDI8JRBP89Y1HMQl6k?=
 =?us-ascii?Q?rxHssctjoT5odE0BBcQvG5+wf1Lkt0c8PW4YWISLJZt2FXr/y7cMvfY+nuSm?=
 =?us-ascii?Q?2uVFFXBtKya74QhjZS8eD7GNbFaaboF71fKeZ2KhAXJ1Um3OWj/n+Qki8uyQ?=
 =?us-ascii?Q?gYdUKp5vIy36fNbUqkkxaGzs7wGdl4/QS0u5CUOQ0FLjZjTkYTg9b3PasMkE?=
 =?us-ascii?Q?gl66iBfSzyyaMy1kt5W0yVTAZ6iWvRrBID992+3QdkzSdZdezwKtCptESMTw?=
 =?us-ascii?Q?ov9DFAXLrkppMYCbu0z2+RPwkPGJZqmPaGQKV3bHadXFqKJUBW5YS0p1UNvI?=
 =?us-ascii?Q?f1HomtUvu5TlnT4G6Ih0a2Ai7lqo8d/n5yLxVynexOG6mPrH0ss1O2OZYI3g?=
 =?us-ascii?Q?fqBXjIhqJTXESxujHU1kNSXBVQxdmdsowGzOsZPnektpJOHg1MzEAOr6W/gs?=
 =?us-ascii?Q?X876LkX7mJbDRiehkGcGV9TBOatY3EnvEYAbGJLrc1L+RP5vvlIgRJvSJLw9?=
 =?us-ascii?Q?f5v0qed4RLAx5QRaf4a3s/f89tCZCHaF5ndsSIJv0PzX77cG4U4C8RK551ID?=
 =?us-ascii?Q?5lJNRX8HftDu3MOCC2rmMYdb/G0Mdmp57OKYFKIBS2lPt0Yno2Kt2LIQO/sU?=
 =?us-ascii?Q?CCO6bPRSRVe7+/jAw7aB1++VZ1yISdig5unmZ1ko8nefNDu/eShHM9SjzJdc?=
 =?us-ascii?Q?M5IbAahvnaaaSNbD4Mtv0okbIZbmovn1vY5rEbO9Wp31FF5n1nJM3MPvnZIx?=
 =?us-ascii?Q?YsBuhFno2S2/qFQ5Sx3thUvth+QlbIBd1t7n3y72L24PkJA89JzFl+7cHHKI?=
 =?us-ascii?Q?gwc/YWFSVg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: cnqSAU91t04Q3ittStUfgY5HmLrm/b0lO8jYa/nEDerebtCubrNLT9iUa3Yjh7u4JYu02qPGHURFkfFjzm5mr2zwrw4yYj73/iT6dmWyHHlRS2PJvkG5GvcnCGPwXQRryV4xQRI2oC6IUbfKWNOze3HWvUL493Nwy0ZbdlUD5EFxIEdQFbzHrWsbgu3zd++dPR2mLM8pZt4igYhlFbMYp/aejfda9aZL4NmINkLmYbkhr+8klNE0Q5LDMJJSjc1qCi5lI09Acyf5Mrkn5XFIQxOmMymOXuJoM3CVc4+HHEVYjTJP3SJiD35KphD8Htt3R+ggM5kMJPQURwe5Xcyg7g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ea7a929-e2f7-44fe-545b-08df57349fe5
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 03:12:44.1966
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hV1o4nKG2VRwmoO3LJb2ReQKxiidtaNkHJ/Qz0wwRN75EZaRWaq62EDjl8VCDAuIuN/ycXOpps18Cnq5oYUAlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF37792A6D2
X-OriginatorOrg: intel.com

> From: Nicolin Chen <nicolinc@nvidia.com>
> Sent: Thursday, December 10, 2026 3:18 AM
>=20
> On Wed, Dec 09, 2026 at 10:01:13AM -0400, Jason Gunthorpe wrote:
> > On Wed, Dec 09, 2026 at 05:47:39AM +0000, Tian, Kevin wrote:
> [...]
> > Provide a way to probe a vIOMMU, understand what its T=3Dx translation
> > is, and then handle cases where the DMA API is not using that same
> > translation space.
>=20
> I took the entire writing. Thanks!
>=20
> > [Nicolin it would be nice to generalize the code along these lines and
> > make it so a VIOMMU that is T=3D0 works correctly if the DMA API is in
> > T=3D1. This series only handles the reverse..]
>=20
> I somehow recall that we didn't plan to support a non-confidential
> vIOMMU in a realm VM. But it seems that we changed the direction?
>=20
> Anyway. I think this would be a part-2 work. I'll add to the cover
> letter in the "Future work" session:
>=20
> Part 2 will also generalize the bypass, so that a T=3D0 vIOMMU is bypasse=
d
> when the DMA API of a device is in T=3D1.
>=20

what about preventing transition to T=3D1 when the device is behind a
T=3D0 vIOMMU?
