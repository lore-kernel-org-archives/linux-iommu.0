Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796798920;
	b=WWM7rEledg3unNZJONeQUJAmwkdTVUrVYdQJTxu2e2GdRT9IwhLKtaeXAw8st9YK/hpb
	 8lmXIARDxWMJ4Lz8bB5fCK/5dXVv2+t28P3rSoKfLdeZQTwL1C13k3GU77bZ03/30HkKY
	 SR0e4oBWKeTV03s1NtvCSV38ZzfQXsAkY4BUUzjBP9ysJd5tjqUFGbq7EZI5tFoSfS3UY
	 XMj0U3iDVi4bMXLxWPhC4ZFx0jNt3O5CVH2u8s/dtbe923415Y0pOdRNfcJ1dwDPiOptt
	 to6p8svCw2v7Zq3HiE/eEy2RMcO9t7pm3pI9k9fOKS/JKxnHTClB8FiCvU7te0+6H+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798920;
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
	bh=5prqew7QG+JXh5jz1YKYW72nR4G8vg524P4OhB+Fcqw=;
	b=XJ3kR184ouMkrevc3oQjlDbROrODNPBf4bqbZqSUSFK5vz4dxm8r8IbXP8jErXhbNRSR
	 tyy5rEA02MlrCCgewgrlbXZtzmNs0ZBjTLp0b19d4OwH4NTN69HofuqK/DQZFxPc3Puur
	 JjuWq/WpwAc2xeOkidVpPo8FkVOfMHI6MvXY2Iuj2diMeKiNIyIT18Wb2n6Eig5dG2hvl
	 j+7V3fG0rww2xJ2gGjrM58Yi3TM1BS2lN0B8cdGKWUejs3MIMBo4aru4EYd0NotSC1SIT
	 uRlgiXwlxqhCk1dBJYmx9CI0tyG9gDPhvnURZ/Izzhdq8Q+6EpKKs2DLc1TGxuoKUXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gvGjy8rz;
	arc=fail smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B76606A32D;
	Wed,  9 Dec 2026 06:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B76606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gvGjy8rz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796798921; x=1828334921;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=5prqew7QG+JXh5jz1YKYW72nR4G8vg524P4OhB+Fcqw=;
  b=gvGjy8rzdkEs7nA+o1oo0KyO1Gx+K77OwG/Z8fgte2skc7Q3I6b3pNKw
   ABAKNQoQ8sPhPp66bW+5DLclx2ZcQukmfvgUKHxvzAFzE0WLeSho+xCKb
   TNxBb2S/z3NWOyniDd24yxKVNK/xZ1+8TfdtJTJFimQHqwm6hsZgmhgoM
   se2sLqT0OCOcVE18fNlULh3oFcRkQiafB+khMgBi7n14mMi0y3L7KVVsb
   V1rUlKDclc6odA+DTBxm/GhONbcKS3ghTou5dMFIJlWfNt7Id3XEvraYv
   lFYBOXsCsOeuf6GlQVwXEwVPPeyVk2uFoh3nV4HoPZ1bifNnsdrovuQ0H
   g==;
