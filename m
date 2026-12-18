Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580717;
	b=Iiazhw1s7/QrF1+ZX9qWIBJoG9/Q9ED3p1dqGK9jJmwyY6bztVOfDrtaVAEgir+TjLmh
	 Is5FNeABim8bFR4t2Z7MlQfbX9sBnWGz5ldo2VeCTy8c/i4cxhxR+8P9AIIaEOA6Ljao5
	 t/PMh1OHRbY8nJFQB99my2ALQWQr8gF9yni5SmxIHtJ6Q7RThOUWiFyjqsNEi/ey+5xcw
	 CEEm7smiqt2bVudxD6rXqsw7oW/8L9O0u76l6r+/gA9FWH+uSe1p4QGObjcDTDpcS4itk
	 +2+Q3RIDM/zP21D4HQD30PakyssS4NXszNnD8Ne+kAXid6qVjQ8OCumZzQHb73CjGWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580717;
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
	bh=cDIsGNn4UVphTyz/Hy7TYMZY+vXu2ESBgAY8JsKaT7c=;
	b=j8Z3jb10P9QbapgQ1HXdug4Znd18Ek9PV0lrIaCA3ECvtH1N6FMtAt+r8N4j0eE6NG05
	 IaQ3HaJWtLH5pLSruoVBcN5HODVaMDbhWBp0koWB3v26ckz9kvXxs562YGO9mzBHFgDvw
	 rO4PCieMVlw6xbXVHoHYC34ukI++2k5biwvlwiyCij+cFG7wK5Ww3ctJZQVVKX7Y9ExtS
	 SVwg1VerAd/ZpCYrDA0rfW2MCXLSLUWrpx9WcdD1pblwkkTXIYWOPwkQyUvTLrI4wjx+y
	 0WaWaZHrunibojnlOJuFqgkQW66oPd1ww02as1zXyj2LAVCIDp4cNFsyO2/93d/NsCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ezZDTY1y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72383606A32E;
	Fri, 18 Dec 2026 07:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72383606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ezZDTY1y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797580718; x=1829116718;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=cDIsGNn4UVphTyz/Hy7TYMZY+vXu2ESBgAY8JsKaT7c=;
  b=ezZDTY1yLPZqkw2uZ48btyR+FdcOLLuM3uHAGJmZ8FTeqrSSXvV+mscm
   EHSb5fiflHIhBpp45uk/eVzw6WGpWG16QWIcRc4/R1S4M8CAqaiPqY+eG
   zcpkqXaZ237Armm5KK3FOHP/EoBDDRLyzw4Lb885NifDXic/4y4f0MRov
   5rXH1OE3rgkVUPB3WOSkvhDdmCuCIXnmQc3xyRXG4uxHzGkCHjhKvZb8g
   hxviOZzt84FyPeKc1Id8gBmbDgLIKHdNLZ5M/LM6G79m6oy/Fey0pRuAL
   iyryaTN0aEzXXL/zEZKjGGzsaeYdvWrKTBf3Y0Lg47wzDitzx70cPeXvK
   A==;
