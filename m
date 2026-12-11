Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796972195;
	b=LxAs/kcROzvEOXgeyI7Qx842uW90KFzJQRQyePQ72NSt2vTPcabOsA2q+uwfkYaijpWD
	 LOc0N2Be+FH3kvrxGcLVOwz1uxgLXNVK9OYPShYFvrIdMwnKThsMqxMejk+aBBxFlrJIZ
	 JY8M1wpy9pv/xAvEL3QiQ0lt5X2bO7CH2fu+4Ex+wmlIeeZvheXmsUM+HCZ2ce2/OBLCz
	 yQtDpQ/xnTKsA2N4nWVvQ0toybjoVLq2gUzi6SuW86Wk8hSx5UIRGIAsdhVEJwmihXIk7
	 oMgnWjobxls+NeDdwKIJVucCXKKBSz4w0QslntGvWtbVhmtnzP06kulAJN/uyF8EQNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972195;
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
	bh=NUhyXKWl0nZO+aE7XHuZJ4jOFDXWZCAtiJiZfgKbfwg=;
	b=KUh+MW6x4FPr0czGwCqEQFWMUwxXRRfzRzIb9n+2/yTJpQxV1IJIb/jgO9AhBDmkITkr
	 P60AqnlnhKqyMjJPxcyUHKn6rIiaOuMWmiqHLZg86xLzWOZdl5cagKB9UBjtoZnpjwNnw
	 JcMPh/88M4r03t3GrkotB2/ly3HBpAMFiL7XxRrXNe7tvOEqIn/AozaVYBUb7I5ghrRNp
	 +iEI+hyqBpvM4eZBgtT0FHH9SiqD33p8gOPKZP6lBLY5dy5U1bXBXYzNRYLE6iy02X1Dq
	 zkfPLREOYA4iAG9Js/eaanYssw6pKsIzLKQQCWCbxCzh8VYIu1/q9Esz+mt4wzx7+0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZxuifuD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07E1606A31A;
	Fri, 11 Dec 2026 06:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kZxuifuD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796972195; x=1828508195;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=NUhyXKWl0nZO+aE7XHuZJ4jOFDXWZCAtiJiZfgKbfwg=;
  b=kZxuifuDJ9Byf1Nr+Kc7voZjpqs1g2bz298Bavf68NVXeGNGhRK9x00R
   jDstkRiwqoiiNedg0bRzm0DOKnJJOnm3/tjV99mnpUc/10ENK7GrzGO2a
   74UPHY/0U2iiMRMNYoJK4sG9S+rBG8rBRXJ7pckw0CnGS/QurPQVJ5V5K
   5BVqKLM0AWRHYar8C4+kPfMi7HfFKHScAERnljHxLxRkWr2q9GuaQt+Kt
   cpuHRlxa7dFUsMSinqs7Q/LhA4jMdBp4otPu0Fgfmn86+VL84PPw08zpT
   s40Kki9eumqO5+mXCA5PDnByMo/meJGrzMsDloGLrnzQ1ugVr7tQm5Au9
   g==;
