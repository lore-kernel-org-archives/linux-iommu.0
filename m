Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796187456;
	b=oKCEzaZ0Q4DTy544fRT8Hll+iBcxGlAkk4B+Z7ISYMuNadP4fT+8begmZ4Qdo9hwT5iF
	 xDZ1lyE34ZhnlecWKB3TLoRMacCr2QRHLGm6Dz/dD/coftAewI2f1VSRwIGGP554ogtjt
	 wS4XMXpusid8BPqnwPJjU4+tP9ysO47hxJzrR+tXcAGg5EpEnWjB9fVAx6rd+I9mdlxDk
	 4xbKr76OUUXiQOdEPB8uiNZc2h7edGUSF3R+Ik/dSPf3wUZr3Xd/3Yd7UEUIHOeqdwYx2
	 5JxxVxLph/9t7FRzJHRLfa02A70eQvhUD8eLp5sWJTbGxIS4FdAycLkM+Ar7mBATBZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187456;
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
	bh=PbBMHZW9AAmwJbvwZzI+aYWf5z5o9abIcKSssz38u4o=;
	b=KtMRl7um6lGDfkJsxCgMy0w0BP/JA91z9ipn4wa6ZfAX5tBXU9+0AqhbxCZes7tZaW50
	 KYTe/Iq8sn/W500aKTPLaYJ0bc3ulldi4wdPehgSfHxQ0v1TZLYRl4xt0Hhm2/aJgXEY8
	 5FA08L9sNIQzYT2op3Ld9ykE9z5GQE+eH8xW+elPaAQ6GtlOvsQiKNXcABDPxQ7dtbF5v
	 pTC6R6BhBG2Kb8mqphCEqcNsDM78ePw+8MU18+r6+jmYTBSH+h70y6gHg6UxUCXQKfFHb
	 pGDaH49oUqM5mZn5hEn/dKtO5OCwqgFVSx/FitViwVC/ohpq99ct/WL4fyckE80IvCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="YVLFy/ER";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4277C606A31A;
	Wed,  2 Dec 2026 04:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4277C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YVLFy/ER
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187455; x=1827723455;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=PbBMHZW9AAmwJbvwZzI+aYWf5z5o9abIcKSssz38u4o=;
  b=YVLFy/ERJPyfkqOo/O+s0YM6U4+La3u9Pj8nXPCvnXw5keuTL1nJaAwR
   FE2Rk1EEokswisosYJG8jCvbyetVP1BOpebeDBZ92Rkh0duxgtg/sNVI7
   Z70hG3ESMYqfYaEzf/77rvZKk6uXLVSk+N4SKtECYWoKH44JFIbIn4aHx
   dbdpB6gbr/M7sJfNTtKQjj11UnD8Y+Gi7J24n0nmOu/Rxe3UgjiX0frAd
   Mx+p/FRCTBXuNFhKM3jb/SXC73CJ+q+5eLIhlGyxMY00u0rjhjz/gk8TC
   /p3Ige3uWOpCNy1rH6GxgUSXv/fGDitwvqpPPbo5F/cyOSIKQpWAVjLcI
   A==;
