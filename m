Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796796025;
	b=qlRTEsDK9bxKUMfti2/ngwCXovhsVoTXDURRvC2FfmYDCJ/5H75HinmMIQVqtYxGaOne
	 Rb2/mbrXvk0uWzQTjY5jCmGMenEdmheWZwfqQ7jXoiuJ4JX1rzBmLi+B/FBB3lQ0ptwcU
	 XtrmdZGnxbonUKqCBCQlTxFmog5jKHu9cJaRV7J1ZELMH1G6CEh9mjBewN2zaDeYmec76
	 GhgGfM5mBZsi+pEC6dkELt2JTU4tbjafiM3V6sDBmh1NKyeFR4B5NWKl8vRf9SkGalagg
	 75e1JjhnRbn/48a/vGGjDYtlZq76b18Eej+KyoOnjK4dPjmj2BncNlvzJ1KZoyG3tgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796025;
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
	bh=9aCT5JaksnGsih2HGJndTrJKaQpE3IVLl7jlZxQdF1Y=;
	b=uZamBA/TapygQb1Z5BTZUTiAXcFUr73+s/VgtVstlKC0N9eO6KOxltlF9Jz9ntL9VjO2
	 i/ZEzwxXRY/MpJ9FskDbLidAuJ1z0Yyxw8/B1b68nL3qONFwKhn984gu6nTKoP8yPcKWp
	 iAcALjNMNR8SP2BDvP8g5NMls2+0QyHE1LItPRy06WF+zHDqKkV7+02sf5Fl+eLYA6PzK
	 9jTSr3dxPYRPA/NPEnwWyFkWwbHKywEjhx30ky8p6624XU2c9COc/nOE8qa3gxS7F/f/H
	 Wc7A83C3bWDNmvPTpmTp5NL41Gd8kH2TB7CD0AqqMiPkg536EeL0pny5eeKgsyrC0vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BAXKDpuf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4F7606A330;
	Wed,  9 Dec 2026 06:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4F7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BAXKDpuf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796796026; x=1828332026;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9aCT5JaksnGsih2HGJndTrJKaQpE3IVLl7jlZxQdF1Y=;
  b=BAXKDpuf09KQFvDpf8wuY+0RlqWkG8XBhlOA8yLRVvRftEHJhrpPFZJs
   UMLOTSw5GkCPeqLz9od74n1JMuThBDJxylgHMXVNp8NXk9Yak48t8fgrK
   4zEbqrtInCuYEou4/HuuQkILq7el09Y1Y2B+LoBv/BDgtfUc0TF5kJJKp
   vuI19ghlIvl47DX9vHk0E7eQ76dlQUsBU32Y4XndEnh3NLJ6sSRJggMVZ
   hWS9dfdBVEeaXR728zoNg3sEVMTUfD/CJ1msqCab42yvICAnX2Ugn1XFa
   xctaZUlzZYIcUoUL4MqsuGPilH2bOY6HaxawBk4DmSg2BqgLUBeEeO0tU
   g==;
