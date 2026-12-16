Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400027;
	b=bBbJtFrOtY3nfO+po1q/Gr2LJPaTysAQ9a5vha2hqXMQOay6vfiWG242JkgpDSeMltVn
	 /W26CQMjW63GXNbPgsVXDPE8skMHkc3ewANxCRxez8DpAsweMM8yiKSmpLmuT068FLtnO
	 OVHWn4NM9QrBxfpihUUhJrre6bzpcN+ASsZ+zz3YmPElKNP6F4YomKk5SmrHnpImybC/C
	 TFhpUihaTVEqptcf8s5sc1lk3SLiuTu0MetbFZAXTgBdR5oO6/jCrDrD2nn/gG+g85Q6L
	 91MpTQnPg7rEdLaRl9qhht4WgyvcFMKfdj45IaXny3BomtblUnPQ2jBaIVTRTL5pYwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400027;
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
	bh=JfaJTXu11dGBQuAUqtDC4IZYB6eylSCu7y2MAQJnG8I=;
	b=HexHw8P2pGj66ns94qwZRtt6c6PRp3RJWkFnms/SJSHUoNtdYOZEFM9wyFfjveoqAgmH
	 d/Lh4KfqzEEy1iDCPlKgm1cpbciE5YEMD3diERELXp1TGNBelZMrdRbq4Tjia+7tZN7b+
	 ZMI8MzpV8TYPeEsKoD/TH4Vy2oKgjUBczl6LWhJU30OTe+BBh317nGjKOewdIRqAkJxnx
	 YCZ7XpylIG3Klv6mL2Yqddn8LE13bdV7dr4WPhom3WWoC1DrC/P+SGsIKraoFy/TqDixv
	 OOaW4684tutwtPUhu+EMGjB6LpEGcXKegv3ERZL/c+v/44M6Q5snlN3PB1YGx6X5P0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SJxNxs6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59744606A321;
	Wed, 16 Dec 2026 05:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59744606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SJxNxs6P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797400026; x=1828936026;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=JfaJTXu11dGBQuAUqtDC4IZYB6eylSCu7y2MAQJnG8I=;
  b=SJxNxs6P7/zQql1opC47KinTQsap76W2ln5xhzCF5fWv7keqtM6ArNr6
   gyNiEssa601r3p4R0spFLl2a7sWvpeBrFl7yEsU/yHEW609J2O5vl2wML
   YgySSz/71VWvPg2SFHQWNKPozRt9t+m5W0Uq7u9QtLPx5QHrF1aRsN96T
   EKnpmNLZFxGV4tf/jzoilSbH3firbjX/4mjwRkPn+kIilcsy39DjzSadq
   yk4txgNrD50P3w0sFlpegeaCekvGLwhNr2YQaXMvZHvMDWs7FUJk+T4AD
   ZUqhECZ7rjvK5v4ao5CmhTpC4xwC4xnYQbi7qrIAryJEStmXYtKkUkEKU
   g==;
