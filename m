Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431598;
	b=KUC8WCfZBFH7w6CuowI+3OBWYcbBw1ERMl0cMDgZL4A2dRmyuAv6M4321eYonX0zdwrc
	 DlCM1Ww02qYSHN0uuMdXAtygJU0k2lH86Prs7zKJ57OsjMRY/dAhLivI8Ar2kTaLycnbI
	 G92yty0WKIY/LJnyWGiVpFBC4emGe5Mahtn1Zsjns895to3XjgsCKbTAUf0kwRsK9x6e0
	 RKxv7xiT9JweN3WfRLWafgjTV1KBzWWecWbB0HaXPDGVXQUOFmlcrnlM17Yw+ahW1wnAh
	 lFMhu5FACtIKJY7+oZrsMboow0BRpnve+HgP2dKtImZYtUEgJgvxqBEnp6V4ILQYvpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431598;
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
	bh=RyhtAlkuuJdSdVic2IEOfAAyAXE3KIicOY9j0KxdebQ=;
	b=roxBLpB53TcBciKscBqg+1cMP7O+hhiTWM7Oi5xB6Bhw1SKXRTgAF9g7vgoXUGocnE5O
	 ZV/iXZiKvRozyH2CspxU+G8uznBSiRC3aXdVbx4Tsboz5ivIpzsUK0Wz+Yayp+dDPLCo2
	 EoIg5Y4xIXYRrvgO2hiZ2TVR+xJANOWxbx000gtwgIT3maLztCluvatGaYJYQpaPsUbRB
	 46pyFCE/qz35WeOI+VoZTxg08YebhSTCqmGaeA0eM2LKeq01BaZtwQaWtxFXZCfidjbf0
	 UIN4DUScSW0WG5n9YUZnMuyUr1PxZpJoK4HyfeEHGLLbUlSbWy+R3cDSiQhuq94rvBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SubdsgBe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54A0606A31D;
	Wed, 16 Dec 2026 14:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SubdsgBe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797431597; x=1828967597;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=RyhtAlkuuJdSdVic2IEOfAAyAXE3KIicOY9j0KxdebQ=;
  b=SubdsgBejRrGNXjALMogVv7y1wyBIDmCub3G4FqQo3PcS3H9Qv5OZyb2
   PJDG1fsZ3SqU7pxuWKZDnCLSKnYHcgMHzrNWhb9rA0ywmheO5P937gaU0
   XJILavsYq1NtgRanC1nEQOwU2xdbqcL11u1Y8uRxUDQlCRHG6PmqCVsxv
   njWk5Nc5MGnXakvqhlACOzc7fVPaqoCt1F0IRdCTXsaCiwuRsSGy7ybXU
   ZQYUHUqJ1aDbpjZvvdf9Yl4Df0MMoEeCSKzsxxcIIb1l+4ZZZzcgHh33U
   mzYKPqZTWH6H8GAdy8+uQ5pXL15jpZo4XTYnDLZgGvjqHLNA7BkS8BY4v
   g==;
