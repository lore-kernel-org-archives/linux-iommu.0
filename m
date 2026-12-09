Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796803308;
	b=B7heJ9C8TKylA2kwCuyPk8ZsZR1oNduR4d7gfPC0mT5ZycxeU0QfKocBEI36+avpuRWy
	 S11SB+ndrI+iT6+UiRYS7X9t1sD7L3u2ob+7Bxeib1nPSEeAZaeD6peqcvuzeq+GKy8U8
	 Ow8ufNWH4WqQMA4Pn1AHGSnZw7IjOAsrGQLq8tuG5+uCSbZljXumpL/xuCOJxDRfjtY/J
	 JrpFCIipYi8rSdKswpUX0/wx1+lpq7omxyYvJczqvaMbC2tQC4f9UWvhEDsG7oZMCPung
	 OpiLkMd8HOl6GHxiXpsoycozzUisHStPeSzjvLOiKF2uBIxlWKpwKSvxhNU0i/2v/rA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803308;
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
	bh=DhEX9jC7taVeDZ3YZC9XXGvjNiFJVtYx8OqT2/5YKyI=;
	b=fDubA49c7iB10hLRgtQBYKZunuEzz8LyT/XNkfQ7BcQaNThOAYGj2NTsMtcDjWZYIhki
	 KlhEsRNKheNRclfw3uxlNB/9qF/b0WiWOiybhtL4W2ZV+4ve600xpSCHRnfDArrNqcGXU
	 xkKbzwLd31m4bC2v+SViObZQG6m8J6DPC7YGSpGGiHFOUvoUnB7W2Le8Ll5jSBPZ+WhEz
	 LJfuSQ/S8ZjB878177hEgvDK+G0nnl+tduCtepqTn98anCSDOF0EQAbY87+1HgcxBdmLg
	 Yo0k+FMB0CfxqMOhc/jn/yVarMjHUXogDr821iJ9+dBMnc292lCpPAA4aRenNjkfdPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m5H2E8r6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B1A606A32D
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 08:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m5H2E8r6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796803308; x=1828339308;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=DhEX9jC7taVeDZ3YZC9XXGvjNiFJVtYx8OqT2/5YKyI=;
  b=m5H2E8r6yY/2nKJDSF8aGXQQWFpSA3ckEU5r91xLQ17XFxgqEilNLbQy
   +bNpQo8WcAkjBxAKWoxYLw4r9nd+3HicqMf/AAU/K92GuRxqjBEpilxf8
   VElfKtqFRF95vfJoPnEcPYCDfzwFH0lPPSrr8gnGq6LqdCu5lobshvpfV
   l3c1CrNXtd9QuRSfggmsUqSX3j/v1wlmAvv1QlnnoUxhJ/AQurcahCF0N
   CVa/D1Eh/ANZ432mP77D6/xkMARXNAAEzw9813GsPEbcDz3OV5+z6HaaS
   Lo98IximwgR3wbcHU/XG+CNiJRW3fOYkWxsjwK4EtVMS5/t5dE+CfEhUR
   w==;
