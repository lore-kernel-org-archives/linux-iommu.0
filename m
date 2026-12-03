Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796284361;
	b=lJX7AIdXRvot2bUG2sBhgqK5aop9UFY19K5dZnhYtz7qZdBQoicqcI012Cj8bqExLTWy
	 SWApikXWywRZWRbjxCix9gOg0QMzjmE3UzhnTcB6k+JHacQnb0I19kxdiktBM5FCu3g0G
	 NzODA+fscyN0jk2P4o+NPWlJiqWrifEFMUCBz579UMb7EXKcedzmOdpWDf2b2yGt/aSt7
	 zK+OOfBxDQGUE5QKKUxlzgaF33LO2gSumD9jxNhJ99JIKLTIcb7TR+EdsnE+cX0sueI82
	 IO7Xi2q3K8SKrsSlunlaUUDGISuYdDAibA6ffmq6Sy64BQ4YoahjgyFLzWLC+bjEySQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284361;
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
	bh=3gW2uT3iqMGEbkHIUWi4jfAyAZpZxtOIl6q/JD/fcX0=;
	b=qSBBn/20M7l8v3segqt9R/K8/dKfFiub5yRQw9Yax0HTU0CJJmtL+rsmGzBFu9FAHnTS
	 +X4ZjS4W+MeljVTcNG54nocXc5ySdjdAqp2YTdIxLNT+vZZfQvqKGwM77StJ/cTuBQa1j
	 bRSZXEz9o84hfBO+OXYeXkJgZ5PVhdb1TqLk9l23yC1TB5eeE3OGIo2Jc6UN2t8w2ums3
	 hReSt0fALjaDNorFuEquDpGeJxhYC+FyQH73TkfRPR1b/GRYEvQmRnwsLIQcbqf7EIOrX
	 wnOHARFU4qHutpwwVrL5wOB2YM/EOW4ef1kaA2dzu1pJjFqiy+RHqE72F+NAAul0erw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VPuNO1CU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF943606A322
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 07:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF943606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VPuNO1CU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796284360; x=1827820360;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3gW2uT3iqMGEbkHIUWi4jfAyAZpZxtOIl6q/JD/fcX0=;
  b=VPuNO1CUYNFMhzQJoe1WEN0Ig46S6K3Iv7OtC70RVvdgPkBuoO8kDUMv
   /2DDJC75/ZlypS0QdJTBA35MbWcqgq/K9PM5RZjikiTWkrmAiG2XFc8pr
   d43BkbJj2hD3jlBSz9uFwEHRQ8tdl9WhVpsBPqcLY1By99UGOBFKzn+TD
   VjMfo3Bkvnc7/eqjeBBDOx0CDciND1tGRhabcstZ1P7pGle0jtKf43qbC
   ms12XONlLUFg/YQc/oJUfYbl6u2IG4WxEYyWalY5i1JfgImXS7vlZu2do
   PzTgwB+79MchhHnlD2pls/HvbposPTrtN3tWp/xCM8mPd//l6hQLo1ooV
   w==;