X-CSE-ConnectionGUID: W3ffRpAHRSCbQCQBxSMBYg==
X-CSE-MsgGUID: dK7MNo2eQ8eIb8/9YoBysw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5108665"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5108665"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:57:35 -0800
X-CSE-ConnectionGUID: 5YcIemHkQjur5wIpr49Tmg==
X-CSE-MsgGUID: Q0lm1/aXQqGMwbqSXL9Whg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13248555"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:57:35 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:57:34 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 20:57:34 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.45) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:57:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YR0hOztAVoulnEtBaXtUT7M9JT7qVEcFOrev4yiHWfKaOOkK7Mw0IYH4SwlQHyjiRUzrubQeccJ6VOI1YE7WkqJ6pxWQZXwPGPR5PzTJJ32PLR5AEubNLAss888kH3HfVdpuJsPhRJsC4Xb3NM6m1pUJLIMh5ZusnmZsZt4zEwuYLnaUuMvj5fT4M/SsegADcGpimyNVjLk+PWltRaNvHTU2axrZs0B1ZJCpC3xOE+i7VbZWGXcgT/iAYhSOn6X/FhlLa8cQTGY6kzmI+D/Aoenfp1dz1LJbXoqLprQ+YwtX6tCMiFmOoMf9KbQuSX+fepnH0FcZKgPSS7I+9zimKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PbBMHZW9AAmwJbvwZzI+aYWf5z5o9abIcKSssz38u4o=;
 b=mX95sdJI8uA1zq4jWwuioDrTuMZLz8mmf6WZSA1X7b2HAyKopXMJHfTeEnlx0EUgfzmC6FJWyPKVFIWn9HVLfOX7+fh0qWtuzNKNt3c1+UL2syJ6yKNuXe/Rv7nCtCKWovzkT2VOa9QId/Gnsd4ecQKFhxSwp/tDcBHHu+ss8pszWlvJiKQ47jY6EaW11q0M2BX140RAj7Qon6cpWf+T8MWW9EGffdnG1aCNYyAgYessJw6UEhuNF7t/uzAmauvu2yKZnJqdovhrCV/YJLEGarXxOvGR556tRYI4fFy37kfH2rWlNW8QwGD4iSb8wUiK34uqmCoyoYn6ZA84oR2PpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by DM4PR11MB7373.namprd11.prod.outlook.com (2603:10b6:8:103::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:57:29 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 04:57:28 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Baolu Lu <baolu.lu@linux.intel.com>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "x86@kernel.org" <x86@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Kiryl Shutsemau <kas@kernel.org>,
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "yilun.xu@linux.intel.com"
	<yilun.xu@linux.intel.com>, "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Gao, Chao"
	<chao.gao@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v3 5/9] iommu/vt-d: Block GCMD and ECMD while acquired by
 the TDX module
Thread-Topic: [PATCH v3 5/9] iommu/vt-d: Block GCMD and ECMD while acquired by
 the TDX module
Thread-Index: AQHdcmB728lL8xYlGkiyC7/RvXQScLc+Nr1wgAF7IwCACZu6oA==
Date: Wed, 2 Dec 2026 04:57:28 +0000
Message-ID: <CO1PR11MB483588F92DB2862C80F2311B8C4C2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261112043054.2664857-1-baolu.lu@linux.intel.com>
 <20261112043054.2664857-6-baolu.lu@linux.intel.com>
 <CO1PR11MB4835F23CDAD5127487B5978B8C432@CO1PR11MB4835.namprd11.prod.outlook.com>
 <c1e39b60-c748-488b-ad2b-f94bf71e2441@linux.intel.com>
