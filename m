Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581020;
	b=VtTmtkP64zMYbrDGe32JZU8015Dp5ZK2P2dYC6UTrBpPyphZ9yoqkGFQvsTaFMLYSxeW
	 J1TqVe4vPdndr3rK6RAy4lqOc8Wfc8d4gfREFJjMj2mPuk6GA/LECa3im3J9hLQTaZpYO
	 GNZgsWIxQzjR1+uSjdnFp4CncMwH6bGBmFk0HKIuTWahFQz4ali5G+52Zc43lymeuDzWO
	 KV/ZPeBcN6T+wJqKcWFlAINT2iV/KwOl7GSfBUhuLbtOgBOVd1hU2ZL3BC6IO8BTWdJsC
	 cxqO24dQVdEXER3jPlYt9TEWaThSxcz2/7+IatfCzNvfRA3SN39qNZCuJ7n7xwQ5iNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581020;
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
	bh=OFDsG6tXyBSciWMgpRCEJEL7F0HqM6ehRY9mFXON0Ac=;
	b=ZoinkZVSaDxLkUOylltv4keunZhNYpi45RhZeXF1Ibd68WmQtXFKC7SMIlH0qfVosBfo
	 5n+LqYOFXaVtce7zbhP1szTZbR2Q8jloaxXCabH7l4tiPbALAovT52an+hhiCMnU+JwQL
	 iSSCaWX96Xuuz0RU/gKm0ypLtgamf9mmqBa1FAhcdzeoYClq2+eksEo52IkgfPe/mWnCU
	 lvCnEO3ZBhv6M9oRGnUGGnCU9Jg0qxedFwMy3+8ctv8Io7gHNdkCUxqz9kePJ8w2k1r4v
	 gePlF/Yq7SGQxS5yH2RrZN2EeH9sJpEoUIHz+++a4LZn2Rvlh04PsmbRSuZfY2yQSLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cjKyet6F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DD1606A339;
	Fri, 18 Dec 2026 08:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49DD1606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cjKyet6F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797581021; x=1829117021;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=OFDsG6tXyBSciWMgpRCEJEL7F0HqM6ehRY9mFXON0Ac=;
  b=cjKyet6FL+6AiRbUXqSrVXrZNuDrD7kdqmaLy1+WliahNuwHC/3NJHGD
   WlkAZkBg/DJ0KkFyDAZ9yltkHokjdNJFZ1VTIc6/tOlTYl13LC4T9oC4j
   qrBuhVKKub8B7Nou1YLAczSzElhYtQg2FElPqM70yHJrtPv/rn6z4LvDp
   0MjA0upwAc2r2CmYy+EDzwdb8hy+MR0TXgAjvn7xuDRnopPan3J8R7/Mk
   IbaysP4lnWKKvNrNXInxAhGee9fCzQWaUDEN/dKWsGyHpLkHzSlz4SV++
   7DFO3pa0nBPNpWsIKIA3MxKRJoCnC6s8wlRq05D4HcRpbn1d/XqLW36gs
   A==;
