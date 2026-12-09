Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796800544;
	b=lVbuVYwqX7cruUIR2PUQr2dcyUA834ZVVFby9Br87ltlW1q6jy5hXklUkknZxt/GlWCU
	 ReoSutGUbzCOXciRoq+nL4NvhPJq4C5iHCH+P0IWb1uoA0405HgzwYxKHfaw8MoAF//8c
	 emQf0msqisvGg9e+jdFUK/xZxdKGGsLeyOoA1zDl/IWHMm8SQZ4EDxYCAl8QcxASeN9l/
	 ThNeMti798XW7w/4aY4x2XCgkRF35R94be10j8DS4Rtb3DHerSME9RcjEzywCUen7/Gjp
	 GhRQFAlYq3WWagnb878iIirO8TGNt8A+yqWiwCaJfZphSSzb1DO3FvHAsx7zv9eIdCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800544;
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
	bh=U0HS++E3/UrvlFijMb5IMecLq5ATcdUerMndad2wkZQ=;
	b=VJh2zifRXhsTYcl0APfRUCwNX8fo0wl7hsooN6773ONrxCBPFEMsxbuMo2GhD5nJRQ8s
	 50Ti+5KV1KoJGLkPMAOd3VimVd03MgC4LJXnxoPzizSl3iDB0lQes27yyuCrP6wrd5Co/
	 xtOkiKRT+SKiq6tgbVint37F86YUlWv9CNEZ/2hdaNMYRjBsZgBvqdnbsq6q9iD3FjQqI
	 rf6Ev2Rvnyt3LFos7+1V+lRcNd1yRxLE5BHkmWdmZ6BQV8bulTZYHB3zCISRnNT6xHgsF
	 FzKNvleF10szxkttOx5XD4eFVEsVcQZ6bNQkiH/PW1ifyBFyDfFAPyHzWGHv4DhKBcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GlryC0tO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DF3606A31D;
	Wed,  9 Dec 2026 07:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GlryC0tO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796800544; x=1828336544;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=U0HS++E3/UrvlFijMb5IMecLq5ATcdUerMndad2wkZQ=;
  b=GlryC0tOX4AX9hBzJinOUXj735M5zdi6LkPZRekHA7juegjj824BYluH
   AP/yGAa67mtIfHnoyEfAx3+D67YulOBF7TTw0t/QhLrmYfXQT/H6s0bvm
   PakJixBsj9uItDw6TM9L2PxeW3tlT9rzOMF1ypcqs4Qs6MS/rP6ZkUuoX
   ZkX6R2vRMrVf1J+zRFkL5zQfDHdmQ+Z0hN7fgErnNh5z3Bl3PdXTpuHJY
   JJUiixlnd8MKU/otsImgfBht7K5jy06oGvsZlQ02TmWcUw+yP/Q7OYmBj
   byvuuk+IIfB9UsbIzHUvwUwTmC0mtkc7QLeMCdZISzLkmoZnBzDzhcLgk
   A==;
