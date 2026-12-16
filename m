Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797390707;
	b=w7UpQp5sPBzshARgpxIgVMcA3ayp3DKTkWGW9faizw3F/+1FWL64C3ozs4YTjR1Z6dCa
	 VVknjKCvKnBBeStsE8CBK1N4Cy9QCUJ9Yl2vvMN1kxcrM4fXJFKJkdJTVeEBExW2hZuGN
	 Hh5d5XnbDtvUUFspymodIsplCBfZNr0a+Pp0p95UdS6mwOxnviROiboAhdCgmqjZIvN7w
	 49dch4E66BSw6Efy2bXvwtyfFieOia79//B/vghRsQV1p9vRn9+J+I52pzB4I7rhs3487
	 6y7q1YZB2F5e+CF9Qa8N3yRFz+rv+SX9WwmCMIuIqCc3K2SnvX8fKqk6GeT3EFsC1ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390707;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=7ocJNFkvIXfboXPxunM0366X2l+LcweWYCWvjtjK4Qw=;
	b=nl1IXMUo8Q3tQDwdV9FPdVDNmWEPRc3q4fmEEz4fK3vBE08cFDx/4uZsI23+kxzlRnjU
	 jQMJU4i7WFpyIaeRsXMYPIgoVDpDRPil2H33F+NzfCZqqWLeWwZiqbt30GqfFfyYOOvsb
	 RU8yq3S+NhQzRJAV5T2Oo3uYPvqBaCCuRyk4/VhjJYNHwmGeAyg2ckXg6GUwS8fH9TuWM
	 PTwi2qajD8VjSDhW4Z4PZFqzadjZ5crBvWl34UKozn8rsxWnGLZQjITC5i6qJaMhx611Z
	 Ylc6a+N/IuRC/+m6eT9aADMDsv2ESEL7yCu64NRjV4DyrseS2B+OSRkkxkUt2zuaVcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nxne5O1+;
	arc=fail smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E746C606A690;
	Wed, 16 Dec 2026 03:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E746C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nxne5O1+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797390707; x=1828926707;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=7ocJNFkvIXfboXPxunM0366X2l+LcweWYCWvjtjK4Qw=;
  b=Nxne5O1+Gar4ULsba/rEFpgnCCVBeAfbdHqnfwrmyCxl47HfeU1u8Xmt
   wvDiNn3WCr85hYYUe/pv3Pm301zQ5CkeQNHg6QCqDPapJCakN/KRebvQe
   pDu/nAWr28MhDvrBOJnGLCmhxuriH6MV/QeHy0PugF2CfFAfALiMH6jtS
   wSyVzyuajZbZnRuyqaJiFC+Y9nhQszgztpOBp9RozwkgXdEFI3HiD2xtU
   SQAIIkAa/RVRptA1SbqNcvQIHHAB2QdUBSbOrsmUbATBIJ+PJCWJXhvuT
   nlv+te9NOqyqqCWd3xlfTxi6TpI10p6FvnPq31oZzGIvZyQIuLzEe+oUp
   Q==;
