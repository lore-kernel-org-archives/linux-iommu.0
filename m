Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183541;
	b=itn9jAGRcvJhSBlKb9jKTYdzoVmk3MlhyobJjw7YT2SiaBcz+J4yzLoMjoN1oOgUKdeu
	 2BPhPpDoPlhlflFpQSL1gm7tbhdtSOxqv8xshPsN3iy4pAm7q6AthEu5064Dd17kkfYC6
	 TqtYv31JSCdWXobHB7zeyBf5jiodKMo3Ja0MRCy9AfznX/j60AWt6RYo6hu6XIx2FB/tN
	 KAqbzaT+boiz4Zr0hoOr5sDDjYMSFHHNG2fos9k8pf7WBtxmASqEZuGSZQn/fMkLTJ4Rm
	 rpP4S30BJBR5hOBbTtFwwf+nMrcgzbbQeSzFSh6pXCPmrkgfEW0CHuZNa8hJ4VLJIdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183541;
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
	bh=jZ76ZgD2NgoMAbdoXPsqHVEX96rvtMpEOzanrYYO32g=;
	b=PEZrg829000PhG35zy2EXSICm6v25EmjKcw8K4Ij/CRQtF3dN8J9NAMS7mNjpkP3C9kB
	 hI81JB4bD5IUT/u9xavEiFp7rCwtfRG4Snqst+Xho5BlzWbxqffNROcjcGw3r00SVCqIN
	 3Hbwh59rSKk8O9lODi6KMe9M/0W0OA/SeL9twgHQxI1yvskv5tpBmKWGWOzuoQllLHl7U
	 VUswMfDbKvemvpTLVGstu1ynqs4jpzUT+tp0ZENzy5uksi7/08BWjNMb9pvTBg87sgTcC
	 47mbDCx8TskLDMnvZDzUbhs7raLeGzDOwBPEFi1MGM34n9ODRutj2nDnyDIWSFhgmnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="P/SFhE8O";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8653B606A330
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 03:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8653B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P/SFhE8O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796183540; x=1827719540;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=jZ76ZgD2NgoMAbdoXPsqHVEX96rvtMpEOzanrYYO32g=;
  b=P/SFhE8Ob9z9rAtsjfpI02349jSwpapzLYiv5YR7jptszRjf8vYh/skN
   RiDXdYjKWCIidpakF4ztaskxlpGZRZbrAPh5RzEgpxBkI97syn+HOgPkI
   lMmhAiYZdsr+f3nvBfoOm9fNUf9fYtC/psuDExNj9MfYxxUb0UVEoslgo
   9tZniiPfEZTEIvWQ9TEMvPvsXnP8R9TghIgIdAwBYGk9Gzb7RNnhoTSMS
   TCHW/EZlBol+EkhOPVZwvPfoNaFAvKeHsXLPP3vyUla3PlKDTNSSO01gZ
   WkNgUX4O+KuCzfGErQahdv90gl5up3J1oK/Ax3s9LHdUgfnJ69nq/wqFx
   g==;
