Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797581972;
	b=bCryPBd3ADoJhkNnMJTCdv7ajPZ4Kb1MCUohA/GFHk/zZI7CsItaPeI7wjFB4W25Wy3x
	 iMOw1LfxDysOEByJqr+86jpcVfw4UE8sIvrBPx+njoKvNOtyh1DCp3mvUFToyZL8k9/Lr
	 GgvjUzal06889Sfb2aXjH2SBQ6Jrsxs+rM3/I76VrbgPqIGXLx7Vn28ptM0/ubW7a76gV
	 JdHZjPffJSsjZNbErIXZTTdAlsapEPugUGF/CPpwvYoQ+iyzn6UqTlvFwqeOyLpzy377p
	 TpGF8irdr61BqUUEiK+6OdvUhSL3yrT0XcSxuAdvqYFmSVbnHdTEuw9hBa66WKqpPvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581972;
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
	bh=fNyaX9Tml3On40+X35HWEKXJIQFMTwXwyZrKu8GZyh8=;
	b=Cv43fGcOPtahakXno8OmMPUwz88EEZkU55Li1VlAJcDaasx454gRqZjHarVgNutNKieS
	 8Aq4+H9m7QrHxrvDAcemg8ytNd0gMwByvZldkm15ez0hDtOlyyznOEji4aU8ktl7ccXJY
	 0cbOBTXvtMS3c/nth+b9EbLZOyuFK7eHh6IjMIQibZc+BV4zbjYEc9pD41ZWJDxATDQyE
	 4Pb8NlPjW6F2phFti5ydXTDjt0C9WBAd1t0D6fZ9jIaqUiag0UM3gY2MZP9Rc/T4ZQr/s
	 MU2l5EVuF0jBR5tONc1Mh+P8gL3kWHHPKId7XfvhRwSe1aqvZ+1OHzr/fkF4Um3ri6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hJ7ubk5Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D67606A32E;
	Fri, 18 Dec 2026 08:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D67606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hJ7ubk5Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797581970; x=1829117970;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=fNyaX9Tml3On40+X35HWEKXJIQFMTwXwyZrKu8GZyh8=;
  b=hJ7ubk5ZFudwZBL/jc02zW2U/1QOWrkLgcRXAffuCwW/VPeDMfsMaalS
   fA/NqHRE1RG6/aEFSv9wg+v7CiZKjEhfMppN3Ib+Ds/VAWvzsEM4QCX+Y
   pADxjlMECwmeyC354yMTsmqxGwVyBZ6LukyOqD0lPYaKeIGi9GcFskLZI
   aSpOw9Vawlvsd/s11/l23IuCxCvxQ1xYtd+ZK6tE5vR3W+pFc0TlU6bZP
   Vr2ewxnHtElT2lKdrX3INxK4fcwJHxpVQ3EapR8AFLL1W7FYAkziqvU0S
   mAXX/y3uZlolqz3JaAAazyTXaIIkWwPdar/Lx9EeqxPhU6XCpDkILJThD
   A==;