X-CSE-ConnectionGUID: jzzAo34hRNqkMJ34xNZg5A==
X-CSE-MsgGUID: 9jOWAi3zQ/OD72ot34G+RA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5246325"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5246325"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:52:03 -0800
X-CSE-ConnectionGUID: 1+O5gdazRYybIEsdE/xS0g==
X-CSE-MsgGUID: pfSBs5aKQ2KK28xm6u/KwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13988014"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:52:02 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:52:02 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:52:02 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.9) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:52:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XmS4xYQTlxNmaIMf5zNCbi0ClK/iz5s82mLuiKxAyh1r8hCpKVFeqQFu8KmHMTrAOHdBjbrtorU4LofWy205/MOzefwz/cf9dEI5q7EYOVvONDg3RYelc1eQqatIcZ0zvZYM+UeRaJJAbIX2i6zTapUH3Tfrxn/zD2nGthgztTRKnyuaJ2c3VSMxAKaIGegrwK8nIMiFKq1OwVL7GxkFIDoaE0FJdeDbywFdiLRXqs8PVZngRTskpbMg3TG2Vv+iTKV6dTyBrbsW2AiGHxerq1BdPgQ25KWjwFN/EUJCulLP5nhsDMBeHNJmUaxfZyBvaQDRQAm/trt+WlUgSvdDNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3gW2uT3iqMGEbkHIUWi4jfAyAZpZxtOIl6q/JD/fcX0=;
 b=yBoC2mmnsG9Upv3mcJCEGhfP2uDPJ1BPCz3KDtYgR08X/cm15GtpfqbdkHMgp2YQ5dYVR/ZBVx1euE/B+EVuzEe0yfRW4W6PqqNMqJxRma7CheZYJ15TqiWwuOGTR0nDV70cpKBhFqoGx3wlU4UyB1bO/gCNWteKHnLVLx+jv9TR2TylZumWSX8Qnxw2p4rxhpVGon442+LTdJ/qzIP7LEDdQ4XuYQIkq+WbpoqKAelyBhgtKF0z44bgYrOm+jcGw7aL9MbYzj7Ru2rHx9uTcGsP+b5V5WZEdGZZ/7WjBHKpSO9FatHk8/wqYtyeO6a4/Y15VbcnRJY7eYG+CHFceQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by CH3PR11MB8773.namprd11.prod.outlook.com (2603:10b6:610:1cb::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 07:51:58 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:51:57 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Peiyang He <peiyang_he@smail.nju.edu.cn>, "jgg@ziepe.ca" <jgg@ziepe.ca>
CC: "robin.murphy@arm.com" <robin.murphy@arm.com>, "will@kernel.org"
	<will@kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"joro@8bytes.org" <joro@8bytes.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] iommufd/selftest: Fix UAF in
 iommufd_test_pasid_check_hwpt
Thread-Topic: [PATCH] iommufd/selftest: Fix UAF in
 iommufd_test_pasid_check_hwpt