X-CSE-ConnectionGUID: xNpRR7qmSNqdQ6bCXyUWFw==
X-CSE-MsgGUID: +xTSv4c0Tb2nwRdHxFSO1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6408594"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6408594"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:33:08 -0800
X-CSE-ConnectionGUID: yoJsL2gsQ0aQxILldHksQA==
X-CSE-MsgGUID: uN3ORHguQr2AcOHa5AI/Cw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19078543"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:33:07 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:33:07 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:33:07 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.22) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:33:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ITf6bL8GbAtUB8U1UXxiL7Y7MIsrcKgINNxeswcNPMf0ky1ftc3og1GvUx4BdChphUb38TeoQziaZiDVec9gKhKDHizaEomf7GmbzwuW/S/Us4fb5iY5LryAFclxzu/GGcSXxntfv6bf94hOt6DMn7PhyCcj2w12wU9MKVrbMVoFnNVBP3+/1zDlMD7njvbzUcekkcNY9yYZXaH0xMmVyLappFGLi0en5N0KxtRX1d6XdvJPDPSzxSaibyh75GtC7cXiYlsVswA2alloYeNMk9ZBkEnSnKWLUeNx+8polfF7bjelA3VSeG7W5XgkHZLGky+0OOWV/5uIArWf3tY1dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RyhtAlkuuJdSdVic2IEOfAAyAXE3KIicOY9j0KxdebQ=;
 b=T/W8ICKuiAWPlfhCUXlql13+uJTWNpPRbxkgy4KOXZiM6YIqd28ewn6WnZ+b4AfGY12BJ79c4G+veryOE07RXljryFKfFB5qF9hXBM4nKIL/miaGWqu8zVSQ1ADENzFW83osnc3cImiIoCrn1T9+Hm5ChPiO1Mb8pY3IQAlI83cdHa2p+AJNszwsyVxKv6cFWdxs9kuhLPhm7Wt3hg2ncBHA83uGZiOHSx/MRAHB0CwoBD979cCB7H6TsbHLRjE//k1BpXRmBYtX96KRH2zi/eQMCzRBbFyqh7h3iT17ZJJ4sHJhT2FKJ+h9hGGMckmgZ8j+RMMj+ukX0ixfX6evzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BY1PR11MB8053.namprd11.prod.outlook.com (2603:10b6:a03:525::18)
 by DM6PR11MB4626.namprd11.prod.outlook.com (2603:10b6:5:2a9::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 14:32:53 +0000
Received: from BY1PR11MB8053.namprd11.prod.outlook.com
 ([fe80::a0a8:36ec:3048:e91c]) by BY1PR11MB8053.namprd11.prod.outlook.com
 ([fe80::a0a8:36ec:3048:e91c%6]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 14:32:53 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Hansen,
 Dave" <dave.hansen@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "robin.murphy@arm.com" <robin.murphy@arm.com>,
	"baolu.lu@linux.intel.com" <baolu.lu@linux.intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>, "mingo@redhat.com"
	<mingo@redhat.com>, "kas@kernel.org" <kas@kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>, "Tian, Kevin"
	<kevin.tian@intel.com>, "joro@8bytes.org" <joro@8bytes.org>,
	"will@kernel.org" <will@kernel.org>, "hpa@zytor.com" <hpa@zytor.com>,
	"tglx@kernel.org" <tglx@kernel.org>, "Gao, Chao" <chao.gao@intel.com>,
	"bp@alien8.de" <bp@alien8.de>, "jgg@ziepe.ca" <jgg@ziepe.ca>,
	"x86@kernel.org" <x86@kernel.org>
Subject: Re: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
Thread-Topic: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
Thread-Index: AQHdie8p+2enWXJbHkuzeEPPuiv0TLdc6smAgAH6awCAAB05gIAADK+AgACxroA=
Date: Wed, 16 Dec 2026 14:32:53 +0000
Message-ID: <51b1dbc373ef477cb65b57eec5aac6e458ac593b.camel@intel.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
	 <20261212035940.504658-4-baolu.lu@linux.intel.com>
	 <9d40ceb0-d7e2-4705-a7b1-8f1ba607e30c@intel.com>
	 <732aae60-24d7-4425-8580-3411437ce315@linux.intel.com>
	 <d6f53817380cf149684937097cc8b4d527464031.camel@intel.com>
	 <ayIMB+bbJw+jVQ4a@yilunxu-OptiPlex-7050>
In-Reply-To: <ayIMB+bbJw+jVQ4a@yilunxu-OptiPlex-7050>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BY1PR11MB8053:EE_|DM6PR11MB4626:EE_
x-ms-office365-filtering-correlation-id: 83c12494-0cd1-4c8d-8e3f-08df5b81780e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|11063799006|56012099006|4143699003|3023799007|18002099003|22082099003|38070700021|261102123227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: O1mBLgerangML4k6u//yeSdXUwReccWkQxrf/cmax7AvLQG+I87dC1aA0Fvrt8FlHdlpx5JO75B3kI2aiWXVmG2iB7SJwL0mI2DqFG75X6qLYf1ViEwzmIBc1Vi1nuVSFEatEUAppjtRBN0YpFlGVnUCu2FYns2syFJpMm7nsezpcaP2i+fuMgeKAZRhK75uyeaVSVF6WHm72ObM9mBXebmrWAeEbyCaB0L291LE4R40pw76mTv9iAenoB1S1b3G1StNZOHcEXlZ1EWKhMo5fXVdjZroSfqQ2CKz//2LLgIyVt6YZTa7cCtkD6KvQhseuyRYKGe5pc1snj0AvFwe4UD4+tK1mKUacTG0YE3tJSEgkZEDxFb6+CvmSPYoNygHKaqmmOcZE/t7PtWYKeEo5g38YzxIuqIVe4h5CULFsCCk5i69K3Yky7iakPsNOg6Jf0MJ7EwGPrNpHa2uX6i0n06g5E/qYHVpVDnvsMTmF2PpCaF+/gweUfL+uIwBiInaF+AZCCDPNR2v7Dm385XA30j6lz+6P+LdHEtmgc8FIPngy5h6OYYnp0gCCA/vmyPjvA7gNFGMn4n7G5LSmWgXZB0AyKnk+KoWSNHj6VDHtPkBZTaLIcs6LO1hnW3bODFyEE874EGx0VkIWJA5OzC4+0gspXcLCR3cnGp6zUP5zGez58Z/J3u/7qojB4hSd8dwN0htlimD4pD920qNNT+ZF7pp0A9XRbsEceHuSC3RyM4=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR11MB8053.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(4143699003)(3023799007)(18002099003)(22082099003)(38070700021)(261102123227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?a0JTWEdLTHVUYTBWcjF6Z2FXd256RE1QTXhvTVlsNTZDWkQ3QmVRU3lvYnpj?=
 =?utf-8?B?VUduTzF5V3lnc0trQ3lPWU1kSERjK3FNV1VIYjhQYmQyR0hDUTJzQlBQaWRv?=
 =?utf-8?B?TCs1Y2JOLy9wdktPeXYvTlRKcTVWUnZTRG5TeWM1WGxXbFZGNlBqYUVyTVdo?=
 =?utf-8?B?S2JrY3JxNWlMUHdLcW5MZGVxN1pWNWVUMGdDZmFnenFKeEdoTHpxMU50dmdz?=
 =?utf-8?B?WUNEdVRIemIrMUZ3SXlManp1SmRMd3lmbG5xcGpSWXVYRituZ0tDeVpIekdY?=
 =?utf-8?B?dElVYnJDcWxmWWJkTHpCV1lKdmhJNFlOYWFoczlJMDV2c1NTNWxzU3ZUMks2?=
 =?utf-8?B?dnduN0NINFNmYmYzcXgyQ0xlUWFQZlFWWlU5ajdISHU1R3hMSHlncVREbDJQ?=
 =?utf-8?B?aGZlWE1rMEhWT25ScitFemFIWE1NNzEvcHk5MisrV2JRMDJoUW5lVEhWREVj?=
 =?utf-8?B?V2pZeTBYS0tsd1VpbkNNQWNBQjVoTnB1dmdIR0JaczZscWl0L080STg1c1Qy?=
 =?utf-8?B?Tm9lUG1MODdKd1c4WDd1NTZNbEpXc01JYXlpTkIxRkhEYUd5UUVrMHRucTdR?=
 =?utf-8?B?ZVc4eEFTU0luSFE1eWZqVk9zdFNkc1YxTWZPTThIdjlkNSttVmU4dFR5dE1n?=
 =?utf-8?B?ZHR2OXNXWGhHZFI0aEgwdVVMOEQ5a0k2cE81Y2ROd2NFR09ONW0wMFhFbWov?=
 =?utf-8?B?VVpGbEE3cU5LbU4yR2w3dHpvT2VrdWN2ZDdMMEsxS0pSRm81eEZzTGQxcTBt?=
 =?utf-8?B?aFMyWTd2eHFBd2lwN3VuOWFtTzMyTmVCbWJmckFpQlRGWjkyRXJHZzdaSDlT?=
 =?utf-8?B?Um5id2swR1ovQzR1VzNrNDhzc2VQb3ZmQWtTRTJsclB5cENKVUhPM0xQTWZJ?=
 =?utf-8?B?MkNhMzJhZWNYQ1pESXVPQ2NnUyt3NjM1ZHNRQ3pzZmd0TzBVd0lGL3g2Vm1n?=
 =?utf-8?B?L1Z1eVBoSWI5UW5DaUxKRzRpR21ubEFoT2hUOXZFa2RzWmVqcndiN1BxTHBn?=
 =?utf-8?B?R3pVT25jZUFscGh4ZXU2WGZnSVRBUHZCRnh1czRkalFZd2pDSnBxOEZCUnBX?=
 =?utf-8?B?NWNCL0NCNE9QNmxhdnh3UDRjVERCaU5sQ3hpZ2FteEZ0bXc5R1p5U2t1REZm?=
 =?utf-8?B?bklGcURwYmVuNTJLbU5VRWtieC9neGR5dGZhYTA5MGlLb0pNU1RVTDAwREha?=
 =?utf-8?B?TDhMQTNYdTA0RkovZUlvOXBoTEJEQ280bGszOC90NWc2eWJncDQxTnk2TGFH?=
 =?utf-8?B?WENLa1ZEazhyMU4xejdFR2VWZlVEQVU1ZWVWaVRPYXY2U05NSFJZOCtvTE9r?=
 =?utf-8?B?VkZNR1ArcXRFc3pMMnhMWkZkRThIWjZvTHc5aEpuMCtSOVp4QUxaYjJvV0E3?=
 =?utf-8?B?elpaY1VCYWl4eXZDYXpiOTk3Mk5kSXltY29CNGtuQ1ZRaFJSRHVHVzZsMjlX?=
 =?utf-8?B?MzZTeHBOTmhlejhFWlpZU2VrTll6bXEyQ3VvZmo4aGtuaXEwY2x6SzI5aG92?=
 =?utf-8?B?T1pFTkFOd09IdmhiaTVzdGFtNGZLT01zU1c5Qng2Sm1Nc2RJOG1LNTdQcEt6?=
 =?utf-8?B?TGxyS0NwSHRvcVBybzdQc3lkUEF5SHd6cFpOamhGVUJaRjNXZG4vZEJvRDRv?=
 =?utf-8?B?RmN4UmY2czBHNHZEMXVsZmRZWGsyd1NGT1hDSmtiTTBIOWVSM3pYV2c0ckth?=
 =?utf-8?B?WG40SldsT1cyOHFsYnNhR2JKMjlaZHVHZHJBelU3MGp2N1plWDU0MkNZYkhl?=
 =?utf-8?B?dkFOaUw4Nk5aVUZlZnJyT29CbXN2QUFEb2tjdFhOQllhY2NkNG1ZUDIvNWRh?=
 =?utf-8?B?ZlR5UzlXdXBWSFh3WnlscjNBRVRRWEVnVnNWakdOclh4ZTc0OGZhV3lMQTFL?=
 =?utf-8?B?KzJ2bmhpbXl3M2pDNFZkVjJaMG43bDdOT0s4cE54eG1lMG1EalI0ZmZJM1U5?=
 =?utf-8?B?N1N2QWhBMUR2K2daQ25mS0k2OHZWWEtOUm94alFzZS92Zm53Vm9vbEJlOEdu?=
 =?utf-8?B?N2phMzhITUZ5ZUg2U0tCZHQ2MWk5OEs3bHp2djI5V2xPQU1aSEc1S2NFWFFm?=
 =?utf-8?B?cDg2Q0c5ZjRnWWhPUlNUV1NJMUdKZWFQMkl0VFlBd3BleFRPNmx1WC83RUFN?=
 =?utf-8?B?ME9WSU8zclYxaUFDRzNTSXFMem9wZUQ4c3UwWlRXQ1hkNkw2ZzR0bG1PNWQz?=
 =?utf-8?B?MUtEQlFkcGRnOFB0cG1zWkJ4TmFWLzFMN3VvUzRjNnpKUlJnLzdxQXJDS3ZX?=
 =?utf-8?B?OURSdFZpUndVVFhwNzBmcmM5OGFNMWtTK0JYdWFYR0xuUE1GaGN2U3pSWTNB?=
 =?utf-8?B?Tk1YWFhNMWxBU1pzVWtlc1RWZ0JiY2RCUjNSWHZNNHljZWJUUnpOOWtwZjBl?=
 =?utf-8?Q?9KMSbmKZv6u+5SFU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2B9CEA88CE21344BBDD2198D39FBE389@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: jLh95g4LlKpprMiVEIqqxFmU9Bfnp3eLuWj9T4DHo+Apl/Pu4pGOHq/iujh6POqqApzxlftz+M3X5CPhEfmUabZtqaL44YFVYYe+38vlN9s2KcOIaJbYoPaKFsfF10JO7mkYT+xQ1I6TZdj7Wjg0DEbnLnVqxpmtbgzPdXDZ4P7DoEu8BtIHrWQYLZJ2PoRR3pvJeTrrVreG6UW10732KXqPJKpjYzRdAiEK3mHpl07XkBAs3r7HnIcUS6YqTYk+Wj9xWfXrnzCUsKOms2bdi4Pj3IUZQyBBbJmJUsB0DM+YDBeoO1HhO+Sy1RX9fXn9FGxhB6JJvrG0Zc4Fq2eBgA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BY1PR11MB8053.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 83c12494-0cd1-4c8d-8e3f-08df5b81780e
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 14:32:53.2977
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YYf1tV0X9jGgdBoXvq9v6kJCD+itzKV2hy8tdVcKkdyJsw5QSK26G7Gt2bWw2lZmPg8n9K6CpeOZipY8L5FR1xwoVcM9GyxG6dYZq0GoVi8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4626
X-OriginatorOrg: intel.com

T24gV2VkLCAyMDI2LTEyLTE2IGF0IDExOjU2ICswODAwLCBYdSBZaWx1biB3cm90ZToNCj4gPiAN
Cj4gPiBTbyBzdHJ1Y3QgdGR4X2lvbW11X210X3BhcmFtIGNhbiBiZSBicm9rZW4gdXAgaW50byB0
d28gcmVnaXN0ZXJzIHRoYXQgcG9pbnQNCj4gPiBhdA0KPiA+IGRpZmZlcmVudCBwYWdlIGFycmF5
IGxpc3RzLg0KPiANCj4gQ29tcGFyZWQgdG8gInggcGFnZXMgb2YgNEsiLCBkb2VzICJ4IHBhZ2Vz
IG9mIG9yZGVyIHkiIGhhdmUgbXVjaCB1c2UNCj4gY2FzZXM/DQoNCkl0IHdhcyBpbnRlbmRlZCB0
byBhZGRyZXNzIHRoaXMgdGR4X2lvbW11X210X3BhcmFtLCB3aGVyZSB0aGUgbGVuZ3RoIGlzIGVu
Y29kZWQNCnRoZSBwYWdlIGxpc3QgZWxlbWVudHMuIEJhc2ljYWxseSBpdCBjYW4gY292ZXIgdGhl
IGNhc2Ugb2YgcGFzc2luZyBsYXJnZXINCnBoeXNpY2FsbHkgY29udGlndW91cyBjaHVua3Mgb2Yg
dmFyaWFibGUgbGVuZ3RoLg0KDQo+ICBBdCBsZWFzdCB0aGUga2VybmVsIGRvZXNuJ3QgaGF2ZSBo
ZWxwZXJzIG9mIHRoaXMga2luZC4gU28gSSBkb3VidA0KPiBpZiB3ZSByZWFsbHkgbmVlZCB0byBk
ZWZpbmUgYW4gQUJJIGxpa2UgdGhhdC4NCj4gDQo+IFRESC5JT01NVS5TRVRVUCBpcyB0aGUgb25s
eSBjYXNlIHRoYXQgcmVxdWlyZXMgMiBwYWdlcyBvZiBvcmRlciB5LiBBcw0KPiB0aGUgc3RhcnRl
ciwgY2FuIHdlIGp1c3QgdXNlIDIgcmVnaXN0ZXJzLCBpbnN0ZWFkIG9mIG9uZSByZWdpc3RlciBw
b2ludGluZw0KPiB0byBvbmUgY29udGFpbmVyIHBhZ2U/wqAgc29tZXRoaW5nIGxpa2U6DQo+IA0K
PiAJcmR4OglpbnZhbGlkYXRpb24gcXVldWUsCQlhIHBhZ2Ugb2Ygb3JkZXIgeQ0KPiAJcjg6CWlu
dmFsaWRhdGlvbiBxdWV1ZSBtZXRhZGF0YSwJYSBwYWdlIG9mIG9yZGVyIHkNCj4gCXI5OglvdGhl
ciBJT01NVSBtZXRhZGF0YSwJCUhQQV9MSVNUX0lORk8NCg0KSG1tLCB5ZWEgdGhhdCB3b3JrcyB0
b28uIEJ1dCBhcyBhICJvbmUgc3RydWN0IHRvIG1lZXQgZXZlcnkgdXNlIGNhc2UiIHRoaW5nLCBp
dA0KbWlnaHQgYmUgd29ydGggbWFraW5nIGl0IGZsZXhpYmxlLiBPciBhdCBsZWFzdCBtYXJrIHNv
bWUgYml0cyByZXNlcnZlZCBzbyB3ZQ0KY291bGQgbWFrZSBpdCBmbGV4aWJsZSBpbiB0aGUgZnV0
dXJlLg0K