X-CSE-ConnectionGUID: mjJMBhSqT3mZhImFg9TDYw==
X-CSE-MsgGUID: gOmz4tqBTu6IAHGTrXMbCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6748594"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6748594"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:58:37 -0800
X-CSE-ConnectionGUID: maKPLYt+Sj2MnGyBj6LCOg==
X-CSE-MsgGUID: RFBnxd22S5eYwW5m3mSWkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17858900"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:58:37 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:58:35 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 23:58:35 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.27) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:58:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wSKR7URIJenstGevchUtwPGIVFxkEbODMGwhMJzk0fCucyJ9o0SnIXYROVq7u3MYQP0jmEPD/ZiJ6KfaQIVddTQfHvblmbFA4TXfColWnn6wxdC4JYO3UxdwA6ktCP1rKIt5Vazs8filPYIgTiZ45rffJun+ilmLADUt1Fg58Sk1bN9MZ3p7ei1d2/WQaC8RD7NMkZ43WqQXJannN1KjQiPfLd877Xmwc188WInDlbjeZUSrjQcyTYhpN17s/cGSSBBL+krxUDFw+hEGIHqE6ZYqOP7bdMAh1wARUFF6zYqumHAByavkEcJr1HZAT7F/WfhpEiaMTXGVPXfKuL70Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cDIsGNn4UVphTyz/Hy7TYMZY+vXu2ESBgAY8JsKaT7c=;
 b=wOeVj26Bsz8ZIDwLGOctmW7cctGJKpBs8f8Rb0SAVK2G/CcTmRQGl2LPtri8xMNMBEM7RgmkaI9kT6Pd2p/a18wDAF1ufCvIXeCCn6LIpZV33KDDGDRoFUR7Ufj0MQMTBSWGUaR8JFy18nN68pHVEIiwULDHXu4As4eEq246ZBa3g17GmUHGSrTJEEFzVSe0/m4LGM6/5XB3qW+C+ozHXLw1e3i+4bFbpmcJP05miHOg/6Xctm8d+zrqcxwqXuKlXaaRG6dHMKyx+BE+qeeJfogO7kf+P4axtVJoa1ftfJZFaBr/L7jpP0CWePKQwjOnoOn9A1x3HkON5RfvCdfnsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB4844.namprd11.prod.outlook.com (2603:10b6:806:f9::6)
 by SN7PR11MB6654.namprd11.prod.outlook.com (2603:10b6:806:262::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 07:58:33 +0000
Received: from SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb]) by SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 07:58:33 +0000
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
Subject: RE: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
Thread-Topic: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
Thread-Index: AQHdifA6uMC+GhdPn0md+KncLdCrKLdidMSA
Date: Fri, 18 Dec 2026 07:58:33 +0000
Message-ID: <SA2PR11MB48447BB0FA15A2B3151E52CE8C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-4-baolu.lu@linux.intel.com>
In-Reply-To: <20261212035940.504658-4-baolu.lu@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB4844:EE_|SN7PR11MB6654:EE_
x-ms-office365-filtering-correlation-id: bc7795b2-401a-47de-9b69-08df5cdcb678
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|11063799006|56012099006|4143699003|6133799003|38070700021|22082099003|18002099003|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: fRFbWMfmEQiRjwtki2lxIefE3iYAB6ZPzlai5h5qfdcdPGPJgqDGqU2a6eozdT6EHnZanSttms4iQxTNw8LppODbsSCwOZPbRmSM1bTHOOuh5KzWmoX75bi692Apul3tpk6NfOnr8AUtbsHa4XV8q9prs6OxmgfmjdlIJ2jF3751hB2f0Hrqf/zKmarr2bPU0/Y9RNKZyRsiuXm1jd2RhpC3WgT6Oa/1slz6UkOCWG6OQjrjDrYpxPvcZ+OwgiGzwRsZmuX2SzkOKMlInAwL4C0TmPa4c9829FObm2PL9vh/YZpmsfpTG/a3BC1XpSMY71JWpMrjVacz2Fx3laoeqrngQCsZhZ/ECnsB/ezBGRgLJbZN1nxBLpAfVdEpc3cwZu1Yc9tTYyv/ImwrGkiyB2QetDzaU7UrVjgDvalkMGCrUC26ibwXtKUs6pfrxn1IKPwfnhuRajBpOaEp4xeH8abZqrYLELk4SPLFFW6okoz80O5j7c4FPblZ4Z4gyGk66PhlOZaMqmVFkJCL6NSOrbue1txi6ldb1Qx8TR+F1RQbUQ9O6xemTPApeohNRNFLm67XUe1441yM16sSzkzA0NBKpxhxIuTeWshZhc1grICC51cxI1+q/RBZrS0tAYzDxo1cgQbgb4WRlqjb44FsXVE+bU+0alQMZHufW6/FMDB6Y49hmXpAPLWUNS3Dp4uoFTHqchQj8Yi4rhNH9vLj21naghEjRY1oDkoL+Wa05Ik=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB4844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(11063799006)(56012099006)(4143699003)(6133799003)(38070700021)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?CtSV+W4ARcB3iC5A3kAXmNaunVp27v4J3bFj8Ag/S9rZQl4GlHmq+qUW7v9Z?=
 =?us-ascii?Q?2hcdZBrBQk4gXJUV5bx5zRWkbzTfWjGHtLSMJDG7uKJe+tJXtt8TF7swAZuq?=
 =?us-ascii?Q?nBLBzjLW6BB7p6BgCoaMIxc5j+4CS1KSQjaCEMyiPylagFowT38EDgRwId0T?=
 =?us-ascii?Q?R2prt5JGl+4afew7Dg33UHlB2UtSIoqfLJ+Jp8Eq+28eAYmY2C6/B0T6KArf?=
 =?us-ascii?Q?vUFBoh0G+PvPRlWCtkYRWkTJcfA9/4xMtuXeHQuCcWSeBGimiSbM/SJV9Hbe?=
 =?us-ascii?Q?EuhdNTxG5RLA9sQxE4wQ4CoN0uBMFiDzdV+gna1wiO5iMaXAr+d3CmgmQyJQ?=
 =?us-ascii?Q?3pYgmKz0Xm0lLj9bvpzI6fa/i+8sKoW6ZagBGy5/SHTQQMvqBlCzdnXOX7il?=
 =?us-ascii?Q?xQ/MQlQUHLwoGvgbogP3bzYjXJ0Dy/rN4ONqoeEuYzOF/1alwGx+3X5j/LE4?=
 =?us-ascii?Q?ZyVP+jMR5AxBWA6CwEder3/iiR0wQ7Okc/4kxSwMDSzyu3rwV3Lcw3sq+UNl?=
 =?us-ascii?Q?ua2BeUnwgVICnopzSdl3db58fedTCV4/ZsqJcbY1Vxwxw70E8g0yPxbeVM/B?=
 =?us-ascii?Q?MCNEYJw0QdGNmvJ1L9Z7eyoxpVTXKCFik4Vx9yLPMXCHo4Jh0nsvXmJTLkGC?=
 =?us-ascii?Q?wm799itPY9/JPrLaEdq0M0g2kayrRiqDF41R1hVqc89khi0NPW7HOWyMpyFx?=
 =?us-ascii?Q?tmAyaH+tVi2M/O9pLWSxo+B0IWFttVcMx1o8aPly6R8h9PZoYZaRz1zkIgCd?=
 =?us-ascii?Q?UFpvFAS4I1YObbF1h3RPML1SXdanyxqrqoA8EjY1RExtjIRGXt6FZoqs34UZ?=
 =?us-ascii?Q?laxm5eIB6VfYKtuhzIMXfxfUPnvCPHfVm5G4pC2kQHjY7xh+m5B64/DZthiD?=
 =?us-ascii?Q?OiZTGLxwaNQel/nzJcbY4ACC9qBd74QcsaVVMvMb9h3b+H95ofNVvJFFX6jY?=
 =?us-ascii?Q?0DaptqxdJrmDpyNMQ9Y6FhcsK86Oy2USnVjiDILr79McWXdbAwthij+JD0qF?=
 =?us-ascii?Q?jeOh9EnTP/4jGC9nkHVBEnvSxrrOtTbe2XnnqUz2nmVesKEU1onIXBUwnDLG?=
 =?us-ascii?Q?XNAlA2nf2Q2z/+EXxAh5YXTkYeH/S0aPc5VLGKRVWUBOb9Y44EQ7nJj0qKch?=
 =?us-ascii?Q?apvZ1Zsx8/lT3O1G6UDXE+t6lfD5UJ6oWa2YoWgEuZlK4Qh88Lj4hNCO2CDS?=
 =?us-ascii?Q?6cvo1Pkj942ltftyT2PqyYSSWGmoiq/lrSUNnQQCma+Wfl2NX3NtH5JNYi+j?=
 =?us-ascii?Q?9b796T1VfqcC+rnBlEBGrZk/7EHYaNJjhv7bU3830Zv6GlYG56c7DQkBHYzC?=
 =?us-ascii?Q?AYTadMOzPDKCj1xKtqrup5t0pl9VcOqG33t6C2HnMbyidtti4EEOD53A/gw0?=
 =?us-ascii?Q?jnKjA0/SdvQbVsjaH2HGlFsPX74kbYoZGBtCi5Tk29ow5S07skSao7rh8JKv?=
 =?us-ascii?Q?W7m+K1UDB4MtbhNfVnsl47iw3CWd04kbM3sY54Mn/9NBdtvuqRPUH2pF3ZJo?=
 =?us-ascii?Q?L2GgdFalhQp/aIFnhA3QNWOuGyvFh0XR0fhRS3Vg/zzVjt1jUVc5c6ePd7DY?=
 =?us-ascii?Q?NQv3WCsZFORyYzp8Iuefm+UeAsGbJJxIum7TieKozSLF7skr88BRyWE3NWPT?=
 =?us-ascii?Q?RuCadLI0MEuRKMjN5LVKoTCtOuanJ7HIam7pOZLNNkmJHiINeoJ0mlNGo8Ws?=
 =?us-ascii?Q?7y7FuefmJZbBYQH3gJ5vSAhOyiyi3Uj5EE0CexuYomZioWO1gkGlG4HPicxB?=
 =?us-ascii?Q?H5a0biDnYw=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: GskQB7c2yEIt4bq+/zEAC0zQ0mu+snQonuFb/oSAK8zA2w/Kea+FiP+QECk6NV+OIEkLkgfi43B5Rr9QHgZkor9O1fcvedR1w5yNi2Ce7QrgngaABxFBVnrULN81hfr7tTdWZ4rAxLDomB6jEW/meqs+rLm1N3aE7UbWJDl/rMs5AuRLF2f7vIF+ZMFmUragmhE8pn+S57bFzduGGNlqQKzgKl25u4QK49wLfA5lNZSGoGjRme7hVkqTZ2xGKKPQyPvl1UxCQLRu52HpLBSjAAOkSKj+Nd8rkG4a+DoQSwYBCmKtDH9CMxLlhUwY/BtZPzEL8v4Hbx5up5LwGNCnWg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc7795b2-401a-47de-9b69-08df5cdcb678
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 07:58:33.3750
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7ia3pf4uehxdFdLxuItZ32x2QxorZDud52Lq9/W3uEpt3EYHNAcxM3zeLI3pU49rwFiNjR01hfHOpSCNuYWCHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6654
X-OriginatorOrg: intel.com

