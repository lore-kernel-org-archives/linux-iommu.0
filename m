Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972430;
	b=wlBeArx0JM7uYES7sWhdK8y6sLduzCYtXa6WxPweFlG5vFUJUTUgJbfumQPdoWQLNpTn
	 UEEVpWXKrp2lTde6eSZnPKmzxmJET/8uOVqWThWoKslmsbSyIiarSBREt1Ee7KqJDHTuy
	 j0JbSpRPv9OySGnp+tgW0oSpPKZvilEKaJn5BLNyt9PFSaKdK8vBihq4EgRqTdlh/QDWD
	 1q54DpKc9YMTfuH8x3ICyHo8epYBDhPo24+Rqdz52EFhgR7cokjse2r7hH/KOFYUFgfpR
	 D9CYc/65LjdGDiF2FsuGCPtNqVTnT5Oc/yzhQFi/VdvpHRrSstyJDRJrcDevRo6ecTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972430;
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
	bh=nl+V63UwASU52HTom5sxEA0jkC0VkWhkRul53/XmBcc=;
	b=36qAOvJCq1gaQMKMZUb3eEo9iGFtZ2DhqmZS9QA+foDCRUr9YuKK0v2QR7wxltwhlFOJ
	 j0hRFLzmsP1MfnPUPVVnWKbDtqhh9H6D0o3TioKNHTGPEHKb4qqKH9yUM9eYN/cSnliTL
	 C1tamt9T53brAvlwppvCCRdBsPthvcMWHI08rrpJVZx7/G7HoFwWRvzJnZe7kxcK8YUzM
	 aLBVQ5ZJhm+5kvhROh1D0eN5+s2HMHd+WoksUvWmiw9E2VDg8f+5Yi8qK5r1LeperHqIJ
	 QDitEWsttM6TzAZEzOY6LsO3J+o7ASXx3jLE6/ligFBae+UEZqeNvnruZHsME2G+org==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Og+Uy8ij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B11E606A327;
	Fri, 11 Dec 2026 07:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B11E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Og+Uy8ij
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796972430; x=1828508430;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=nl+V63UwASU52HTom5sxEA0jkC0VkWhkRul53/XmBcc=;
  b=Og+Uy8ijIvI0Fo4VZiREEZstZo6R90IO8LRYOjQLLdOrBSRHv068OUDA
   /SAV0VHTDLhpvUKxPv7A04vljFrrcuTGnBomURf9W84aqaihEZ4FJUukV
   SARv82/iCwKyVdGFBmjgSqrvsN2TWMK/MHs9nzwoNKw6unrrW1ePEcxZ5
   s4YzjHc2MVGbW/e/Uq9MCUpnTZJz+ZI9P6OfK8C8QfbSuQR+AE93tl+5T
   yZspgJro9ifdmYTXQKaw1qXLyzO4thLcs08ZR/QokDWfaSew2I2xURNZA
   WIpz1HEAJ+Zt0BmxRTpPH+mA7HK04is5K2mdkymEGfm2Mctew8TK5eHHu
   w==;