X-CSE-ConnectionGUID: q+X/mftcSE6202A2qi3zQQ==
X-CSE-MsgGUID: 6jf9Gjx7Q5O9VEouzE2QgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="422358"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="422358"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:56:34 -0800
X-CSE-ConnectionGUID: Rjf8+5WpTrm43SGaq1MaEw==
X-CSE-MsgGUID: aZGC3djPR0+ivKKzNvoR8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15591702"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:56:34 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 22:56:32 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 22:56:32 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 22:56:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mC65Ut22Z/Wdl2WEBDBuIEtHrCMwTUe7z0pB/hasq3oJ8sKTkgyvp4kgLek/vAx0kRZFAjuQD2iRg0UoxKF1cI2j3FBP6IQr/Ro8x9t3cu9B11+d13eQaUHzj4hjbr0EgXhbYciHAKEW4eVV1FnTkhvhDfjxQL0HK+usEKyHQNz8NBrOkJyapy6TILYWYbg1KlaIi7tNseSLlqDfpKsV+7JEouXeG7CSYh43jiBhjGRQWAZvDf5ttHNjyRH+RJTrpKrvdXgo0Ma/kAxTsfR/JJD4qRaEg1S/LUlylLv0BhEHzDsEFImX3C1/xzFrDi32ckad6X2oCS3cUKci3pxD4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NUhyXKWl0nZO+aE7XHuZJ4jOFDXWZCAtiJiZfgKbfwg=;
 b=he5qydceX1tcsHRg9KF7Ch/59d/H4aPtSLRgCYiKT2envPUyaKYAKlBnC+YDIY62g18sRSep9oNZqlHWd1MQP4Ksdabjcj4Rh5pT4WK7zyVFJW+64b2tOl7gcn042HoVOn0pLskI3fGGkX8nb68op6Vyh2764L2ouKzpV5Q8iilD9fZTBUz2EFllswjq0bac46lNqEdEJOMhrvF3qh1KO3cy6zp5pIudb+oaO2Peag+gjFAPTDsClk1WIz5PNJ/PlHJPBU+5iitVseWc/sTPQ/LwHflrYwFGBfRgTfij8Y9LygX4/MJlz6uNS6lC/eqgW+UbmEMA4vPPeVTMGyAeKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by DM4PR11MB7373.namprd11.prod.outlook.com (2603:10b6:8:103::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 06:56:27 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 06:56:27 +0000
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
Subject: RE: [PATCH v4 3/6] dma-mapping: Keep DMA memory private for capable
 devices
Thread-Topic: [PATCH v4 3/6] dma-mapping: Keep DMA memory private for capable
 devices
Thread-Index: AQHdgWZ7bLgDXnIjIkusn3nnZMiq+rdUS46ggAB+DICAAqtz8A==
Date: Fri, 11 Dec 2026 06:56:27 +0000
Message-ID: <CO1PR11MB4835AAFBE959CFD2458ED4B38C532@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB483569F52FA5BF2896719B028C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140427.GQ139675@nvidia.com>
In-Reply-To: <20261209140427.GQ139675@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|DM4PR11MB7373:EE_
x-ms-office365-filtering-correlation-id: 80b90235-439d-45bf-b135-08df5753e0ac
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261102123227099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261021135927099003|10067099003|261021121427099003|261022105027099003;
x-microsoft-antispam-message-info: 0t0DBVlG7dTopdazrqsR/Wud8DH26sDNKPf0ICc5i5y0wTnB9ls5vb5rcCC7o/NvvCc+1FbZEyv64XZqxPiQpzg7m7qkdIYSO8ANRr1fRerlDL/MY73mjOoqupiLO3YCWSvoGtbc4o3YLX+OmxyinL0vXivLQEds8WbZJV9iBPJHoCi8nY6v3AbNuBc8w+kRVGtS2CIA8M2PVADTV1/QzAHS8iuv/PKnQjLv4TRw8Qtb1LMPIhJVx2PajxOdJvSLlHxiRgxDYPzoDZ1oxiY94ATLfC9FJbh9/q1qXB9CW7wdEohf3kt1RsY6LpoClJ4MquXoWJYP+9+lW77tHdgB+i7BRhA8cIRF/9BwgEQZB47+8kkKSCYelF7B1JyDMJiCRiFlvwOLoJ/XqAWBfSs5EBGEX9Yfj23AL1/JjVb2hSo/adhFd7t4nbM85pmsQ76mYp0igSW5n/+egcZQfgo4uJUBX47pGeSUHJJEYJXc0RS2A2GLay8Tf/9C7DHnSldB+cslaMk7NhxbwVik0fzGOUQkgptUTSuSIPSZCTSkkHLLBu6k4o04xvdyypnXxb6UKiR82rWK4I8b4+vj/MHwrKw7JXUTFiXg52f3jtfh5xuPz5wE9eCNUw5Y/CS3HvJp8kJSl8W/avDsbYnIVqNURARzVsmco7xBJCNe4GvVZdPophICO/osMQTg3QIRBYRUkvVuFVSJNs/wd1YCTR+77/CyKV2LbPXoqm+TLCTYcbA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261102123227099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261021135927099003)(10067099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?SkBv3U/pyw9xD9Ha/HVONAhPP1ENWPFIJX45pAuwrKcz+Vm1mAcjtRuDo9jC?=
 =?us-ascii?Q?MVJ12p964QpMenehvrBhkcovTlUlWHHOIGW1WnpczGGHSioQU92Elf810arT?=
 =?us-ascii?Q?4zEYbCYpRyc1AFj0gCMR6YdcbT7LFOpg77msLnFR3a29+An53vHTrrGNPRk1?=
 =?us-ascii?Q?qJCAELF0n+qMjRQCu+FYMVrxdHTG7n+SU7J9RlJCWAmfbPbzihimWFXzOhth?=
 =?us-ascii?Q?zZPYqNVU9RBB0Xd/MmNkYOQKnYEj3T5SdR2zzs4tamfwC4CmRfMCre1u9dW6?=
 =?us-ascii?Q?xj14v8hdSExBLyH0UOearhsmgSslLfb12TSK5sdhMiOFyz7zAh34W6CqdhtZ?=
 =?us-ascii?Q?uMLsyfIVr/rJJz/2kGP8koIgWWgH52dc+zD9VnDfL2wzzdD+Dlvf5liA22IM?=
 =?us-ascii?Q?65ESnAUaGemlgT1i+lf3yuLhUJ29YEKhqqOZfzURkDKlqekQQvG4BngGXB+l?=
 =?us-ascii?Q?JdxKEIyoaqFigmFfDu5iVbq7Kqh73VG1LfjeIPBIkZqlGoe7OJPoXrvCkioO?=
 =?us-ascii?Q?UeYdrKtAYh8uCQeSHddNkv+Vp/NM2FzIugBiJHXx5+jBy7tUvPiWf/jIQuP4?=
 =?us-ascii?Q?l0eLJvCs9CcUSE6oLuLVOXS/HqupODFaebQxN9CB2vakbLNepKnOjR/WhKIF?=
 =?us-ascii?Q?UOBlk929NRA35WTXDHqV4bOnaygFBz5/YuZDYTq7jGwaHel9mVmGKG3U6oF+?=
 =?us-ascii?Q?1C/W6ephhj+WUBPzIT5q4Rqy/4Q7KI3FYdYsSr+yA4wUNjOdY4/7hCZk3AIS?=
 =?us-ascii?Q?xka6LdlAuG1r29UMV/LbbTSbNLY/QenvEiYWykK3mn9VTXB4mHyyZez4ZK7a?=
 =?us-ascii?Q?BD0VU3Mo4x1IOrBqfKIn4R45h3KmgMafWj1d37uygGRJ/YoKRlpXHIH9nO0u?=
 =?us-ascii?Q?OutSJSRIIKEPQgsJXSuCFJ5DMp5J3V4g6Y8aruEHfYo8GfC++UYRRHsRh2eG?=
 =?us-ascii?Q?ppSFt3YI3LGXemAdu/mR4tTfRM3hgR77Ed6JATApNDcIHAhKcgWB2q5cp7km?=
 =?us-ascii?Q?KMCkAf8AkGloCr2zEVxVp3kzzzvqkPT84RerWxEAMbEnMdZiIkJB+YJ9VxJN?=
 =?us-ascii?Q?ISnAi7BErSuScXhWCn/RXeYqdXT/sVP7BTgrp18PLY3HYIrLbThQftlJ5jUo?=
 =?us-ascii?Q?9rKD3lXr3qxIm13pnEBhiuuRmIKaN7FPpW+czFWKS39hkZ2YvXpytOCXcnI4?=
 =?us-ascii?Q?lDfOUCJeHdtQJX1mXrjtpZ2XTtS4Wj27s2dLQP7fQ0tx+V6Qlk7GYUiJjr/2?=
 =?us-ascii?Q?rX/fr1CaD1XajmftEgg5ROOIT4JJQ70l1PwJZG+uFiRDU7Axx6WIHbKah2y1?=
 =?us-ascii?Q?o678guywsmzZ0Ev1p9jvh4fFjWvJhi2RnjhnSpeyghk6SZL1x6U9QZ5iWXqK?=
 =?us-ascii?Q?bAh+rfIOz3ZqPvv8TgFUuUw933haPclQPPXQD2aoC7Y+KQArxg+aqMhY6PUi?=
 =?us-ascii?Q?M+t/c82azLeAjHjxhzl5l/kzA1hGttDpFd2fmhs19+1ytu8YwGZU/0HbfFai?=
 =?us-ascii?Q?Jl+E/zXnjWgVdyRqcBnyqvpANU0MysnnPftKmD6qlJp79A3qKr0e6zmbUcQU?=
 =?us-ascii?Q?ooKZlFDbFsXgQE7uHwAoGu6zU2GgTkDTaWv3/eErsmUw2uSBQQxgCzhsPr4U?=
 =?us-ascii?Q?nr+IRUCLQyT1FZBs+20VMF0FGptJWZkoGBXZb9qmQpM8c/05nSOHhfzW7YpK?=
 =?us-ascii?Q?3A/rC1pS9hPO23QEKY1UEPMxinaqkAvBDJ7GLwVlPEUMBh4nXSn+GCFcLuzv?=
 =?us-ascii?Q?4sYhyBNvsw=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: GJYjjfAANTGUnyQPS2TQgtK8W5YA1zXDsa4tsgcia4i9tu8ShdgtVWlrGQ1cwFt9rF6pRnMlzhBXQZdevNtV4jw78osWGV8nzeRTI29EvF+j+lZ0Um45VIIO82sorAuGs4uibgwn4NBmdIiyDuavukNomOTZZp0al7Z4mZsgQh7Ozg0isj95MZpUNjiap7LZEHS3N4Y8raizuh9SaYRhF4TLk3+XQK2v2NpYp85J01D/bBFi6muyDuYV74CrdfHYzLqqzkl0nK4LY2KPInR1YnwdrpPhotVvjLnqf9Jb2FPcMesl9iAibydzfX8eKj58yng03ZyqpVoJveDV3M4msQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80b90235-439d-45bf-b135-08df5753e0ac
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 06:56:27.2601
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8B6mPQq5TyKm19v5+tG06+oXRnG0VGg4Y2hR0l3lju73KkoLY3vcS9LdbLA/afU1r8hWy4wW0XheBRvhdH9FgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7373
X-OriginatorOrg: intel.com

> From: Jason Gunthorpe <jgg@nvidia.com>
> Sent: Wednesday, December 9, 2026 10:04 PM
>=20
> On Wed, Dec 09, 2026 at 06:37:18AM +0000, Tian, Kevin wrote:
> > > From: Nicolin Chen <nicolinc@nvidia.com>
> > > Sent: Tuesday, December 1, 2026 3:34 PM
> > >
> > > Architecture code can require devices to use unencrypted memory. This
> > > makes
> > > the DMA API use shared memory for coherent allocations and bounce
> > > streaming
> > > mappings through SWIOTLB.
> > >
> > > A device marked with DEV_FLAG_DMA_CC_PRIVATE is able to reach the
> > > private
> > > memory directly. Add dma_require_unencrypted() that combines the
> new
> > > flag
> > > with force_dma_unencrypted(), and use it in the generic DMA code. Als=
o
> use
> > > "unencrypted" in the local variables that hold its result, to avoid m=
ixing
> > > the "unencrypted" and "decrypted" terms.
> > >
> >
> > this and patch2 seems not specific to VSMMU. It's also required for
> > basic T=3D1 transition w/o VSMMU when dma is accepted in the guest.
> >
> > means they should go with the guest series implementing dma accept,
> > which is a dependency to this series?
>=20
> It goes here because this is bringing the users. We don't to merge
> things without users whenever we can.
>=20
> Yes, these will be enhanced later to support PCIe TDISP too, but for
> now the iommu is the only user.
>=20

I see, as also echoed by Aneesh in another reply.

btw I'm not aware that smmu driver needs to allocate its own data
structure via DMA API. for intel-iommu it just uses plain memory
allocators which naturally fits in the private memory.

so I guess for future intel viommu we'll leverage the cc_private
flag in struct iommu_device to handle T=3D0 bypass but not necessarily
require setting cc_private on the hwdev of the viommu (though it
also doesn't hurt to have it set in iommu_device_set_cc_private()
as a common logic), correct?
