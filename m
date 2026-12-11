Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796958597;
	b=vkcAIm8LUfr6+A1XAxABT50DpxHUnUTC0hqtqD+hgDWC67Qklt5eXKkTkapF+qLfK8MJ
	 nHnS5qn2Z6K48LB4zfcaeZH3x0H2xwrjF2cJ+gdrkxzUQdWUH6cY/5aQt25VK6/d1qjLB
	 P4JzFJvVII75fg9C8lOeqjqgduRF7fkGIJW9EtBSxIUQSfUYhZVomptDdv82XJcPhfOXk
	 ogDoNu/0L1R7dYskVkTg4CG40uxcPyjyPyhK5jA5M7n8V+31jkKkx08DSjieGlBVa8/jS
	 Xw/rNFygGHPIINyt7fxK4+qhxFa9o//50hbFfxtEWu9GyhK/8ZBeCm1vlNelnJ+Tdkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958597;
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
	bh=jMQn/jHcwRLKY5F1f10suVq+eNRFrKZ68OImCN3HT/8=;
	b=cfQMhCsc/pJVuh3vdobR/OWemQR2Jk/aTpb5MGbaz+sGByC+GG2nzetuooHLlHxN+q0o
	 58bGBEjsUpl92iV9xjz6LRHcvz8HgK7Ig3V/SCiOAnlf6/gi/v0BzeDtRWi57xSSshqS8
	 tG2ox7m9zZ2QicUeRVgknYxAPHnHuhpMrjik1wBgQuGnOwbyrCPbeBcvbVvUYTkQxtVTh
	 dxAAb4m1oyrRRJk21dhw5IgX8ra5yieuY8cueXda1SH9FQF5xDrYHqa6RDiMhVxH4sPJb
	 n+8ASs3ORsGmwT1uqhC+pNQQ0yqO4bFwaI5NuR5iRdNA+v9CrTQHIvy9w1bnMjiDaVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QxOoJBfh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050A8606A31D;
	Fri, 11 Dec 2026 03:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 050A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QxOoJBfh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796958597; x=1828494597;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=qd/i4VUe/PAOOkxYpE8Ssf5DBI4gbHpegITuU8Xrp7Q=;
  b=QxOoJBfh6JD6MNv9PSSCkBgpmAwebSzW1R6VR4OHdIFbUaM2apuvdOFp
   FF0sMTp+oqzKMTMN0KTUk/4K/ZuujzGMWbY0wA2vca7OaEkLtbyxck+ky
   2BL9TnQVaYvmypMrZRVctmYyfTuRn0dYyv3NkPfGQTtcDL50c/3aMx39K
   qPhO/oFQo+MiLRAzJGTI5bMN2Rz28vKby3p1GIvU7kZov80Bw3i5N/ciH
   i8OBvnhP5O9VfEyiITJLhg4xRSdab34fL3BpjcxqfiYtmiDyhlgreCZXi
   vHWm4zD1oN0qXj/oxSCG7R7tXZEJchAaz33w4tyuRfnLeZ6RHK362KJaA
   g==;