X-CSE-ConnectionGUID: xnlLZqeSQQa9wXYPp3jHhw==
X-CSE-MsgGUID: tVpteFF4TdCXTkPGKUw4Jw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5867719"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5867719"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:00:29 -0800
X-CSE-ConnectionGUID: NNHekmMRTg2VwKlwZ37fOw==
X-CSE-MsgGUID: 1Eg4mycgR9CSMcLlJWCL8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15812743"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:00:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 23:00:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 23:00:27 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.20) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 23:00:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iiHyGuc3OUJuYRscLEEBwczfPt8B57zk54tFCYqElwmWAZ96BqBTGKMA8bfGGW1o2HxienvWgFpyvIf4JT9Jmiv394FvzkAprt66GKEVkKEAq1nX/Xa+rq8iU3P8LH9zgLRTkA+3LhSAFN90PkfRAdJKrXoS2KfeEnSGfnCVvyja68fAzMMfjQNvb+S8ySVkuVgQi1emNe0nr4AJvU3mZ4Y8wygvfawRuVbPH7q0b9JiYqK4Bs4sYzt059/0BdZoGtGogiMa61xK+9dTWZ8Efx4tIYziZoY10gSc3DFCbgi0EWr59MDmUyudYDiKMoWBlT2nPl2Ob7sX8QIVXkjPsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nl+V63UwASU52HTom5sxEA0jkC0VkWhkRul53/XmBcc=;
 b=zWZ4jTI6sGliKfrtVzqTs/90w1m8B3sQ11uQ2S5f4v8fDn3YaWPHFLM2n7yfLUbH37cn/zPee21pav2fWFVa4OZ4mtsy6kxRZOrwIHV9KVk6CbYoQG9DtfWjEAPYGIm4xEJrr/qTUAe7Y5uUuHadUrl4c29HpPZQARiGyQuyhnB+ctOAV23pwb88uYsjzG/t8Bj8GTC5V+9mBTd5Cbv31Kh4oS2bx1/grlbOwa13NADW14fIJxFT3drWMTFph7QPBl2cyOFtc7ZXeuXbDIj5I28fK690uUfLVyX8Ujxg4Oot03thn5L9DLIT3wdTkAxfJYFpgd/28BhB/Fh8EyNWbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by DM4PR11MB7373.namprd11.prod.outlook.com (2603:10b6:8:103::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 07:00:24 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 07:00:24 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: Nicolin Chen <nicolinc@nvidia.com>, "joro@8bytes.org" <joro@8bytes.org>,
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
Subject: RE: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
Thread-Topic: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
Thread-Index: AQHdgWZ9y20GKik7iEaKIbeHDSzqh7dUTmiwgABzewCAArXWMA==
Date: Fri, 11 Dec 2026 07:00:24 +0000
Message-ID: <CO1PR11MB48352A9669F87C51708B8B5C8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB4835139D5DF0597DFA68DD628C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209133650.GN139675@nvidia.com>
In-Reply-To: <20261209133650.GN139675@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|DM4PR11MB7373:EE_
x-ms-office365-filtering-correlation-id: c1b73e8c-888b-4dfe-bcc9-08df57546dfa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|6133799003|38070700021|18002099003|22082099003|261102123227099003|56012099006|261026121527099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261022075727099003|261022105027099003;
x-microsoft-antispam-message-info: pFe/6xTJAbr2fNZK+V6PR97wLPhaCP4h8KezLtyzx73K5kXNYvWnKckGjzZnDbhb0Hg+FKVL0g7ckt+k773juDF0/CtlIqmqbNTHAqUDETJalA1s2ShfbqumbnaZS/valRm3CeBSNa5p166vWQDHM0S5Il4reVZcHAVddZIJ1fs/eyCSab1x1ULGSxmP4Zne4lHuMkoBpuvR9I+e7olFk9QqWlnFURj0sN5l4TO6mcLTX2lJLcazMGpsij/wM+6yhP68tlQrmylbhizkuTRxVZxLIFWG9UzR5n5lXzGJ1z17YWUkswuc78fEVfQ+z9fbajt1st4cyOn/VdEowsrND1q4Uyijz0OQf9N3ZX5hxY5+12dlsdq7IPVA5Cx1HWk8on0egfEPzcLA25KwTjeZPopGCWHiXWjvvIdhiJvn7fdKJn5K2dNIGJjPHRjY9WJf/3hMFLOm/PGMYg70eJlX0EHeEWJcWWGjG1VPCx2EzttI8htp0P/8EGX7E7IfSIv59qeLrhLmZ9Z4IYiELMJ2Un+rx9PiJecmJayW/Ap/ySpMEQbq07usFnjBJdYdAn4H+Rcuv0Hlct+NXojmAl4GuuQBpjT6hPqYQybuH6mZ9XClEX0gSOhixUQ64MKFAqta6Q2gX3dMis7jiHH0CJbBLZuhcVwi7p99/I0fOIGOHTAQuM/gh4cEfAQzCLcd69d7FcIMHpS3cD30ezsgE8JKf88YLT1bXNL/G/k+hgA89n0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(6133799003)(38070700021)(18002099003)(22082099003)(261102123227099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Yq8u0odPpeS1otpy5N45u1Fl49m9A1pe1hoBldPDp3j4bYTBjh9Tg+drfEKe?=
 =?us-ascii?Q?IlXc/huL3VxAoWM4sZMhdpHbAAoTqk4g7cnwPzRSLej+lgilofoOM0gBHURK?=
 =?us-ascii?Q?rC38LpKCj+aFUXQB0MV1vGTqjHaiRDzwxQ05LqXBh1JaH/4kicnr6Mj/wZ5Q?=
 =?us-ascii?Q?EZM3u1aYn6JCd/s1XkLDGosyANmWORgwz2BLP/mqSgJy71qJIsnZYy0bqs6Q?=
 =?us-ascii?Q?f8LNu3Epe1F9EhWI92iQYU8UZut/L5UtT5xpFEZ6zDYIwIel/ZrOk0Ms7H99?=
 =?us-ascii?Q?kKNNLQDjp6d9NCmBRrQa0yZaQn1TNG7KOCTpX9ee3aWq3u0/cDz7Hh8fooWk?=
 =?us-ascii?Q?YnhH0eAj+biHyb6f98eDR4jJ16oEr+fybWvumHAkwaxbqwhPDzGj4t5dIiG1?=
 =?us-ascii?Q?Lf5CTqgL99PsbA53Tl/tz/iG2J/xGRazbd2IOByUOMH+ruj+f9AT0v3TMkF3?=
 =?us-ascii?Q?y/yVywfXOdTs21YF3JbtKa9sIlQLQBsi3Hv5umi7050dSRiVE7cRHBXWHjN4?=
 =?us-ascii?Q?S9j0V/X5ZNe+d82BvOkOFBGZGWtAf/c9nuAtLcZ2jn2biXA1P80VBmkJE2Ky?=
 =?us-ascii?Q?IQ3A2CJ8WJ5tTwP0x+37thoTe1ocaDy6BW3wbH7IXtwY2q6dGoH3NW1sKk2A?=
 =?us-ascii?Q?5hd8FXTgbSJGTTmvsL35avDRNGvtY1uculyCUci4dxbfw5nQ80W6H8ad+wWQ?=
 =?us-ascii?Q?9eLpMSzuw321esrgZEACkFCwqLwzeVWKzpjT0x8gpRZLijy/3B7fts7B5YtI?=
 =?us-ascii?Q?PGWB7YuJMOjGT4qayowSAaR373zc+JwazoNL3VmyZ4DpSAnhwBvj28fIoU7E?=
 =?us-ascii?Q?VXVbOcDQOInn8rVAOBpLE3lC3SojgewFVda1mudb79fFdvyXKwH9brsgun/F?=
 =?us-ascii?Q?uVbiieKv10Ieloo2CDLATOYWJ1OX73NOXCmu7XeQ/7dGh7d8gLeWrAcb1nZ6?=
 =?us-ascii?Q?K9ayyKP63TseXCu9lKeF2NVVEnb9O8FYG/ICve+2XJ7ENMYVvJvCW8e4CHW3?=
 =?us-ascii?Q?GjWUapwYRLxiEwmso9haHYonIwxn1U8qs8ZPSAE9ce/Op2YNWNPwnQ1mwGzT?=
 =?us-ascii?Q?1eeiYFvNfk4QU+CrSn8EYvWawD7cGkbigLYSPoyNVUYVeqwMU/1CuxofECjz?=
 =?us-ascii?Q?DrZInB6hTrIbWoYDOA6v6aYBRLM3OILu4diprn8BTQoFnHoAWoXqGesm3Xqz?=
 =?us-ascii?Q?BSmMmXmnx3jxmTLav16soPO/GV5ug54Gu3KWSqrHJ8e3Wlh6/7qBhFQBh758?=
 =?us-ascii?Q?KGyqjHAVI0pSCj/Aoobk9NFBUYqnX7jLH7lYpcLoo+2Lgtzw4DaOyokt4vB5?=
 =?us-ascii?Q?Wig8Jne/qfAZXgFGJIfvn+FpqOpmPtO9vjMYD9VYR63Npwik8J0+gR5q8q4u?=
 =?us-ascii?Q?ogDO8Przq1aZ6jmDtipdWCm8GjVOQXG05xpJAl6svGOPNZD2D+92FK0cmrCo?=
 =?us-ascii?Q?cbebLo/KCpzZGMxoUPXtjqMLsMZDqvMrVesWgpSVgVBwSKSa3aA9iB/YKpn6?=
 =?us-ascii?Q?WzQkZXsksxgvh+6vcIV+0n3/nvZMGLcmrh2ExHG8kNccVYvBLaPQ/MeN4zqH?=
 =?us-ascii?Q?HnYJkmNHVjy4UiiHuljOBY0Oz2lCe1BSr534GVJL1GWZlFDQTsu6gsfWZLBs?=
 =?us-ascii?Q?HmJ0NocYTwwuOeLAQ9JUmJ/3PkoGZK032nxgWhDHLEQX9lZ8cv0BRQypFezl?=
 =?us-ascii?Q?Qul7rw/x6oXEc9V1GKhVTfBbWfhklOtSTDsiWmgCgg1sx9w3c/6dPeE78nqv?=
 =?us-ascii?Q?xVrhB9kC2Q=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: b3gx+RozSfJZtes4BXjqGrDTnEx3bslf3YXpBaZr/vs/sZgo1uzRY4mTRfUHahQ3tc4O9JixrZr9FBAQHVxhP8Zg4ihj+u8KX+f36a+ZVhTi+ggA/K7hbVgjpIdMEkbZE+hecFxR5hL3oSzYws7fo3gw4g7bIdC7eqVvFRWOvY50hBlAlFEv0/aLS3ySFM+OxOL7ZHmHpX0engTddXsH8gCvzKApEi8R5gVc0xRmpYu8sCPt7qGGP2UXe0bap/RZb1ntjYuGco/m0M+/JrAygfX+NE0PMGckIDTtVXe//DBF/wBt4gLWM/cJDdAUWTn/C4cZH1RudG75aQCxbDWrHA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1b73e8c-888b-4dfe-bcc9-08df57546dfa
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 07:00:24.3626
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5Q/qB/iFncVkklnmidMfTDZDq740mtXB0Y2MNtPAtcSQ/N1WuT54sK3/73V5uDKtuygclChprO6TfxwMe/YXaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7373
X-OriginatorOrg: intel.com

> From: Jason Gunthorpe <jgg@nvidia.com>
> Sent: Wednesday, December 9, 2026 9:37 PM
>=20
> On Wed, Dec 09, 2026 at 06:48:34AM +0000, Tian, Kevin wrote:
> > > The MSI of such a device always goes through T=3D0 and needs no MSI
> cookie.
> > > Check cc_private directly there, since MSI stays on T=3D0 even after =
a device
> > > moves into T=3D1.
> >
> > would a late-probe scheme simplify this? all changes here leave the dev=
ice
> > in a state where it's probed but iommu driver doesn't take it as probed=
.
> >
> > if a late-probe could work (triggered by T=3D1 transition), the device =
will use
> > dma-direct in T=3D0 then viommu in T=3D1 naturally.
>=20
> I don't think we want to do late probe, that is sort of like the
> defered thing kdump made..
>=20
> My main issue is that it isn't reversible, like if we get an error and
> fall out of run we still want to go back to the original state where
> the device is in T=3D0 mode.
>=20

yeah that's a valid point.