X-CSE-ConnectionGUID: lrlpPZdwSImTVRAMI4agTQ==
X-CSE-MsgGUID: qtX2jyKVSyG2E1kj7ryuuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6467339"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6467339"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 19:11:38 -0800
X-CSE-ConnectionGUID: viscPVKyQba6avVKnrJ7gQ==
X-CSE-MsgGUID: J+KxsrMETHGzJhhdkNxLtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="18847126"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 19:11:37 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 19:11:36 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 19:11:36 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.29) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 19:11:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oYqVEgfLeMZqZqiyOMUsdNqxqxeoiKfke6nAkTZlvl34BHamG/XiU2fruv2X4TNU/3aCTJKN/A8InLouMHhTolW/kh2h8zB5l09RDkCuwKYUmRmsk29t1rKrDGGBCzXCZRBH8vUgmPIbMcEt+EaVRd9Kl4nlIfGHXMB41S56/JCb2JT5CEy+ra7PS8QymQ4i7WPWVAMbJQNcl1MZJpeLZj1Rb7DpHKmKlNjjOWG7m7Cs3qTmVKVjFPkJjqmJpRoCBi7yFl0mc24R7lbWMSC3pt01/Q6wO5U7/p8OCZz5IO5x02TEik5+n79Yk4m2BiC9xSWQrZIxJq5+UAPzv91KTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ocJNFkvIXfboXPxunM0366X2l+LcweWYCWvjtjK4Qw=;
 b=wWxbkeggWgYcbTk+KgcgWnV3UhvXcalaJo+TX5g/sUDT2MD2oQaZ7nnEi5ivQXagf3h4KRF+sUbzvj373yoOz4X914ZcVobaGvXwSD4qQH5GckaQBRmgwo/eiLZ04Wq8TkDKB31qH7L5mfowutqzj69stHk5J/2EbP5c7ogBvuUj95cxQZd6adW5/u91dhTQID2jkIVo493iN7fwdwM7ABpdftMXNXZdo19ns7nPv1B9TVLcOWbUDNxZ1dJy09dYlbB8j7iKFGbJFOiKsMvjv728E3lWeHWeOyBIyRTa7WlHEBEM4LhcfJGJfF4qj4KnYdrl4uqHEPWe2MKp1Gq3RQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by LV0PR11MB9839.namprd11.prod.outlook.com
 (2603:10b6:408:384::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 03:11:32 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 03:11:32 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "baolu.lu@linux.intel.com"
	<baolu.lu@linux.intel.com>, "Hansen, Dave" <dave.hansen@intel.com>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "x86@kernel.org" <x86@kernel.org>
CC: "Li, Xiaoyao" <xiaoyao.li@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "robin.murphy@arm.com" <robin.murphy@arm.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "binbin.wu@linux.intel.com"
	<binbin.wu@linux.intel.com>, "kas@kernel.org" <kas@kernel.org>, "Tian, Kevin"
	<kevin.tian@intel.com>, "joro@8bytes.org" <joro@8bytes.org>,
	"will@kernel.org" <will@kernel.org>, "hpa@zytor.com" <hpa@zytor.com>,
	"tglx@kernel.org" <tglx@kernel.org>, "Gao, Chao" <chao.gao@intel.com>,
	"bp@alien8.de" <bp@alien8.de>, "jgg@ziepe.ca" <jgg@ziepe.ca>,
	"yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>
Subject: Re: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
Thread-Topic: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
Thread-Index: AQHdie8p+2enWXJbHkuzeEPPuiv0TLdc6smAgAH6awCAAB05gA==
Date: Wed, 16 Dec 2026 03:11:32 +0000
Message-ID: <d6f53817380cf149684937097cc8b4d527464031.camel@intel.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
	 <20261212035940.504658-4-baolu.lu@linux.intel.com>
	 <9d40ceb0-d7e2-4705-a7b1-8f1ba607e30c@intel.com>
	 <732aae60-24d7-4425-8580-3411437ce315@linux.intel.com>
In-Reply-To: <732aae60-24d7-4425-8580-3411437ce315@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|LV0PR11MB9839:EE_
x-ms-office365-filtering-correlation-id: d5d8a0dc-e12d-456b-cebf-08df5b224931
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|11063799006|4143699003|56012099006|3023799007|38070700021|22082099003|18002099003|261021121427099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: pdWJl+T5ISiSBSnIpoMccZBc57Ouz2qjR9/LxGJcsgaDiet1lQ5ggl65LxHFPvUyWgpSg7dKHuz+DFa2NOK9HVhfnhxLU0ncu6+4csMU4NBYUCd3fZIbUwwPgrlk83P2fDzKuy5mvbvNhz0X9whhBAwtvpqCqOx02y0n8uVmU32eRCzXGS4URdrvRBHIfMbI+SHvvdf24cJF1Xe1uCDqwuMXWDNr8eAz7xj/if/Ffeu5hXJ5I19FnpZ7J9B6u64weOxPUdkKcTT3JbjprDa/26af4KhlPRpXSQ5WEhhxcdpLUuMHgxiHqTPEhp9WaluiPJjPJ8idd2Qfn5mxBK30AsqzcSzOKcG0PKYOnrdHgOxCB8y6i3Rga5JtUZPXeAEn6KlXWLoogKPvlBQzPIBe8TUx3m55s7RaVxuxndU+Xk8Gd+jL/qAdg7BfXqKjBuLKHl11iDINmUrpTDFOMJRhGWLHeKuCtV52IUIL86yaX+tLe28AYYbUPYCz7bETRgwKhAf0oriKidgKI998+Rf46xL4QwOlS9uHhTSUcjUdDDGfmtmD/cAiat/HaWXejJn6fEOFdT2GUZgS+wnrKr26XAVcRFKZAZ2Cs5Ktv7v0fxppJsMHTNBTU6y6GdDGzxqMjy79hsqJzFwMxaz7J8tU7QJNg+3ry9cdId+0rzUijjtbiGM7LnP4Cku4ijAWTLa+SnzLjSClcIgQ0sSCu1UWzoX/pk5DzqyR4XTRXoH+m8E=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(11063799006)(4143699003)(56012099006)(3023799007)(38070700021)(22082099003)(18002099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cDVSSlRyUFBVbmpxeldHTDcyT3E4WC9RVE03YlU2QWh6UHVaQkFVMllGa2dJ?=
 =?utf-8?B?Nkl0SCtMclVKUXRvRUVRUW5zRmhBWWVSOEVibThVeVZOaGRhakxJNlIxU21H?=
 =?utf-8?B?QktqcVJkMENVVWhrSUpxaW1zSGxvSEJPTGxvdFRlWXVJQ3BONlFGZFNEeHly?=
 =?utf-8?B?NEIycEk1MnczazNmaTBpWnhhQkxqMitxZmJtaVpBTXVPcTNld3NkQnNoeU1F?=
 =?utf-8?B?VHhiQXZGOExhd1UyUGZDc2xEQXY3czJjTWVXNldIN29aUDg1bkVMWmErOUl6?=
 =?utf-8?B?b3NON1hvNW9PckttOU5ibjdJL0U4aWd3c0VPbiswTnFsV1drZG9FbFNRMDRJ?=
 =?utf-8?B?Qk4wUmhaZS9RV0FRZ0VXUEJyNDhDZUdOQ2xVMDVldkkzNm5JWTdtSmZ6UFhW?=
 =?utf-8?B?SVV0TnQrRS8rN2gzUEtoekhzWmlXbmtNYnlhSjhtVFM0YkQxbm53OThKSzZH?=
 =?utf-8?B?NnpiSkhGNkVkRnd1ZDJsZnQxdVhMRnF0aStyekU5UWFBbFBKSGtQMDFBUjVL?=
 =?utf-8?B?UTQxVWVwdWFFQUVaTHBOM3FhamdPWWNjTFFUVmxINWJhdmMwbzNTMHhiU3dy?=
 =?utf-8?B?azEyVTIyTkxTZG1sbEltd2YwREt5NFpIMEZJQlZPRkhvLzBiTFNYc0RPSTVO?=
 =?utf-8?B?a055M1BHL085TDNUN3NSYnNNOFZKSUJ5Mmp5MllHL0RrdEhJQXVIelgybmRB?=
 =?utf-8?B?OStWVEwyWEVNWHZEYVE2ay9WTWJyeVZnRTRTM3owNEkrMmUwMFg5YldrcjBG?=
 =?utf-8?B?YXU4b1FsYkU1c0N0WHBOWEJGOW81ZFc2ZTM5UjhJdEZNVEF4eTlWSU5JNkt3?=
 =?utf-8?B?WnNtdzM1bzVVbkMxb3RZY1NWODlmSFpZM2tvSFlpc3hkbjlJTTR3S1E5NG92?=
 =?utf-8?B?T2ZqSlRNaWF0MjBrRWk2S09lRGVyU1dIVlZvcWdSNzdsa0d2cXBSZ1U3MURO?=
 =?utf-8?B?Q3k0ZmpRZ2RlbjNKMjZZT0RKYXIzTWtXdXBYeHh0cllKYXBWNVFRQXpIaEJB?=
 =?utf-8?B?VGlzZkM3dkEvK1Yydjg2Vjl5ZHV0YkxhdHBERG9tdzY1dEp6ZFpKM0ZhMTlo?=
 =?utf-8?B?ZlFhemE2TDJaQ2ZXTzNsQUdmTzlheXBtOE9ZYVhKSmhKN0FMQURPelNSY2Nj?=
 =?utf-8?B?SmJIc2oyS2s2WTU4MitEdENUS0lBUFJwemc5MkxEZUtlWFcwWkZyUHc4RkFv?=
 =?utf-8?B?R0phUG81ZDU3UEVPNkxWWjZOaDJGL1VzbFNiMjBUVjI3dkwwTjlTZXZWNU5T?=
 =?utf-8?B?ZWFZM1lIZ1dKMkpudXcweVdTZFNpZHgwazdYS2tjcDhiVHNhSUZqbkJ4YXpE?=
 =?utf-8?B?dUNSSjdqZkhORm1CRk1ZVTBpNlU5N0x3Tk9WeXRPa1hFdFB0bjhKWWdJcnl3?=
 =?utf-8?B?MkQyejUzVTdJbkc0dUlIT1ZJQ3JzbS9DQm8ydTB2aFZpSWN4MW0xT0cvOUNa?=
 =?utf-8?B?LzFxTmVabUxlVU5ubzNhNWR5UGJwd2pDSisxaE5BM0I4dHhZQ3REV0JZN3A4?=
 =?utf-8?B?a0tNbVJoNmJRMENteVBpUExkU2dOSmpYeG9PVlVDOFVLTjZhL3hackRtcWl4?=
 =?utf-8?B?TWN6amdVN2tGVEFFbDNkMzBsbVh1RFpPbGRhTys4eXFzcUgzb0lEL0lIQVNJ?=
 =?utf-8?B?aWZNWFFyOTFOUmpJbGY4aUhQRzZ2U25MeEF1ZTVoYkdHY1ZuTEVuSGNBUS9o?=
 =?utf-8?B?TE1zZFhNYVVmSEdOUGdDeC9uWVRlTEx1TDhVa2FZaTBFOGxXQll5azJRbUxq?=
 =?utf-8?B?QlREbG9lNGQzZDhmZGp6SjR2UisrZDJxRkdCaVJ5VUtYM211NWdQU254aW1q?=
 =?utf-8?B?UG5CMlV6bCsya0EwZEI1Rnl6TmxCNGZOR0IvNTVzcGN5MFRsZEx4NUVXMGVm?=
 =?utf-8?B?aXlOL0YyUytQYnpEZzZpL3NGcDFPeVo4WjZkdlQzNGxWU3Avdkk2Q2R6QWhQ?=
 =?utf-8?B?UXFLRGhXRVdPdCtzeFRya0NpWGFsZHdNOEY3NTZHRmNKb1NhSUVjR2NYcGZ5?=
 =?utf-8?B?bkY5Ky9PNytaRmVjS3ViY3VtREZvQjd5eUZjQnI5Wlhtd2FSVzNpRWFBV1VQ?=
 =?utf-8?B?V29VQjdOaXM5b3d6VC9KTE5MR3RWZ21waVkyQkx3bTl3SUovUkFKeE9kaFlU?=
 =?utf-8?B?bnBIVndJTFpjbStmVHJDQkxWQzdlUTk3bkpja0JsQnB0OFRxczk4c0RBdUgx?=
 =?utf-8?B?aUV6ekhlaWVkT2N4Q1lJcWVMbnpWSmk2RE5aRXFvdHVLNlR3MjF1ZjNhcWdy?=
 =?utf-8?B?Z2o5ekpYVFVsUkRXOHh4emtzbEhFU3pFNmNzTjlJUW53elRpc2V5MkJrUFpQ?=
 =?utf-8?B?WUprN3RRdlljdnF2UldyV0pOMUJ2Z0NnVngxbUJQaXdkMFdidHBrb0VSS1dX?=
 =?utf-8?Q?xzKLm91/BbrS66F0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <123C9B185EBEF3469419F10B1D015C75@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: S6yGgczwMj88PT3+AigcAZb6m1EeED4tdQYJxlJxbTA2RFJOZbo+fv3JyQ4HcFPw856RFWh8XPZ/lqk4mq9pmQuScbq03335x5hG5OmtiHwgcCzGMqljdJiOS/du+EscVLkS6Kf/FTVTnP3qLQLgHw35es485nlCmTr4Zyq4yV8mjjfjPud+3RflVn8EU7WGBQEQgVjuitze+zKqGD+NpsX60XldV7D2pEXe0Cc3DgXli4ObEuFQUh/89F5bHSvGPJPFknSEZDPP7kaN71yZp07xlXcLWgH9NYiqLr8kOgcGt7dMn+C2AEFd4Ke3hrq8YOc+S3VBL1YxXKvKBKIzDg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5d8a0dc-e12d-456b-cebf-08df5b224931
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 03:11:32.4721
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: x6t5epdJP6gZjGvaiulZ5EpvKypwhXjt0OIGMYzrYAEieqXPoTai0Bhry3S42tF14C8WGEriZZnExri/ac8EdrbbDb6M29/cVIBsS+T8JqE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB9839
X-OriginatorOrg: intel.com

T24gV2VkLCAyMDI2LTEyLTE2IGF0IDA5OjI2ICswODAwLCBCYW9sdSBMdSB3cm90ZToNCj4gPiBX
YWl0IGEgc2VjLiBJcyB0aGlzIGp1c3QgYSBob3N0ICJnaWZ0IiBvZiBtZW1vcnkgZm9yIHRoZSBU
RFggbW9kdWxlPyBXZQ0KPiA+IGhhdmUgYW4gaW50ZXJmYWNlIGZvciB0aGF0LCBubz8gV2h5IGRv
ZXMgdGhpcyBuZWVkIHRvIGJlIHlldCBhbm90aGVyIG9uZQ0KPiA+IGJ1dCBJT01NVSBzcGVjaWZp
Yz8NCj4gDQo+IFllcywgY29uY2VwdHVhbGx5IGl0IGlzIHRoZSBzYW1lIHRoaW5nOiB0aGUgaG9z
dCBnaXZlcyBwYWdlcyB0byB0aGUgVERYDQo+IG1vZHVsZS4gVGhlIGV4aXN0aW5nIGludGVyZmFj
ZSwgSFBBX0xJU1RfSU5GTywgZGVzY3JpYmVzIGRpc2NyZXRlIDRLDQo+IHBhZ2VzLCB3aGlsZSBJ
T01NVV9NVCBkZXNjcmliZXMgbWVtb3J5IGZvciBvbmUgSU9NTVUgdXNpbmcgYSBkaWZmZXJlbnQN
Cj4gZm9ybWF0Lg0KPiANCj4gLSBIUEFfTElTVF9JTkZPIGlzIGEgcGxhaW4gYXJyYXkgb2YgSFBB
cywgb25lIDRLIHBhZ2UgcGVyIGVudHJ5LiBUaGUNCj4gwqDCoCBrZXJuZWwgcGFja3MgdGhlIGxp
c3QgcGFnZSdzIFBGTiBhbmQgdGhlIGZpcnN0IGFuZCBsYXN0IGVudHJ5IGluZGV4ZXMNCj4gwqDC
oCBpbnRvIGEgcmVnaXN0ZXIgdmFsdWUuDQo+IA0KPiAtIElPTU1VX01UIGlzIGEgcGFnZSB3aXRo
IGZpeGVkIHNsb3RzLiBUaGUgZmlyc3QgdHdvIGVudHJpZXMgZGVzY3JpYmUNCj4gwqDCoCB0aGUg
dHJ1c3RlZCBpbnZhbGlkYXRpb24gcXVldWUgYnVmZmVycyBhcyAiSFBBIHwgbnVtYmVyIG9mIDRL
IHBhZ2VzIiwNCj4gwqDCoCBzbyB0aGV5IHJlcXVpcmUgcGh5c2ljYWxseSBjb250aWd1b3VzIG1l
bW9yeS4gVGhlIHJlbWFpbmluZyBlbnRyaWVzDQo+IMKgwqAgYXJlIEhQQXMgb2YgdGhlIG1ldGFk
YXRhIHBhZ2VzLg0KDQpJdCBzZWVtcyBwcmV0dHkgc3BlY2lmaWMgdG8gdGhpcyBjYWxsLiBXaGF0
IGlzIG1pc3NpbmcgZnJvbSBIUEFfTElTVF9JTkZPIEkNCmd1ZXNzIGlzIGEgd2F5IHRvIGRlc2Ny
aWJlIHBoeXNpY2FsbHkgY29udGlndW91cyBtZW1vcnkgY2h1bmtzLiBBbmQgdGhlIHRoZQ0Kc2Vj
b25kIHBhcnQgYWJvdXQgdGhlICJtZXRhZGF0YSBwYWdlcyIgY291bGQgcmUtdXNlIEhQQV9MSVNU
X0lORk8/DQoNCk9uZSBvZiB0aGUgaXNzdWVzIHdpdGggYSAiaGVyZSBpcyBzb21lIG1lbW9yeSIg
Y2FsbHMgaW4gZ2VuZXJhbCwgaXMgdGhhdCB0aGUNCmtlcm5lbCBoYXMgdG8ga25vdyB3aGF0IGVh
Y2ggVERYIG9wZXJhdGlvbiBuZWVkcyBtZW1vcnkgd2lzZS4gTm9ybWFsbHkNCmFsbG9jYXRvcnMg
Z2V0cyB0b2xkIHdoYXQgdG8gcHJvdmlkZSBhbmQgc28gdGhleSBkb24ndCBuZWVkIHRvIGludGVy
bmFsbHkgYmUNCmVubGlnaHRlbmVkIHRvIGV2ZXJ5IGNhbGxlcnMgbmVlZC4gVGhleSBjYW4ganVz
dCBmaW5kIG91dCBkeW5hbWljYWxseSBhdA0KcnVudGltZS4gQnV0IHRoZSBiYWNrIGFuZCBmb3J0
aCBvZiBzb21ldGhpbmcgbGlrZSB0aGF0IG1pZ2h0IG5vdCBncmVhdCBpbiB0aGlzDQpURFggY2Fz
ZSwgaW4gdGhlIGV4dHJlbWVzLiBTbyBtYXliZSBub3QgdGhlIGJlc3QgYXMgYSBnZW5lcmFsIHNv
bHV0aW9uLg0KDQpBIHNpbXBsZXIgaGFsZndheSBzdGVwIHdvdWxkIGJlIHRvIGF0IGxlYXN0IGhh
dmUgYSBnZW5lcmljIHRyYW5zZmVyIHN0cnVjdCB0aGF0DQpjb3VsZCBoYW5kbGUgKmFsbCogdHlw
ZXMgb2YgImxpc3RzIG9mIHBhZ2VzIiBuZWVkZWQgYnkgVERYLiBUaGUgcGFyYW1ldGVycyBmb3IN
CmVhY2ggdHlwZSBvZiBhbGxvY2F0aW9uIGNvdWxkIGJlIGluIHRoZSBTRUFNQ0FMTCBBQkkgZG9j
cy4gKGZvciBleGFtcGxlIHggcGFnZXMNCm9mIG9yZGVyIHkpIFRoZW4gd2UgY291bGQgc2ltcGx5
IHBhc3MgdGhvc2UgcGFyYW1ldGVycyBpbnRvIGEgY29tbW9uIGFsbG9jYXRvcg0Kb24gdGhlIGtl
cm5lbCBzaWRlLiBTYXkgd2UgaGFkIHNvbWV0aGluZyBsaWtlIHRoZSBtb2R1bGUgdXBkYXRlIGxp
bmtlZCBsaXN0IG9mDQpwYWdlIGFycmF5cy4gQSBjcml0aWNhbCBkaWZmZXJlbmNlIGZyb20gdG9k
YXkgd291bGQgYmUgdGhhdCB3ZSB3b3VsZCBub3Qgd2FudCB0bw0KY2FyZWZ1bGx5IHBhY2sgZXZl
cnl0aGluZyBpbnRvIHRoZSBzbWFsbGVzdCB0cmFuc2ZlciBwYWdlIG1lbW9yeSwgb3Igc21hbGxl
c3QNCm51bWJlciBvZiBzZWFtY2FsbCByZWdpc3RlcnMuIFdlIHdvdWxkIGhhdmUgc29tZXRoaW5n
IG1vcmUgZ2VuZXJpYyBhbmQgdGhlIGNvc3QNCm9mIHNvbWUgdHJhbnNpZW50IGV4dHJhIG1lbW9y
eSB1c2FnZS4NCg0KU28gc3RydWN0IHRkeF9pb21tdV9tdF9wYXJhbSBjYW4gYmUgYnJva2VuIHVw
IGludG8gdHdvIHJlZ2lzdGVycyB0aGF0IHBvaW50IGF0DQpkaWZmZXJlbnQgcGFnZSBhcnJheSBs
aXN0cy4NCg0KQW0gSSBtaXNzaW5nIGFueXRoaW5nPw0KDQpCVFcsIHdoeSBkbyB3ZSBuZWVkIHRv
IHBhc3MgdGhlIG9yZGVyL2xlbmd0aCBpbiB0aGUgJ2lxJyBhcnJheSBlbGVtZW50cy4gVGhlDQps
YXRlciBwYXRjaCB1c2VzIGEgZml4ZWQgdmFsdWUgdGhlcmUuIElzIHRoYXQgYSBrZXJuZWwgY2hv
aWNlIG9yIHdlIGFyZSB0ZWxsaW5nDQp0aGUgbW9kdWxlIGEgc2l6ZSB0aGF0IGl0IGFscmVhZHkg
ZXhwZWN0cz8NCg0KPiANCj4gSW4gYW4gZWFybGllciB2ZXJzaW9uLCB3ZSB0cmllZCBhIGNvbW1v
biBoZWxwZXIgdG8gYnVpbGQgYW4gSFBBIGxpc3QgaW4NCj4gYSBwYWdlLiBJdCB3YXMgZHJvcHBl
ZCBiZWNhdXNlIHRoZSBkaWZmZXJlbnQgZm9ybWF0cyBhbmQgZW5jb2RpbmdzIGFkZGVkDQo+IGV4
dHJhIGNvbXBsZXhpdHkuDQoNClllYSwgdGhhdCB3YXMgdHJ5aW5nIHRvIG1ha2UgdXAgZm9yIHRo
ZSBsYWNrIG9mIGNvbW1vbiBURFggQUJJIG9uIHRoZSBrZXJuZWwNCnNpZGUuIEl0IGRpZCBzb3J0
IG9mIHByb3ZlIHRoZSBURFggbW9kdWxlIEFCSSBzaG91bGQgYmUgYWJsZSB0byBiZSB1bmlmaWVk
Lg0KDQo+IA0KPiBJIGFncmVlIHRoYXQgdGhlIGtlcm5lbC1mcmllbmRseSBmaXggYmVsb25ncyBp
biB0aGUgQUJJIHJhdGhlciB0aGFuIGluIGENCj4ga2VybmVsIGhlbHBlciB0aGF0IHBhcGVycyBv
dmVyIHRoZSB0d28gZm9ybWF0cy4gSXQgY291bGQgYmUgdmFsdWFibGUgZm9yDQo+IHRoZSBURFgg
QUJJIHRvIGV2b2x2ZSB0b3dhcmQgYSBnZW5lcmljIGludGVyZmFjZSBmb3IgaGFuZGluZyBwYWdl
cyB0bw0KPiB0aGUgVERYIG1vZHVsZS4NCg0K