> From: Lu Baolu <baolu.lu@linux.intel.com>
> Sent: Saturday, December 12, 2026 12:00 PM
>=20
> TDH.IOMMU.SETUP prepares the I/O stack for both link encryption and
> trusted DMA. As part of this, it initializes the IOMMU's trusted DMA
> resources, including a trusted invalidation queue.
> The host supplies the queue buffers and per-IOMMU metadata pages
> through
> an IOMMU_MT parameter page.

this reads like the queue buffers are global while metadata is per-IOMMU?
=20
> +
> +	/*
> +	 * Retry only on TDX_INTERRUPTED_RESUMABLE, which guarantees
> forward
> +	 * progress and leaves all registers but RAX unchanged. Other errors,
> +	 * including TDX_OPERAND_BUSY, are returned to the caller.
> +	 */
> +	do {
> +		ret =3D seamcall_ret(TDH_IOMMU_SETUP, &args);
> +	} while (ret =3D=3D TDX_INTERRUPTED_RESUMABLE);
> +
> +	if (ret)
> +		return ret;
> +

the public spec says that the VMM **must** retry for both errors:

"
IOMMU and Root Ports hardware configuration can be time consuming. The
function may return TDX_INTERRUPTED_RESUMABLE. In this case the VMM
must repeat TDH.IOMMU.SETUP call while TDX_INTERRUPTED_RESUMABLE/
TDX_OPERAND_BUSY are returned.
"

Can you confirm which is correct, the spec or the code?

in patch 6:

+	r =3D tdh_iommu_setup(params->reg_base_addr, mt_param, &tiommu->tdx_iommu=
_id);
+	if (r) {
+		dmar_tdx_release(params);

is there guarantee that the metadate pages are not accessed by the TDX modu=
le
upon a BUSY error? it may be partially initialized...