X-CSE-ConnectionGUID: GgjcqeczTBO9RyS/SiESFQ==
X-CSE-MsgGUID: e+T9aMIRS8mTiITuVK2bRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5775207"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5775207"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:00:26 -0800
X-CSE-ConnectionGUID: r+LtVFsaQ3uNWvU1ACv6Tw==
X-CSE-MsgGUID: 3gV8RlzhQQ2xhOeTcdLj4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14993913"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:00:24 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:00:23 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 22:00:23 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.6) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:00:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BHjDtQ6oMDkFaY3cnd5l+VGUouZtLH7aUY1g32SpGaUxpqhnIkjUFa8Abt1Rka+6DKeGiXGRbNbpWVAirLjXDWYsNSeaUs8eveCF8/XKrZ2Q73qiixkcAm4mcXRSwyiT2cSFWQykOPqh8x5Fcsx3ghR26+e6POCMXQqwRnzLez8air2t500wWe7OXIfz43joJEZr/M7NOUcw9a9aN5z5K6GN9VfNYRi29S1xf0H+zY4Yjgzf/l+LCnFXqO/bVKgnvHSguZwRVaESvCuvO1iHSvphUUfQwA5skE67ZHuUNj7EzMEU/JhSp1f48RZ1C9Vu9srjJJn0dNS0ukxUuiWhjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9aCT5JaksnGsih2HGJndTrJKaQpE3IVLl7jlZxQdF1Y=;
 b=OSrut+dz3+YPyDR7W8Y4guHY/JH2Yi6eFHwimJ45lum7G+iFZKzKDD1uFDXYg2RQ48wC9QQhtteMvU0UP1w8zEk6gkXsXZjHI57NykdtLQq/BF/TBP2Yv9H3l/OznIBwRWH527mCq2P1KvxU+EjRKzROvf/os/CyHzgEEX/0apLdFQIhrfq7FtIqwRtcBy8wB1V/iqtqbPsDfuO0CxanFaH2ed/zTctfcCQVVB1Jay9W+Bq5W2oYlQ4bml1gP1Bp+ltczzzEGMX7WE5EFGdk4so/FMDj0ouqH8VqSX3FE6mW1104CD/TJ9In56BPitFVdt5T4uxRk62cUoCoKxn8ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by IA4PR11MB9180.namprd11.prod.outlook.com (2603:10b6:208:56e::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 06:00:21 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 06:00:21 +0000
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
Subject: RE: [PATCH v4 2/6] dma-mapping: Let a device declare that it reaches
 private memory
Thread-Topic: [PATCH v4 2/6] dma-mapping: Let a device declare that it reaches
 private memory
Thread-Index: AQHdgWZ4OXwg0VBuOUixVnFj4k+rJ7dUP9OQ
Date: Wed, 9 Dec 2026 06:00:21 +0000
Message-ID: <CO1PR11MB483500FCCBAA5A8C6EA103F48C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <53daeafc85d0476b3add7cbaf897db1e935b658a.1796069375.git.nicolinc@nvidia.com>
In-Reply-To: <53daeafc85d0476b3add7cbaf897db1e935b658a.1796069375.git.nicolinc@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|IA4PR11MB9180:EE_
x-ms-office365-filtering-correlation-id: 7745af93-a97a-49a5-e899-08df55b9b56f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|921020|38070700021|56012099006|261028144727099003|261026121527099003|261102130727099003|261021121427099003|261021135927099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261021123027099003|10067099003|261009220027099003|261009221227099003|261009223027099003|261009221727099003|261009223327099003|4143699003|11063799006|5023799004|6133799003|3023799007;
x-microsoft-antispam-message-info: 8oFQJYB8Cn0oQsfWXClqrG28lsevZkwqYGTT161lvW6YRc2HwJjJGJSZSrsptxIwy0KVPqL08GlZRYcNW7lLTN/FjQJLJKKqpBnHWWmZ429AfD3ZCSTZgZvqfjVZRXJYJwHMDZ3dM/Fhd8nNbgFITBO9ZGjWUVpI56ET2+rjGQX4dlVNB3i25C3y0La4xROJYHeHOxyqzrLIsjvqzZPH1e2+L4g928LlFTCj1tVxkdvssD3N/JfY/+9mctOI1HqKC6c+aokoRzpoOfxdDhVT+TlblG7yTprEEqDcDZJtlJPFgwsUfLvPzxYbBQySxkV4VX4yk+e0bLdoX2TZEgSuvQuxgYQbafBOeovv47ATYXNF2hGz0Z2cbhovA+iSDhO+dnoD5W+haKvQMdxXIyWrrrCkiuhzhyG+zorvRYMjGx+VFJe5fIGLkOwkdO4ihPmkD1bTxx/mnqSjJgLsstVkOtLNAEFhJPftsC+XyZY2DRqwKO2+uV06jTEnlS8AfysgcRsxs+qZpyeRM5QeGJaZEqZLL500Li5OvXqSVlD64CI8t4LhpeOKfaCeyFuDEWgiaWu01KkVsmS7+q+Z6n2GW4lH373QGa//0yCptpbyuw09WzqH/gKURwsGKnUrF/Sfcjhve6AEznnANcBrJhi4xT5QnMPQq8rwEbUMR8qgg7EkAiyE1ITE6iYJJE9fIGZKzak9IJ8h+86dHozRNgGhqMj7fTifda6vPhtguykc7jYxq1sSxjZc+hASLc48YdtN
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(921020)(38070700021)(56012099006)(261028144727099003)(261026121527099003)(261102130727099003)(261021121427099003)(261021135927099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003)(261009220027099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009223327099003)(4143699003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?yT8IYVYBiy/p5A2DW4NZN4BDkXE1KPGMhgt1NxH2C1ED+eMO2MZOen8ebbdR?=
 =?us-ascii?Q?iz5c9CZ1ItwNQzLRXURQk7Tb+RwBk5EplrFjyY8Rezw9E/5Ds2XKBBoGuABQ?=
 =?us-ascii?Q?/z1oCHuG43r8j2T1yDwIpqMCLabn3CmXIWK941VP6fUBruRuvLOrD3y0+p9l?=
 =?us-ascii?Q?RA25A70r9x7gDAVenep/RBNxuXl0lzd9SYwobCPvxbgP/158XIMhDqKe3BeF?=
 =?us-ascii?Q?TmIYIzjor+xHFqe/2sJKVRSLhGIF1e2isYxlptzpB5el7ITyVFVqsbv/mF+z?=
 =?us-ascii?Q?LUBKF4TvvDCr4oxK9eUZ4rkSsXUyjm/YRzQLYrqNqov57bOyrABgXvZmSqZO?=
 =?us-ascii?Q?MpghWOqOmQZpgmQP6hSIgM+h6jFjZHIaHwctTVQefd/HwqRsRpTmtUYKUc3s?=
 =?us-ascii?Q?+SbHID07NShgNA6ecXweDVKCtE57xPxudGuQ/3+tUcIhGqVg4frmYIxJ+NPz?=
 =?us-ascii?Q?iMfimIRiw13qOfi0sgktIdc9v8irxz0hk94aAruCymd/e1SwsoSCEaGnHFeA?=
 =?us-ascii?Q?iKk7XMOt6WF9myzEWbpgaFvEM25xItp4IV0A9ZksAOPIEht3qLk/cfkvONvK?=
 =?us-ascii?Q?tP0kPU0DNEZNbp26KqZ/q7bXzL1dLcQgYsX1cfVo4Xhrg61IGEXk0g3ffBKm?=
 =?us-ascii?Q?uw5ySx8UUA0+CHQxyWBQVbkoMAshZp3rmheh/ABSMsbXaJUJ2nYbTXcepJaH?=
 =?us-ascii?Q?mOqHMN2gHExCcF3dOTRFY2ZWUpScIkdKsxhkRkiHF+Z/+o0sFwo3sp5OhZJz?=
 =?us-ascii?Q?r6wEu93bnn5rhk2TyERgreYzaku04q+0b/jaJSXbxljQxqsoWDpkXbev4yS8?=
 =?us-ascii?Q?IKOC676EG87kL9XRJeynJbBZqnEXOPqtRl2+EdHlxx7h/PDchL0+LY/kJcAu?=
 =?us-ascii?Q?PdTutGm82htTnh3rRMTVDs//87VpLIqVRLhuaCeHWFqMDSRgXgKhDGosmRoy?=
 =?us-ascii?Q?7E6jwMaB5VO9YA/ce1vlEROiz4aHxvX6l/AK8nqNXLIG0m14fDHKlQVSiJVn?=
 =?us-ascii?Q?Ed9WbBInoJIuGVNuUSPgusIRni3XaaQxwGbXnuhVBu4cv8kJe/4SyQmDZYGB?=
 =?us-ascii?Q?NjSG8oWyg6O//IA27UTxJJCHdzp9pdvM/nN6WvK6lCQzPyBj+yRIUwC+B5ly?=
 =?us-ascii?Q?67mumh83spUQX00t1Bx9uF1HNtML0c9GzccrKXFUyD055QTd4m1Yx1zoyEG7?=
 =?us-ascii?Q?BpMutqLBsx34vaRWjbqyirsQIkHM0VCETQiqS5F85MiCvCU32XVHAsfYAz+l?=
 =?us-ascii?Q?pLcsTDy0YaJAlF+DqW+GtKg5UgEZOUsLn4XFBcWxNL8B7se+Vd54986ST1I3?=
 =?us-ascii?Q?kjBWvWM0vJgldyipEAwD1/2IMSBSHVNYLbvkwycrJEe83DA2l9jZvpGZqFM6?=
 =?us-ascii?Q?n4pYkhxJiFGzpTTEaYYyzrO27UwOgQiHO/ef/fvMLVPZi/xEHdGc/GTLIVbZ?=
 =?us-ascii?Q?ZL9Tw4RzpTc1a98YNx+oCIVN/UlrA7h3cAesX21MHYu8tP3wzHKr39LtnBzK?=
 =?us-ascii?Q?D1AyNyvRsUY5yFq6wqIN/R5tFP7sBJavKpXsX4KvrvvOvc+7yMr8pVcxu214?=
 =?us-ascii?Q?PhZxRXLXHtsMyrse1ulmxfJuRjjF1KZH0e8Bp+ubveOeWwW2yCzgiVgd9Vpd?=
 =?us-ascii?Q?d36fHGa4RQZ7MDXrnMPsyVgF9me8f0K7fS5bBtH0Gjh5R6kQVZK2JJ/9ATXU?=
 =?us-ascii?Q?4YuEt7Ri1qo0HwiKppVoqC8BwqU7n6tJWDEkA3ZDzAoZyFEf?=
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
X-Exchange-RoutingPolicyChecked: Xo3JUlIsFKh9l0bmJYNb6fJy3eMYgMbkjmzs4g0liOl20gH5cESsqkRpLKf+UrqBG4sGws1Atu9hv/ySs/CYQAdZKypPT2QoZ2kyku1CeIJIUbeWwrx2LL3/4VIbDMSak6P+ZM/0vqz+O2VK+M6TBRaPmZIZmgDm97+B2l74jEkPMHQH8av8DIOSjctBBpY0eNZGvLGvqW5A+Qh3WPchM/iG15ADLFcbBuPURPjMy+1ZMMvikhMHrkszzVEtk0bHiamFSltL8mgvhFrHQkjCEK1veJzwIGAfWYdrDfI3TAafPmsVTLo5hYBiArCtLCojme1iGBhQWzcMZAtws0sePQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7745af93-a97a-49a5-e899-08df55b9b56f
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 06:00:21.1028
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +83kDJ5adb8mkbhHBG53S4WLL/nbudGN+HI6P4ccNCb5dtDwhL8eKloj3QbifxUgNwv1MzzRYW5SR6pmnv0GPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9180
X-OriginatorOrg: intel.com

> From: Nicolin Chen <nicolinc@nvidia.com>
> Sent: Tuesday, December 1, 2026 3:34 PM
>=20
> Inside a confidential VM the HW controls how the DMA translation works. I=
t

which HW?

> boils down to a single bit, either the vIOMMU is ignored and only a bit o=
f
> shared/decrypted address space is reachable or the vIOMMU is used and all
> address space is reachable. The state of this HW control varies per devic=
e
> and is an input to the DMA API just like all the other DMA parameters, an=
d
> defines the rules for how the DMA API builds dma_addr_t.
>=20
> Only one bit is needed, so add a DEV_FLAG_DMA_CC_PRIVATE. The bit only
> has
> meaning inside a confidential VM and is to only be consumed by the DMA
> API.
>=20
> It reflects the current HW configuration:
>   - True, if the HW allows the device to DMA to the full address space
>   - False, to keep the current confidential VM behavior of the DMA API
>     unchanged
>=20
> Like other DMA API parameters it must not change once the DMA API is used=
.
> Basically it should not change while a driver is bound.

'should not' is weaker than 'must not'. Not sure about the point of the
last sentence.

>=20
> However, some SOC embedded devices like the SMMU, are hardwired to be
> able
> to access all memory. In this case the driver itself will have some way t=
o
> confirm if the device has full DMA access and can call dma_set_cc_private=
()
> very early, before using the DMA API, to set it up. This flow is similar =
to
> dma_set_mask_and_coherent().
>=20
> A following change teaches the DMA API to use this bit inside confidentia=
l
> VMs. A future series will let TDISP-capable PCIe devices control this bit
> as well using the TSM subsystem.
>=20
> Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
> Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
> Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> ---
>  include/linux/device.h      |  4 ++++
>  include/linux/dma-mapping.h |  4 ++++
>  kernel/dma/mapping.c        | 21 +++++++++++++++++++++
>  3 files changed, 29 insertions(+)
>=20
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 429e39f647cf9..01d7877d0b571 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -604,6 +604,8 @@ struct device_physical_location {
>   *		ancestor device.
>   * @DEV_FLAG_OFFLINE_DISABLED: If set, the device is permanently online.
>   * @DEV_FLAG_OFFLINE: Set after successful invocation of bus
> type's .offline().
> + * @DEV_FLAG_DMA_CC_PRIVATE: The device is able to access private
> (encrypted)
> + *		memory, no shared memory bouncing is required from the
> DMA API.

is having both CC and private redundant? or just using private may cause
confusion on other usages?

>   * @DEV_FLAG_COUNT: Number of defined struct_device_flags.
>   */
>  enum struct_device_flags {
> @@ -617,6 +619,7 @@ enum struct_device_flags {
>  	DEV_FLAG_OF_NODE_REUSED =3D 7,
>  	DEV_FLAG_OFFLINE_DISABLED =3D 8,
>  	DEV_FLAG_OFFLINE =3D 9,
> +	DEV_FLAG_DMA_CC_PRIVATE =3D 10,
>=20
>  	DEV_FLAG_COUNT
>  };
> @@ -834,6 +837,7 @@ __create_dev_flag_accessors(dma_coherent,
> DEV_FLAG_DMA_COHERENT);
>  __create_dev_flag_accessors(of_node_reused,
> DEV_FLAG_OF_NODE_REUSED);
>  __create_dev_flag_accessors(offline_disabled,
> DEV_FLAG_OFFLINE_DISABLED);
>  __create_dev_flag_accessors(offline, DEV_FLAG_OFFLINE);
> +__create_dev_flag_accessors(dma_cc_private,
> DEV_FLAG_DMA_CC_PRIVATE);
>=20
>  #undef __create_dev_flag_accessors
>=20
> diff --git a/include/linux/dma-mapping.h b/include/linux/dma-mapping.h
> index efde0e5a58dc2..3cc38db4a7490 100644
> --- a/include/linux/dma-mapping.h
> +++ b/include/linux/dma-mapping.h
> @@ -218,6 +218,7 @@ void *dma_vmap_noncontiguous(struct device *dev,
> size_t size,
>  void dma_vunmap_noncontiguous(struct device *dev, void *vaddr);
>  int dma_mmap_noncontiguous(struct device *dev, struct vm_area_struct
> *vma,
>  		size_t size, struct sg_table *sgt);
> +void dma_set_cc_private(struct device *dev, bool private);
>  #else /* CONFIG_HAS_DMA */
>  static inline dma_addr_t dma_map_page_attrs(struct device *dev,
>  		struct page *page, size_t offset, size_t size,
> @@ -357,6 +358,9 @@ static inline int dma_mmap_noncontiguous(struct
> device *dev,
>  {
>  	return -EINVAL;
>  }
> +static inline void dma_set_cc_private(struct device *dev, bool private)
> +{
> +}
>  #endif /* CONFIG_HAS_DMA */
>=20
>  #ifdef CONFIG_IOMMU_DMA
> diff --git a/kernel/dma/mapping.c b/kernel/dma/mapping.c
> index 82e701648d604..ded585b39fb92 100644
> --- a/kernel/dma/mapping.c
> +++ b/kernel/dma/mapping.c
> @@ -501,6 +501,27 @@ static void dma_setup_need_sync(struct device
> *dev)
>  static inline void dma_setup_need_sync(struct device *dev) { }
>  #endif /* !CONFIG_DMA_NEED_SYNC */
>=20
> +/**
> + * dma_set_cc_private - Set whether @dev can DMA to private memory
> + * @dev: device whose confidential-computing DMA access is being
> updated

not sure what 'confidential-computing DMA access' actually means here.

> + * @private: whether the device can DMA to private memory
> + *
> + * Called when a device is known to be able to DMA to private memory.
> + * For architected CPU integrated devices their kernel drivers will

still no idea what 'architected' implies here and why CPU integrated
devices are special here.

> + * self-accept using a driver specific validation. Other devices will
> + * have a userspace managed process.

'userspace managed process' is vague.

> + *
> + * DMA mapping must not be active when this flag is changed. For CPU
> + * integrated devices the driver should self accept early during probe
> + * after validation. Other devices have this flag set automatically
> + * before probing.

does 'other' include *non-architected* CPU integrated devices?

> + */
> +void dma_set_cc_private(struct device *dev, bool private)
> +{
> +	dev_assign_dma_cc_private(dev, private);
> +}
> +EXPORT_SYMBOL_GPL(dma_set_cc_private);
> +
>  /*
>   * The whole dma_get_sgtable() idea is fundamentally unsafe - it seems
>   * that the intention is to allow exporting memory allocated via the
> --
> 2.43.0
>=20