Thread-Index: AQHdgjnr2AiaZdbst06hR4aX7Tlrx7dK8cPA
Date: Thu, 3 Dec 2026 07:51:57 +0000
Message-ID: <CO1PR11MB483540F3F686D7B18BBD6E7E8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <F41D7341E306F6F5+20261202084740.2071261-1-peiyang_he@smail.nju.edu.cn>
In-Reply-To: <F41D7341E306F6F5+20261202084740.2071261-1-peiyang_he@smail.nju.edu.cn>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|CH3PR11MB8773:EE_
x-ms-office365-filtering-correlation-id: fc843667-4a90-4240-bd2d-08df51124e71
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info: VQ0diQHC1e4dtaXlVactdmWD/FguzJr95z1KUArvA3EmtG3hSPL7HJIXBE+2oGEWr2+7mB7IRA3pJPbPE0Fq0x4GVMcdQncO3hKN8XXSdCIDE2D4jGWhbMG/o2YPhhsnhvZYEY6d+BskmUkC4BrCLLQj9ojPemGg2Iyj+ax9lkR0GItG6WOWK+Osp91/HSYWuzYezWwqlNc+FJtICNd8+KgYS6utyKYICWL5JpEXa20q66Wgq9VUZB+eP/NbTZ2s6X52Ewr5g8o+pDgphuxFNYx7WogJjuWpBT43u3KHthWRyADxY/sxZ+2DLmVezx9GWK/okWylE99m/0hzkBOFzX6TiP+kaQ/Wsz4/+yWIuRe6PToOcZhfzGbuwZoZn1Jf5dTsJboOiIxM9Gxxps1t92mzOIEIGpUBgOb+hOWgsdNTtwksuiIRk7eqwedamd060Sq7Osc7/l8cLIlAD4ZmRRaXRfqUT+D8Qgoe45WHkdeR3CSXeyi2cZCNxtDCEXmteQLyRe5+xElCVwuNgmv2wPx+sBQNITkDg2jS5EzknEx3TZSlM5j5SGOBTDt2964bDGfMvQMhVeTep3DUw3Sl62H0VyZFpz3fq8oX//8JnnGEfV3s1PIlHgtULTIJQhaR41vonDW+AGv7/Yfh1pzybzuPbtIT8rXCo0t8/GsFClmLYknHlpUE6UUduyntcK+jq3MLQVLy6LD0dqVDR18vcshe9japZzqgEJsu6V2BPAg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?qA2eYW71XSeZQ7C+7Yd1b72XuZYosy6ScF+MY3VhOxgj4MuRzSb7ibxsF9W2?=
 =?us-ascii?Q?iLffr9ucn738d5OCRrg0Zb66mPBgOKfrG4zq7BF787fyy5aH6lyzyK00/Q+0?=
 =?us-ascii?Q?5WFUCQ+xpMettswYbWrhANd4ozz2MJITUIKP7gHtXiUO117KZ8Cqug/C4Det?=
 =?us-ascii?Q?jT4RpNR3sJNV8jKxjyPacybJGK2pCPhdBhGG55zNrLQPtsrRMDUTC8q8cv2A?=
 =?us-ascii?Q?nIsUQmyscm1K6ZxexQi25sVDaLJhw3hzWwrfmodQvH8epvs1bT2lk0BwBzSF?=
 =?us-ascii?Q?AzX///eWtgXn8m1B4ALUWoZCae1w7ctKcqXBepGDiCQkc22ZmQxZtsmo7efH?=
 =?us-ascii?Q?GrgRXhMdu3JRUK2YGeAP1c2yrVLKcWtkTy/hniPLorN0O25Ezr43eHhKV8Sb?=
 =?us-ascii?Q?SVhIDYa4zwnRrkNkpnGqFSMIVbq9Wgmx+6mSoLEUrzUVwPeItezLT/eM0QsB?=
 =?us-ascii?Q?qQpdR83Nz9hzfmnGhKyJyzD6cbGy5HJkIZrOWrWNDXi8UkZStJjCQbhFcCQW?=
 =?us-ascii?Q?3ri9w7kA5/tKb1cQDFHn4R/mVvgITHR+KLAbGfBuH9QKYrE8bL6sTrW/GE89?=
 =?us-ascii?Q?cQCpfg5DzX30CNe2bssWgovwThNQhThwTMv4YbAsnZ0p8wnzQ/2YUro2hzTs?=
 =?us-ascii?Q?Dd86Fl9lHAE1IidIjhkZS4Yb4I4mu3bq/Eu4BVU0VFMVElaxor8DEcAPcFTM?=
 =?us-ascii?Q?Tytd1h4BYfhdZ02q0gkFLHNBvxy/cFybmTr7wpP+cCjU9Tp1g/DhDhMM+m4y?=
 =?us-ascii?Q?YtNtyhx4GvJy0Z/LrOnek7hCXeKwJ7ttxYpNLGcfkwCESizejPJaGNRSlN/v?=
 =?us-ascii?Q?rHHf1N3Qmhtcsf/2c0z/0lqkJwaKqT6+uJJbskKR6+zwiSiifJbXtD9q5LUH?=
 =?us-ascii?Q?pQ5A4odTNociRGqQZX2OEAfmZsANeMcT79NxXmszya59OWRk+jwaBPndm5Jl?=
 =?us-ascii?Q?f2djlQ9xYmuSMCwYlRIh002GJEnVu7riftnNKmz8SYM6O80+gSZwbmYKBAzO?=
 =?us-ascii?Q?xlqHupQlEaZIIph2TMCulpba6QOVwexI+CkreTRQAfwWkD5VUmdjccrNdUrL?=
 =?us-ascii?Q?SNTdL4TUjoxYG/32sEHVtqGCCS72M8rcJJdsipr1AJzpy+ufLCmcWhtnFumx?=
 =?us-ascii?Q?zwVkKyOnl5cOy4I78dcP6llAyNnjcW9Cuhynvy7nI8cq9+cUPH0RRnbgJPfe?=
 =?us-ascii?Q?dVhYJ7x44iKGVdlmLo5IMxVA7RtPUvQM1rMhuySiEXMWHzPn+318BSaBPCmG?=
 =?us-ascii?Q?/A8qTzxZdsumVgn2nL+5ypQkCpepCcxuwdnzys00vW1uuBqtWyZ/f1ljEpAA?=
 =?us-ascii?Q?YoPC+KOP6TerPiDwgEvWXyyasw4CDifsuouOppB9tdUSTkPjvJMZuLoH2upz?=
 =?us-ascii?Q?gwyODt1Ty7GX3pTHI+CT+AJ5dM+4mmhzSv01rGfGvbPV/f2c9WOVmuGlfCD3?=
 =?us-ascii?Q?eo7Q3Yso7UDUF8Xzohbe/yUJAhBWD+7l9ONzcGQ4brjdwb8sOy92o0knttEA?=
 =?us-ascii?Q?++f9dSabDuUMZAOsyliDdveEJQpfhTMF5K5UGJONWjodZXGPBxcpD94ltFmV?=
 =?us-ascii?Q?dgPwE92P3GmixG4rgb2Ztj9fylnisv8e982o3VWTwO7BGaRNJINlcVKELtge?=
 =?us-ascii?Q?h0evtb2TRZZUO8MtoVAVQJpaImGABpCpJkVfQ+/oR7+OrKebisi263c2Y3Zp?=
 =?us-ascii?Q?IvMP7ATl3s55HCJDyvWAH3ylAjJV4UCseN+qAinue6aNmlei?=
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
X-Exchange-RoutingPolicyChecked: kyV+kdQV82epEYEzNSP72GgJDVRBviqQhSe6YZRM7bVweqcLTfAf9Nm27tdR65yD3fRjOrk5ACCy2L/dny4mzWACqXgJ32DSUmxq2VFRkEFobDtJSjLUY5xFXjqafUzybWrgu70/+web0SWlauP2JZyBOxO/LB2XeQVJGYUi6evRO80wbiBvPNcPOIhwXzlFHW79PLLGZ4seyXCtSy/uviX5uSztuCRkxcZ9+bh8rLxKNn05YF+ZnlsAwuQGW9o2PpfqUErbhGEwrKqhm2eDZSGrBFP7pY4KnY90ID+B9iaKesXR+bOgksF3PdJKHWx7Gaj+KMjDFSciTUWCOeaApA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc843667-4a90-4240-bd2d-08df51124e71
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 07:51:57.6258
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: We/c/4ZiznSgrHTEOLm96et+OU49h/iAAbvkCUGESTE5t5GZNmxvOgL7mivbhSzUN751/l6pEN0zVDWwNLmtKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8773
X-OriginatorOrg: intel.com

> From: Peiyang He <peiyang_he@smail.nju.edu.cn>
> Sent: Wednesday, December 2, 2026 4:48 PM
>=20
> iommufd_test_pasid_check_hwpt() calls iommu_attach_handle_get() and
> dereferences handle->domain without synchronizing against concurrent
> PASID detach or replace. Since iommu_attach_handle_get() only holds
> xa_lock during the lookup and takes no reference on the handle, a
> concurrent IOMMU_TEST_OP_PASID_DETACH or
> IOMMU_TEST_OP_PASID_REPLACE
> can erase the entry and free struct iommufd_attach_handle before
> handle->domain is read, causing a UAF.
>=20
> Hold idev->igroup->lock across iommu_attach_handle_get()
> and the handle->domain dereference, matching the locking used by
> iommufd_device_get_attach_handle(). Also pass idev->igroup->group
> directly to iommu_attach_handle_get().
>=20
> Fixes: c1b52b0a97ae ("iommufd/selftest: Add test ops to test pasid
> attach/detach")
> Cc: stable@vger.kernel.org
> Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>

Reviewed-by: Kevin Tian <kevin.tian@intel.com>