X-CSE-ConnectionGUID: fYJ5l+uMSLOiBmSsC4cipw==
X-CSE-MsgGUID: knPT+laDRyS+PNW+jlrg+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6595179"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6595179"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:19:29 -0800
X-CSE-ConnectionGUID: tN8yntwsTU6jrkiQI8PYtQ==
X-CSE-MsgGUID: kT/E0NV+RVeiHb80PpGtxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18021343"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:19:29 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:19:28 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 00:19:28 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.56) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:19:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NVpLk45+grfVyPmceiy7npOpurQuX4BzMFKauOKCCRZT8pEpyBvx3BGrS4woo5UxfyCpBAd5knFiWOU/DGbkk6kZeb9zM90SDAOHdpp9VRcJNYXWaFh/T4wTuGQkc91lgR/Dvj9XIqcPco+bFVQ4m1mGvfzd1ZT5nj1IKhvNYVxVu4PPXgI+oYKxLKZPw2I4jmZtJulD0r8ZExH/o3S6HO6Eg3ugA9w4a8DcLlCpFyNX2lC6C8qBpmRJgC9FCjDzjXIaYwB9Te7DQYX0pzS8bHTY1XZE2miFyj+UzXZqWIl+8ScjsarV1+PUWFZqnWFeWS/DL8vW8oXYeqwLFzv/Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fNyaX9Tml3On40+X35HWEKXJIQFMTwXwyZrKu8GZyh8=;
 b=W80pDcmWLUxz5VBn3F99W2cr8CGN9mebdELxYljkwHH/RWT7Hf55fcoY7TsJ488cPrY5PwE1xYkiCLNSDnq8hujRrHIQ3mh7CoPx8QpJ9MxuhOaOG+qvDD+g5chxSkfUAzcoWVJu872iKvitLDL6X7bJowtp46orBFEZ5qzQEUpoWzrEK++X7zlZmwAr3ce12SDQ0BgLlwqgizOgWaSdGC3oyj+mgdzpFJSxykBlo1p7p5YZXaTQH2whzywk1PaX5F/4rTVhO7NPphOeA6VqjgVh6fsCzIHPy1u6HiSkvPKUdpmvjs6o9e6UL+SIyEFe5f8xfSwj82TBGswGSkuFMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by LV1PR11MB8818.namprd11.prod.outlook.com (2603:10b6:408:2b5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 08:19:24 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 08:19:24 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Lu Baolu <baolu.lu@linux.intel.com>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "x86@kernel.org" <x86@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Kiryl Shutsemau <kas@kernel.org>,
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>, "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Gao, Chao"
	<chao.gao@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Joerg Roedel
	<joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar
	<mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>
Subject: RE: [PATCH v4 6/6] coco/tdx-host: Enable trusted DMA on IOMMUs on TSM
 connect
Thread-Topic: [PATCH v4 6/6] coco/tdx-host: Enable trusted DMA on IOMMUs on
 TSM connect
Thread-Index: AQHdifA6LaU567za2UytPcZ4TW3bl7dienbw
Date: Fri, 18 Dec 2026 08:19:23 +0000
Message-ID: <CO1PR11MB48350F2AD935055667E5BB3C8C5C2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-7-baolu.lu@linux.intel.com>
In-Reply-To: <20261212035940.504658-7-baolu.lu@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|LV1PR11MB8818:EE_
x-ms-office365-filtering-correlation-id: 3ebdbabb-2bed-420f-078e-08df5cdf9fea
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|7416014|18002099003|22082099003|38070700021|10067099003|261026121527099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|6133799003|56012099006|11063799006|5023799004|4143699003|3023799007;
x-microsoft-antispam-message-info: DuVDGkRMEmSchZp/hDE4PeZviAM7IX0L4tUfEmgRG6vnINuv48PxVt7xwiP/EhoYolRoJS5rXLy65h/5Wri/CgNIpKMB8lISBEjhMHW3UCroSPseUwckn+bA69o5/0kwDvR3GIoRKYRk6I4Ye23a+pWYLlzqTcEcmM/ASgzzgPsiFzmzP1GOs7I1BcgpzgP/Yp/TYCyzp0X8i3jKObLJsorH0AgzvOyMTSv8z6NO2lnIFkV4AYx6I/trje4YphEa7HtMfv2arbt7VgyP0Bm8xuFv7OMJkGmEhP/IeKM9GE1MChZb/pqULiIEauSET3xe0fErxG433OH2ZEz9hB3iR/XcrXwZKK9xg94iET6Uq3avbxAITSIQzGd/uzd/0zXa6CKNh+MyRZAC5Jp49NT6sgkSzDykcVJFUJp0KmL6QZou17M24mEXfeKeAeQl3Wtf+igB0AIc7EazdAuwmD1FYJkJG1oMNfzqTe4k4b+CzhEr2g/jZ88FUDKnjI953o57WXrjAj7x86IvQ1/mgtkZZGzuptkn/Ai74HTAewDNBzINDvkcmiPn9IxSsW95Y5vVCrf/iNkpoF8U34bFZ7M9mvrucYCm0BBNDOEFg1v+5Gr4iJptuDIc5yhuVwNOXdKSAylCOLtaSh7JJvTE7IqT65IxXVFoc1rKTfaVwzovf1wOgoCvbXZJWOY6gPxMExyJZRAYk1ESeFmZkyIQfgxat3YsKnFpcTNh6opR1jmbz94=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?siz2mGM2nNOfFxZeIg5w6Ya9M1TTZYvI5rRNbOoxrwatJjcQysCUzQTzaq3U?=
 =?us-ascii?Q?UMT7tbzAU0zkr8+i6c84uoa4M1rYiOXqbeJcfhh43WUpWbRPC7ML8K/SrtL/?=
 =?us-ascii?Q?2sFETgl0rr19VeAr5K0t8qLGFBfIKlJJeFWZ5V6ArPuymC1OvqwgHoPhWr9T?=
 =?us-ascii?Q?POt9ZlMMBmHxCDhUv6rO6i2NA0pNd7BLkbQauDh9heRcKmrnk5l90Z+UX6HA?=
 =?us-ascii?Q?zfxVozowNYgPGjzK0g9tAJc2tKUYsdu1xwUBFs20aE1HACidrcbCizV+Ll4M?=
 =?us-ascii?Q?Odf8IWMEvZ9OPC9LqyUctD8sZzLybXUlLLCA20dyfUH+mYS2OSdEXNPpL7BB?=
 =?us-ascii?Q?AWISgJaZLoHlF/+j1pMuunMtfdWugquSoQiGtNMlC6ZrwEXBwo7Pki4Tcsz1?=
 =?us-ascii?Q?hyN5/pd7ZI4fBwhirZWqz4r2hDneMS9BbaUK9VMQWUDuEVtaVnamBbUdVQ9Y?=
 =?us-ascii?Q?VLrVKFYjWZZ36MCQqAmipzGyBn1rlwX9BPdZlmsnSwuJqupdipb4VUmni03b?=
 =?us-ascii?Q?syo8bzr1e9EukcsGeDKEKiWn67/FacfL6ZN3kLBQZtQSmP0wT5MLNpuYS5E8?=
 =?us-ascii?Q?yzD8vJKOmL1w6IiVNHu3WhxGNhPvf1W2tKfKoMy0AeXYG8pYk8EJkEmCQGXz?=
 =?us-ascii?Q?4sBDeAYeG2HvCS3LKkfZP3TEz5MOI5VDkre/zN0ESky0nS5+kdzL5Pjz3fyD?=
 =?us-ascii?Q?MjKUUQBXWNu914p9DAKhBbDVa7JETDHbFgaqR/ln96sUT3LQfMJQP02dTMct?=
 =?us-ascii?Q?Ctl9MajtW8ry6QjLyN3Zi85m5384a8cRmmUPWPCYBMiWAmQ4JZfdPpatpa4e?=
 =?us-ascii?Q?BcRzvZT4BE5Rn38Rre4ytHp+/n+uGxzFL2Mf0o473M3FQDpOm81fk2HUki8b?=
 =?us-ascii?Q?XEZLxEuTaSi7fDCw7cf/lHpfAmIiyQj/L81L6QQWb+mDJa4b87gl39Vi4j6a?=
 =?us-ascii?Q?DBr1ejEYYm1gWardPy29NR2HEo44BiIfRvm3crxF0uTzpsPDUnF+RmOtHgHB?=
 =?us-ascii?Q?po1DVflbdCYKSl6PJIyqN5xsarEplwtrrg/mkXr0qWD0yxRz24aQbED9NMXf?=
 =?us-ascii?Q?XXscFjlE4Og44Zg3B1f5Qds4aR6v9OIWu+wMS9acoTQCYr9Y+7Io7GlOJG8w?=
 =?us-ascii?Q?24gEDU6qufoQ1qpdw9TcNHG/QqQs616VlOAKim55HK3c9lAU9VnHBzrJfWod?=
 =?us-ascii?Q?lNBXa13m/pGwudE5cuykYCYNGzfp/9E7f0L9VsPLW4MT+n2xd8EDvllL5qSf?=
 =?us-ascii?Q?eAIUUAIgXVueiyQ/GBxPA99HRHjz7TsOx+I3+MLMIhO2TDO1tAbhkkUaCY72?=
 =?us-ascii?Q?X2Aci+3M2gFCQsBjxQaAWSkjmWLw5mJl1F1w+Kzhsh3bU8PL96jeV9VeGLzO?=
 =?us-ascii?Q?NJC+FAsT0aSJDsughHMIhe92mkrMxvTImtZUujhfsESEJiMr/s5oKy76Q+aQ?=
 =?us-ascii?Q?U9wPQxVOUSeGVf07DepwsTlsQO63DcVhorwL8HgI4rpDJm6WRSccg1qD2Qal?=
 =?us-ascii?Q?T8Q7uniCSdw4m5XMW2jke7pUjw++WVURkyS6S67ASFN0unBIamNzklYw3LsA?=
 =?us-ascii?Q?90OZFFq3BSzMb2c66f5EKoTCis6XUDZf4u8fRUkr083AyuwDhMiw/klen/iJ?=
 =?us-ascii?Q?+kWJNxEqTdIU2x934oextDI/v5Do1NBgU7pCayDKrWAjQsAnwhUe0C0Y5kB4?=
 =?us-ascii?Q?ujN0IJfwh1J3FuZPjb8hbIZqUd1GIJKf5go+9EiszVPO2fFnUXopkxGCW9uJ?=
 =?us-ascii?Q?wMezClyIKg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: eR+RmCy/XIVt2EdMK9M1djXEnbTo9RzeBakgy4CNJbuEd+5qAknIrDRX336HnklU6tYs6qbxk0+VjWL/9YE7f36Ty3KdS6lfBfYBvJNIYIdSiz+ByW9QT+HMEqhRLQ8OEeDC3SsIVtF6u0K6SZpGDS2yqJjMpzgeKZdakxnr3wZwOoUMCwIwKdi0YQ1fPBpYXtoHme9bdgO1bU/SLVV4FsIN9VmuOHszTfYB84r6c2/dM3eV5YUJ6wVWVE+bsQt713/VdUINWsICn6w0f4AyIuJX5jSMISdE2/vYdbW1FlISSjJsXmg6Ky1dNQ7mPOE8/f6kTbJJn3Caai890kGa+A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ebdbabb-2bed-420f-078e-08df5cdf9fea
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 08:19:23.9792
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: T0YsohMX09gw4du06m5asaSETvE6tEN20Kn4AZei19+hzYfrNYcTDIinaYZDHyLh8fTp60EX+XgIm+zn0MkcNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8818
X-OriginatorOrg: intel.com

> From: Lu Baolu <baolu.lu@linux.intel.com>
> Sent: Saturday, December 12, 2026 12:00 PM
>=20
> Assigning a device to a TD for private memory access requires DMA from
> that device to be translated by structures controlled by the TDX module.
> An Intel IOMMU with trusted DMA support provides a parallel set of
> translation and invalidation resources for this purpose, initialized
> when TDH.IOMMU.SETUP puts the IOMMU into TDX mode while the host
> keeps
> the regular translation path.
>=20
> Issue TDH.IOMMU.SETUP on demand when the first device behind an
> IOMMU
> connects through the TSM, rather than for every capable IOMMU at probe
> time, to avoid paying the resource cost (TDX metadata pages and half
> of the domain ID space) for unused IOMMUs. A mutex serializes setup so
> concurrent connects behind the same IOMMU set it up only once.
>=20
> Keep an IOMMU in TDX mode until tdx-host unregisters the TSM, then run
> TDH.IOMMU.CLEAR for each configured IOMMU. Exiting TDX mode on the
> last device disconnect could let the host allocate from the upper domain
> ID range before a reconnect (such as after a link error), causing a
> subsequent TDH.IOMMU.SETUP to fail.
>=20
> The IOMMU_MT parameter page lists two contiguous buffers for the
> trusted invalidation queue, followed by the metadata pages. The TDX
> module reports how many metadata pages it needs in its global metadata.
> All of them are allocated as one physically contiguous block to keep
> the bookkeeping simple. The parameter page itself is only read by
> TDH.IOMMU.SETUP, so it is freed right after the SEAMCALL.
>=20
> If TDH.IOMMU.CLEAR fails, leave the IOMMU_MT pages allocated and keep
> the IOMMU acquired in the VT-d driver since the TDX module may still
> reference them; later setup attempts (including after module reload)
> will fail with -EBUSY.

Patch3 describes the two commands related to I/O stack setup, but the
entire description here is only about IOMMU.=20

btw the subject line "Enable trusted DMA" is incorrect. trusted DMA is
only enabled after a complex sequence. Here is only about initialization
or preparation of the I/O stack.

>=20
> Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
> ---
>  drivers/virt/coco/tdx-host/Kconfig    |   1 +
>  drivers/virt/coco/tdx-host/tdx-host.c | 209 ++++++++++++++++++++++++++
>  2 files changed, 210 insertions(+)
>=20
> diff --git a/drivers/virt/coco/tdx-host/Kconfig b/drivers/virt/coco/tdx-
> host/Kconfig
> index f8c8cc29d46c..285c36e0c68e 100644
> --- a/drivers/virt/coco/tdx-host/Kconfig
> +++ b/drivers/virt/coco/tdx-host/Kconfig
> @@ -2,6 +2,7 @@ config TDX_HOST_SERVICES
>  	tristate
>  	depends on INTEL_TDX_HOST
>  	depends on PCI
> +	depends on INTEL_IOMMU

this means firmware update is disabled once CONFIG_INTEL_IOMMU=3Dn.

consider splitting new changes to a new file and conditionally compiled
against CONFIG_INTEL_IOMMU?

> +struct tdx_iommu {
> +	struct list_head node;
> +	struct dmar_tdx_params params;
> +	u64 tdx_iommu_id;

s/tdx_iommu_id/id/

> +
> +/* Serializes setup so concurrent connects can't set up an IOMMU twice. =
*/
> +static DEFINE_MUTEX(tdx_iommu_lock);

the tsm core already serializes concurrent connects via pci_tsm_rwsem

> +/* Allocate the IOMMU_MT pages and issue TDH.IOMMU.SETUP. */
> +static int tdx_iommu_setup(struct tdx_iommu *tiommu)
> +{
> +	const struct tdx_sys_info *sysinfo =3D tdx_get_sysinfo();
> +	struct dmar_tdx_params *params =3D &tiommu->params;
> +	struct tdx_iommu_mt_param *mt_param;
> +	unsigned int nr_mt_pages;
> +	unsigned int mt_order;
> +	struct page *page;
> +	void *mt_pages;
> +	int ret;
> +	u64 r;
> +
> +	if (!sysinfo)
> +		return -ENXIO;
> +
> +	nr_mt_pages =3D sysinfo->tdx_connect.iommu_mt_page_count;
> +	if (!nr_mt_pages || nr_mt_pages > TDX_IOMMU_MT_MAX_PAGES)
> +		return -EINVAL;
> +
> +	/* Only read by TDH.IOMMU.SETUP; the TDX module doesn't keep it.
> */

what does it try to convey?

> +	mt_param =3D kzalloc_obj(*mt_param);
> +	if (!mt_param)
> +		return -ENOMEM;
> +
> +	/* IOMMU_MT is only a few pages, so a single block is enough. */
> +	mt_order =3D get_order(TDX_IOMMU_MT_IQ_NR * IQ_BUFFER_SIZE +
> +			     nr_mt_pages * SZ_4K);
> +	page =3D alloc_pages_node(params->node, GFP_KERNEL | __GFP_ZERO,
> mt_order);

probably give an example on the number of pages in the typical case