X-CSE-ConnectionGUID: RqRyL6EgSXedZ3nWAe7Rwg==
X-CSE-MsgGUID: mXrRjnXsQFq0VK738JPHKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6739661"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6739661"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:03:40 -0800
X-CSE-ConnectionGUID: I0c8a+brRBSM+DSbJPZq+w==
X-CSE-MsgGUID: U+yHBU9gQ9iLOSg67aSQAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17947149"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:03:40 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:03:33 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 00:03:33 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.41) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:02:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b5APMV8DbApKArusffZCulfDMTpvX24sPKLwBllvFo8hC4hAIoMcrtlEHPTzz4GEvB0v4kZyRuh21RQw5aN8IoFvnYvGNJVlfaDI99D26Qf+DlKSRcgeBVA9EDTsOFRrvhx2iQbvM+1e1XBnOAJQ0kDAMIVIRtHq/ZwPhsacNVjdQ8Nb1FLw2/PPC5OVUKRhGUEWqwEpX3e1YYIFxKv2MmXRts5+3OGKzMEgNc8CxMEdUXNge47n3Dnhg644A8sBTthwni+hoPeufx/xIhnblawjuetaQXwe46yZ6CXJ3GyDp6WQDxhv9MYzhwOOTX3l51T7SwJhrXiWxIzYhINV6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OFDsG6tXyBSciWMgpRCEJEL7F0HqM6ehRY9mFXON0Ac=;
 b=toO9unCA7ie+ifuN/pSusw/i1EmEnXxSPsPf2eJHd0KI9eD83igTrQqf+ePMjXJMtwpUKEW34kU6m9ZQ2dNNrnPcu/HI+DGn7nCBrCSQIkenWb3p9Oq3LRAur7ACvPtpaGQo9vGmH54yloz9i1ytByVroK4b1dWPtqnh5t8LLTIt1dPs5Zd1DKDC/VWj9waGrv4e+pSXJnBguwpxrrYXRZhaVpiEWemBYHslJnKO1AK81gvsJBSk+4H98q6DNeemw9a1J425DGqLtIRNj2NoWbr0TVMQqg7fDOIRzkvx1AxyHh5UhRf512Y83/CzuXzMSCDyCJOaVjYB4/G76U3LBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB4844.namprd11.prod.outlook.com (2603:10b6:806:f9::6)
 by SN7PR11MB6654.namprd11.prod.outlook.com (2603:10b6:806:262::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 08:02:17 +0000
Received: from SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb]) by SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 08:02:17 +0000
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
Subject: RE: [PATCH v4 4/6] x86/virt/tdx: Read global metadata for TDX Connect
Thread-Topic: [PATCH v4 4/6] x86/virt/tdx: Read global metadata for TDX
 Connect
