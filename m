Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796283144;
	b=ChxM03yJ7qtvOG1USsoGU3O4gvVkZvLGOaJQXmeD5I8iDdjBwGKR54M7ZvOf0Fwr77t5
	 pfkf6OvbAt25t7OJxyVuqazGwuELzBBmCAcHuTQ1DBCfnDZXCkbUC3ETCgBLHBNEwtbKB
	 Wj15Z1yb2Vh/SbquiD34C0nHyRcIzneLq2NB5kReo7w/5JmRh27FVZuPgots6ycjN0Vv5
	 c3+fuobFjmJZ8lOsnhfnPiOb1JpoEzRRwxHCKShkgqrcWVAhRRuaRfLr0HqA41bMFl6k4
	 8w5xDJm8UDf3K6o14ShGApsHrkcMkqJ31iHSnwdzA9FX7A0TkYkXipUoTfPBnE15kzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283144;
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
	bh=hCMVKL+FBZOEywYW0FHI5EFzGAQ/PyWGEnkYjpcvI4M=;
	b=Xy3wFCEUdFhACrEBTvY/cMXvHYoYf99prqfkauVnJNokfzR4830qRkhrX+Grr0cLwugZ
	 +dJvZaL30IPo6X86VvusHOFPZF8mwU8Kt0Vl4fPY9YzmEYGMYh+2BKkgvGhcTHlKztRNg
	 EKdRofRIPypXxc+anY8EeOQaIsI4BZ/MCHlLeoqU7SZlzNDbnXfABlv7s4CXCbNq3d0as
	 4SgURiy6qDGfGqru5o1UA7TjGa5YqObJWWmiG7VDihVOdLuPdAmky5v9nqqZIPIBNeehu
	 UVkII02ixDg0P4M4bGYfBRYEyrtHDTB1MQjCThTWPKgUZsZ/JloMBJcy/sskm5I/qnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kz/QYT6q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329CE606A330
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 07:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329CE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kz/QYT6q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796283144; x=1827819144;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=hCMVKL+FBZOEywYW0FHI5EFzGAQ/PyWGEnkYjpcvI4M=;
  b=kz/QYT6qvg5LGdsZBaNSB0A1H9afYfUERyTste1X7ukFJZBnxCBPMxYO
   d9kh9uwbrTUFDHyPuNAyR0jRJNxwdc6jSRZzzLW3hHZX1NagG7+lDHEXq
   G+aIw2ebGDoGoK4WqDL8Q/UOTNuOmiKdTjo52Rr3v8Bj2eLSe9IQgml1N
   6V5aHGt9q6/xc9JEke2cED00lUMyrwM+O8ZEyeOyNjKQeff9rz9XBl/Mh
   3GhJ79L7tNxcfIMJuhGjv7FXg3HHReVovmLzqcWkWa6zmCvjOiVhOzJ/g
   QG6pBZpDtpBWsenfVojEghHa8FxzNVHSEE7B/p7QNElDEbDXF/+4tw0wc
   g==;