In-Reply-To: <c1e39b60-c748-488b-ad2b-f94bf71e2441@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|DM4PR11MB7373:EE_
x-ms-office365-filtering-correlation-id: 01f8dc55-1dc9-4467-243c-08df5030c416
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|38070700021|10067099003|56012099006|261026140227099003|261022075727099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261102123227099003|261009223027099003|261102130727099003|11063799006|22082099003|18002099003|4143699003|3023799007;
x-microsoft-antispam-message-info: WckE/QTlSOAl06Re/62DvA8NAWaP1XzrxOamSjK4Xh7UY9CytAyEiOJwluuboXHv9CDXkKEEExdpQVgeEDTeA637OqglWX3hWmXc+rzFnS1wSa0Y3jwx4pWuhMmskmCvUxdvywgt2VDnJTCEXqqApXzDEaHLRJ6vr9KJQUGe6plqp9xEDzYDFdcYurHUAUN/JUAtuM+6DKKWeySsKZApoG0pyqohKvynDgrs6wMybVqgJi+D8MHnCr322o9GpbSy5BHXSUdMn4QsDs0Md22JuGLpE9jartgVlR1hIWqUEMju7J4nOH5ENaX09uFK9IQAbRcyrsJSIUtZyJIn75fhJqfKC9uqg+ppMmdQtDoDHYnW1f2cW9MNCSI/8wKDPGhcdQhZTnozszC3elRUhm1Z+2boxOoLB/YFaoPnlWA753/sqvyf2BtnHBuXEHr+fWj2XcpqJjkZRMx+WEjNQ5AR8rQv+mw7bUA0tytAtNBU8fFNExtPbrcjpcE6W4CDe/xolbTncvrRg9arBobNHpcORaVuRHIM0y1zTw6WNAHVtSeCp9EZwZ6va0/ufPq47O0ihTvBZ2njAAblUoqfCHD1QTxpOr7scFPGMGIAAxGV6A7sDtn8fEesFL2EDNNiw9npAY+cVxb0afFIi+quYihg6Dvq0HEavA7/VZeqHvmwuVicIENxZB5A5mfQguDdXorHk0vg0F64kqS6AbHzcOoGhKqcFZ4lqOtyUUg1G5Q2SrY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261026140227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261102130727099003)(11063799006)(22082099003)(18002099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YXNkUDh3amJhbmFnKzJZUWwvTXhhOHVkRHFobzYyTVNMcE5BM0NBUXRNcGtz?=
 =?utf-8?B?U0s4ME9ta0U5ZktTdkRWNzNHTjZTcVQ5dFVjYWJnaWZtbUdrdHdsVGFTT0da?=
 =?utf-8?B?UWwwVzkrVkIyQzdXdEZxOTNHMVFKYlVWREJVbFU1djNwcTFNSHZIVEh6V2kx?=
 =?utf-8?B?YjhlcXpKb09XWlBEV3J1b01TcGVkTndXS3JKS1NqOUpITWRYa3Bkbmtzbllp?=
 =?utf-8?B?c0trdkpaRGZjMGo0UVk3d1VidlhBNUkvZDYzaE9WMWdNN1Fwa3R1b1lWeHp1?=
 =?utf-8?B?VnlMNjdFekhQaTBzdFFJbWpEU29veTJ6YlJVbjVSWW9XUkNsREY3bUQ3SXRU?=
 =?utf-8?B?R0dIUXBVZGk1SzEvSExoZnAxajl4bnhqWFFiZkFVY0lCYTNNb01qdnJrRGlQ?=
 =?utf-8?B?Tm5nSXRibFk0akNGb2Vsc0xVb3hFRVlSUGRvUWhmaUQ4cUZ5OWFMZnJyeHBx?=
 =?utf-8?B?UkFqVkNoME0va2grVHh0Zzk0SGM1bU9CVGtMb0dENlM3WjVZUmY3S2g0L1BT?=
 =?utf-8?B?c05mWE84VzZUOUFOTk9HcGxtVEU3bllQaVdyMWZJODRPejd1eSttT1YvYk45?=
 =?utf-8?B?cUx4Qnh6cnV2b3hhMFExTUxQY2FGaS9tOCtldEJKTnNpbjBuWUJsOXIvUUZE?=
 =?utf-8?B?YStzeGh5aVhpVU1YbFpWbVFsOHBUTDJqSlI4YU9YVmYzbFMvVnVGTFRING5R?=
 =?utf-8?B?dEdmeW4vU1AxMU1CNmNSMlZjMUx1WlFWcWZ1UjJyWndiZlI0bDVmZkZ3ZDhX?=
 =?utf-8?B?TGNQSlhUdmdWQ0JhNXA4dHhlamcwTmdZS09BL05GakJldWNxQzJSQ3JCTWh3?=
 =?utf-8?B?UHQvZC9wcnQ0WnFGbmVKeklKc2tnSWZxcllLL2pORTc5L2EvREc5c0pNMDlz?=
 =?utf-8?B?QWZtUXJaRHNSZmlmUi9qby9aRFYvZHhxSE5SN3hCSTZ1THJsUCtISlhmbjJj?=
 =?utf-8?B?Sk9ENDNYVXdIWjJVQ0dwU1ZBeEl0Tk5yMjFUV0Q3UnNzOFV5MHJFcmYybDl1?=
 =?utf-8?B?S0lhT2lGYnVMb0gwbUtPVVRacmxUR29EUUY0NkVWVUxWZWdWcHF4aDBmZ1JS?=
 =?utf-8?B?THRZVHJUanpYR0RQYk9hWEUxL1dBTHlXa2NqUFZNY0dvci9zcUlOblEvRG84?=
 =?utf-8?B?ZzdxOExWODBRRy9vL1FwRUd6ZkRYMVpuZHRpaVhyWEhFbkIxcFBIalZoK2N5?=
 =?utf-8?B?VU10VW9iemc2cFdkUDF0VU15bmw1b2FhMml2Si9EUWlFMkNDZ21GZmNOandD?=
 =?utf-8?B?N2lDNFhWOXBhTmNPR0ozTmdrYjZDRWhWYmZKZzB0U2dMOUNQeVRiTzBzTUda?=
 =?utf-8?B?UTZmbVY4TU40aFU2Y1E4SGJwRFBVNFgyZG00c3pNSEF2L3gvaFUvYXY3blh5?=
 =?utf-8?B?SUtpV3ZjUjJ3R1JTSUhWNGV6cHdCenRMcXc5ejh1TzMzSWRMTlVwb0dXSXpp?=
 =?utf-8?B?UGV4aG9rU1NPQXk3OUZIUDJQTmJTc3k1OUp3UWlRVU5BclRMei96MlM2YTEv?=
 =?utf-8?B?UXF2aERkME5QQWRWTUdZdG00S0xOZzZib3R4bUFyT01mOHhaenBteVV1TGR5?=
 =?utf-8?B?VWp2c29CWWY1VldadURBdjgwRmc1VzJYVXU5L2d5L1hEdjNCVWF0cHFvdVRI?=
 =?utf-8?B?ciswcHNhbU9Za3U4blcwa2JRVTlnZjdqejFpYWFpREtGYjVpbHJoNlNGRGQ4?=
 =?utf-8?B?dVBIWExhT3lsT21yaDNYTlRQdzU3RWphT294NDgydzBJZFVsVFUrT24wY1ZX?=
 =?utf-8?B?UUh0K2tBNlpuWk80UXlUNnByd2YzR3RlRzVOcEpiWFBaMmRkU2xMeXZSTCtM?=
 =?utf-8?B?ZjFNMWsyc09QZTBtWVVVNmtZT2JRWjcydk1yTFI4akwydjU2enNjaEVFR21R?=
 =?utf-8?B?UXl6bnFMbnJPeHRGUzh4dGYyYWtIWTNoMHEwTG4zdnp5YnBqK3NaN1JOZjVS?=
 =?utf-8?B?Zzd2dnU3SlpZRzJYYi9Lb3BJQmxVcHFiS3hUMEg2VkFqalRBUmRpWmlubllQ?=
 =?utf-8?B?YTVJQkczZklBYW5STklIMlFrZlJKam82RjR4YWVSMFVvSmJvZThZbUJnYmd0?=
 =?utf-8?B?N3JMY2pHTE8xeWpnaXlDajJKVmJQeW0yLzFRTHpINlhjeXcwNERKaitQTXVW?=
 =?utf-8?B?VWFTL2kxSVVpZjF1UjdCaUZZbkMvWGZlbVF1c01FYVJaSDRsR3dweWFUWXhR?=
 =?utf-8?B?SEdjeWJxaURuYm1sQ01hRFVSaURoT0FtcXhNU1pDcXVRcVhjYkJOWGpMQUVM?=
 =?utf-8?B?QmxPdlp0ZUtkc3B3ZGdrbjdWQmhERG1KU1FVRTlMeVRtNUtzQUxwMWh4VHZ1?=
 =?utf-8?B?VHp3bCtDN2RlRkJFdHpyaDA2aGU2REJHbzJzWC93YTFhemF4VUFOdz09?=
Content-Type: text/plain; charset="utf-8"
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
X-Exchange-RoutingPolicyChecked: eg53Q8oy+dDlSC60WpBmU57tVSlr7Ti5CMDRwNR7DVnOaEj/xA+ctk0p0KVnb03aCJMxBsfqJI/72PhZLJFa+sj3E6Re0h3Rbtu3/YeHriJuZE3iXCl9Z3lJoVnXzkwHfxjSv1d3hwLxB29Trjpp2IKRBi2MlZvM/fu+tuwghIKbKOi8slyBJAzwyUkIrEpONgdAlqQ5aPI/Y6nY2JeRp1dqkQaJjpGzTKwNMDa3HY9EysQlkURV44JAIfHciVf4PcuE47laxITEBpwqEkqPS9vg6Wh2F7L1H+i5KN6jjMMAfjZs6DwYqdIGX+r1u4+71WOj5eaX6rKLKN2FvDav8A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01f8dc55-1dc9-4467-243c-08df5030c416
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 04:57:28.8047
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: H8Vy3sS92gjuuRkEf+483HZ/mud0s+1oxnOYMiVk+GfzEe/xEAiovMenD7dZuaRQGlTd1WUWQ9gPZ7vEVXVKnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7373
X-OriginatorOrg: intel.com

PiBGcm9tOiBCYW9sdSBMdSA8YmFvbHUubHVAbGludXguaW50ZWwuY29tPg0KPiBTZW50OiBUaHVy
c2RheSwgTm92ZW1iZXIgMjYsIDIwMjYgMTA6MTEgQU0NCj4gDQo+IE9uIDExLzI1LzIwMjYgMTE6
NDkgQU0sIFRpYW4sIEtldmluIHdyb3RlOg0KPiA+PiBGcm9tOiBMdSBCYW9sdSA8YmFvbHUubHVA
bGludXguaW50ZWwuY29tPg0KPiA+PiBTZW50OiBUaHVyc2RheSwgTm92ZW1iZXIgMTIsIDIwMjYg
MTI6MzEgUE0NCj4gPj4NCj4gPj4gKwkgKiBjb250ZXh0IChlLmcuIHBlcmYgcG11OjpzdGFydC9z
dG9wKSwgc28gZG9uJ3Qgc2xlZXA7IGp1c3QgcmVqZWN0DQo+ID4+ICsJICogdGhlIHJlcXVlc3Qu
DQo+ID4+ICsJICovDQo+ID4+ICsJaWYgKGlvbW11LT50ZHhjX2FjcXVpcmVkKSB7DQo+ID4+ICsJ
CXJldCA9IC1FQlVTWTsNCj4gPj4gKwkJZ290byBlcnI7DQo+ID4+ICsJfQ0KPiA+PiArDQo+ID4N
Cj4gPiBpb21tdV9wbXVfc3RvcCgpIGRvZXNuJ3QgY2hlY2sgdGhlIHJldHVybiB2YWx1ZSBvZiB0
aGlzLiBJdCdzIGEgdm9pZA0KPiA+IGZ1bmN0aW9uLiBTbyByZXR1cm5pbmcgZXJyb3IgaGVyZSBz
dGlsbCBicmVha3MgdGhlIHBlcmYgZmVhdHVyZS4NCj4gPg0KPiA+IHdlIG1heSBuZWVkIGEgd2F5
IHRvIGRpc2FibGUgaW9tbXUgcGVyZiBjb21wbGV0ZWx5IGluIHRoZSBhY3F1aXJlDQo+ID4gZnVu
Y3Rpb24uDQo+IA0KPiBHb29kIGNhdGNoLiBSZXR1cm5pbmcgYW4gZXJyb3IgdGhlcmUgbGVhdmVz
IGV2ZW50cyB0aGF0IGxvb2sgbGlrZQ0KPiB0aGV5J3JlIHJ1bm5pbmcgYnV0IG5ldmVyIGNvdW50
LCBvciB0aGF0IGNhbid0IGJlIHN0b3BwZWQuDQo+IA0KPiBJJ2xsIG1ha2UgcGVyZiBldmVudHMg
YW5kIFREWCBtb2RlIG11dHVhbGx5IGV4Y2x1c2l2ZSBpbnN0ZWFkOg0KPiANCj4gLSBUaGUgaW9t
bXUgcG11IGNvdW50cyBpdHMgbGl2ZSBldmVudHMgdW5kZXIgcmVnaXN0ZXJfbG9jay4NCj4gLSBl
dmVudF9pbml0KCkgZmFpbHMgd2l0aCAtRUJVU1kgd2hpbGUgdGhlIElPTU1VIGlzIGFjcXVpcmVk
Lg0KPiAtIGFjcXVpcmUoKSBmYWlscyB3aXRoIC1FQlVTWSB3aGlsZSBhbnkgZXZlbnQgZXhpc3Rz
Lg0KPiANCj4gU29tZXRoaW5nIGxpa2UgdGhlIGZvbGxvd2luZyhjb21waWxlZCBidXQgbm90IHRl
c3RlZCkuIERvZXMgdGhpcyB3b3JrDQo+IGZvciB5b3U/DQoNCndlIGNvdWxkIHNpbXBseSB1bnJl
Z2lzdGVyIGlvbW11IHBtdSBhdCBhY3F1aXNpdGlvbiB0aW1lPyB0aGF0IG1ha2VzDQp0aGUgZW50
aXJlIGNhcGFiaWxpdHkgZGlzYXBwZWFyZWQgd2hlbiB0ZHggaXMgYWNxdWlyZWQsIGNsZWFyZXIg
dGhhbiANCnByZXNlbnRpbmcgYSBjYXBhYmlsaXR5IHcvbyBhbnkgdXNhYmxlIGNvdW50ZXJzLi4u
DQoNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2lvbW11L2ludGVsL2lvbW11LmggYi9kcml2
ZXJzL2lvbW11L2ludGVsL2lvbW11LmgNCj4gaW5kZXggMWJiZmIxYjZmOTA1Li4wOTQ1ZTYzYzkw
MWEgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvaW9tbXUvaW50ZWwvaW9tbXUuaA0KPiArKysgYi9k
cml2ZXJzL2lvbW11L2ludGVsL2lvbW11LmgNCj4gQEAgLTY3NCw2ICs2NzQsNyBAQCBzdHJ1Y3Qg
aW9tbXVfcG11IHsNCj4gICAJc3RydWN0IHBtdQkJcG11Ow0KPiAgIAlERUNMQVJFX0JJVE1BUCh1
c2VkX21hc2ssIElPTU1VX1BNVV9JRFhfTUFYKTsNCj4gICAJc3RydWN0IHBlcmZfZXZlbnQJKmV2
ZW50X2xpc3RbSU9NTVVfUE1VX0lEWF9NQVhdOw0KPiArCXVuc2lnbmVkIGludAkJbnJfZXZlbnRz
OwkvKiBQcm90ZWN0ZWQgYnkgaW9tbXUtDQo+ID5yZWdpc3Rlcl9sb2NrICovDQo+ICAgCXVuc2ln
bmVkIGNoYXIJCWlycV9uYW1lWzE2XTsNCj4gICB9Ow0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvaW9tbXUvaW50ZWwvZG1hci5jIGIvZHJpdmVycy9pb21tdS9pbnRlbC9kbWFyLmMNCj4gaW5k
ZXggZjBhYzhjNDMzMTk4Li4xYWUyNzE5OGI5OTkgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvaW9t
bXUvaW50ZWwvZG1hci5jDQo+ICsrKyBiL2RyaXZlcnMvaW9tbXUvaW50ZWwvZG1hci5jDQo+IEBA
IC0yNTg4LDEwICsyNTg4LDE1IEBAIHN0YXRpYyB2b2lkIGRtYXJfdGR4Y191bnJlc2VydmVfZGlk
KHN0cnVjdA0KPiBpbnRlbF9pb21tdSAqaW9tbXUpDQo+ICAgfQ0KPiANCj4gICAvKiBHQ01EIGFu
ZCBFQ01EIHdyaXRlcnMgY29tcGxldGUgdW5kZXIgcmVnaXN0ZXJfbG9jaywgc28gbm9uZSBpcyBp
bg0KPiBmbGlnaHQuICovDQo+IC1zdGF0aWMgdm9pZCBkbWFyX3RkeGNfc2V0X2FjcXVpcmVkKHN0
cnVjdCBpbnRlbF9pb21tdSAqaW9tbXUsIGJvb2wNCj4gYWNxdWlyZWQpDQo+ICtzdGF0aWMgaW50
IGRtYXJfdGR4Y19zZXRfYWNxdWlyZWQoc3RydWN0IGludGVsX2lvbW11ICppb21tdSwgYm9vbA0K
PiBhY3F1aXJlZCkNCj4gICB7DQo+ICAgCWd1YXJkKHJhd19zcGlubG9ja19pcnFzYXZlKSgmaW9t
bXUtPnJlZ2lzdGVyX2xvY2spOw0KPiArCS8qIFBlcmYgaXNzdWVzIGVuaGFuY2VkIGNvbW1hbmRz
IGF0IHJ1bnRpbWUgYW5kIGNhbid0IGhhbmRsZQ0KPiBmYWlsdXJlLiAqLw0KPiArCWlmIChhY3F1
aXJlZCAmJiBpb21tdS0+cG11ICYmIGlvbW11LT5wbXUtPm5yX2V2ZW50cykNCj4gKwkJcmV0dXJu
IC1FQlVTWTsNCj4gKw0KPiAgIAlpb21tdS0+dGR4X2FjcXVpcmVkID0gYWNxdWlyZWQ7DQo+ICsJ
cmV0dXJuIDA7DQo+ICAgfQ0KPiANCj4gICBzdGF0aWMgc3RydWN0IGRtYXJfZHJoZF91bml0ICpk
bWFyX3RkeGNfZmluZF9kcmhkKHN0cnVjdCBwY2lfZGV2ICpwZGV2KQ0KPiBAQCAtMjY3Nyw5ICsy
NjgyLDExIEBAIGludCBkbWFyX3RkeF9hY3F1aXJlKHN0cnVjdCBwY2lfZGV2ICpwZGV2KQ0KPiAg
IAlpZiAocmV0KQ0KPiAgIAkJcmV0dXJuIHJldDsNCj4gDQo+IC0JZG1hcl90ZHhjX3NldF9hY3F1
aXJlZChpb21tdSwgdHJ1ZSk7DQo+ICsJcmV0ID0gZG1hcl90ZHhjX3NldF9hY3F1aXJlZChpb21t
dSwgdHJ1ZSk7DQo+ICsJaWYgKHJldCkNCj4gKwkJZG1hcl90ZHhjX3VucmVzZXJ2ZV9kaWQoaW9t
bXUpOw0KPiANCj4gLQlyZXR1cm4gMDsNCj4gKwlyZXR1cm4gcmV0Ow0KPiAgIH0NCj4gICBFWFBP
UlRfU1lNQk9MX0ZPUl9NT0RVTEVTKGRtYXJfdGR4X2FjcXVpcmUsICJ0ZHgtaG9zdCIpOw0KPiAN
Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvaW9tbXUvaW50ZWwvaW9tbXUuYyBiL2RyaXZlcnMvaW9t
bXUvaW50ZWwvaW9tbXUuYw0KPiBpbmRleCA2ZGJiNDIxZDgwOTkuLmM4MTBiNDc3NmZkNyAxMDA2
NDQNCj4gLS0tIGEvZHJpdmVycy9pb21tdS9pbnRlbC9pb21tdS5jDQo+ICsrKyBiL2RyaXZlcnMv
aW9tbXUvaW50ZWwvaW9tbXUuYw0KPiBAQCAtNDM1OCwxMiArNDM1OCw4IEBAIGludCBlY21kX3N1
Ym1pdF9zeW5jKHN0cnVjdCBpbnRlbF9pb21tdQ0KPiAqaW9tbXUsDQo+IHU4IGVjbWQsIHU2NCBv
YSwgdTY0IG9iKQ0KPiANCj4gICAJcmF3X3NwaW5fbG9ja19pcnFzYXZlKCZpb21tdS0+cmVnaXN0
ZXJfbG9jaywgZmxhZ3MpOw0KPiANCj4gLQkvKg0KPiAtCSAqIFRoZSBURFggbW9kdWxlIG93bnMg
dGhpcyBJT01NVS4gVGhpcyBtYXkgYmUgY2FsbGVkIGZyb20NCj4gYXRvbWljDQo+IC0JICogY29u
dGV4dCAoZS5nLiBwZXJmIHBtdTo6c3RhcnQvc3RvcCksIHNvIGRvbid0IHNsZWVwOyBqdXN0IHJl
amVjdA0KPiAtCSAqIHRoZSByZXF1ZXN0Lg0KPiAtCSAqLw0KPiAtCWlmIChpb21tdS0+dGR4X2Fj
cXVpcmVkKSB7DQo+ICsJLyogUGVyZiwgdGhlIG9ubHkgY2FsbGVyLCBpcyBrZXB0IG9mZiBJT01N
VXMgYWNxdWlyZWQgZm9yIFREWCBtb2RlLiAqLw0KPiArCWlmIChXQVJOX09OX09OQ0UoaW9tbXUt
PnRkeF9hY3F1aXJlZCkpIHsNCj4gICAJCXJldCA9IC1FQlVTWTsNCj4gICAJCWdvdG8gZXJyOw0K
PiAgIAl9DQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2lvbW11L2ludGVsL3BlcmZtb24uYyBiL2Ry
aXZlcnMvaW9tbXUvaW50ZWwvcGVyZm1vbi5jDQo+IGluZGV4IGU0MGVkMjUzZWFhOS4uZTRkZjFh
ZWU0ZmNkIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2lvbW11L2ludGVsL3BlcmZtb24uYw0KPiAr
KysgYi9kcml2ZXJzL2lvbW11L2ludGVsL3BlcmZtb24uYw0KPiBAQCAtMjc2LDkgKzI3NiwxOSBA
QCBzdGF0aWMgaW50IGlvbW11X3BtdV92YWxpZGF0ZV9ncm91cChzdHJ1Y3QNCj4gcGVyZl9ldmVu
dCAqZXZlbnQpDQo+ICAgCXJldHVybiAwOw0KPiAgIH0NCj4gDQo+ICtzdGF0aWMgdm9pZCBpb21t
dV9wbXVfZXZlbnRfZGVzdHJveShzdHJ1Y3QgcGVyZl9ldmVudCAqZXZlbnQpDQo+ICt7DQo+ICsJ
c3RydWN0IGlvbW11X3BtdSAqaW9tbXVfcG11ID0gaW9tbXVfZXZlbnRfdG9fcG11KGV2ZW50KTsN
Cj4gKw0KPiArCWd1YXJkKHJhd19zcGlubG9ja19pcnFzYXZlKSgmaW9tbXVfcG11LT5pb21tdS0+
cmVnaXN0ZXJfbG9jayk7DQo+ICsJaW9tbXVfcG11LT5ucl9ldmVudHMtLTsNCj4gK30NCj4gKw0K
PiAgIHN0YXRpYyBpbnQgaW9tbXVfcG11X2V2ZW50X2luaXQoc3RydWN0IHBlcmZfZXZlbnQgKmV2
ZW50KQ0KPiAgIHsNCj4gICAJc3RydWN0IGh3X3BlcmZfZXZlbnQgKmh3YyA9ICZldmVudC0+aHc7
DQo+ICsJc3RydWN0IGlvbW11X3BtdSAqaW9tbXVfcG11Ow0KPiArCWludCByZXQ7DQo+IA0KPiAg
IAlpZiAoZXZlbnQtPmF0dHIudHlwZSAhPSBldmVudC0+cG11LT50eXBlKQ0KPiAgIAkJcmV0dXJu
IC1FTk9FTlQ7DQo+IEBAIC0yOTUsNyArMzA1LDIwIEBAIHN0YXRpYyBpbnQgaW9tbXVfcG11X2V2
ZW50X2luaXQoc3RydWN0IHBlcmZfZXZlbnQNCj4gKmV2ZW50KQ0KPiANCj4gICAJaHdjLT5jb25m
aWcgPSBpb21tdV9ldmVudF9jb25maWcoZXZlbnQpOw0KPiANCj4gLQlyZXR1cm4gaW9tbXVfcG11
X3ZhbGlkYXRlX2dyb3VwKGV2ZW50KTsNCj4gKwlyZXQgPSBpb21tdV9wbXVfdmFsaWRhdGVfZ3Jv
dXAoZXZlbnQpOw0KPiArCWlmIChyZXQpDQo+ICsJCXJldHVybiByZXQ7DQo+ICsNCj4gKwlpb21t
dV9wbXUgPSBpb21tdV9ldmVudF90b19wbXUoZXZlbnQpOw0KPiArCWd1YXJkKHJhd19zcGlubG9j
a19pcnFzYXZlKSgmaW9tbXVfcG11LT5pb21tdS0+cmVnaXN0ZXJfbG9jayk7DQo+ICsJLyogVGhl
IGVuaGFuY2VkIGNvbW1hbmRzIHRoYXQgcGVyZiByZWxpZXMgb24gYXJlIGJsb2NrZWQgaW4gVERY
DQo+IG1vZGUuICovDQo+ICsJaWYgKGlvbW11X3BtdS0+aW9tbXUtPnRkeF9hY3F1aXJlZCkNCj4g
KwkJcmV0dXJuIC1FQlVTWTsNCj4gKw0KPiArCWlvbW11X3BtdS0+bnJfZXZlbnRzKys7DQo+ICsJ
ZXZlbnQtPmRlc3Ryb3kgPSBpb21tdV9wbXVfZXZlbnRfZGVzdHJveTsNCj4gKw0KPiArCXJldHVy
biAwOw0KPiAgIH0NCj4gDQo+ICAgc3RhdGljIHZvaWQgaW9tbXVfcG11X2V2ZW50X3VwZGF0ZShz
dHJ1Y3QgcGVyZl9ldmVudCAqZXZlbnQpDQo+IC0tDQo+IDIuNTMuMA0KPiANCj4gVGhhbmtzLA0K
PiBiYW9sdQ0K