X-CSE-ConnectionGUID: z/5W7AHySVSKcw5LB1Q7Jg==
X-CSE-MsgGUID: SP8T1QCITKG6uPJcsHy6Bw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5805376"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5805376"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:15:43 -0800
X-CSE-ConnectionGUID: /0SpYQDyTtqeddP8tJXfTg==
X-CSE-MsgGUID: LsFzmto/RE+sHY4SAHm7gg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="14987304"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 23:15:43 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:15:42 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 23:15:42 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.27) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:15:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a0ja/1iyL6eaWGOaqWoXagYVXcqZXeSmslPz7CbaKRa9hBVQAaSe4lkD9MyU/GfBtPZZbFjmWPI95zFDKcwcIlV1xbDfZt9lZvqKcv4ufmxzQi3s2NxM3rWQDRgmaHgj1Y9iYfvA50MaWM9lUotVtwKaJfHiekITucRn6zD/CpwaqqaxB7uiCrvnfHz69sL82/vvxTZq3XvP/lruvgaUIIyCbeTAZZngSH/omW7wY+uIC9MiA+tAKW9c5g3HQ0OQaC9EOYHsfABcaS+1movZvALQRXWRV8hfXaXJojc6u0ljTEqRfzUZwe9DmtUPfhdDHansVHQGn7tbuS5DdAAMuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U0HS++E3/UrvlFijMb5IMecLq5ATcdUerMndad2wkZQ=;
 b=m7HMShHs3vdTbsSTdvzqEFShJQ9+AQUxc8rZ5eiIOoefsT3xryZT2azKLnGi9XMlbAav8xgxZrh7z1N4GrG0sGMKzcYZa6dLN++ZsF4DrimXeSkANtnZ0wUJ5sprJyKAU91iux3Tbwy1V9FI22rl1wCqCDDeaADPFsNfwaa/Mhqg5pvVpHmNQF4Iu9CPQKdLCje7HQsxdCVTr5QCIuufsT6qmwnSYKeEvBZ2W87Qnk6e1LeDsdfJ2MN8v1p4epDBB/emhTYKIVcjYKPaISkbv3YMn1MLPKA9t+tKll/IZX7Rh1CRc9TbawzvwKJcMhq4k5j09BViAzRuKPEgBbansw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SA2PR11MB4906.namprd11.prod.outlook.com (2603:10b6:806:fa::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:15:38 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 07:15:38 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Jason Gunthorpe <jgg@nvidia.com>, "Duan, Zhenzhong"
	<zhenzhong.duan@intel.com>
CC: Nicolin Chen <nicolinc@nvidia.com>, "joro@8bytes.org" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "rafael@kernel.org" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, Mark Rutland <mark.rutland@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Pranjal Shrivastava
	<praan@google.com>, Mostafa Saleh <smostafa@google.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	"shameerali.kolothum.thodi@huawei.com" <shameerali.kolothum.thodi@huawei.com>
Subject: RE: [PATCH v3 0/7] iommu/arm-smmu-v3: Support guest-level Realm VSMMU
 (Part-1)
Thread-Topic: [PATCH v3 0/7] iommu/arm-smmu-v3: Support guest-level Realm
 VSMMU (Part-1)
Thread-Index: AQHdcVXDc5w5mWwle0mkxCK1v1+bPrdGBaCAgAEd3oCADVPKIA==
Date: Wed, 9 Dec 2026 07:15:38 +0000
Message-ID: <CO1PR11MB4835807AD3342C5C343EADC08C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1794343501.git.nicolinc@nvidia.com>
 <awziF_D2giEfokE-@gnr-sp-2s-612> <20261130194333.GT114472@nvidia.com>
In-Reply-To: <20261130194333.GT114472@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SA2PR11MB4906:EE_
x-ms-office365-filtering-correlation-id: 150a41ca-100d-4fb8-605e-08df55c439fe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|4143699003|6133799003|22082099003|18002099003|38070700021|20052099010|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003;
x-microsoft-antispam-message-info: KiwTz1XlQPgvtY2kBCmhyQ0qd1462AtiQHMcDudQl77OJjOOmJgcilEG1Jrqpl0t9288ZN7/rcVRKj6ldcnvRLvsWIPhOCbnL+L2DDRaqZqxuNk1u89gUQB24vNtq4nh7D9c121rLkHpIki7lYGR8ud/kL9IO10VxsxNo0uXsMLKM1ADtwZpHrTcsGlMHYBTJcWBa50PbHworPdmBMxafnNo4ukZrFyTrGHTEYAH0j5y3kJiQXuLz1bwvGDaUaAGe1ps9iROHBhGXkY3vVuQlJMybY2LEP2rErCSCJfs7NEiu5P7DJz/VZienyWVCSZmsCBORzuNbDgvBul5HwvMmvimZPgAK6uvQIbalqo7MrLhadLhthKl7y2ZNbkL6W6HheACw1meKsbKestENLHbePZ6u8L6MjjUnQkIiGzvFgw5MV0RrSpbiIVj6uQd2yyTmalAMaqNB8yrt5fJMJ1swGaZdfU+PyimZ4FgD398RxcnGxCcGDgUBSiZwRsodN4GcVvYLmfq2RtYbqY3k1WsGYDhsLn18BbuUbW2HA0N1OaGzhZdz3pYJKsFK1KSxFvyy6XwmGG3WybFiDl/3nDtPd9NJgdGHGo6We0fnxuuKGywKamYPgERwmplHPvWPxNKh7NVYy+wVxDpcoJe8ioCK3F7fM0gF4i88OnGAnsxzCl5lkbYgVBKtwmf+w8LkS9K6199wsVzQ2/R3dN1EvC7AKF1UrHzu03tGDG/Z5jzVKU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(38070700021)(20052099010)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?exfDlpeiAgKsiGnTZW4bsPK5VUntUeTCh+VQppCYy0jsqqrptyS3XI1Bz8v8?=
 =?us-ascii?Q?CN2iKKBnTPBhhS0Uknj283W9rWCThn7IJXSi1dU7XrYJzL9MjmE7L8bt1Vxb?=
 =?us-ascii?Q?MLKQw/yVI4+qa/7lYXvdUvsADjYFJ6qdoLbtLMRr/22M0OocSGQpRlT1hlTr?=
 =?us-ascii?Q?refNy7mjDys2YEJ8EFMh2dR9HPIT64O9rkQXE4Vpv9smXqbsuQISA4E52rRb?=
 =?us-ascii?Q?+hbDMCALaQRA+FG+eJ3ejP+nWdyvNX1rteKY5nAXbQ6dqBVZOF9gqgTgf/P2?=
 =?us-ascii?Q?17F/qDCLeBbrAUZtWQahQWyLYHWLlKAqHaXLDtaAz5j+YFSQvDJsIurt7es1?=
 =?us-ascii?Q?Kz/daPPfAWrKMPiMSMa29t5d8osDwMI4oOYBYy8sROjm6VJqB/zVgggTz8FC?=
 =?us-ascii?Q?ixinD+ELtdTkyzape+f7kuEoK2zm0XURDCVClFUvHJ06WWRuORSswwvKzy7h?=
 =?us-ascii?Q?CYaQ8lJqMqL5b0M75CM7Fk6iZe43GzSy8+hyyfpwJUSNAN7M/NIuOV/8+LVv?=
 =?us-ascii?Q?Rp9SGm3gMpHn/OVtgl/iCEBUAThYcuNiRha/h8UwHJXHYdKFBhQSvTvRKrFg?=
 =?us-ascii?Q?dLdhwXvhStrXAx4gDNq7n3vnCVMbP0m8K79rfJN1t5fgBcEYJwmnnSu0iLs2?=
 =?us-ascii?Q?/Q7u5535OUWCqqAudMVIT3qUp+2Z0ii7pgjKiZ3R8ixGPFK38TvKtpoPcuVA?=
 =?us-ascii?Q?LCZeKC6sNy/pFsr3jFSVgEF+12xcho+KKtD5uNWdJ80QCOm4TMPRdvhruBZ+?=
 =?us-ascii?Q?VV0V5tn0de0poc2++uz+eFFBzhuHFSM0Q0InqYJ0IvPJyicoi2KxZ+Qu7h0A?=
 =?us-ascii?Q?9Egc4ZsGlYZxfO6/XGGnItXpa0SN41ELUmV0YQHWJY5ou++HvzyRn8NaEFPR?=
 =?us-ascii?Q?Vrs+J/LE7YbtrDRRYB29ERV+PUVIng/lG/6cA8Vwt5c/TeWDVSlGLF2Slxt5?=
 =?us-ascii?Q?rCp9gy9HkZVgne9Hd2BV+BgpxN846sAJ4gLEDAwfydFPinwG7D7idaDVsfow?=
 =?us-ascii?Q?vz6AcDOg/giNvFqQZdMLgIFv1QfHcwV87aC5m2DfU59/TF/63kzjW6MaTUKx?=
 =?us-ascii?Q?wOgcdWtnFbAHbpvyKaf0cxYRGqoQJ3vSltzh1qW2Az/f/QtyBRY6i/g0iHdF?=
 =?us-ascii?Q?ips3m0N2Tn47qt23nTW8MY/tT3oCuzs71e89kuLbwVDqbp/KQQbB/qFSrSqL?=
 =?us-ascii?Q?ZaED3QIHl5ePbrFhzvCW9FOUHwHnlALF/WVBGToD2TDeNjiw7YRZp5yIfd66?=
 =?us-ascii?Q?C+kSRkaCNJYZZ4RRkNmn8oBn1W5lO3qXTXiMinnQQHF49uxzTJGKkqz8YlXH?=
 =?us-ascii?Q?TKrAaUA+jeI1LNpDqwZx7UoI9JxH/oNYvsTpbru3HWGzi3aC0qKZx/l+gxHv?=
 =?us-ascii?Q?BniE5r8yHQXmD0f3bWMT0rBjgHbXPTpzQ9wmmuHANz4OTeD+7DrRGENChN4D?=
 =?us-ascii?Q?uM9Dq2M+IIh+WIevbMQmSSs7ul6pz+rR/oEYNIiQ6zZDeVOTnjgvoLBYfXuU?=
 =?us-ascii?Q?ZQY9jdgKcUtUJL0p4Mc+zGq9s4zKFYlUBp65+tLKp8FBUkbF6AmK8yIrUCoF?=
 =?us-ascii?Q?JWGnpVAMbe2ZAJiaiuZmjLfhhXS0wV/HW6WobSLdDLSUG0avlzxJIZg/DVfT?=
 =?us-ascii?Q?Ndf2ExTQDd11PQBZA9p0/+Q27xFDyAsP4652KdDZ+LRvJc581pZlLCEw+bQ5?=
 =?us-ascii?Q?H4RQe4/36ZiB+7fVGRicOxD2YaVCitJOgsVxWO7mr11Z4A/w?=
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
X-Exchange-RoutingPolicyChecked: YRb6TuFLO/yyhmrxH096qU/rK3CdkvQ3/ZehYnd8Ch0hyOoh2yEnrLBc2PQ4mNPGIM9mtgYKX8TqsPOUwhn+iButYWPttC1kz92VB9F6BCa3eoraCqY+vtY8PUoYkyAC9cx+lPwN4Ou+cZAVGIBDZaHs5g0etdcVJOJiYGT7MMpYXKAGJeRszvXpgaVlmqczevYs8OJTfSpz4mgdUyyr3pPtepV+EYHuzOLbJIs1rbEcPmxvhtzSl79M3wd7/LKrxvAG/D/efuelXZbg9MHb3+ghGBEVU0o9FO53X+IRCosC/cE/sGEN4q1yQ1MuuMR1ihKIChSKTuSvZIWa9Q8JFg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 150a41ca-100d-4fb8-605e-08df55c439fe
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 07:15:38.4783
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jrpnz/FEtfUpoC+LHxeHU/HK3htYXR3iIa8mIueevml2+icLJOZTl+aZ0PM8iVXkCrHsC9FG2UaljbHL00DRag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4906
X-OriginatorOrg: intel.com

> From: Jason Gunthorpe <jgg@nvidia.com>
> Sent: Tuesday, December 1, 2026 3:44 AM
>=20
> On Mon, Nov 30, 2026 at 10:40:23AM +0800, Zhenzhong Duan wrote:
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
> > Just curious, do we support other domains for a T=3D1 device, e.g., byp=
assing
> > S1, I mean attaching it to an identity domain in guest, or VSMMU is for=
ecly
> > enabled for this device if T=3D1?
>=20
> vSMMU will accept a "bypass STE" which causes the HW to only walk the
> S2.
>=20
> The vSMMU is forcibly enabled, in that whatever is programmed into its
> STE defines the translation the T=3D1 traffic will get.
>=20
> Intel should work the same, the scalable context table in the guest
> should be authoritative for T=3D1 mode if a vIOMMU was presented, with
> some option for the guest to ask to use identity
>=20

yes, it's same.