X-CSE-ConnectionGUID: LR9mYwarR/mZhfC8ik4fQA==
X-CSE-MsgGUID: 8PD4VHKrRomA9apm0D6R0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5240390"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5240390"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:32:16 -0800
X-CSE-ConnectionGUID: 0YKYfvZVTzSot56mogWoRA==
X-CSE-MsgGUID: 9CP0ow68Q/WbFRQq1xGI1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13929971"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:31:39 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:31:37 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:31:37 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.17) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:31:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WohMm6+IZLCcbWIuo5cSwwsIutRTpIJfySkw5hnj41RrMGdJCdA8LQ5X9Wnfx26ry2fCQELge8vfByPD7UX6Ub2fGuSrYh+k5MhnlBIxy/gh9S0j2qFkKSSudB1WiZcxU9fQlCtLsDUroJibO1nkn/7E4qnBUZCw4U49Fbs/j2lz/oPlANyr0KCcbgLaxfL5CkS9VIq9ZQqZ3AYt79CWigFHiNs0ZyAVOgk5g7F8o3NcBSB/nY27HxjgOb8xICVD1omnZRNHnMnligU4z24gPfcELJq3IUW2mt15ORtgprprEg3Czv0SCq/M3uwxstquBjZBrLrYC8mgysEAl7RRHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hCMVKL+FBZOEywYW0FHI5EFzGAQ/PyWGEnkYjpcvI4M=;
 b=oS3xMex1ig9k9kvLUZjdgskJrbVTXWW4Xvwju2fYlRqhPNz8QFplwbO/XCp3GdiglHUU/ZSc0a3rFyx2ulUInyUdIDfNNIMRBJftVfn4HgRhXxmhSd1zICchAxS2k8LcBH8GWBHOB7BLeNr5D6QGAosmPFieYMYVlMfrnQki2v/YgPO8uQUVYyDAoZGhcyzRxJk1FjtJfRC/kCZA/lj4AmNkW4Ks27blcWbU20SaavKOBvWWLndWJkiplOhrbJ9ZO4kjdUovgkW8l1F+VPehu/6T05PJ2PfAik4sVsHuMgKBKq/dFxcMIakK0xRgNf6+NTROilefxV4d/ndmp1Mviw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by DS6PR11MB593804.namprd11.prod.outlook.com (2603:10b6:8:469::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:31:34 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:31:34 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: James Widner <jameswidner2@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>
CC: Samiullah Khawaja <skhawaja@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH] iommufd: avoid unsigned wrap at the top of the address
 space
Thread-Topic: [PATCH] iommufd: avoid unsigned wrap at the top of the address
 space
Thread-Index: AQHdgl8HjWyMdg4950e/2QEXx2x63LdK69Gg
Date: Thu, 3 Dec 2026 07:31:34 +0000
Message-ID: <CO1PR11MB4835E5ED87108347515ADBFC8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <aw-G094ik8fz3XSO@google.com>
 <20261202131400.2295591-1-jameswidner2@gmail.com>