X-CSE-ConnectionGUID: l7rUW3AsS86g7zRjPIOF2w==
X-CSE-MsgGUID: 9JlSqbguRLWgiqcD4hZt+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5763535"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5763535"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:48:40 -0800
X-CSE-ConnectionGUID: NIxGvhg3RGmOCrX8au91dQ==
X-CSE-MsgGUID: wO0OdkdMTHic1JMnaW+mog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15326285"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:48:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:48:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 22:48:38 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.31) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 22:48:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=joVyauzFD6yCsEkTOwGjUbYR+Ppey1V5TpxBV5ycNDqX+fSdhBW8fEuBBcW1ieUU0R4ejpU9prDldLEz0c6mMaUAvhU+rpTxgKWGk0nNSOj9oa23oPmDlUODJQieSkPXQp2NcCAxdmIqX6N82JCv0Gibb1+Og3mE2idglStaqFjnWLjHuj8bGeiwFItpByOzY9TwJI3/roV/hIEQ65JE1h07wuJyXarzaIc+JGgscyf9EexYnNzNJdMKr9fXaqWsyejIrutZux55XXWnLX4XUtqIDV7fKzDupehy2gSwYxbz7mAASTCb9UtnOduOuukBf6EulHh3y2sHIw2GwMNO8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5prqew7QG+JXh5jz1YKYW72nR4G8vg524P4OhB+Fcqw=;
 b=H97ZWWQNSfw5nGSa9NJ69rBGXmIvVUQ8Nyk9uf/VzFPMj+7if/HWpWYLIH4lSZyyHAvypEgs2s7M6SGeJdc8KixZGLRWVaV5WvgwfP0CRYhYeX9ZeKHG3g9D0WXLEqwq1nu+vtIsAZ2+cL+4H/hLFRo3CFa5JFSJiqzs0w4+n1bBiMpLBTqPwrteggFLkmHoTrmCcDNiLHdgHMFFdK9mc4LvQATyeN3QcPjLHidSGoDjiA2JjcQ7Zx0ClbaONrU1xaRpxEfFxBo1XMD41yAZzPR/6MDBEIQS015k9ZHhVvkb3jgYfR08Ye7TGWwS/FPEii4Gfs2x6Kv0gQzc7xpKPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SJ0PR11MB4928.namprd11.prod.outlook.com (2603:10b6:a03:2d2::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 06:48:35 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 06:48:35 +0000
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
Subject: RE: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
Thread-Topic: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
Thread-Index: AQHdgWZ9y20GKik7iEaKIbeHDSzqh7dUTmiw
Date: Wed, 9 Dec 2026 06:48:34 +0000
Message-ID: <CO1PR11MB4835139D5DF0597DFA68DD628C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
In-Reply-To: <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SJ0PR11MB4928:EE_
x-ms-office365-filtering-correlation-id: b1c81ca6-d27a-4696-564d-08df55c07257
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|921020|18002099003|38070700021|10067099003|261028144727099003|56012099006|261021123027099003|261021135927099003|261026140227099003|261102123227099003|261021121427099003|261026121527099003|261022105027099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: gu1PGQT/2p6XtFuqEuQMM4Es4wbNtFxIgpYGX2dgH8fO4E2gx3XjpwCZXSExJASKVWroi8JvCAL4xg0i9cPzygM4sr7c04lA9u8yZXerqOv2rEJUrdeN+XEjgLhPyae9Udai9sHTDdYEUDnNCcIpMNZKnpHaM5U+NIEJW/agUKhaE9aoDALaYrQNycn7jjV4n5LlYr+GwMtFNli76WhBP8NZT9QrZm9mxw2MZGwx5C9K3mlVixD6G5tOQGikDxwGkJNVPMqAtL+9r4z5gos2C1U6Mtvvo8REsiGlD1HcvaqS8IANhXfYyokpDCKz7lyO+dPhfo+pvI62YZGH/kifKqNqmqthjyk85QGOgkjnFOaDsA5qmgE4Pzi98sBGmI8cbC5mU6efC8cdzDHyV3bgm9vLvnd2iW0CAQJBoMusl96PgNi568s/1VLmSDmLg53dZayMVOFxObPMYYFewrTxYSeKYdaZJ9h/c2kBjdMiuHrajNfk4ByRpIyG6lYknk2xfQST+g81oRWw6MnxJwyBPJfN1WXFN68tUtEgse3WyxxiVLId2RvhnSMr6WC1/15+eE57bG1ddwaJRCeG47aONuw1a51ttCK+21niQjtGC+Z3Gyusp4mQ/cmSQxQgVYupk+IHIrq5NA9zxuzyVlAwXSLTevC2AIERHn9DlgzfFdMciMI7+eN1mxGC898tTBU2N2BBpT/KxJbpktBEgdFrTAz48S0pmcTmxAlgxkLcl5k=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(921020)(18002099003)(38070700021)(10067099003)(261028144727099003)(56012099006)(261021123027099003)(261021135927099003)(261026140227099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?EtEI30SYnFbadskcH1H6KgrU/HGDrFHjLNexmGduiAbrgdxaAFy5lciG+bWm?=
 =?us-ascii?Q?Xpn/Ly9ES9qd2MV3wVQsPDhRLbvlfBjc1owKujUjebTWkUn+g3rV2wlHBngc?=
 =?us-ascii?Q?56O1eBAhd+ZwjPhexSnDjZA5yOgqMRwF0KlMVJ4UujBlrlwRCqT4SF/qKu3H?=
 =?us-ascii?Q?UdbXPM8ip38CJuC6y8KrSauGp1ABJWfB9VbydQuObrQai/8Q4B+RW8JNQ42m?=
 =?us-ascii?Q?nLTy+U3J4K+yFJbBC7Pn9xzDquUepautcHTN65g6Dd0lUqFvk1C15scrWN/1?=
 =?us-ascii?Q?x4oSXaBI98l+L/+tnWlg3UwYfmjceQ2PU1Wz6LS+R8gVa8w9POw5hU7CYVTs?=
 =?us-ascii?Q?ldl7lqHXPw17Vk6jfk8lhbt/kjy1zwxLGZ2H2dzx9jqZTkFWncvgyQfU05vh?=
 =?us-ascii?Q?AXhtyYxyXu7TPKHimAffDzfhMq/oNU61mEr4jWGJlb3QE6gRIPx0LFWuXgS0?=
 =?us-ascii?Q?RTTpzLSnt3ha1X8UbUmR95oT6r5bWwrfTwXLg8OxmuQReaL89eJHa53fMwsN?=
 =?us-ascii?Q?e+zS8LlCdIraeXS7ik9hF7FyME02GuVk9v0A6k/hjLWhhYEClZGtpBJeBSds?=
 =?us-ascii?Q?rxmK/CGRrW/EI0fHXalf/tXbfCppkw8YFQ1sORIvotDgdeRFkBKt/FE3Qc4l?=
 =?us-ascii?Q?Pyx/DwhqvgjMjC7Ui2aNvWIHc2UrDxSoHht49xBQJanK0uw/O48r72WrECzk?=
 =?us-ascii?Q?Wh3rFg82VTzwQtPIMqlI7Bd6+gcbkKBDbTnZJBaJ/lAjjTf+e3qPL6rhaYl9?=
 =?us-ascii?Q?VYiSN97APV+rMQNjJBM3phs/f6cdzW26wdadzbOfxD7JSaFKqtf6pBqkSPFh?=
 =?us-ascii?Q?m0LdZcLvLLR3pfHb6k7AkaW484YIvz0dkORUlAKzJwMdVSCd2skRuMzHDZqv?=
 =?us-ascii?Q?T/AiXAhOUfwsj9yFYmWNW/S4HNYdR40Q9C4BToxqFyH0ullnSJb132kMhquG?=
 =?us-ascii?Q?qyGRwVlZOjrmdrd263lEFymZX4hgKl7ZiYkcLwhTwGY3Q3JXpHqVfb32WlI9?=
 =?us-ascii?Q?LYMkE8/fjYwnGn/2tOIwMoXVVISZ03i+hsajgtNFUNWv+bFXxMVSFLL/XATc?=
 =?us-ascii?Q?JnyKxMZV2Tb+wUMiBzR4MEbr8V2+1dM+sUydyWy+m6O+ur+rohLmrVOtmX83?=
 =?us-ascii?Q?7TQLKyQbr83jVbMElOr09B5mWGd+5G/2BO1TfmlWLgPTeG/a3pvXjE/B9hVZ?=
 =?us-ascii?Q?A/iFM0WflpZW2S3Cha0xEb1Fj0SFPjw32Aayb2C04BcpSuwYD51FC6cgeqTS?=
 =?us-ascii?Q?GUciW9yQlK5vAAj0zETsnZXTWe7vVax0XsLwI43RvOoNNgQ81S56G/UB4p6h?=
 =?us-ascii?Q?vViYBfhE//dtbv611kqi5jDHRgKoPIl6/pDmh0sr3XZbrjzF4QTpc9o0TgL0?=
 =?us-ascii?Q?WLNfEzh1MBMcJxEn7ShkIMCB7zPcNAj6zWHfR81TgWNMIfR+y1uAxdJ45A1D?=
 =?us-ascii?Q?/eJTiecThaDNtP8JFZhzfNdtLjhhvIUti2pCh5FukCO1AsPt72bWr/wcRWu2?=
 =?us-ascii?Q?U/4oIiZ+doi8u4mKJnxu0Iz3rW0d7Mv9j9ElrlSaghE6uRGXYSrlicpU7LJJ?=
 =?us-ascii?Q?77+vMGOHLUWYUqkU1W5I4giSzwXlCbXuJ5RV3iE7uz+FXNarrVspaPLsqK20?=
 =?us-ascii?Q?nR0iL1SVcGscZ1IZgmuKBxn0ThKeu26LWW2gH6dk3i13qiU8ytcoWpUhhJPv?=
 =?us-ascii?Q?6JiXLTuuYA4T/AlQm2IQYOpBtE0MIh7yxS++kTRKDhua2xqn?=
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
X-Exchange-RoutingPolicyChecked: QWY7nj8QRMlDsEL7tdnRjJGhy7f48mxeaAHo8JbnY28rsNCnbqMbAD4yP3F85k+mm8+z7xEHT8OqTdKd5c/aqKLFN2PkOPNDoXMwBKyRZu3nYOuV23RpNUuStwYU0HxHQVpKpNa00EjEes9Ht8qfXuO4jOkrzPduA4ru67e9WrXVNpHId2Ky0a3H02bqNES0m2WX6EMHbjZSHB0jgjTEo0uut9VTx85T2OVJfu5PKi1rGMGRgy7qWDBOsYJ15zEqU0Ry2YdQPsCQ3AS5ZuOo9mXr8/C+WtXg3PmXXfd63JbGYe3x0bDH0TKhx6s86t/h7Wp08LZpUwonkaw8XjgIZQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b1c81ca6-d27a-4696-564d-08df55c07257
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 06:48:34.9242
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lhuquHMd+pZJN2Bbd9FUDhk3xjCbwb3yexCDf1cURYxEwQ0Oe+g3lppH7xVTTgPKvYDpZEY82+BGLgfMZtK54A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4928
X-OriginatorOrg: intel.com

> From: Nicolin Chen <nicolinc@nvidia.com>
> Sent: Tuesday, December 1, 2026 3:34 PM
>=20
> Inside a confidential VM, a device stays associated with its confidential
> vIOMMU, even before it is accepted into T=3D1. Until then, its DMA bypass=
es
> the vIOMMU. The hypervisor translates that DMA through the T=3D0 stream.
>=20
> Without core support, such a device gets a translating default domain. Th=
e
> DMA API then hands out IOVAs that only the vIOMMU knows about, whereas
> the
> DMA of the device goes into the hypervisor. Also, dma-iommu keeps the
> DMA
> buffers in private memory, which the device cannot reach.
>=20
> Add iommu_cc_viommu_bypassed(). For now, every device behind a
> cc_private
> IOMMU bypasses it. Use the blocking domain as the default domain for such
> a device. This keeps the DMA API on dma-direct, which uses shared buffers
> and matches the DMA path set up by the hypervisor.
>=20
> Linux's model requires a device to either use T=3D0 or T=3D1. Aside from =
MSI,
> it cannot use T=3D0 for normal DMA once moved into T=3D1 mode, since the
> device
> will have IOVA's that are not valid in T=3D0.
>=20
> A strict IOMMU_RESV_DIRECT region sets require_direct for the device. One
> such region is the MSI doorbell RMR that the VMM creates for an accelerat=
ed
> vSMMU. The core then refuses the blocking domain for that device, and the
> IOMMU fails to register. At release, the core also moves such a device to
> an identity domain. Skip both for a device behind a bypassed vIOMMU. This
> vIOMMU is not in the DMA path of the device, so it needs no 1:1 mappings.
> Keep require_direct as reported by firmware, for a future paging domain.
>=20
> Reject sysfs domain changes, driver-managed group attachment, and any
> PASID
> attachments that would install a translating domain. The state is uniform
> across each group, since all devices on a confidential IOMMU bypass it no=
w.
>=20
> The MSI of such a device always goes through T=3D0 and needs no MSI cooki=
e.
> Check cc_private directly there, since MSI stays on T=3D0 even after a de=
vice
> moves into T=3D1.
>=20

would a late-probe scheme simplify this? all changes here leave the device
in a state where it's probed but iommu driver doesn't take it as probed.

if a late-probe could work (triggered by T=3D1 transition), the device will=
 use
dma-direct in T=3D0 then viommu in T=3D1 naturally.