X-CSE-ConnectionGUID: jUdFZGqXQca6G/0EtabFCQ==
X-CSE-MsgGUID: HKcEO2eaQJmj4J+zFUjYHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5126508"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5126508"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:52:20 -0800
X-CSE-ConnectionGUID: m3mk1mkmTNK6N5aG42136g==
X-CSE-MsgGUID: D2A/IWUDRl+ztm98DZHtoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13400562"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:52:20 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 19:52:19 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 19:52:19 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.69) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 19:52:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uHXv7eeTkKbSqq/go9MgNpFfnhvFK2YH+jS9oyD0s6WxcpmouX5GuE/5VF5WBGhS+VVGv/EpTmM6RMNJNN/d4RAN9MiEetdXseVd5UAEiFtMFfqiEppslv+W2ZA75YyrQcCDcULPIMqMVLUWNIbN63DRhsOnYFLQbpax6+8Hb+//XYfD8rsjHPrZ7T4TbqJSXiPD21rIaUJtA63ca9gi7G96FPn90csIpXwz6KjdBFB6w4SETa6q3OH5Kd2BJNc00uXVJWcujLTP/bgOWp9cwvsmW3g5sfabBg4PodnXcTNsHSMPBz66g1QEeQ0Sea07hNk0u7+1NXZIELpbEkECtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jZ76ZgD2NgoMAbdoXPsqHVEX96rvtMpEOzanrYYO32g=;
 b=LkgB/yFnYAUCxLp5bIoB1hWvMiLg0MGGRDwppSt4qcWhzdYQ+KN4mUPnxz4FgZUYONNBEmA1LmXW2sMwy6dsipt48CLsVtW+X1o53iMKl9+3T+UMyAiuRMTWC4PZ3dcLb83dp9tGfoEiZKn2gAkB29vFA+9BH52yGGmbOpkirgT7MF8aG9fdng5e57qZUg4v77CvQED9yrRUhrE/8kTZeEH9Ii22plGFycnTLkgEmGy/nhg/VrpOa7akw4QC89izNr563hjJiYg2zPD8ro/f2N6dJNXOBD+m+Kt5fenwoNQCyj5MdGT8EJEvQF/Ff52Qlg3x4ap2fxB0sjuLsLyLAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH8PR11MB6878.namprd11.prod.outlook.com (2603:10b6:510:22a::7)
 by DS0PR11MB6544.namprd11.prod.outlook.com (2603:10b6:8:d0::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Wed, 2 Dec 2026 03:52:15 +0000
Received: from PH8PR11MB6878.namprd11.prod.outlook.com
 ([fe80::1b78:2633:3b3:e4ca]) by PH8PR11MB6878.namprd11.prod.outlook.com
 ([fe80::1b78:2633:3b3:e4ca%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 03:52:15 +0000
From: "Sun, Ning" <ning.sun@intel.com>
To: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>, "Borislav
 Petkov" <bp@alien8.de>
CC: Lu Baolu <baolu.lu@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>,
	"Camacho Romero, Michal" <michal.camacho.romero@intel.com>, "x86@kernel.org"
	<x86@kernel.org>, "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"tboot-devel@lists.sourceforge.net" <tboot-devel@lists.sourceforge.net>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Mowka,
 Mateusz" <mateusz.mowka@intel.com>, "Pawlicki, AdamX"
	<adamx.pawlicki@intel.com>, "Randzio, Pawel" <pawel.randzio@intel.com>
Subject: RE: [PATCH v9] x86/tboot: Add support for parsing DTPR table and
 disabling TPRs
Thread-Topic: [PATCH v9] x86/tboot: Add support for parsing DTPR table and
 disabling TPRs
Thread-Index: AQHdaHvKx8xbzos04UqZYAQGkRGUELdJP4OA
Date: Wed, 2 Dec 2026 03:52:15 +0000
Message-ID: <PH8PR11MB687830DCDAD96872D1F9111A874C2@PH8PR11MB6878.namprd11.prod.outlook.com>
References: <5849c6e562b22d9c84ac16eb3c65a27cd5036ff3.1793357321.git.michal.camacho.romero@linux.intel.com>
 <20261030143214.3564233-1-michal.camacho.romero@linux.intel.com>
In-Reply-To: <20261030143214.3564233-1-michal.camacho.romero@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH8PR11MB6878:EE_|DS0PR11MB6544:EE_
x-ms-office365-filtering-correlation-id: bd7924c3-f0aa-4587-0548-08df5027a779
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|5023799004|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021121427099003|261021135927099003|261021123027099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: RA7BE5wB0LE/T812ncXMhgedFAXh85dk8fXQ0hBkjvknD9goU63OrJ4EsKzFeDnW4u1UxSUMKpL5LZYCa8CEnoav1AxyzyftlkNTtky7l4Ib3lv3TmDkt93FKVMzDCbaFmLwMOZOgIOudfsIfQmFtVVuLdvqeA+hEwu3KyQsxeEYVUosApam6A9RxIAMebPDXw14iuTPl3G6z3TRJa0LbU827XoO6E16TpjBYf1RlaL2j1O6iiNcUV5E2w0KjjTQytshyt2xG6FHC2avmwSWogFOPiZMsrbMubwGpMVLM57mgnHkxq//CdnGGS2LXTY+fhkgF4mVvxwXkI5ZofRz/uxU738mk/o/LvdMRsHv4VHoc/DqIDgKZuGVSIAb8WPmBGmuP+eglXrqzn17+U5DqFQWqs6kNd5dlh8YG+T7qeMeS4sx860Lf/eiw4tMQ1x4wQK2rYQu5/wM2UIrKu0rYKOh2HNHaSW1aA/Qv7AC3RnCxUr/a7hwZp3Abee3qOOMkDNtBlqvitT9VqUefk60vqZfor3JlEZ3yEETq6ontuITYWZRjAkQDZTstdR11FjolIaKDVXmhJ7V+3hpfIFqbiZYywTXwCAyd984XWLeNE3WWqcJO7wijIxXgwUm6S7MX+/kHCJETLoxaYXyNrvZKumoB8BzfqjFVxGaTUvZ0vAuRwwhjfPcpRECxRIzXXQG
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR11MB6878.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261021135927099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?5SEiuPkwa+M3ef2bjqlmZHfTauLmT8yTMv9cwSVnihFuVuN/FWI2cmz8IXTP?=
 =?us-ascii?Q?A+Rq3Jg4U5I80RiUZLMZ9MW/eyYDHMjOLLUXf4K+/kmA++H11RU/ixzDvHPG?=
 =?us-ascii?Q?8tD+m0mji2ePkpot60SEuHA65GkVmxSFS15L5bKU6a7MH2Zh0T+RIJExkaHR?=
 =?us-ascii?Q?FXlGOoE3K99kTiPTNkGrpdSo0amyf8N4qoWXZdNRvvx/monRQtYEWJ4k+oIH?=
 =?us-ascii?Q?vOJmARLvu9do99paug7hnIm67G1dyyrd+OMh/gECgVNFGB1qwnDHiWGT8JBl?=
 =?us-ascii?Q?zRqplMy9K6psZUlnfk1kl81NjryyY3q7KLHk2NdoCB+/CU4mzcC54Nh6kQn9?=
 =?us-ascii?Q?L8FouW4OzrlvHGnC/TMFGbB5dW91/mmpwc9HFz7JMEO15BbJBCNF8ioeRwmZ?=
 =?us-ascii?Q?MreWC4y1RZWQ3NE8CyD5/IWQGSF5aS5TBc4xS1c0M6fzdLt5RZZzXDbde30d?=
 =?us-ascii?Q?Osav+PChqv/PMmIGQ2O/uoM2zVlt2ebIM/JLkEbrR6r2gRDFcGPLfgDnsvO3?=
 =?us-ascii?Q?vZ1c6yDE+P5CEG70dVYO/cf1lboIY3iONJ9SHHc9fmagbvRSX6xRjxtLdwaI?=
 =?us-ascii?Q?6B1YddfDSJgb8JPYFZjajGh4Dy3jpb53SBXFOiB4CQYKlNQeBt5wwDX15FPB?=
 =?us-ascii?Q?ZQf4QfQFRBrQiSu4YpiYcx850biY2sTNQuWuq4eccYeIjKsn3Pe5ceeq1fHJ?=
 =?us-ascii?Q?t68yubUlDvS9e6YvHl/iXZHOxhhtLi5ynZ0iPDQpZkrR3afry07wJh257arE?=
 =?us-ascii?Q?AGZNoW3PR68bZVzkwt5tcKspu0GR0UVOxC8pWmXAJuHgljftzRpICedgYxle?=
 =?us-ascii?Q?s6xRUsKy0ieXEAp4XNZzd/pKI4xaaMc713BDC6OhGnuKqfgqUHgWW0EmMgKB?=
 =?us-ascii?Q?VcvggdSeXVZ1Nf2Xcoc2AifXIZhNKFqNOHRznTssmM2C8Vng97ImDYFqwDaX?=
 =?us-ascii?Q?4CXJGIu61GGZxHacOO5cmNaZlmtt+YBa8vIodUUNgXjF75nT19OPy6sFc01W?=
 =?us-ascii?Q?vz84/MTAUN81FKqbRQook/ODowPZECskSd2MYP2ZdgRWYepYbJSfEDAxR77I?=
 =?us-ascii?Q?zHxdws8MDCkMUxEuC+JfN/hZw3ujIR5bmqfnp9MwOsfKQ1QwNwfZwjKmb/PE?=
 =?us-ascii?Q?0O8hiPS/3q5jDpeeK0VQxSfKjrlMD5H2MrZWnZ5VKLnaD7uZvKQUGMLW1vV3?=
 =?us-ascii?Q?eEGcsei79ozhDdxDhEYptgdKXmOnpUQUK9NUJdCyB2PULhE2cCUWOLcnkvYF?=
 =?us-ascii?Q?1s+SysnHsvWZpXt6AMuUK8JpsrOP46lFMCDwIsaaUQ7FofcA4y/y9bxWW54T?=
 =?us-ascii?Q?nuZO5YRbhMlQ79jcyATrsQFZrF2mMOXTK8wdqUM1E9zzS1SQAEMw2TzAq+fT?=
 =?us-ascii?Q?j8NyD6w1UqStTE192suNBxWYQc35pH0eSmYF0ru3S+VBUSeeT+0ti4ox+WPj?=
 =?us-ascii?Q?va9izxPuIOH3uNPWLbC+GtoAMeMeucU10RrBOr0RiOdZ7Fb19wC1USWbpiFQ?=
 =?us-ascii?Q?7vt0xr8cTbHwdXwxdQU/ckhu52IWLXIF3aoybj/lQvcIyLXGx4nP3okNmrw0?=
 =?us-ascii?Q?WW4bPZ0UgnTGDNCuSolgpjEgzsGM+eltTUXFG5RxKlBp8Qe3QehI3rfZeEgS?=
 =?us-ascii?Q?gcl00OXy7hFDtZHQBBcBBseAgO/nmuFNS86eyqO7qwamCh7xhCYL/grDF8Xi?=
 =?us-ascii?Q?um1Aee06Ghp1TguTPLR673e2zUvE+FH//ql6pXzY24ve5uso?=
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
X-Exchange-RoutingPolicyChecked: j237XLqkryPFBkzD+hIQfLix51vYfDEtYbu0lGh0WqdavoSvNodO5nwU9gE+dLj6Iryu17/PPkM3NkCwiSkSX4bLKZ/J3puM7pOKNXhB0KAcl58gs+D9ftiKue9ncMW6Mz/+XkHVEZS5W6A7vOq07+sX9k3wBcotxeCe2yLW9FuYCBnvF7qtUkN/5dqzIo/XKaxFDiQ7Ry96Ym0NGR6Iy7IhBTyRn7Oh7Ef3UbGZWE/fUemixVOcXM+PscDPD76Ptu9FJBye8sKFMVLL4+HYOjZlAFiJVLV6C+6M6/qyWInvAYBJd+iD2xPdMCRXQwRTfxsY9HBu9qbZ+Hp/U1iuEQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB6878.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bd7924c3-f0aa-4587-0548-08df5027a779
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 03:52:15.3420
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: g6fJt07YxerAfnsxbdb7go3+9hdcXB7PCD+bxKu/ISivdgKqSYMu02HoJeiw0baTxJ2KLy6stgVPzLZju0r/uA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6544
X-OriginatorOrg: intel.com

> -----Original Message-----
> From: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
> Sent: Friday, October 30, 2026 7:32 AM
> To: Sun, Ning <ning.sun@intel.com>; Borislav Petkov <bp@alien8.de>
> Cc: Lu Baolu <baolu.lu@linux.intel.com>; Thomas Gleixner <tglx@kernel.org=
>; Camacho Romero, Michal
> <michal.camacho.romero@intel.com>; x86@kernel.org; iommu@lists.linux.dev;=
 tboot-devel@lists.sourceforge.net; linux-
> kernel@vger.kernel.org; Mowka, Mateusz <mateusz.mowka@intel.com>; Pawlick=
i, AdamX <adamx.pawlicki@intel.com>; Randzio,
> Pawel <pawel.randzio@intel.com>; Michal Camacho Romero <michal.camacho.ro=
mero@linux.intel.com>
> Subject: [PATCH v9] x86/tboot: Add support for parsing DTPR table and dis=
abling TPRs
>=20
> Add functions to locate and parse the DMA TXT Protection Ranges (DTPR) ta=
ble from the TXT heap's SinitMleData extended data
> elements (requires SINIT MLE version >=3D 9).
>=20
> * tboot_get_dtpr_table()                - function walks through the
>                                           TXT heap to find the DTPR
>                                           extended data element (type
>                                           HEAP_EXTDATA_TYPE_DTPR) and
>                                           returns pointer to the DTPR
>                                           table.
>=20
> * tboot_check_txt_heap_section_bounds() - function checks if a given
>                                           TXT heap section is within
>                                           the bounds of the heap.
>=20
> * tboot_check_tprs()                    - function locates and caches
>                                           the DTPR table and counts the
>                                           number of the enabled TPRs.
>=20
> * tboot_is_tpr_protection_enabled()     - function reports whether any
>                                           TPR region is currently
>                                           enabled.
>=20
> * tboot_disable_tprs()                  - function iterates over TPR
>                                           instances and disables each
>                                           active TPR region by setting
>                                           TPR_BASE_DISABLE_BIT (bit 4) in
>                                           the TPRn_BASE register via MMIO=
.
>=20
> * tboot_unmap_txt_heap()                - function releases the ioremap
>                                           mapping of the TXT heap.
>=20
> * tboot_teardown_tprs()                 - function disables any enabled
>                                           TPRs and releases the TXT heap
>                                           mapping in a single call.
>=20
> Using these functions will allow the kernel to deactivate SINIT ACM-estab=
lished TPRs prior to the Linux OS launch.
>=20
> The TPRn_BASE/TPRn_LIMIT registers are 64-bit wide and are accessed via r=
eadq()/writeq(). Those accessors are not provided by the
> 32-bit x86 asm/io.h, so build this code with <linux/io-64-nonatomic-lo-hi=
.h>, which resolves readq()/writeq() to the native 64-bit MMIO
> accessors on 64-bit builds and to a low/high pair of 32-bit accesses on 3=
2-bit builds. The TPR registers are programmed by the SINIT
> ACM and are static at the time they are read/modified here, so the non-at=
omic low/high access is safe.
> This fixes the i386 allyesconfig build.
>=20
> For the same reason the TXT heap pointers are cast to unsigned long
> (pointer-width) rather than u64 before pointer arithmetic, avoiding the -=
Wpointer-to-int-cast warning on 32-bit where a pointer is
> narrower than u64.
>=20
> Link: https://uefi.org/sites/default/files/resources/633933_Intel_TXT_DMA=
_Protection_Ranges_rev_0p73.pdf
> Link: https://cdrdv2-public.intel.com/315168/315168_TXT_MLE_DG_rev_017_7.=
pdf
>=20
> Signed-off-by: Michal Camacho Romero <michal.camacho.romero@linux.intel.c=
om>
> ---
> Changes since v8:
> - Fix the i386 (32-bit) build reported by the kernel test robot. The
>   TPRn_BASE/TPRn_LIMIT registers are 64-bit, so they are accessed with
>   readq()/writeq(), which the 32-bit x86 asm/io.h does not provide. Build
>   the file with <linux/io-64-nonatomic-lo-hi.h>, which maps those to the
>   native 64-bit MMIO accessors on 64-bit and to a low/high pair of 32-bit
>   accesses on 32-bit. The TPR registers are programmed by the SINIT ACM
>   and are static when read/modified here, so the non-atomic low/high
>   access is safe.
> - For the same build, cast the TXT heap pointers to unsigned long
>   (pointer-width) instead of u64 before pointer arithmetic, to avoid the
>   -Wpointer-to-int-cast warning on 32-bit where a pointer is narrower
>   than u64.
> - Shorten two TPR count pr_err() messages so they no longer exceed the
>   line-length limit; no functional change.
> - Verified clean W=3D1 builds on both x86_64 and i386 for the affected
>   objects (tboot.o, iommu.o, dmar.o).
>=20
>  arch/x86/kernel/tboot.c | 509 ++++++++++++++++++++++++++++++++++++++--
>  include/linux/tboot.h   |  28 ++-
>  2 files changed, 517 insertions(+), 20 deletions(-)
>=20
> diff --git a/arch/x86/kernel/tboot.c b/arch/x86/kernel/tboot.c index 46b8=
f1f16676e..ebbfe7525cc21 100644
> --- a/arch/x86/kernel/tboot.c
> +++ b/arch/x86/kernel/tboot.c
> @@ -18,6 +18,8 @@
>  #include <linux/mm.h>
>  #include <linux/tboot.h>
>  #include <linux/debugfs.h>
> +#include <linux/io-64-nonatomic-lo-hi.h> #include <acpi/actbl1.h>
>=20
>  #include <asm/realmode.h>
>  #include <asm/processor.h>
> @@ -42,6 +44,15 @@ static struct tboot *tboot __read_mostly;
>=20
>  static u8 tboot_uuid[16] __initdata =3D TBOOT_UUID;
>=20
> +/* Global pointer to TXT HEAP base */
> +static void __iomem *txt_heap;
> +
> +/* Global pointer to the DTPR table */
> +static struct acpi_table_dtpr *dtpr;
> +
> +/* Number of active TPRs */
> +static s64 num_of_enabled_tprs;
> +
>  bool tboot_enabled(void)
>  {
>  	return tboot !=3D NULL;
> @@ -223,6 +234,140 @@ static int tboot_setup_sleep(void)
>=20
>  #endif
>=20
> +static bool tboot_check_txt_heap_section_bounds(const u64 heap_end,
> +						void *heap_section,
> +						u64 *heap_section_size,
> +						const char *section_name)
> +{
> +	if (!heap_section) {
> +		pr_err("%s section is NULL\n", section_name);
> +		return false;
> +	}
> +
> +	if (!heap_section_size) {
> +		pr_err("%s section size pointer is NULL\n", section_name);
> +		return false;
> +	}
> +
> +	*heap_section_size =3D 0;
> +
> +	if ((unsigned long)heap_section > heap_end || heap_end - (unsigned long=
)heap_section < 8) {
> +		pr_err("%s size field exceeds heap boundary\n", section_name);
> +		return false;
> +	}
> +
> +	/* Read the size of the current TXT Heap section */
> +	*heap_section_size =3D *(u64 __force *)heap_section;
> +
> +	if (*heap_section_size < 8) {
> +		pr_err("%s size is too small\n", section_name);
> +		return false;
> +	}
> +
> +	if (*heap_section_size > heap_end - (unsigned long)heap_section) {
> +		pr_err("%s exceeds heap boundary\n", section_name);
> +		return false;
> +	}
> +
> +	return true;
> +}
> +
> +static bool tboot_check_dtpr_size(const struct heap_ext_data_elt *elt)
> +{
> +	struct acpi_tpr_aux_sr *tpr_aux_srl =3D NULL;
> +	struct acpi_tpr_instance *tpr_inst =3D NULL;
> +	struct acpi_table_dtpr *tmp_dtpr =3D NULL;
> +	u64 dtpr_payload_size, dtpr_offset;
> +	u32 i, ref_tpr_cnt;
> +
> +	if (!elt) {
> +		pr_err("DTPR element heap extension data is NULL\n");
> +		return false;
> +	}
> +
> +	tmp_dtpr          =3D (struct acpi_table_dtpr *)elt->data;
> +	dtpr_payload_size =3D elt->size - sizeof(*elt);
> +
> +	if (dtpr_payload_size < sizeof(struct acpi_table_dtpr)) {
> +		pr_err("DTPR element payload too small for a DTPR header\n");
> +		return false;
> +	}
> +
> +	if (tmp_dtpr->header.length !=3D dtpr_payload_size) {
> +		pr_err("Mismatch between DTPR table length and payload size\n");
> +		return false;
> +	}
> +
> +	dtpr_offset =3D sizeof(struct acpi_table_dtpr);
> +
> +	if (dtpr_offset > dtpr_payload_size) {
> +		pr_err("TPR header exceeds table's declared size\n");
> +		return false;
> +	}
> +
> +	if (tmp_dtpr->ins_cnt < 1) {
> +		pr_err("DTPR table declares no TPR instances\n");
> +		return false;
> +	}
> +
> +	for (i =3D 0; i < tmp_dtpr->ins_cnt; i++) {
> +		/* prove this instance's header is in bounds before reading it */
> +		if (dtpr_offset + sizeof(struct acpi_tpr_instance) > dtpr_payload_size=
) {
> +			pr_err("TPR instance No.%u header exceeds DTPR table size\n", i);
> +			return false;
> +		}
> +
> +		/* point at the current TPR instance */
> +		tpr_inst =3D (struct acpi_tpr_instance *)((u8 *)tmp_dtpr +
> +dtpr_offset);
> +
> +		if (tpr_inst->tpr_cnt < 2) {
> +			pr_err("TPR instance %u has fewer than 2 TPRs\n", i);
> +			return false;
> +		}
> +
> +		/* all instances must carry the same TPR count as the first */
> +		if (!i) {
> +			ref_tpr_cnt =3D tpr_inst->tpr_cnt;
> +		} else if (tpr_inst->tpr_cnt !=3D ref_tpr_cnt) {
> +			pr_err("TPR instance %u count mismatch: expected %u, found %u\n",
> +			       i, ref_tpr_cnt, tpr_inst->tpr_cnt);
> +			return false;
> +		}
> +
> +		/* advance past this instance's TPR array */
> +		dtpr_offset +=3D sizeof(struct acpi_tpr_instance) +
> +			       (u64)tpr_inst->tpr_cnt * sizeof(struct acpi_tpr_array);
> +
> +		/* verify TPR array size for this instance */
> +		if (dtpr_offset > dtpr_payload_size) {
> +			pr_err("TPR instance No.%u TPR entries exceed DTPR table size\n", i);
> +			return false;
> +		}
> +	}
> +
> +	tpr_aux_srl =3D (struct acpi_tpr_aux_sr *)((u8 *)tmp_dtpr + dtpr_offset=
);
> +	dtpr_offset +=3D sizeof(u32);
> +
> +	if (dtpr_offset > dtpr_payload_size) {
> +		pr_err("TPR SRL count field exceeds DTPR table size\n");
> +		return false;
> +	}
> +
> +	dtpr_offset +=3D (u64)tpr_aux_srl->srl_cnt *
> +		       sizeof(struct acpi_tpr_serialize_request);
> +	if (dtpr_offset > dtpr_payload_size) {
> +		pr_err("TPR SRL entries exceed DTPR table size\n");
> +		return false;
> +	}
> +
> +	if (dtpr_offset < dtpr_payload_size) {
> +		pr_err("DTPR table is smaller than expected\n");
> +		return false;
> +	}
> +
> +	return true;
> +}
> +
>  void tboot_shutdown(u32 shutdown_type)
>  {
>  	void (*shutdown)(void);
> @@ -454,26 +599,28 @@ struct sha1_hash {  };
>=20
>  struct sinit_mle_data {
> -	u32               version;             /* currently 6 */
> -	struct sha1_hash  bios_acm_id;
> -	u32               edx_senter_flags;
> -	u64               mseg_valid;
> -	struct sha1_hash  sinit_hash;
> -	struct sha1_hash  mle_hash;
> -	struct sha1_hash  stm_hash;
> -	struct sha1_hash  lcp_policy_hash;
> -	u32               lcp_policy_control;
> -	u32               rlp_wakeup_addr;
> -	u32               reserved;
> -	u32               num_mdrs;
> -	u32               mdrs_off;
> -	u32               num_vtd_dmars;
> -	u32               vtd_dmars_off;
> +	u32                      version;             /* currently 9 */
> +	struct sha1_hash         bios_acm_id;
> +	u32                      edx_senter_flags;
> +	u64                      mseg_valid;
> +	struct sha1_hash         sinit_hash;
> +	struct sha1_hash         mle_hash;
> +	struct sha1_hash         stm_hash;
> +	struct sha1_hash         lcp_policy_hash;
> +	u32                      lcp_policy_control;
> +	u32                      rlp_wakeup_addr;
> +	u32                      reserved;
> +	u32                      num_mdrs;
> +	u32                      mdrs_off;
> +	u32                      num_vtd_dmars;
> +	u32                      vtd_dmars_off;
> +	u32                      proc_scrtm_status; /* version 8 or later only*=
/
> +	struct heap_ext_data_elt ext_data_elts[];
>  } __packed;
>=20
>  struct acpi_table_header *tboot_get_dmar_table(struct acpi_table_header =
*dmar_tbl)  {
> -	void *heap_base, *heap_ptr, *config;
> +	void *heap_ptr, *config;
>=20
>  	if (!tboot_enabled())
>  		return dmar_tbl;
> @@ -490,15 +637,15 @@ struct acpi_table_header *tboot_get_dmar_table(stru=
ct acpi_table_header *dmar_tb
>  		return NULL;
>=20
>  	/* now map TXT heap */
> -	heap_base =3D ioremap(*(u64 *)(config + TXTCR_HEAP_BASE),
> +	txt_heap =3D ioremap(*(u64 *)(config + TXTCR_HEAP_BASE),
>  			    *(u64 *)(config + TXTCR_HEAP_SIZE));
>  	iounmap(config);
> -	if (!heap_base)
> +	if (!txt_heap)
>  		return NULL;
>=20
>  	/* walk heap to SinitMleData */
>  	/* skip BiosData */
> -	heap_ptr =3D heap_base + *(u64 *)heap_base;
> +	heap_ptr =3D txt_heap + *(u64 *)txt_heap;
>  	/* skip OsMleData */
>  	heap_ptr +=3D *(u64 *)heap_ptr;
>  	/* skip OsSinitData */
> @@ -514,3 +661,327 @@ struct acpi_table_header *tboot_get_dmar_table(stru=
ct acpi_table_header *dmar_tb
>=20
>  	return dmar_tbl;
>  }
> +
> +static struct acpi_table_dtpr *tboot_get_dtpr_table(void) {
> +	u64 heap_end, heap_size, sinit_mle_size, heap_section_size;
> +	void *heap_ptr, *config, *sinit_mle_end;
> +	struct sinit_mle_data *sinit_mle;
> +	struct heap_ext_data_elt *elt;
> +
> +	if (!tboot_enabled())
> +		return NULL;
> +	/*
> +	 * ACPI tables may not be DMA protected by tboot, so use DMAR copy
> +	 * SINIT saved in SinitMleData in TXT heap (which is DMA protected)
> +	 */
> +
> +	/* map config space in order to get heap addr */
> +	config =3D ioremap(TXT_PUB_CONFIG_REGS_BASE, NR_TXT_CONFIG_PAGES *
> +			 PAGE_SIZE);
> +	if (!config)
> +		return NULL;
> +
> +	/* now map TXT heap */
> +	heap_size  =3D *(u64 __force *)(config + TXTCR_HEAP_SIZE);
> +	if (!txt_heap)
> +		txt_heap =3D ioremap(*(u64 __force *)(config + TXTCR_HEAP_BASE),
> +heap_size);
> +
> +	iounmap(config);
> +
> +	if (!txt_heap) {
> +		pr_err("Failed to map TXT heap\n");
> +		return NULL;
> +	}
> +
> +	if (heap_size =3D=3D 0 || (unsigned long)txt_heap + heap_size < (unsign=
ed long)txt_heap) {

Since heap_size is u64, the addition uses u64 arithmetic and does not ensur=
e
that the resulting address fits the pointer width on i386. Please validate
size representability before ioremap() and ensure the mapped virtual addres=
s
range fits before walking the heap.

> +		pr_err("TXT heap size invalid or overflows\n");
> +		goto teardown;
> +	}
> +
> +	heap_end   =3D (unsigned long)txt_heap + heap_size;
> +
> +	/* walk heap to SinitMleData */
> +	/* skip BiosData */
> +	/* get BiosData section size */
> +	if (!tboot_check_txt_heap_section_bounds(heap_end, txt_heap, &heap_sect=
ion_size, "BiosData"))
> +		goto teardown;
> +
> +	/* skip OsMleData */
> +	heap_ptr =3D txt_heap + heap_section_size;
> +	/* get OsMleData section size */
> +	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr, &heap_sect=
ion_size, "OsMleData"))
> +		goto teardown;
> +
> +	/* skip OsSinitData */
> +	heap_ptr +=3D heap_section_size;
> +	/* get OsSinitData section size */
> +	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr, &heap_sect=
ion_size, "OsSinitData"))
> +		goto teardown;
> +
> +	/* jump to the SinitMleData */
> +	heap_ptr +=3D heap_section_size;
> +	sinit_mle_size =3D 0;
> +	/* now points to SinitMleDataSize; set to SinitMleData */
> +	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr, &sinit_mle=
_size, "SinitMleData"))
> +		goto teardown;
> +
> +	heap_ptr +=3D sizeof(u64);
> +	sinit_mle =3D (struct sinit_mle_data *)heap_ptr;
> +	sinit_mle_end =3D (void *)sinit_mle + sinit_mle_size;

sinit_mle_size includes the leading size field, while sinit_mle points past
it. This extends the boundary beyond the section. Please calculate the end
from the section start and check the fixed header against the payload size
excluding the size field.

> +	if (sizeof(struct sinit_mle_data) > sinit_mle_size) {
> +		pr_err("SinitMleData size is smaller than expected.\n");
> +		goto teardown;
> +	}
> +
> +	if (sinit_mle->version < 9) {
> +		pr_err("Unsupported SinitMleData version: %u\n", sinit_mle->version);
> +		goto teardown;
> +	}
> +
> +	heap_ptr +=3D sizeof(struct sinit_mle_data);
> +	if (heap_ptr > sinit_mle_end) {
> +		pr_err("SinitMleData header out of bounds.\n");
> +		goto teardown;
> +	}
> +
> +	/*
> +	 * The SinitMleData extended-data area is a self-describing list of
> +	 * variable-length elements with no stored element count; it is
> +	 * terminated only by a HEAP_EXTDATA_TYPE_END element. Traversal must
> +	 * therefore be driven by each element's own size field. Forward
> +	 * progress and termination are guaranteed on every iteration:
> +	 *   - the 8-byte header is bounds-checked before type/size are read,
> +	 *   - elt->size >=3D sizeof(*elt) enforces a strictly-positive advance=
,
> +	 *   - the "elt <=3D sinit_mle_end" cap bounds the number of steps.
> +	 */
> +	elt =3D sinit_mle->ext_data_elts;
> +	do {
> +		if ((u8 *)elt + sizeof(*elt) > (u8 *)sinit_mle_end) {
> +			pr_err("SinitMleData element header out of bounds.\n");
> +			goto teardown;
> +		}
> +
> +		if (elt->size < sizeof(*elt)) {
> +			pr_err("Invalid SinitMleData element size: %u\n", elt->size);
> +			goto teardown;
> +		}
> +
> +		if (elt->type =3D=3D HEAP_EXTDATA_TYPE_END ||
> +		    elt->type =3D=3D HEAP_EXTDATA_TYPE_DTPR) {
> +			break;
> +		}
> +
> +		elt =3D (void *)elt + elt->size;

Please check each element size against the remaining section length before
advancing. Otherwise, this pointer addition can wrap on i386.

> +	} while ((void *)elt <=3D sinit_mle_end);
> +
> +	if ((void *)elt >=3D sinit_mle_end) {
> +		pr_err("Reached the end of SinitMleData without finding DTPR nor END e=
lement.\n");
> +		goto teardown;
> +	}
> +
> +	if (elt->type =3D=3D HEAP_EXTDATA_TYPE_END) {
> +		pr_err("DTPR element not found in SinitMleData\n");
> +		goto teardown;
> +	}
> +
> +	if ((u8 *)elt + elt->size > (u8 *)sinit_mle_end) {

The same applies here: the addition can overflow before the comparison.
Please compare elt->size against the remaining length instead.

> +		pr_err("DTPR Table exceeds SinitMleData bounds.\n");
> +		goto teardown;
> +	}
> +
> +	if (!tboot_check_dtpr_size(elt)) {
> +		pr_err("Invalid DTPR Table size.\n");
> +		goto teardown;
> +	}
> +
> +	return (struct acpi_table_dtpr *)elt->data;
> +
> +teardown:
> +	tboot_unmap_txt_heap();
> +	return NULL;
> +}
> +
> +void tboot_check_tprs(void)
> +{
> +	struct acpi_tpr_instance *tpr_inst;
> +	struct acpi_tpr_array    *tpr_arr;
> +	u32 *instance_cnt;
> +	void __iomem *base;
> +	u32 i, j;
> +	u64 tpr_base_val;
> +
> +	dtpr =3D tboot_get_dtpr_table();
> +
> +	if (!txt_heap) {
> +		pr_warn("Heap base is NULL.\n");
> +		return;
> +	}
> +
> +	if (!dtpr) {
> +		pr_warn("DTPR Table is NULL.\n");
> +		goto teardown;
> +	}
> +
> +	if (!tboot_enabled()) {
> +		pr_warn("TBOOT is not enabled. TPRs weren't set by TBOOT nor SINIT ACM=
.\n");
> +		goto teardown;
> +	}
> +
> +	instance_cnt =3D (u32 *)(&dtpr->ins_cnt);
> +	tpr_inst =3D (struct acpi_tpr_instance *)(instance_cnt + 1);
> +
> +	for (i =3D 0; i < *instance_cnt; ++i) {
> +		for (j =3D 0; j < tpr_inst->tpr_cnt; ++j) {
> +			tpr_arr =3D  (struct acpi_tpr_array *)((u8 *)tpr_inst +
> +				    sizeof(struct acpi_tpr_instance) +
> +				    j * sizeof(struct acpi_tpr_array));
> +
> +			/*
> +			 * Each TPR base address has already been verified by the SINIT ACM,
> +			 * so it can be treated as trustworthy and used safely for I/O
> +			 * mapping.
> +			 */
> +			base =3D ioremap(tpr_arr->base, 16);
> +			if (!base) {
> +				pr_warn("TPR Instance %u, TPR No.%u verification failure.\n",
> +					i, j);
> +				continue;
> +			}
> +
> +			tpr_base_val =3D readq(base);
> +			pr_info("TPR instance %u, TPR %u:base 0x%llx, limit 0x%llx\n", i, j,
> +				tpr_base_val, readq((u8 __iomem *)base + 8));
> +
> +			/* Verify if the TPR base is enabled */
> +			if ((tpr_base_val & (u64)TPR_BASE_DISABLE_BIT) =3D=3D 0)
> +				num_of_enabled_tprs++;
> +
> +			iounmap(base);
> +		}
> +
> +		tpr_inst =3D (struct acpi_tpr_instance *)((u8 *)tpr_inst +
> +			    sizeof(*tpr_inst) + j * sizeof(struct acpi_tpr_array));
> +	}
> +
> +	pr_info("Number of enabled TPRs: %lld\n", num_of_enabled_tprs);
> +	if (num_of_enabled_tprs > 0)
> +		pr_info("TPR protection is active. PMR will be disabled\n");
> +
> +	return;
> +
> +teardown:
> +	tboot_unmap_txt_heap();
> +}
> +
> +s64 tboot_disable_tprs(void)
> +{
> +	struct acpi_tpr_instance *tpr_inst;
> +	struct acpi_tpr_array    *tpr_arr;
> +	u32 *instance_cnt;
> +	void __iomem *base;
> +	u32 i, j;
> +	u64 tpr_base_val;
> +	s64 ret =3D 0;
> +
> +	if (!txt_heap) {
> +		pr_warn("TXT Heap base is NULL.\n");
> +		return -1;
> +	}
> +
> +	if (!dtpr) {
> +		pr_warn("DTPR Table is NULL.\n");
> +		ret =3D -1;
> +		goto teardown;
> +	}
> +
> +	if (!tboot_enabled()) {
> +		pr_warn("TBOOT is not enabled. TPR weren't set by SINIT ACM and BIOS.\=
n");
> +		ret =3D -1;
> +		goto teardown;
> +	}
> +
> +	instance_cnt =3D (u32 *)(&dtpr->ins_cnt);
> +	tpr_inst =3D (struct acpi_tpr_instance *)(instance_cnt + 1);
> +
> +	for (i =3D 0; i < *instance_cnt; ++i) {
> +		for (j =3D 0; j < tpr_inst->tpr_cnt; ++j) {
> +			tpr_arr =3D (struct acpi_tpr_array *)((u8 *)tpr_inst +
> +				   sizeof(struct acpi_tpr_instance) +
> +				   j * sizeof(struct acpi_tpr_array));
> +
> +			/*
> +			 * Each TPR base address has already been verified by the SINIT ACM,
> +			 * so it can be treated as trustworthy and used safely for I/O
> +			 * mapping.
> +			 */
> +			base =3D ioremap(tpr_arr->base, 16);
> +			if (!base) {
> +				pr_warn("TPR Instance %u, TPR No.%u disabling failure.\n",
> +					i, j);
> +				continue;
> +			}
> +
> +			tpr_base_val =3D readq(base);
> +			pr_info("TPR instance %u, TPR %u:base 0x%llx, limit 0x%llx\n", i, j,
> +				tpr_base_val, readq((u8 __iomem *)base + 8));
> +
> +			/* If the given TPR is active, disable it */
> +			if ((tpr_base_val & (u64)TPR_BASE_DISABLE_BIT) =3D=3D 0) {
> +				writeq(tpr_base_val | TPR_BASE_DISABLE_BIT, base);
> +				num_of_enabled_tprs--;
> +			}
> +			iounmap(base);
> +		}
> +
> +		tpr_inst =3D (struct acpi_tpr_instance *)((u8 *)tpr_inst +
> +			    sizeof(*tpr_inst) + j * sizeof(struct acpi_tpr_array));
> +	}
> +
> +	if (num_of_enabled_tprs > 0) {
> +		pr_err("TPR disabling failed for some instances.\n");
> +		pr_err("Number of still enabled TPRs: %lld\n", num_of_enabled_tprs);
> +	} else if (num_of_enabled_tprs < 0) {
> +		pr_err("Number of enabled TPRs is negative, which indicates an error.\=
n");
> +		pr_err("TPR disabling resulted in a negative count: %lld\n",
> +		       num_of_enabled_tprs);
> +	} else {
> +		pr_info("All of TPRs have been successfully disabled.\n");
> +	}
> +
> +	ret =3D 0;
> +	goto teardown;

If ioremap() fails or num_of_enabled_tprs is still non-zero after the loop,
tboot_disable_tprs() logs an error but still overwrites ret with 0. Please
return a negative errno when disabling fails.

> +
> +teardown:
> +	tboot_unmap_txt_heap();
> +	return ret;
> +}
> +
> +s64 tboot_teardown_tprs(void)
> +{
> +	s64 ret =3D 0;
> +
> +	/* uses cached dtpr + txt_heap */
> +	if (tboot_is_tpr_protection_enabled() && dtpr)
> +		ret =3D tboot_disable_tprs();
> +
> +	/* releases internal mapping */
> +	tboot_unmap_txt_heap();
> +	dtpr =3D NULL;
> +
> +	/* 0 =3D success / nothing to do */
> +	return ret;
> +}
> +
> +void tboot_unmap_txt_heap(void)
> +{
> +	if (txt_heap) {
> +		iounmap(txt_heap);
> +		txt_heap =3D NULL;
> +	}
> +}
> +
> +bool tboot_is_tpr_protection_enabled(void)
> +{
> +	return num_of_enabled_tprs > 0;
> +}
> diff --git a/include/linux/tboot.h b/include/linux/tboot.h index d2279160=
ef39d..fe83a5bf71750 100644
> --- a/include/linux/tboot.h
> +++ b/include/linux/tboot.h
> @@ -24,10 +24,17 @@ enum {
>  #include <linux/acpi.h>
>  /* used to communicate between tboot and the launched kernel */
>=20
> +/* TXT Extended Data Element Types */
> +#define HEAP_EXTDATA_TYPE_END   0
> +#define HEAP_EXTDATA_TYPE_DTPR 14
> +
>  #define TB_KEY_SIZE             64   /* 512 bits */
>=20
>  #define MAX_TB_MAC_REGIONS      32
>=20
> +/* TPR Base Disable BIT */
> +#define TPR_BASE_DISABLE_BIT  BIT(4)
> +
>  struct tboot_mac_region {
>  	u64  start;         /* must be 64 byte -aligned */
>  	u32  size;          /* must be 64 byte -granular */
> @@ -58,6 +65,15 @@ struct tboot_acpi_sleep_info {
>  	u64 kernel_s3_resume_vector;
>  } __packed;
>=20
> +/*
> + * structure for tboot extended data elements  */ struct
> +heap_ext_data_elt {
> +	u32 type;
> +	u32 size;
> +	u8  data[];
> +} __packed;
> +
>  /*
>   * shared memory page used for communication between tboot and kernel
>   */
> @@ -122,19 +138,29 @@ struct tboot {
>  			 0xaa, 0x19, 0xea, 0x4d, 0x5, 0x7a, 0x8}
>=20
>  bool tboot_enabled(void);
> +extern s64 tboot_disable_tprs(void);
> +extern s64 tboot_teardown_tprs(void);
> +extern void tboot_check_tprs(void);
> +extern void tboot_unmap_txt_heap(void);
>  extern void tboot_probe(void);
>  extern void tboot_shutdown(u32 shutdown_type);  extern struct acpi_table=
_header *tboot_get_dmar_table(
>  				      struct acpi_table_header *dmar_tbl);
> +extern bool tboot_is_tpr_protection_enabled(void);
>=20
>  #else
>=20
> -#define tboot_enabled()			0
> +#define tboot_enabled()		0
> +#define tboot_disable_tprs()	0
> +#define tboot_teardown_tprs()	0
> +#define tboot_check_tprs()	do { } while (0)
>  #define tboot_probe()			do { } while (0)
>  #define tboot_shutdown(shutdown_type)	do { } while (0)
>  #define tboot_sleep(sleep_state, pm1a_control, pm1b_control)	\
>  					do { } while (0)
>  #define tboot_get_dmar_table(dmar_tbl)	(dmar_tbl)
> +#define tboot_unmap_txt_heap() do { } while (0) #define
> +tboot_is_tpr_protection_enabled() 0
>=20
>  #endif /* !CONFIG_INTEL_TXT */
>=20
> --
> 2.43.0

Regards,
-Ning