X-CSE-ConnectionGUID: SYhs6k7FQCG5c9HbmcD7Fw==
X-CSE-MsgGUID: nlES9SAdRoKPiq9+7GsMPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="732442"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="732442"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:09:56 -0800
X-CSE-ConnectionGUID: xZ05VaB+RpCno/qbm0b47A==
X-CSE-MsgGUID: xZEohhJ4TSeNg9z6diZ0vA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15858533"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:09:55 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:09:55 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:09:55 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.28) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:09:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OymDWAJ51QN4fKr37Asr41BWk+No0cOWxNQA3O0KWCfRzPRX/EBrzZMqlBu1pu9xMARWeUJ1ktPGMaZqhgZQuECCglc6QPgJrjKABgvO8teW9uXAOMakFe/wyW1JJO2VMk8xCImow8s5utZ7hO4SagAdLz0a+zmd3jNymqFuzjXbMrL5eniPEY6M9gQSLY59jKNqvj+9FHJBxlCS+BSA4d+MUWmGR65eXMkQm3iA1psxrsINJH7xXIE7TVvO89NtufZw/hLo+VyqF3/mSglapdfyKbqJlpFEhhscvJ+MfixBNSbYkk4qs1Wy/GAO0GXWI44noWtaMAeV3zWcar8IzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jMQn/jHcwRLKY5F1f10suVq+eNRFrKZ68OImCN3HT/8=;
 b=KwY8ziTTGOcL/Yq9gRrgidMQPxLG8tBAMObHmD/iRARhdUr4gnZhX3lZaRTghEB/jwiflahPIL1vmW3EhAcDSSN8Z78iGhH0t5NJxyOuiTKJ09lUr/z5gK6V8OZUq5wwhf1UFVGkqwsMkeE9AZ53BRoPRnZFQ0qtV/AcoYQcECcXnhXqo9w0Qd86v2EZC0vdbKf+qBWKiKUDb49IifjlhgF1RmzMSOqr8o25F7j9O7j+r5L59QasPFj5Vf2LgvoTedI7gXdDKNDYmWbkso0yaXVriRKYGJ66zvNRV/bHhIVjX+MrTqphq6GIkaC9bj8FO3E3wb7Ems46PQeTnSfvWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by DS7PR11MB7885.namprd11.prod.outlook.com (2603:10b6:8:d8::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 03:09:47 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 03:09:47 +0000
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
Subject: RE: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm VSMMU
 (Part-1)
Thread-Topic: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm
 VSMMU (Part-1)
Thread-Index: AQHdgWZyjnnaDQ3bmEKIjJYHPnCAordUOvOwgACNwICAAmxg4A==
Date: Fri, 11 Dec 2026 03:09:46 +0000
Message-ID: <CO1PR11MB4835D267410B32D1C8ABE3B58C532@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
In-Reply-To: <20261209140113.GO139675@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|DS7PR11MB7885:EE_
x-ms-office365-filtering-correlation-id: 44492df2-3e51-4d65-6526-08df57343646
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|56012099006|11063799006|4143699003|6133799003|20052099010|18002099003|22082099003|261102130727099003|10067099003|261102123227099003|261022105027099003|261026140227099003|261022075727099003|261021135927099003|261021121427099003|261028144727099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: F4DZ4GlRG8/OYlcNrv2JyK4waOR95jmVFvBxe/Jvx3+ZdQm6ie7R5RlzGoDjcrIZJ2tAqmUDk/bFDvwcZeSvfhYmIq8cJOV14yXRPfzSsjwaMm1VZFZpOq2/Z+Sfk7HBMjgaBZ0GVu+xaV4FQXmFCvFs4wRFAj86w5oJeREgPeb/C1n5231kzeNUasc00DPFuGTxA1tuprKIXgtbaySttWzseYXAkj88OpLzWj5z/cWo9CQSRaxgZ0+q1dF5fuh8Jp0ya1TwJ0kB+du3lmNppWX6+/QPbpIoi6J/JFKrLRG0TJK5dfi/aYfPwUkgN2jcLkjxSwu3cF4i3oKPIkHQ3wbwyCVNaMu+CuT+t92lmsfxDMi4Aax87RFv0OBKvFfNNQsXD3U9jtgu/UPuNNyFFJCxWPAq0OEcbWLxqlUQUslXyTVA9Fn7TQOOVA7j+mwKYbrgLQ4FQmbYvZMWtaX7MDTwDom7XcWg7fScPYg4HSm9E+6gvH9uKq1aP3owaNyAV5PkoWfj7Ej05gvzWS/6FnPKUfMX/EntyRW5GzrPbDM0e/1tTbRCYeAPMSfO1M4EWZGEWC0BxRIuWkatiFQtMncAi0VG9NKK9wEI79UnlLjnyDQFUPILJlYHFM2ecGbk0Y230im5KcRgiPK0SlSBnDBuY1m17DGtLulljxLe5RvnR9I73S2cRg72MycLzszPTarCGSqjU3Yc+tDFGlnbKlbWEUqt5YgNz17Ukp8jnjU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(20052099010)(18002099003)(22082099003)(261102130727099003)(10067099003)(261102123227099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021135927099003)(261021121427099003)(261028144727099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?bMrfYva/es6WrfdC5d73TdXcK2wonykuqpjP6RAVNqvUMD4zksrwcu4l9jKi?=
 =?us-ascii?Q?7dAfkQ7zjFXVFrS4gV0uWHGXTd6I6kNfcbJGd7TkwB94Qeebqi7dwu0tJYt2?=
 =?us-ascii?Q?r4ryJ08pHmsng03hWQoojeEYZQXd9EH1kKeEgVh/X0ISx630S3KBlblkKrIc?=
 =?us-ascii?Q?xnQDs/GuggYJjZloTLpkzrPA835l9DsNxr9dIIqX6rHCm6faAybbZhQE/5LL?=
 =?us-ascii?Q?fHDLNsg2g6nl1/YOkC2SAYPitR5RSKZi2G1oKbrubtArQFkFbYjSMbF1LTHW?=
 =?us-ascii?Q?h86JpVFvFUfGbK0p/Hp6f5BiRYZTSYURs4EgiExQm5YHW0WRUPxf1SsAIBLw?=
 =?us-ascii?Q?HiWUWDUKgLfTncJL3h0wYpPCzQjAmfelWIW1ULsj0kMuJXZ0MMqZtEbQPUF1?=
 =?us-ascii?Q?dxqGnR1QG4rUwbg6Uvt8lM/rWdqbmfZHQUY3fsY1qWY37KevecelKXwzSWBQ?=
 =?us-ascii?Q?1/Fma3hcPHfzvYbk/mjvx4BvkHKhWavjJCdl/G5dq2Ek6aBXA+5iav+puGa/?=
 =?us-ascii?Q?yl7sXTWXTL9r5F/P69bccbbJUby4l/vHtiTXJwLfIKL1LhG9bo9jhGcYP9u9?=
 =?us-ascii?Q?Fhg9UuGtsFalTbk4dFdb/mabaQRCLXiswG7ctHQ4zol808c3Y+Sp0+eyC4I+?=
 =?us-ascii?Q?E7vynWiuOg5tGX//z/DObnhhTexqymNo7xO/bNt5xsSEKacK86d6lQQ/DXEc?=
 =?us-ascii?Q?WeWeiUQW3JUe9AMYkkr2LUzXcBbjnQ0imsir9mA0UWYPD1PWlr+2b0EN34Xg?=
 =?us-ascii?Q?W5c6OxzDmMHeCallCxT/bbYw9Lze944o7Vnf8KYbSAr/VfK+iTUIxoBDGhvW?=
 =?us-ascii?Q?xFuvwE48E3/+4BKN7axDZhRtpNevL5vU4knO+gfwZPAr3zN+Nm8Oy1jUnehx?=
 =?us-ascii?Q?QMr5HRNuBw/+CS3I4BxvMDAScmscifi94YCdRYnLEGirTucLo8EIeBJFUSV6?=
 =?us-ascii?Q?gEdHbbhewDDCyA8IAnR5MzKzIuygNQJaS1DQY1Z9cf88ARSARdzEL9bDrQo6?=
 =?us-ascii?Q?hvjcmlDKkhEQxnS1V4Q+OZIkK1752YGVtZwj42GU9iw+NfNemF35TkkD3YfC?=
 =?us-ascii?Q?QxxcG/uadKkwT03hWNZnVu8M0DyY+f4V4LZIyCHwSlJ/1RaiaovVnue7UeGU?=
 =?us-ascii?Q?mi+eHPB3B3oHSo4q/8Kh16k1z3yGWVpXlK9R2QOc9VERvgbaTr/22cXV8rNl?=
 =?us-ascii?Q?nn4/QXrp/PtezMoBk7T1cD/qGFHfMRgZwqZ7d6kZmwLyEdLwBNLOcQvTcGhq?=
 =?us-ascii?Q?8DVmLV4IJLMFL9sv4Qna0QFKcrg28oMzOFg2J/Xjen/IeM0Uxe7zddZNkK8O?=
 =?us-ascii?Q?QMq3cfMVyrjHUVgWKE4Q+DYPHiicuVGDLyRQOQ2VJ0B2xpGVO7PqNotZp9+n?=
 =?us-ascii?Q?4WybaP5ePH2fG4Z8isl/XJeM8isYfvWERZDoFy4h2RMCT43yq6wgWfxD09lt?=
 =?us-ascii?Q?9wUqIU9hR8UZJ+yVMFmq6W9+FPW5+Att5qOMEPLSr06L3krSmI5Hr19KdBhx?=
 =?us-ascii?Q?D9FX0cxDjcj9rQCLN3bpLgvjg9wNR5g+kdo9M938U12mEYCH2wNUeXTlK4JY?=
 =?us-ascii?Q?eDgtOL30U4Yi5PfYz/ACYDZL/HM0T5lHz8tWuz+MndGh6lAJl38Hd/kLsk6B?=
 =?us-ascii?Q?LbKcMnIg395ucG9ZH2xMR9BC8VB7EO9E3W3kIONjtu7h3FlgKXPEFQhSFRob?=
 =?us-ascii?Q?2td/wUm+acyA1pQVmWf4kozCswmDf/n0IFxG9vH7JTMlsDDBBzvWH2mnAB3C?=
 =?us-ascii?Q?Xg3A12cRRg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: aS6uyYBh8tEjUhYgUZis1r7AutKbbmTqLjI2p8JZMp4FmajB2pJ/OdgGFo4efq+CrNk/wu06EiKaKCii9oVn5SrkX9xWFg2VzkHyDIEkl+bru6ag76z317lX3Q1ZHHkETicWRWkhgOOMcymkwsD3hOut/JnDSB/ch/uPbtpO/n/WeosUzVp3l4SBNSyZK/eIbok9+XaZivhK0BLZrwhkHQHeQ7anavwrva0Sk4AEOWcubW3HQWpa8Ptg73MTkPrVURgFnznVymd4Xer1epSAqJIj9mZuViLnKzIoxZt1ianwx68njg9Y+082qmuOHKKhpxYsA5Z0oXQ9JUQU4CkwcA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44492df2-3e51-4d65-6526-08df57343646
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 03:09:47.0107
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: y+TMWjjEedNjb1R2xwPSgYCBm86QE+HQrLwScbQjNG2Q+6ehtMD1fhPL2hv2H8eH9XD+/xJR254uV1e7bSOLCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7885
X-OriginatorOrg: intel.com

> From: Jason Gunthorpe <jgg@nvidia.com>
> Sent: Wednesday, December 9, 2026 10:01 PM
>=20
> On Wed, Dec 09, 2026 at 05:47:39AM +0000, Tian, Kevin wrote:
> > > From: Nicolin Chen <nicolinc@nvidia.com>
> > > Sent: Tuesday, December 1, 2026 3:34 PM
> > >
> > > This series prepares Realm guest IOMMU and DMA subsystems for
> devices
> > > that
> > > are present but not yet inside the Realm trust boundary.
> > >
> > > Inside a confidential guest, we expect that all the iommus are going =
to be
> > > T=3D1 aware; there seems to be no interest in supporting IOMMUs that
> handle
> > > T=3D0 only. This means they only work on devices that have been put i=
nto
> the
> > > run state and issue T=3D1 transactions.
> >
> > there are three possibilities: T=3D1 only, T=3D0 only, T=3D1 and T=3D0
> >
> > "no interest in ... T=3D0 only". then any interest in handling both T=
=3D1/T=3D0?
>=20
> AFAICT nobody has an iommu that can handle both T=3D1 and T=3D0 through
> the same translation tables stored in private memory.
>=20
> Maybe a reworded description:

this makes it much clearer!

>=20
> PCIe defines a translation architecture for confidential VMs that
> creates two independent IOVA spaces called T=3D1 and T=3D0. The three
> architectures have choosen to implement this by binding the two IOVA
> spaces to unique IOMMU instances, and thus they end up with two
> translations. Further the two unique instances are unable to walk each
> others page tables because the T=3D0 instance can never read private
> memory and for security we don't put the T=3D1 instance's data on shared
> memory.
>=20
> Due to this vIOMMU presented to a confidential VM controls either the
> T=3D1 or T=3D0 IOVA space, not both. Controlling both would require two
> vIOMMU instances per device in the guest, and two copies of all the
> translation tables.
>=20
> Linux does not support two IOMMU instances per struct device, and we
> see no use case for a device to concurrently use both IOVA

just think loud - is it possible an exporter creates a dma-buf based on
swiotlb i.e. shared pages which is then imported to T=3D1 device? if yes
will it be rejected in certain path before T=3D1 device accesses it to trig=
ger
a iommu warning?

> spaces. Thus Linux expects the VMM to optionally supply a T=3D0 vIOMMU
> for non-TDISP devices and a T=3D1 vIOMMU for TDISP devices. Never both.
>=20
> This design flows out into the DMA API, a struct device is either
> operating in the T=3D0 IOVA space or the T=3D1 IOVA space, never
> both. (ignoring MSI) Changing DMA API IOVA spaces requires rebinding
> the driver.

yeah this is an important note.

>=20
> When a vIOMMU is presented it is used when the DMA API is using the
> T=3Dx space that it translated for, and it is bypassed when the DMA API
> uses the other one.
>=20
> Like all cases when the IOMMU is absent Linux assumes the translation
> under a bypassed T=3Dx state is IDENTITY.
>=20
> Provide a way to probe a vIOMMU, understand what its T=3Dx translation
> is, and then handle cases where the DMA API is not using that same
> translation space.
>=20
> [Nicolin it would be nice to generalize the code along these lines and
> make it so a VIOMMU that is T=3D0 works correctly if the DMA API is in
> T=3D1. This series only handles the reverse..]
>=20
> > > While T=3D0, the device remains outside the Realm trust boundary. Its=
 DMA
> is
> > > translated by the host or hypervisor:
> >
> > DMA is always translated by pIOMMU. Just about which page table to use.=
..
>=20
> Logically there are two pIOMMUs. Like Intel has two scalable context
> tables, and the secure/host is selected by the T bit. For all intents
> and purposes that is behaving like two physical IOMMUs

yes

>=20
> > >
> > >     [device: T=3D0] =3D=3D=3D> [hypervisor] =3D=3D=3D> [memory]
> >
> > so a DMA doesn't go to hypervisor
>=20
> It does, it goes to the hypervisor controlled 'scalable context entry'
> >
> > >         |
> > >         +-- (guest association) --> [confidential IOMMU: blocking DMA=
]
> > >
> > >          Legend: =3D=3D=3D> DMA path; --> guest topology and control
> >
> > what is 'guest association'?
>=20
> The TDX module controlled 'secure scalable context entry'
>=20
> > > After reaching T=3D1, the device is inside the Realm trust boundary. =
Its DMA
> > > may use the guest VSMMU after RMM binds the device to its virtual
> stream:
> > >
> > >     [device] =3D=3D=3D> [VSMMU: S1] =3D=3D=3D> [RMM/PSMMU: S2 + DPT] =
=3D=3D=3D>
> [memory]
> >
> > what is DPT?
>=20
> ARM's word for the mechanism that protects translated memory
> operations, since there is no IOVA. (securing ATS)
>=20
> > > Then implement SMMUv3 support:
> > >  - Let a CPU-integrated IOMMU declare that its DMA can reach private
> > >    memory, so coherent allocations and streaming mappings avoid the
> > > SWIOTLB
> > >    shared pool
> >
> > why highlighting "CPU-integrated"?
>=20
> It is a distinction from a PCIe device that has to discover and change
> its T=3Dx mode. Here we know the SMMU is in T=3D1 mode already because we
> asked the RMM.
>=20
> "CPU integrated devies" means devices that don't go through any
> IOMMU. The IOMMU itself, the interrupt controller (someday), and DMA
> done by the RMM/TDX/etc would be examples.
>=20

this can easily mix with RCiEP. any better word?