In-Reply-To: <20261202131400.2295591-1-jameswidner2@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|DS6PR11MB593804:EE_
x-ms-office365-filtering-correlation-id: 4293bf50-0e5c-47a9-cdb9-08df510f7583
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|38070700021|10067099003|56012099006|261026121527099003|261021123027099003|261021121427099003|261028144727099003|261022105027099003|261102123227099003|261026140227099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: z7pzZvN57dIvMwDGQhekCKz07DMB+UWl5dw3YCK4XsY7OfcFIbiYNncub+dLlar/SRoqP5rs+xkQcxgVKl/zZ3gDm916my9jcYk6+kMxR/jV4VOu4gB/HBeo6XdLY1ZyfYTBu62Bn+zy4KA7fBQ9i/uBhluHa0C9wceAMXhaRdbVTBLpY0Dj7C7x9pSZcz0NeSa1uBlQwmPGTJtzchyLFcKSNS0VQIx/pQK+PmDcW3wiFQNhoLhU0T6T3yMzI4tMaixE/vqcGWi6fhMTW0snzHMcHn4a3CMn/ogWgaYQ6FmzvA3O3IM0tefNWKrDsGgi0WaCP9AzhyQGiG4OcBRFehj7vlXxNTW+MhyMQ4iW4dx3Bm/imPLCrawHclL6Lk0PBQM9GqLRyIcmWf35abYpsP0xB8MJWOmx+YEdhCQFA8MNJH6yXWlkRFtGQuXnAQfstcHDGPyJ3ZjQm0Co8hA08d2YojqmqVJ8ydW/fz+++QOnCNTTBkkU+cAoTO5iygVbuC5lc6gDxECeCvjkUISOnw07kOgdQxfsPJ+xah3FgaU0Fe+vdnMLjUe4slU5sDbhtiVTq/9+CFLomOfk31yhmPnwyfVtaB/GkO/ynPZPR9Dsuavvcjretw1fZMgHRHmaZBzo/tbGCldAwZvU5I4pm+jjltJOgE3bppt25PUAJB8o4DhHhAd2h3P7ZHmjnU6Opzkk1giM2Qf5vK35iGBPjSeh8iyINA4lcX+4TcO2mYc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261026121527099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?6H1qFQ5I4jEvc15DnhnljXz/ih1Q1keQM65QGJGqjpmdkX3NfSGihFljDIff?=
 =?us-ascii?Q?F5ll+/gb5sYcMlJofpjrfg0dqDhtFXq9gB/WrL7G0U+vKqKw91aJOSPLSLRp?=
 =?us-ascii?Q?S3JaTzwDERJpLypzrkBNgchRpE+66swsF4kzL+tySIPtlAAeUf9TP+EXlmx0?=
 =?us-ascii?Q?IB1MQJRajcjFVeH3xVg/lWazR1AlwiLWw9ioWkSmSXR0DWAyq9stMptYNS00?=
 =?us-ascii?Q?fMKX+Rtkb33QvVDYtiXHEU4hC/+0wx0+PYUVGX6ALbpKjiqY9DDpLMFSGJos?=
 =?us-ascii?Q?zSJ7MiJq9B57cMafE0X47I+bY1YlDDhUghwExcfx0V+z3Yyc9tnN5CtVoJaT?=
 =?us-ascii?Q?lIYGx0TMI77QM+IkpGfKcGJGBSzh8NuzIpwD4mq0bNRemPXL4krV5We0BpFI?=
 =?us-ascii?Q?XGvMbPtKosWoa9cMV+/biY3AV4JvXY6AGPSD6PHDiI7sd1yL6hYygAh+Iw00?=
 =?us-ascii?Q?b3MrsJ99+ds7M6jgt2PzVuuABYgpmyjAsdhGdSTweKen3g9HYRrDSA0E3A4Z?=
 =?us-ascii?Q?9CZKLYXYacHSeqQ7eehQsaOqFMnNCrcuRd0LHTDRiSbsI03aTZgs62uUedKn?=
 =?us-ascii?Q?nBG0w+z/XsOKnwlJ5mb95PrvAzb1c6Dm7btVTFpZ6kIMMr5hHaGBpyeGbwWA?=
 =?us-ascii?Q?PJDzIpo5hqBp6WQNgi75O/D/Nd7nQpPFhpC7Epw/ZgM5OosN3HN4iIw0lBdH?=
 =?us-ascii?Q?5kmO/JZxXB4+Jb6A4j5cqfnJoDfEO4p0gZNt7xFuJwzicJRpY1O12vbydXpT?=
 =?us-ascii?Q?lCxAWKW/TemeNgf1mZTum3mLzW3Lx0AsxI9J7DOb2QLEgJD7mMbVCAFY2fSX?=
 =?us-ascii?Q?S1HBo9gpIL2BhPWO03pynXZ+BkeIZdtO/3z0Z2LbYyoV2kBXAIZMcZNi+6uq?=
 =?us-ascii?Q?Fvl8x6bs5oueujJQgHXFS1vaII1sO9iBAW833ApT/8vKFU7ZKgEXwXwfds9y?=
 =?us-ascii?Q?0kg0pWHnhra0sjJ8ngRkBaxrV9axKMfj747Wd+YXhOEmnaSHgIXMs75DGR85?=
 =?us-ascii?Q?MfI/gw6CJl9sjgtSPWIZdOzdZ5c5voTNf8Y6V9SQfN0f50KdKvigCPDedbdO?=
 =?us-ascii?Q?Vdh3YjzDjovRTuwgHW7QbUQKRDVUsfc6wblcYwQVCoGwRgRzimza8d26k2/N?=
 =?us-ascii?Q?R1Geq5s0zuadIIux/h8nA6sSft1DWXHYsW7HvLO+zL4vKuk9K78SZZJa9vni?=
 =?us-ascii?Q?ta0VvBhpa6+z0SjiOCVd9+CqAHAwTBt23uFcuOLdqZFwUPWAI3SZRvppMrqo?=
 =?us-ascii?Q?s3Up/IXvrmorNvjgwJm8w33tf1f/ABkVy6RV3UQwuZByu+QpTIoirEZD1osL?=
 =?us-ascii?Q?x+61MCtajj+Y8GwECw6U2D/vLSnlCPlBx+LMMth5DiwaYCRAwo1RbaH81zq8?=
 =?us-ascii?Q?OCRByZ3oqE90ne89Ej8yGNL1DGhkur45WVcXhq3Xl+huwb1yqLc/xs3FxWZQ?=
 =?us-ascii?Q?u85AP4+e/Eh6FmvI43KoEYh6X6ScYp/MgKQgJTMhCZnCEWX9pq1O2M6G+FuS?=
 =?us-ascii?Q?4HzghBueod8c5hQmeKva9NuKEIxV6cI9FUMcRAy1FSIbt+TNjfUIyP5qLWcE?=
 =?us-ascii?Q?8K4h8krhgHyF4Kky0qQVgiGFWv+gfPMV2qIapoZMGmbVnhgFfKzU2t5XZJHV?=
 =?us-ascii?Q?7k/xguQiiwoVvb0rd7zdqZMB9nUbkYTfCvjJuu7j9jdFJxusH7+0FtWBKfpe?=
 =?us-ascii?Q?9C3mKN/wyoUbPjVSBJvXXzWe5MI8QyoffftlegJH8UFNn6Ph?=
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
X-Exchange-RoutingPolicyChecked: aGVvyeuzIBdwI02jcxk4L8punz9VlWV1EiAx/cvZPatBZn9D3Yw2cL8cWH0eAhomhCszPNSVAlWGleyaLPJAKtyYHbpTzxvXangQxk5e53sJv7YOVPowVCJBjc8k/EVhoEIalJA1KY2lQ31RkES4xwtZmmMZVn2bNR2X4w7ekl2jEWIT1nB6wdjA0un5RaOnYvTLC2uvlOjmQ8H8k1itKszoVrf9B9LRTDEAUQgyNfrUVzCBVtad4ViiCmQeGNv+dDJN9Eyd167GM4soMzTXoDGnyC/Do5flWjrM0sopDwy/PNIYaBsagrnCx8CPudc8RWbHB+8Y3qLYkj8/lFpFJQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4293bf50-0e5c-47a9-cdb9-08df510f7583
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 07:31:34.7233
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: obvcAEi8v3iZooauCnXXbCH2nq1+X7mehEyeXJ3xKq/5G9oYl+YycpvLbhHmoP4M2f3tGbDfOMUdUgIrrPXLWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB593804
X-OriginatorOrg: intel.com