Thread-Index: AQHdifA5Vrc7ql5+FEizTyYPNkU6x7did27Q
Date: Fri, 18 Dec 2026 08:02:17 +0000
Message-ID: <SA2PR11MB4844C0C6974F01E6947FAE298C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-5-baolu.lu@linux.intel.com>
In-Reply-To: <20261212035940.504658-5-baolu.lu@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB4844:EE_|SN7PR11MB6654:EE_
x-ms-office365-filtering-correlation-id: 05690fb6-b988-4bac-a91a-08df5cdd3bf0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|11063799006|56012099006|4143699003|6133799003|3023799007|38070700021|22082099003|18002099003|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: yAHbu2p5f3ixAlnvkDiWSpa1fsrrK6IkQ/E3OsGq0VOrDO2Ey62S3zYLZr4G3dxw7g7KXHPssLwMUPdH1KI4coOv/TZy+mGqTSvgvn7Z7RMInxQQIWkSxLVjf/7A3oTKShJpHdoG6MhFZ7nujQeouHfrN8OmB6sQmqmpBfGbNQBpTVBVljyDX6MfeJlrACTKCJNFkxhXNO11UCFx8zg4YeOXIKJL4yV+Dbf8Fw6jwtaZdmvjRINg3RSO6f42MPzykWMKLQyiFa9AQlxkMJ1jQwXZcNg+Yc3lI80hDIuvercgY+AbF8Fx/n1KvWPOxvARuK/qTTqtG9jXb/ygHVGs2SKx+lV/lwiMvPaRC7FO/rLWaNl/oE3ZIt3Rq28sAgNmOMXqYOUW1WrDnXFEkB12BcrtwzKHJyA2e1XfmSz9jKcqtEe6MukHtvEvp4V5OOwWhqKSZjT4Ci4qNBqM3YyhOFgi79tMPhobmk8MRjuS+xXM+Ra/aLg4vcl9ri3pICgugY2nV7gVkJImTg9H8dmC/b9I27tf+KjuS3ZvxaWhSQ8xoPtTjKc6Fb0wdWkUmm+YXd9igPOb0PkEScUr1K5J110YXgrZjFUft0dBTLLjIZQB6uYmTEkgAhCrwTxS4sxUimtKyZOj4NnoqPUxXOMgZVJZfT4/j052FTc8vS8cxEKOZ0YenK8QSSfkjtBvhVDAMyjoC7xwzwkh2um3XmKjHwDf4eL377yW0y8XABEHYac=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB4844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(11063799006)(56012099006)(4143699003)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?n5wQBXwEXGjpC77xaePAOt2c5rf+rqn/fKFxK6XTtdkNpausKlNHNt3fiGc+?=
 =?us-ascii?Q?+KIXAeJ30iAuXoXbnsW2EUuypLLFdFw8MsnlDtxy+k0VM1ertZCje9a+R8QV?=
 =?us-ascii?Q?1vTrUQgglmjmXVc70AFjE7nvS4BYRzkB0+FwEna6TbPDgul60ecZviv60Lqk?=
 =?us-ascii?Q?wqOB9QfTp7PYa6+4jqMW6LmumtalNLCTA3XB+A6AROtKjbUZf/0Ur5RB8sbb?=
 =?us-ascii?Q?7vPy79VA1UQyfaU6g1G7+nrByKMjghsnIOaejfz9okvgLM8wBg8vAZUZ9FFn?=
 =?us-ascii?Q?/CVrfj2m1cyudxHZG065g0Cjfd9lsC5MHdv0WvaMhzKQDXRmnpUwmOXAmO9S?=
 =?us-ascii?Q?wFpwgluHgXqVP1eptHFGuury9cVwTtRw4dn8l6VUJQHYEk8aLs/1aM6UIA4i?=
 =?us-ascii?Q?zvlgct+jZMTQOWTJqq2yjj6pK3mMwaFtRcEUFKkS/oxl6Mn+E3WWSeFlm04W?=
 =?us-ascii?Q?ck59w60TyafHGSUg8UqWQS9PtFD3rpAV/mITII++43wKspFyuCTAxksYU7Jl?=
 =?us-ascii?Q?TXWC0rnd9S2WRDmc+7d6YNmHueyzo2O1/WhB0p6RXwStlLnOeYcLMVFxbahC?=
 =?us-ascii?Q?UcCmb7OV75C6PVaHcfnvPWsC8g2RdLAYgE8FSnCYLwo5tBjLtW4xt94SRR3/?=
 =?us-ascii?Q?lwfkml84dMx+sja/LoDGluhSXSz3fxtxs+QypReQ54AK6YzEpXon1dZXIYqA?=
 =?us-ascii?Q?KT7UXEof3NH3E9ksEdwVNM//HU6TpSaFogTodmAf61br5529LLH/jcpgdODp?=
 =?us-ascii?Q?Ioorn8bwpUvutLBY6cMdPmA2Dv1AVRDZwCdKr3tOWygM1tc/2K+AatPmb/Zd?=
 =?us-ascii?Q?zbXJkWjZAtxtgcJJqpSLIM933+xFovXAvYLgAC9fu8HL6eOGU3OhjqHz2gJ1?=
 =?us-ascii?Q?oREs4rXKSP1MxQh+S+4YIIIUSlYIHnKtg1VkUshLsAetR3OeVVMtLEVwpy0n?=
 =?us-ascii?Q?xLvcVRvaFSfdRcmwTzmhe3BX+W5IYk+RaTNT5oVslVZqs5RLcxOKwiWlxdv3?=
 =?us-ascii?Q?H0HEXNikQywULjIxmsPgNGmxVRiN394QP5ZTYP6hgsJ9s3czSyPkyGosUDRb?=
 =?us-ascii?Q?MneqaBIQCy9m4HJ2EkSaaDnfBlrDn1kACQOk8vcii6ZTUcCbkGJQPFAnhXMc?=
 =?us-ascii?Q?zwvYqWE3so7n/uVeVLrMlVHajSB4mmI9kR0+5KeXs5IF+sq6k9MCuOPxrj2f?=
 =?us-ascii?Q?MWitmxD8woJ/Dlp33yEQSYV4ib7fl64Rzsy9oFU3ZRQIlItYCfPejJ3eUMKD?=
 =?us-ascii?Q?piPlMXdkLRLkOy6DzngpcB9h5hJynG9Zid1bIBm8pXc1US4zvU88YCpYacan?=
 =?us-ascii?Q?ksrWOLXbxPciLx3fzKyZh8ODiEevypgqc0pd8YkxmQLzhjj4SqDxmYqOm1Xz?=
 =?us-ascii?Q?mIGZE8wqe6ysmO7YBupvEdusz80bpDa/HHWykKRf5x0OEbY7UCtGo3NCyzw2?=
 =?us-ascii?Q?UOrQjgdgSug5LTL0kcDwbOT4Slq2wF8m74Dpw+UkeUr6bf7AF46isCnUS09I?=
 =?us-ascii?Q?xfNo5f6WUmvIHk8Icv6WoA8bBbDLCPVEaf9EWpHHv4AbL4zzaxWH4FeYQQNP?=
 =?us-ascii?Q?DRIwPq4xewUoSiW6dKKHr7WChR3I2DwOZlXRWvU/03UYE+zo6feMRshu68en?=
 =?us-ascii?Q?AimyoDfH8eDJwiAO1Jqop/oT1yLQviPKRWWnetfmlcHzMDmrSRXiRMs4Pg2F?=
 =?us-ascii?Q?o6uI/4lCXlK/KdVASvHGHB8th8riA2m99qAlA1zLYfewNC917EKnafvW2O/j?=
 =?us-ascii?Q?xCJxxmCO2A=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: b3KWsurDg+XFYE3WHJQKmgvf1Mze3cqP6ncki0eiItW7GMTA1L+KZvhxsBK4JfelHC1KtZ5Ha+JFe6YloS0I1leX2F9GbH6//ymQf6ssin6gphVQIdySR63wsu3XOjlZwYYLfVUW3Ml8xWbVw9v7Gzii/3v6nvt+43eh+hPbg3b9rJlKBn9cxtIM71KGf2tdawb1o946MgghyFWfU703srSROnf269H8ftnyYUKB0d3+cH1JhmRTzn8nzTEw32jby+lYli8VFhLG65EN9WzNZ3RClAQ5yOXfuRVjj3kBUhlLHik464IZY+pDGt/VdPd+MAc1DeQxZdF+q4JKMvN2VQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05690fb6-b988-4bac-a91a-08df5cdd3bf0
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 08:02:17.2790
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DHEINACPWZfRHruaWZgiO0ui1+M9HVNO/kPUkscZBqxBCCKVWvLszzKoqFFbrc5Yv6xulHe9WFvuWe/VZfL6sA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6654
X-OriginatorOrg: intel.com

> From: Lu Baolu <baolu.lu@linux.intel.com>
> Sent: Saturday, December 12, 2026 12:00 PM
>=20
> Add support for reading the global metadata of TDX Connect, which
> includes the information needed to put an Intel IOMMU into TDX mode.
>=20
> TDX Connect support is optionally enumerated via TDX_FEATURES0. Check
> this feature bit before reading the metadata to avoid causing the entire
> TDX initialization to fail on platforms that do not support it.

isn't it obvious?

>=20
> The read value represents the number of pages required for the IOMMU
> metadata. The host will allocate this count of pages and provide them to
> the TDX module when it configures the IOMMU to operate in TDX mode
> via the TDH.IOMMU.SETUP SEAMCALL.

remove the last sentence "The host will..."