X-CSE-ConnectionGUID: PUnLFORmRnGxTbX7IPQp2g==
X-CSE-MsgGUID: YiG4mo7MSeyVgrywbrE/zA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6399546"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6399546"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:47:05 -0800
X-CSE-ConnectionGUID: rBT3aF8zTpSkOxUBYJ0CVA==
X-CSE-MsgGUID: vsLhskVXTaipYxxfNfA2Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="8768270"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:47:05 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 21:47:05 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 21:47:05 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.24) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 21:47:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N1cZwcpMW2xKrcZ6MAzvhATaA/Db/WltqFM1Tz+8jPrNAa1+OVf33dVHj1dW7mdtmPjetdk1cpkNEMaJXApQlgKEAO+7UmThjA0L8KxuPL6JAjlYLVmMEyEXdCVzf5AyfospxJDbeJR4w6EzcKiKVg1qslxG/5w9SdorCKQr5AwbMu+fa28LyHRueP7ePyEsW/z8EDDH6gmnGHGI+9ej2njMTz/2PnbIixE9Sk0aNs2aTqSAeYpR76ipSna96mn3GmWN27Th+cQVHlHLHo2uwG5t+lxt56h7DGG6anjx7thAsRD2jAxg+77qoH8MVDDFj4LzNEE+4P7RRKi6TfoV3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JfaJTXu11dGBQuAUqtDC4IZYB6eylSCu7y2MAQJnG8I=;
 b=G3v5IN9rfLRXoKUJ6ta/yPyrrWFs1hTK83O9YybvWu3jf8ofEyGYqnfDR0IoWd6T9wwUd2JQFpR/QVd/Y0clnWGBZy4mYBSlSpgfsqxyDG/oAW3aYYoeXO1OaEIeUEUPSWJhXOi2h9JkdEGz46R8z7YhATtLEW4Tw++hipssM4Z0EKAC1ct36wOirr8Y/M/9QeR3trgBAkgSEePBKQZtGAHmnConKFizDrbUkeEIUxvCyPokIYson10OkTGDFvNjsH8tkwbBqd0BuyIGb+y1wUG/rkmsp1/z2gCUZmsiq94weloQLohhx7t1z1UT3aHA+Ko6V8YKpx3+ui84sqhEaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by EAYPR11MB9585.namprd11.prod.outlook.com (2603:10b6:303:2c1::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 05:47:01 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 05:47:01 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Xu Yilun <yilun.xu@linux.intel.com>, "Edgecombe, Rick P"
	<rick.p.edgecombe@intel.com>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "baolu.lu@linux.intel.com"
	<baolu.lu@linux.intel.com>, "Hansen, Dave" <dave.hansen@intel.com>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>, "linux-coco@lists.linux.dev"
	<linux-coco@lists.linux.dev>, "x86@kernel.org" <x86@kernel.org>, "Li,
 Xiaoyao" <xiaoyao.li@intel.com>, "dave.hansen@linux.intel.com"
	<dave.hansen@linux.intel.com>, "robin.murphy@arm.com" <robin.murphy@arm.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "binbin.wu@linux.intel.com"
	<binbin.wu@linux.intel.com>, "kas@kernel.org" <kas@kernel.org>,
	"joro@8bytes.org" <joro@8bytes.org>, "will@kernel.org" <will@kernel.org>,
	"hpa@zytor.com" <hpa@zytor.com>, "tglx@kernel.org" <tglx@kernel.org>, "Gao,
 Chao" <chao.gao@intel.com>, "bp@alien8.de" <bp@alien8.de>, "jgg@ziepe.ca"
	<jgg@ziepe.ca>
Subject: RE: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
Thread-Topic: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
Thread-Index: AQHdifA6uMC+GhdPn0md+KncLdCrKLdc6seAgAH6awCAAB06AIAADK6AgAAcJjA=
Date: Wed, 16 Dec 2026 05:47:01 +0000
Message-ID: <CO1PR11MB4835B685CA52A3A7318B6B4E8C5E2@CO1PR11MB4835.namprd11.prod.outlook.com>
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
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|EAYPR11MB9585:EE_
x-ms-office365-filtering-correlation-id: d1566a8c-0161-449d-ef80-08df5b3801a1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|6133799003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: +ISuDOThyEoUhTmh9HoUYFipr/Z2HCe/FAMToa0hDSnihNqaoBY/KIyW30nnKeuZMFkvyQ7vB8ib3gUatk3Cnd7pcofKPg9UFO5McJCpRsqJLKJSeCxPCOlhtKNlkNAOVyNOVn7ZsdagqYVeOJDmKzT5tmgYlcLda1/uQgOCkBY1tGh42Mmqr5hkTGTk+Em4cfqZH6ZV+bkZL/CWnOk6GkUTmCTDWu3wjn9SFRIC+VwXlGFD037MTeOr0AOLavDXDrzX7+8webY/7NYJ+Kl4WsiIH2nq6WyRf0renSv458Rkizd475IxYWbTG6YEm1Hoae52eCcE8zzQoHeY8aUWnFhXm0+c19c2Q25eiU1prVHEPHzJAnHFzUjyHwCzuByhOYaEd+u12I4W6ZQhiGIwkIZiI/jOq0s9x7+dbP3WHnoBvKAp99uIFh4T9OtvGRsW2SaQ2IVuO1Nru4Ll0dCxEq4TGf2G3pOYh1nbHksMeUdci/O7fWNcKBBG7S5ZjwVVTcWG44aXRcPrYWcIgQbo0yTtLHd+EnIGvvDF00YjptxTYp5DCl7zUc7oecYjg27P3kRV/0veNzj5Y2VXmXJXjmxWLQp8ES6agJ+ecPYjOhbaI4mk9CQP9Bq5wGkRABhCXJe2co7LK4kedgYFlBHEYhu61dC+gUPaBjbsJCJBPQb8dq6jY+kz0mVTrh67OVIC0mL1ugxMBwvIVvWN8zLlRzsab7xjttxQwO8zs6F7dwE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?aXczV3VqMFRCYjc1TWtacEtrODJpdG1TZ3M5MDhnTjhKcWFyQUt4QzhCTzc0?=
 =?utf-8?B?STBCSWdjL1lvUlBpeHA4WHpBZ3lEUU5uT2hPcG9MWHBrTXh1M1hFOHJyWGJJ?=
 =?utf-8?B?VlZkMnJ0YjhKSTJ3bzFiakx4djZkZGhMNmplNlBWcDdIVlNMbnZDWmlSS0lh?=
 =?utf-8?B?dmFRZWZ5YnZaTTRHYUFQZzNEVUxGMThydktWRW4reWQ3U3IzRlBSU2pHcFgr?=
 =?utf-8?B?UmFrQ3ZxeVo3ZktOWFdJMFcyUlV3RlhyMDJOU0RiTFNra2FFeWcvNzFRMjc2?=
 =?utf-8?B?alJtdHlzUnRPckF1VzdrbE5XamlBZHc2RVJNK1JlaHdUQVBYY1NBUVRzbU5B?=
 =?utf-8?B?U0NxTzMxekwrUC90OXEwcG9sWTRvQUFaM3JWNHd2OGpWc21NRDFmekF5UlR2?=
 =?utf-8?B?UWdWR2doQjBrR3NxZ29jUzMzaDF4NjZySkk2bFJuL1lLOUdUaVJxblBDVkVC?=
 =?utf-8?B?cXdCSVFVa25vZ0t6R1IvTGtKdTdObUtRazRUOUZOTXpXR0RNa1BLVkNPNElB?=
 =?utf-8?B?QlBFRWN4YzVQNGFCdFI3RXBLV3ZzeEpnNzU4alpyWktUTHFxNG9kbTJFeERI?=
 =?utf-8?B?ZDRQcGpzS29nQWR5bTQ4NS9sai94QmZ3WGZKeGlNMUZaaXp0NVVlUWxQUnFu?=
 =?utf-8?B?TVRacGhuNjZNalA0Rzd0SVlwUm5uWGpjQ0RCYnNxN05lcldTQTBMZWViTlcy?=
 =?utf-8?B?YkR2Z1dCUFRoWG5SYThGMzFYRGlqbFFqQy91WU1McklNQ2o1YzRQMk9VRnR2?=
 =?utf-8?B?NkdQSHhYaW1tbU9BTXRRbHQydURUdXZ3bThHTFIzQUNnZ1RrYVR2SXVNRzh6?=
 =?utf-8?B?ejRLb2E5ejdaUVZDbUdUMFVrM2xqLzBYR0lZZkxVOUFCZHBCN1FjeDlTWVhD?=
 =?utf-8?B?eHExY0JHYmxGaHY1K2MwSzhaSldtWnduNFNtTitBQVVTVkkzRUNyN0V1c3JU?=
 =?utf-8?B?SFV2M3lQRUNaUEZyTXhPOXA5YkRoeHd2UXhoeWwxb3RHZUtUZVZZWHBmMXF0?=
 =?utf-8?B?K3JXNGcxOUpFMWVCYzVlSndxOGFab1RFUTBMRDhoSzcvV3p0dG4yWGFzWGFR?=
 =?utf-8?B?b3NUbnJqZlh3MkdqMCs1K3RaOSs5dFRmSXVnalB3MVBBUWNXRnpERmRGeEZO?=
 =?utf-8?B?U1BrU0E3U3d1K21PRHUyMVBxQmF2bWFCUUQyVEk3bldCZ3FNWDB5TWRjYkNH?=
 =?utf-8?B?ZHVmNTVudDFyeUluNjRWK21WN3o3QTVGb08xYUJNRnBnTjZSS3pjcVBkenRs?=
 =?utf-8?B?bHN3ZGRKNjZHZmJadXpVTVJSNXRRbkhWN0twUng1T2ZvVm45ZjBxZDRGU2tG?=
 =?utf-8?B?M3FydmplenJqTm9lMitZSnZlL2tDYjRndXlrRlJvWGk2dGU3QngwWmN6TFUw?=
 =?utf-8?B?S2JMR0dReUMxeXZ6RWNBbUFoR1dmS0NQRzE1RDFKZ0dtdkRaRXRtb3FjL1d4?=
 =?utf-8?B?UEk4S3lRU3RVZVVLbkZoT2daLzRJVWxjTkZvVkFXaFZtOGtNOFlQckVTZXpV?=
 =?utf-8?B?VzQxK0RwQXBkSTgzZGt5OUpOZUZPbGMzajJTVXI2NFlHNmRxQVRTaHh5UFFm?=
 =?utf-8?B?VmU1R3M2VkpNVVpmd2tENTVUOHoxRW5mNlpHVUVaUkhFZXNHMDNLWGtiUmpL?=
 =?utf-8?B?UVYxR0RtZC85aFZoZTBqb2kwbFZFT3Q0OEZrbEJGamRhVjRQS0s5QjhlVndG?=
 =?utf-8?B?cklJVFlNVnNPencrOFRpNzhGQndzSE12UU96Z2JGTVZYcTlHNHNCWTcvTVZq?=
 =?utf-8?B?OUpPRk5hbFFSVmVscmJrenlUcWRXTllQZW8zYS9BZmg5QmhVQjNPZnlybS9D?=
 =?utf-8?B?WkJCN25jKzBHY1VmVERUQ05hdmlaK3M0SndoRFNQNFdrQ25rME5kMndhcVZp?=
 =?utf-8?B?L3VOVlQ3a05TZWRmZUlGQTBacUxtNFpBcG51SkM5NktqR1Boa1NYMWYweEpV?=
 =?utf-8?B?eGIxbEZOT2hycE4rRldLbzE1YTBlRExpUFJJNjlxQ3JLWFVJRjhNK1J5TTZP?=
 =?utf-8?B?RXA2ZXM0Z3hGS2hSZkVBc1R0TW1PYno4WXoveWkwQWRUWkpjLytlbXhReitQ?=
 =?utf-8?B?R0pOVmVhL3Z4V3JQVEJRV3crV0lyRHlkZjhYTERHTWZSRjYxSU83eEtmOTV5?=
 =?utf-8?B?VjZYc0VOWGtLemhDY3hHQ29JRTIrSUlBUDVCeW52YzRiUm1LdG4rNW5ObWZv?=
 =?utf-8?B?bU9wYmxoZzdPUkgrSDhPZWtWeUlDeDRkdTlvak00TDVpODlWelZadkV0Y1E0?=
 =?utf-8?B?TzNySndIc2Yrd3U5SFYzbHl4K0F2YVJsUmYwL0hlZnp3cFd5S2lkc0ErUDNm?=
 =?utf-8?B?bzI0WmlZN3lRc0NqRjA3ZHZFV0xqNG1BY0pnNkt4SkZQZUFxVDBMZz09?=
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
X-Exchange-RoutingPolicyChecked: htJvU04iNnDEbWWqEyWWi4EXm52Rl6sugq6YQUaNYF2LDgZUA+076eySW7/t1x1+y0iQGrjJ2DYj0CRT4lxfyJfXXsOkT5gKbw8Io4mh+u9bCSNqaj50Om3FRLnLiBTvBL/n73WYVDTh1u2wgVdkCfBpDECdvf/iPpm6BZXhCIez4O8kOu29sEINRZ5JB1v7aPB92p8vxRJU9aoCuQkL3BH78O+vFWYOPshh/xVsAs3MLgX/U7NwTiQuYwbB/xH+9gUZbiRPz5GPvN1fowNGv9rqm5gS/x7XNF765zoaydTza18f5/EB5sHC4UVHjI5aHgFOX+jockLC7xnuQZF3xg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1566a8c-0161-449d-ef80-08df5b3801a1
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 05:47:01.3374
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DAAhWVdn+ClfmeseSdQIErbCPEkZIhSE+lGGnnxSNECoBQaKt5F+kIF1ZGTcyCLMA/hieIShW/QH8LFn/FCzvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB9585
X-OriginatorOrg: intel.com

PiBGcm9tOiBYdSBZaWx1biA8eWlsdW4ueHVAbGludXguaW50ZWwuY29tPg0KPiBTZW50OiBXZWRu
ZXNkYXksIERlY2VtYmVyIDE2LCAyMDI2IDExOjU3IEFNDQo+IA0KPiBPbiBXZWQsIERlYyAxNiwg
MjAyNiBhdCAwMzoxMTozMkFNICswMDAwLCBFZGdlY29tYmUsIFJpY2sgUCB3cm90ZToNCj4gPg0K
PiA+IFNvIHN0cnVjdCB0ZHhfaW9tbXVfbXRfcGFyYW0gY2FuIGJlIGJyb2tlbiB1cCBpbnRvIHR3
byByZWdpc3RlcnMgdGhhdA0KPiBwb2ludCBhdA0KPiA+IGRpZmZlcmVudCBwYWdlIGFycmF5IGxp
c3RzLg0KPiANCj4gQ29tcGFyZWQgdG8gInggcGFnZXMgb2YgNEsiLCBkb2VzICJ4IHBhZ2VzIG9m
IG9yZGVyIHkiIGhhdmUgbXVjaCB1c2UNCj4gY2FzZXM/IEF0IGxlYXN0IHRoZSBrZXJuZWwgZG9l
c24ndCBoYXZlIGhlbHBlcnMgb2YgdGhpcyBraW5kLiBTbyBJIGRvdWJ0DQo+IGlmIHdlIHJlYWxs
eSBuZWVkIHRvIGRlZmluZSBhbiBBQkkgbGlrZSB0aGF0Lg0KPiANCj4gVERILklPTU1VLlNFVFVQ
IGlzIHRoZSBvbmx5IGNhc2UgdGhhdCByZXF1aXJlcyAyIHBhZ2VzIG9mIG9yZGVyIHkuIEFzDQo+
IHRoZSBzdGFydGVyLCBjYW4gd2UganVzdCB1c2UgMiByZWdpc3RlcnMsIGluc3RlYWQgb2Ygb25l
IHJlZ2lzdGVyIHBvaW50aW5nDQo+IHRvIG9uZSBjb250YWluZXIgcGFnZT8gIHNvbWV0aGluZyBs
aWtlOg0KPiANCj4gCXJkeDoJaW52YWxpZGF0aW9uIHF1ZXVlLAkJYSBwYWdlIG9mIG9yZGVyIHkN
Cj4gCXI4OglpbnZhbGlkYXRpb24gcXVldWUgbWV0YWRhdGEsCWEgcGFnZSBvZiBvcmRlciB5DQo+
IAlyOToJb3RoZXIgSU9NTVUgbWV0YWRhdGEsCQlIUEFfTElTVF9JTkZPDQo+IA0KDQp0aGVuICB0
aGlzIGlzIHNpbWlsYXIgdG8gVERILlNQRE0uQ09OTkVDVDoNCg0KCXJkeDoJY29uZmlndXJhdGlv
biBpbmZvCQlvbmUgcGFnZQ0KCXI4OglyZXNwb25zZSBtZXNzYWdlCQlvbmUgcGFnZQ0KCXI5Ogly
ZXF1ZXN0IG1lc3NhZ2UJCW9uZSBwYWdlDQoJcjEwOglhdHRlc3RhdGlvbiBpbmZvCQkJSFBBX0xJ
U1RfSU5GTw0KDQp3aXRoIG9ubHkgZGlmZmVyZW5jZSBvbiBhbGxvd2luZyBvcmRlci15IGVuY29k
aW5nIG91dCBvZiBIUEFfTElTVF9JTkZPDQo=