X-CSE-ConnectionGUID: iKrXKcXGSI2w24QzWx5PRQ==
X-CSE-MsgGUID: pHgdxle2RkW3FopwNE75oQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5702110"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5702110"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:01:47 -0800
X-CSE-ConnectionGUID: PXMDmfqBQwyr6l2ywGYNDw==
X-CSE-MsgGUID: fx2TGL8AQmC4k93mprz+NA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6699487"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 00:01:47 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 00:01:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 00:01:46 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.5) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 00:01:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u9qUvGDE5oMSw/iDqiUnQDICFYhg60G2k3Ge6YvaeqTDkU6l2DFtsZagmDAKh9p9yb3w2UFasFsPXbBR5HgY+QtUver4fXRsS3wlZkMYFqdF9lbYDc5UiUuauT6S+8DDjMwcJxUGc1kDCXwM+9lj1iVKvOXrOqASIYaJOmnNGl3oei7x5c80kS0RKqDH1TkVL7Y3I4HGqfxrSbRVCBuSMANaL4YnGhRO9kuAh6kp+C9iadWJV1imhKvEq3ZlqIAfqpdEDQ6AumtiwNxR6F470nKoo3+i1ceGn/XaeEXSJnLjQIcPgSRh8WHJV4e5a/mCbeicPFbABStDLtIW8Xv1Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DhEX9jC7taVeDZ3YZC9XXGvjNiFJVtYx8OqT2/5YKyI=;
 b=oz7yKKx+W89RLex/3ufotlEs7+2CkGyfdHnQEyUV9ltRrFVFi87NQUauezrLTVQIXvoz5O8XUyiv/ciHLH2dBfdnYQn8S+jNeahfbQhEw8mXfqiv8AtwiXuaJ2LmTV+KtzVKEFgqPqQGNyrWDB5ndHqBwFwgp5kG5JpSw8gtUEZcMc0x0ak2DnX5FbcKMPIgC9TiGjy39XMDPd7hd0WMDOyBeOKUNFUwyA44Nck++BX5GUBH4UzBvrMdDI7vh4pDLyWejLiZW9bLkOJpJRwYUuV7V0AqlObvVJ6XCMgeNX31Lx8Zy+XCjQUl0xmw3BXyUiq/NgnKc4PpNSYP292qMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SA0PR11MB4525.namprd11.prod.outlook.com (2603:10b6:806:9d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 08:01:08 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 08:01:08 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>, "jgg@nvidia.com"
	<jgg@nvidia.com>
CC: "alex@shazbot.org" <alex@shazbot.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "jgg@ziepe.ca" <jgg@ziepe.ca>, "joro@8bytes.org"
	<joro@8bytes.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"robin.murphy@arm.com" <robin.murphy@arm.com>, "will@kernel.org"
	<will@kernel.org>
Subject: RE: [PATCH v7 0/3] iommufd: Recommended reservations query and opt-in
 IOAS reservation
Thread-Topic: [PATCH v7 0/3] iommufd: Recommended reservations query and
 opt-in IOAS reservation
Thread-Index: AQHdd/TwqBRr8losREiBREBBxPv9SLdUdT+Q
Date: Wed, 9 Dec 2026 08:01:08 +0000
Message-ID: <CO1PR11MB483588AF817EADB42F514D398C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <179502940167.3851267.4719665473088413793.b4-review@b4>
 <20261119070905.1336240-1-guanghuifeng@linux.alibaba.com>
In-Reply-To: <20261119070905.1336240-1-guanghuifeng@linux.alibaba.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SA0PR11MB4525:EE_
x-ms-office365-filtering-correlation-id: 63d8e66f-7c4e-4413-fee7-08df55ca951e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info: Y92uKPrk4GNrcKHlM0k/e/NCglTcIB13Q0KaQHNBtBIz4M2COTWOM7Gf+xluSDkXkzPJR9zF4ME+WLeS0LPjxtfRSoEZDWQwl1RASC36Mw4bvoYlUAfBb99aj95lPWiFvPoLzuyNTjHZFBuzJ2e6QTLsFa3nxwj0saFJvx9n3D0KB5BRJHwCBi2MY6lESk/9CxrlXVKpnESpoYO7c+YHZE+CDOcfMC3axbEBw01BxVQ7eUHSfjKbs/g2mdGia0sEyXPvqgMMujGWM+bljVO+hQWLNvYO/Ztp1q7OG/QyZ2r5OVkOS7zYY5fc0ctYUGbjKTOyjc88xPL6PsVV3FNew592EmqJ3kifKu5C0GH7WaU/ZZ7E2bGxjeB9QbfpZavDI9kMaX53Lddi5srZX/jKaBUXmyU7gEMklO+WMQX8aePq5RMCt4ca+u7LNjMtkp2tO5lLmx9QIeR2cfE6h107yvGvdyjYy1kxfHuBdvR0e8ULgajt5twB73HXdeedC6nnJiU9mplgl5U/fk6STp+bSf/sfWhjJzUACDlMpl9AMQ2rKhwzMQSflFSmg2oGSTsOTIyk5J+yj9510Ytngb+OWYU6zZQnZ8601NdoPFIKZ9yf8i0SfENfb0dBqA46+7zMl7AL6KmpnzKUJkITyNb7sJVWFdzcfFiVjYJIusA3uBCyKZUNK7HRasVd1oFu6vmCDVX5hS9ocA88PpNZ/j8H4HfQUInJRGVTxWKa/4+HjNY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eMVycBxTpU8f0YZDAdT7ppnNmRdu0r9EGTBcaIrq4bwwGBWcRlU3dz/k4lKf?=
 =?us-ascii?Q?9o/kP7YLW3klwrQdKh7U8EXJb18cWhaWGeEqQmIllaR3i9/iKZnUcEo/g4Um?=
 =?us-ascii?Q?BtTw0G3SrhoezT0Zz2NFKlT171fDX455KRo6L6xw3pXIKo/Z2RJM5gnqAic1?=
 =?us-ascii?Q?S7QgC2WzgEbB0Oyw62y79WGScUrdqwaVqlo3aeKOi4Rb6ZS9ejcRSaLgP2o/?=
 =?us-ascii?Q?DmSgDQ52CbyT7R55I9znPzNiRa3nPdHLSv3swd/kP6QQsK+02269cTk/es52?=
 =?us-ascii?Q?5q0b3UKc8izM+HhPSVOpVoVM6g3j9tKsB0FzX+h4kjTEc61s5prUrvji72ok?=
 =?us-ascii?Q?8w3sk+xmLrBY3OQLm++2rcl1/M0YjDSwOb1v/PnJEVVKBH2gDq7btVDSry/S?=
 =?us-ascii?Q?iPWYwyShjyDEo/FqOu0hCQ7OsITHK91/jsX7cqM/OzKM63I3ymzro1lzuLNb?=
 =?us-ascii?Q?UlMqIOzPaHshJ/UlrY4EVWG+Fkqjfef0f9Avm+arUu35PwgtragW+PA8XwQi?=
 =?us-ascii?Q?wbwLVGZj5S5zMIN3c+YKigehlrXjDWLXCZUFCFI/vILAgEulOBuh430uIuIU?=
 =?us-ascii?Q?eZ4WXMMl/qIL2FOfbcNwXgPrPMbARz8g3I7Zx1BGsHyVWMX9xBHyy9VhVKBE?=
 =?us-ascii?Q?eFDIQPeQJtWWl+loP/VYmpdGUhHQuiqVo/4BMW7hCR9jrBcYPoiCOc+PxOg7?=
 =?us-ascii?Q?1i4ggNUOEPd/oSnVVOSXK4SLOHsfCmJcrWbPJmy0jGOjf7aFIkZqIY4bMnM2?=
 =?us-ascii?Q?y0rtbP69jPLpwrpIcIQs3iDtTf1lkKjko2GFY9+cy6vUxSWOQJ0FD8BFRy5A?=
 =?us-ascii?Q?PLn6oc246wIbfcH9Q7YilA0li5F6yXEs9qgD3c7FFAArtRp7ECqPJwWnQWGW?=
 =?us-ascii?Q?2cREvO+yHlexjjdB5wrSIFZoPrwPhrC0Tv9wxtCFSdCGLms3x6fj8/MSlRv0?=
 =?us-ascii?Q?jX5qM4Aj/bZxUD96Wjp1WNBnaSLwIaR75qyxRAFILKfFiqsWVmpro5sgPqyJ?=
 =?us-ascii?Q?yHvjoSmbnGXg2wz6IaUnhHcekzfFAbpTn1ZY1U7Syy2q0xcKsuJ3PjiBUsDH?=
 =?us-ascii?Q?rjSOnMFMWvC+oOrmVT0jrlA03LlArW2Y5kLHdgpP9KXpPb2jkQyo3YbYF5h6?=
 =?us-ascii?Q?fOAXMvnhzmeYs9eSqaWe1X2lv0O/nZmWuMmqliiK/QCTNG1jIz0KrOo0G++O?=
 =?us-ascii?Q?HJIlfoGchpCCnxMiX9fpPOnnLSY9mpXB/V4LrsJ/Xl2HvTXWMpyPEzukYypN?=
 =?us-ascii?Q?Svc9I/XhLAQPjxd3k7D0lEtyW4bK/F30BaMQSqQcM4oer+fR22KfuXzI/8A2?=
 =?us-ascii?Q?WZ5PCrhS32kfx0JOCJE82EVDAw36g0D9JHraBf8bjxyba2kr0l9zFddOWHt0?=
 =?us-ascii?Q?Sg2igN+9aXdi/wABE6oqiP2Z2in605AYnxjeks6u7a+Xf3ksFoPwcPd9GS/k?=
 =?us-ascii?Q?GMn9+gPl8VD6Hq3nkdrfCaCKL7lbKhDc+vGe1o95OhlgA5mt01T9rJio3DQQ?=
 =?us-ascii?Q?2hSMYnFUFq8XApxgVB/hhCiDUjipV5Qm5p0S+d/3pkY4h7HhX82NnaSRDy7y?=
 =?us-ascii?Q?Q+RmYfYfxxFWv6KATdodx1P0WQd5dCI2IBp3xlHTBJR7hnZ7HqXDksuKfoRM?=
 =?us-ascii?Q?qP8+1uY9+xkRS1lHb32lLkKty6F7jttUGaksomA+6MtUzHLa/fgWj/IgZa30?=
 =?us-ascii?Q?GRhZYiNGdxaTvs5Q9w8KW+z8EO0uUqtwpMA/+LkaWGtuSN7OL2FLKIJ0biHZ?=
 =?us-ascii?Q?+3QukCmW7Q=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: PAO+gDL0i5kaHWTf11fs4wA+vTElCiX1WeNL1Ho9msF6xYFJjuVZtOZvStQZFJirOqgDqvQxT77+Kpch10AwPu7IUkdiX7b4gbu0CpCeHW2olwVqEiKpCYOsKIcDBCLmqSUehCgNAg1hJ23qTfP2lGDP3HylZNxZH3wBoC8FGCwdJpkIbmwuqAIL5bewd3RvLjtUxrxhu8AMA0ANsZQoUe1uzmMUf+pOYSAEL3Gdktz1aKDCyoE9jRCceejfQrx0rapZ3ciUxzb6Eau17PjcI6NHYMA4YEjz06e4J5KshPDhynU2lglBvKqjQ4RNv++ldnfSkV5+oqwekzeQEzherg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63d8e66f-7c4e-4413-fee7-08df55ca951e
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 08:01:08.3405
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XdMgQEgbkhy1yAvijYXFsq76s01O9Cf38lUT2mr/41RRkS0FSf9k3vcW7nTwP1OE75JXXPuhPJPjOllfFSJZfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4525
X-OriginatorOrg: intel.com

> From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
> Sent: Thursday, November 19, 2026 3:09 PM
>=20
> This series lets userspace learn which IOVA ranges the kernel
> recommends avoiding for a device, and optionally feed them back so
> the IOAS allocator enforces them.
>=20
> The motivating case is a PCI device behind a PCIe switch: DMA using
> IOVAs that fall inside the host bridge MMIO windows may be misrouted
> as peer-to-peer traffic instead of reaching the root complex for IOMMU
> translation.  The DMA IOVA layer already avoids these windows
> internally, but passthrough userspace had no way to learn about them.
> Per commit cd2c9fcf5c66 ("iommu/dma: Move PCI window region
> reservation back into dma specific path.")
> this information must not be forced through the IOMMU reserved-region
> API, so the series is fully opt-in:
>=20
>   Patch 1 adds iommu_for_each_pci_mmio_window(), a callback-based
>   iterator in the IOMMU core, and refactors dma-iommu.c to share it.
>=20
>   Patch 2 adds IOMMU_GET_RECOMMENDED_RESERVATIONS, a per-device
> query
>   returning recommended ranges (currently PCI host bridge MMIO
>   windows) as struct iommu_iova_range entries.  Advisory only.
>=20
>   Patch 3 adds IOMMU_IOAS_RESERVE_IOVAS, letting userspace send
>   chosen ranges back in to restrict the IOAS allocator: reserved
>   ranges disappear from IOMMU_IOAS_IOVA_RANGES and are rejected by
>   mapping.  Overlapping reservations are permitted, so the same
>   ranges recommended for several devices behind one host bridge can
>   each be reserved independently.
>=20

not sure why patch3 is necessary. If userspace learns this info, it could
manage to avoid recommended reserved ranges on its own and always
set IOMMU_IOAS_MAP_FIXED_IOVA.

It's required only when the userspace wants the kernel to allocate
IOVA while in the meantime expecting it to honor those extra ranges.
but I'm not sure this is so important to justify the change.