> From: James Widner <jameswidner2@gmail.com>
> Sent: Wednesday, December 2, 2026 9:14 PM
>=20
> batch_to_domain() computes a PFN run's exclusive IOVA end using
> last_iova + 1 even though last_iova is the inclusive area end. When an
> area ends at ULONG_MAX this wraps to zero. The first PFN run can then be
> extended over the remaining area while later runs are submitted with a
> zero length. On paths that accept the zero-length continuation, the map
> succeeds with translations that do not match the pinned PFN runs.
>=20
> Teardown reads PFNs back from the domain. It may consequently put the
> unintended page installed by the extended first run while retaining the
> pin on the intended later page.
>=20
> Compute each run size from the remaining inclusive distance instead. Stop
> after mapping the terminal byte so the IOVA cursor is never advanced past
> ULONG_MAX.
>=20
> The final change passed an instrumented current-source mock-domain A/B.
> A
> semantically equivalent Linux 6.12 backport passed a separate emulated
> device-DMA A/B. One million randomized arithmetic-model cases also
> passed.
>=20
> This finding, its tests, this fix, and this changelog were prepared with
> substantial assistance from language-model-based coding tools.
>=20
> Fixes: f394576eb11d ("iommufd: PFN handling for iopt_pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Widner <jameswidner2@gmail.com>

Reviewed-by: Kevin Tian <kevin.tian@intel.com>
