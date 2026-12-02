Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796180566;
	b=Q5ei/+Z4LewUti+jHVMdv2ITI/3amML2cQ5G6ggcmShQhmo/318PLt8i9cTEzdamrf30
	 Oi5NRewV+g6uSJtwB3a5s8l5BJGJiYGpXho0LnQbV0nq+1QNDuKCY5qUR/+C6HwpHYRSn
	 R5Oov7bzns8VRgm1kVoc+MK1+bBo1IOW//CA199rneeRIw/DXFrpieRAmhCdX6Xd++zme
	 JPDTwZU6Fd/cLmZx6lzDqRu7DU0ak7w4hM9abjZleD/quV9x/NWxEsJ6gyAGEnjDPr0aR
	 KBLX6Kp7TaX3GCwmDbM9o15VoyAqFFI9sETb3TQ7KtH9iKmH8a2TNxI6YGm7QV83C2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180566;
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
	bh=kf/p0uKgm85UK81/uemfFBEtXA6dvS/Q5YZ0M9oMyxk=;
	b=F1uZM8G/eAX8fGH7O+MFed6XgMnENoRFkCMHCmaamChxgf2zTvyH1I/RfNZpLYM0t0fb
	 GI4HA1QqjIeuavuyuG0NY5RTa8Sv5EegmHdMtKtOBtyUhxvZMCwTW8VXjlZCDADyuDY3W
	 OklHT7z2Sw7lWp7TkZ6R4rEj2pyihOiUb5H/SGn6CwT2wupFDtlPiqOXBpyrki9L/Qwsz
	 qP2NmZ8NTeEkS47/PxbLSjCJWrHnBY8Pvw3MusjcC09dSTkvMtFN+2dRUY3Hp4/2mIBcb
	 vbd3xlt7f85z5ZlgBIrP+4V4pwfkyPuDwGotX1O1IMGqHZuGRVS5CTRzM9l8XSixcow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YZRuftw2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30791606A31A;
	Wed,  2 Dec 2026 03:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30791606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YZRuftw2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796180566; x=1827716566;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kf/p0uKgm85UK81/uemfFBEtXA6dvS/Q5YZ0M9oMyxk=;
  b=YZRuftw2nSD2YyYiOzU9nafRnWPJqNa+2DF8IQRyU4UO69ThsfxO6MGX
   rRruSqtxPM/bYHvPhEfuJNIJYKFzj2T1fWjbMFhPVR7lsoMhK3iaK8J2W
   GO/ZyddAoPsmOCmgsAl8drJMKfz/PtT5KUqbTko/VEBlybGB+m+XgDPeL
   8T4WE8EjFZOwO8wkbYEH9Olosy3HZ5g1hK0ItisJz0cE3upupYjz8te//
   tKmG+0Vd98RRGhcLy+gMHEmAHXbF6Ca5os9qFmXRxcf6KpYMkbd9j+mUd
   zQ0I7TH6KNVLCAOkqIbqH8JmDVpT3t+mX7CIOI65gapv0MjhgMm1LSUyR
   A==;
X-CSE-ConnectionGUID: Z3EDjQakT8+zOWozzht6Hg==
X-CSE-MsgGUID: oL3z/4HsQK6/JxXVrT1Gew==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5100546"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5100546"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:02:46 -0800
X-CSE-ConnectionGUID: FP/koDWvTAWZpBrY8k2rdQ==
X-CSE-MsgGUID: 3AF8ECXnTFWFQltSOWXJ1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13247621"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:02:46 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 19:02:43 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 19:02:43 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.32) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 19:02:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TdM1XkjANMLOVo0D70OqzINJYeb5WaQsAuI+Dz66bJWN4fBFRWFjHkHld8as79bYAiW2Xl4+XypLwY+6q/d0K2Nk2DnbuOtOJOKOt0PHHJvDd47mi8N+Ix+5IFKueKliIZTUYLKj+N0rXNatOhKXqj3+UeHNy0PP8bZIEaA91dAAomOCEi48tTwe4qdShZvCwCVnaYnGcllmPDlyAahWuaWmUedwgzgmTI29Drb+7qcWjOh+f/h00H8PU+N3ioNLc8TfFZFVTDsnzDGT7t9MI2OiNzzPlE7RIuSwowGU1q8aln33IXD7MNwIcwP/enpXsC3Bl8+ky3rD5dXk8PjIOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kf/p0uKgm85UK81/uemfFBEtXA6dvS/Q5YZ0M9oMyxk=;
 b=P8FDBngLPkLsbnEF+/9wrAZ41OoChP7ck+kqUhREWesd0ccGD6YdPKNJQ2fCVam1hOAxhM30frE3bgMx4X+4jIjNQpo6F2a1FypkBATXj3plzQtruG3WaukpUIdDLAFJA6OGqcXe/QgrY+kkQULvuQ+JYgzS2ahcMH7y6oMZuTz0q3vMI/eEp+eKdtXndqt7S8ZVsiQNTyJ+khg5VFb38hBSYgAZoHhwUuiC1PR/QOU9mMR3OdHnkPViKplY8+cDCrBcqo8SmJNM13kCN+SyYwKxwuv0d7Y37lfwNxbQl9QFN6CmEfXEdbws1FP56XSDnS9c+rAIHHdV4vpmi7pnrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by PH3PPFC80959CE8.namprd11.prod.outlook.com (2603:10b6:518:1::d4b) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:02:15 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 03:02:15 +0000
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
Subject: RE: [PATCH v3 4/9] iommu/vt-d: Add interface for tdx-host when
 enabling trusted DMA
Thread-Topic: [PATCH v3 4/9] iommu/vt-d: Add interface for tdx-host when
 enabling trusted DMA
Thread-Index: AQHdcmB4VMJqqNYilEu6w0/Ho7paB7c+MBUwgABWMACAAx3+MIAHXYcAgAAsNoA=
Date: Wed, 2 Dec 2026 03:02:15 +0000
Message-ID: <CO1PR11MB4835D1B7316F4B08233D1DD18C4C2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261112043054.2664857-1-baolu.lu@linux.intel.com>
 <20261112043054.2664857-5-baolu.lu@linux.intel.com>
 <CO1PR11MB4835EB7D858CC6C8A20F0E148C432@CO1PR11MB4835.namprd11.prod.outlook.com>
 <9a92bb91-3dac-4fc5-8f38-130b7442bdcc@linux.intel.com>
 <CO1PR11MB48355684225D9EB0B469A1EF8C412@CO1PR11MB4835.namprd11.prod.outlook.com>
 <bb298e70-3b62-492f-b6e2-61f1d5b60ce8@linux.intel.com>
In-Reply-To: <bb298e70-3b62-492f-b6e2-61f1d5b60ce8@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|PH3PPFC80959CE8:EE_
x-ms-office365-filtering-correlation-id: b18e5a62-9088-4897-430f-08df5020ab72
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261102130727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: fFxZ3QRqmW9CLmbyFTgUjgUcK98k0Bd+hH0hC0x6IFdvWZGZFKtd8SmNMqK1597Sn3IGpnjULqSgxlSxKyfF9pI/Oci+BoOFS53bdfYDrewVWlCFgKoJsNcKroxVj9JyWuOOrfKe36wwmb7HI53npqZ6k3h6oWnRlyRYnvbLY25dvbZEtKxAJAdmrp5DqCYvroL3mIRMuYZGG8KiWUxxW7dAfnhc7OiWFooJZBxuK5Kw9EUobnv+dm9l6l401d+PAzmYcpiu2ic2j93RvO9HwBKvttDouuSECDvl6Q8UHBV5tstcbZayL1xhSNXwPfXUXZ1uO8Z/yadrZVEYLUsj1e0/r+yBgUJ1806SjO7g18+IRwTNZ8Kl6vu2/dNpjXvc96GgDRV2igi/eSRX9S9hCM5jE00zAjRLPP7SGBPlAnhx8aQJ+PCvAOrlVX2Do2NlihHr+J+rawdzMGVMoM+Dwe3dprYzRpkj9k806dh+jkzO1r+t7HjkkKcEe7rU+oRB4kTqh7+lxnJEHonBUeoc9Fd8CewcnisAMO5d3z+y2ZQyIY0WH/qDIFyIcnEvIuq1BLPbsMvxC/5LDYhCdcwbPXXr21Yavk26cjhM1x28WUAxpTbimi8MdkAnXcb+llYiqeN8lc8xVQSuvrFAeO+BCsF0u+KP637LS20ZmLzVOn9rcBR0fFrzAoF3xmAVICXTpmmjTl8X2t2uAaCbtyPjEs/xv0Gxpw2pCQL2XQqYIKU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261102130727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WFRmOVN6K1V4SHpoRWkydlZXTm9zais5VzRxTTAxcFhCbjJqWW5YbnRQc2ZX?=
 =?utf-8?B?ajVKL1J0ODh1K0xBR01mSzhBZVIvRlVOZktiRGZ3dzhSMTVKRWYvcHphZnha?=
 =?utf-8?B?UFF1MXk5VDJjVWh6ZU1sWXpFM280UUJTMG4yc09Zc3dpNTJtWGRqU0libEwr?=
 =?utf-8?B?QWpadEtVQ0FoUlhCM0ZpQVFCa0Y5Z0RZNXhvdjFZanFmenJNem50R0Y5S1Ry?=
 =?utf-8?B?dWt3ZDRmTWl4eHlaZW1scVFzL2FDSnNkY2s3NXNsUjRkVU1LN2tLMFFJVUha?=
 =?utf-8?B?cm1jWlpTK0xYUEphR2s2bVMzUDJPQ3JCYkh4SE00U0EwZDFwWmVldHFPRWN6?=
 =?utf-8?B?REpWOTk3OVlrMzlEWDBLbXpTa041Y0J2WEFGbi81enFDS3JhZGs5OHd6ZXFo?=
 =?utf-8?B?MS9nU2ZUUHZBaUVsWGZpM1M0K2lmdHR0WnZERzh3dVg4d09yWlJEamEzR0dF?=
 =?utf-8?B?VDN2RE03MW9Wc3VPai9Md2xnZ3ZGUG9UNGpRVDlieEFwelZZR3V4SzlxYmtW?=
 =?utf-8?B?S0MzQXVjK1dHUWVqVmg5R21uQU1PR0JGbzR2Ni9zRVhoSWh5RVJZNzBwMGdz?=
 =?utf-8?B?N1VhcjVQZVZ4a3UxT2lkU0Y1dHZLcmkxalRWbmtOYzd5SFlTOE92bUcyZy90?=
 =?utf-8?B?UDFzcWN2RW90NTJJV1pIbTdoYTB4VFp3ejFiQ1FpUk1sZG1jZStyVTNnOVNL?=
 =?utf-8?B?bkl5UmZjdlVUMGd1OWZzY2ZhallTVHhpeDJKODVkeS9SUDVoTFM3bWtpV0xl?=
 =?utf-8?B?YmdQVnBCQ0VTdHUrQnArK2EzOEp1SzFvWVpVSDk5VmtDaXV2T1NCbmpwaXY2?=
 =?utf-8?B?UWZ6RnRyeUFjMi9TdFpRVUh0cUVsd1dNYzFxeG56TzRLYmtWLzg1V293dWQ2?=
 =?utf-8?B?aFIwTVVwVmV1Q2lEenMzMTdTTEFpanR4MEQ5MDJlQ0RZeUpPWjdMUGVGNk9V?=
 =?utf-8?B?VDg5WU5JSXpibDNHL3NpRVE5WDFUeGJvL0xzTVRGWC91UVZFdzhkQ3Mybkpi?=
 =?utf-8?B?Qk1xTGl6S0luejZ1MGFrNlpEcEswdy9sdERUbGd0MG1CQ0NYZUFQZEdMVGJO?=
 =?utf-8?B?SGpydWpUM0tCM0k1VnZOY25LdkgwNmp3dEJYUHRUYllEblNJSVk0TFI5QjV1?=
 =?utf-8?B?Qm1OQUtHYjd5eis3VTJ5d0RVdGNvT0tYVmNJaFl2U21BM2JIK1F5TVZjc2s0?=
 =?utf-8?B?Z200S1NoNE8zSmdWR0pScm1Dem9vRDFwNXZqOE5QSTYyR3VxNS80emo3em1q?=
 =?utf-8?B?U0NrWmxmcTJQclcvRGpnUzJUaUpVa09DN1VadnBZVk50MjltRzV4SVE2YjhW?=
 =?utf-8?B?eTdiOTlsMytDL0JwUUNIVDlpNU8rdHUzY1orY0hLSG5tZ25qYnRKMlVOOEp4?=
 =?utf-8?B?UkFpcDU5aU5ueEJoOXlaZW1lVjZra3lzNzU3c2ppenNLcHpKM2owUE9tbHZw?=
 =?utf-8?B?cW1RSmIxNWRxZEZPL2pUNXZtYmQ5V3hMTXpyK3FUTi9xQXlocDZJcDE5Vk91?=
 =?utf-8?B?dVhKNUw5NWlIN0VldkxvUkRsa2x3dzE4cC81bVNjRGRlUmNZNUZ0ZEhobFBD?=
 =?utf-8?B?TUFUTjVSa0trM3Q2OXJHODVtZFloYTNQTjBPejNGMlNtckV5WkVpM0JzZXJk?=
 =?utf-8?B?RGpFZEw3Qy90WFFVOVYwL1VYbnZSQnlMUTdLR0RFZUc2M203dnNJRkJ2aXRL?=
 =?utf-8?B?ZUk0V0llSmlXRm4rc2JKVzZ0NEJtWGcyajNwb1BaU2lpdWd2NjJVT21Rci9r?=
 =?utf-8?B?TU9DT2JyR1YxM2dRNjhSRVM1Sm5pa053RW9KNFliMTZ2K0UzU0RRY0lWbm9j?=
 =?utf-8?B?Nm5sWnBxcFMyOHoxMUlBSkZHejlNS3dHMmNzRUQvamV0L3BBWWZpeEpyWTh2?=
 =?utf-8?B?U0syVld5MVRwUEpQZjNSWTV2MDg5bkd6bS9TUUNRNmdBb091T3RTbVBxTGVF?=
 =?utf-8?B?RG8zZFplZ3ZsWjhZbGxFYkFFQXVaN29xOUJ5bk81aWtvQnhKMElLUGVnMC9p?=
 =?utf-8?B?ME1zNDdGR2FzU2pBWFN5TVFtMGxBUTVKQnpPOU04OXFmNEtNcitJWDJHMWFC?=
 =?utf-8?B?Ukp4dy9ENVJncExod0lVZ29YZkxRWU9lRVdick9DTU9wUGxsYyt0M2hrYzl6?=
 =?utf-8?B?OFp2WkYrOHNubUdPYkl3VE9QQ0szRFdybUdKNysraDMraDIxZnJzdjM5bGsz?=
 =?utf-8?B?alJXOEpuWkllcjV1KytrTWc2UVJ4KzdPZE5WZFlFZXpmeDNLNy9JL3c0bVJn?=
 =?utf-8?B?QmdMS090dWY2S0FyL0lVOFZLenhRbnltS0g1Y3phYmFMdWxxK29EMTRxK3Vh?=
 =?utf-8?B?OWorQnMwdENMK1hnVFRpczR5aHNsNEMzYW9SOXJENi9EQjYzNzJQZz09?=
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
X-Exchange-RoutingPolicyChecked: A8zFqysTpEY1smccpCCBlrNbHuY7ZXauxAB5wZwv7U7fuwkp5XmGxiZ1jTBz5+4sanfnXyjm/8//EkiviV2nVSaMGSqU609u837PtM4m0tszD+wyswhNjzuChKhEOWg8M06LBdGhcg5yVstNfuqSbAbNV42GKm1ZX1XoxJQbrvZXrFrYUvJCksX9YmEo8SoCiG+aLo4tgLNDlWdFoG+1vt+Ln6wWIrP+QlWALedGpz24sX0vHbbKs9ZNBbbX1B6GgmkgpzvDfxcgrRStkE5xssLldjwG6LyYbl8ibDNff3FVTOT0A+hidfYYV7cXDmvuh/bmY3b2g3ZY0VsAoZCNtg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b18e5a62-9088-4897-430f-08df5020ab72
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 03:02:15.5435
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: i7q8xU8A25lvfL7aw8scufklFCofWWPkbCf++edU0mwhrMNuPkrzbZk+ARp11kByVvcgJtR19RDGsinhbSc6gA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFC80959CE8
X-OriginatorOrg: intel.com

PiBGcm9tOiBCYW9sdSBMdSA8YmFvbHUubHVAbGludXguaW50ZWwuY29tPg0KPiBTZW50OiBXZWRu
ZXNkYXksIERlY2VtYmVyIDIsIDIwMjYgODoyMyBBTQ0KPiANCj4gT24gMTEvMjcvMjAyNiAzOjU5
IFBNLCBUaWFuLCBLZXZpbiB3cm90ZToNCj4gPj4gRnJvbTogQmFvbHUgTHUgPGJhb2x1Lmx1QGxp
bnV4LmludGVsLmNvbT4NCj4gPj4gU2VudDogV2VkbmVzZGF5LCBOb3ZlbWJlciAyNSwgMjAyNiA0
OjE4IFBNDQo+ID4+DQo+ID4+IE9uIDExLzI1LzIwMjYgMTE6MjkgQU0sIFRpYW4sIEtldmluIHdy
b3RlOg0KPiA+Pj4+IEZyb206IEx1IEJhb2x1IDxiYW9sdS5sdUBsaW51eC5pbnRlbC5jb20+DQo+
ID4+Pj4gU2VudDogVGh1cnNkYXksIE5vdmVtYmVyIDEyLCAyMDI2IDEyOjMxIFBNDQo+ID4+Pj4N
Cj4gPj4+PiBBbiBJbnRlbCBJT01NVSB0aGF0IHN1cHBvcnRzIHRydXN0ZWQgRE1BIChFQ0FQLlRE
WENTKSBwcm92aWRlcyBhDQo+ID4+IHNlY29uZA0KPiA+Pj4+IHNldCBvZiBETUEgdHJhbnNsYXRp
b24gcmVzb3VyY2VzLCBtYW5hZ2VkIGJ5IHRoZSBURFggbW9kdWxlIGFuZA0KPiB1c2VkDQo+ID4+
Pj4gb25seSBmb3IgZGV2aWNlcyBhc3NpZ25lZCB0byBURHMuIEJlZm9yZSB0aGV5IGNhbiBiZSB1
c2VkLCB0aGUgdGR4LWhvc3QNCj4gPj4+PiBkcml2ZXIgaXNzdWVzIFRESC5JT01NVS5TRVRVUCB0
byBwdXQgdGhlIElPTU1VIGludG8gU2VjdXJlIFREWA0KPiA+PiBNb2RlLA0KPiA+Pj4+IGFuZA0K
PiA+Pj4+IGlzc3VlcyBUREguSU9NTVUuQ0xFQVIgdG8gdGFrZSBpdCBvdXQgYWdhaW4uDQo+ID4+
Pj4NCj4gPj4+PiBUaGUgVlQtZCBkcml2ZXIgb3ducyB0aGUgaGFyZHdhcmUgc3RhdGUgdGhlc2Ug
U0VBTUNBTExzIGRlcGVuZCBvbiwNCj4gc28NCj4gPj4+PiBpdCBjaGVja3MgdGhhdCBzdGF0ZSBh
bmQga2VlcHMgaXRzIG93biB1c2Ugb2YgdGhlIElPTU1VIG91dCBvZiB0aGUgVERYDQo+ID4+Pj4g
bW9kdWxlJ3Mgd2F5LiBUaGlzIGlzIGNvb3BlcmF0aW9uLCBub3QgZW5mb3JjZW1lbnQ6IHRoZSBU
RFggbW9kdWxlDQo+ID4+Pj4gcHJvdGVjdHMgdHJ1c3RlZCBETUEgcmVnYXJkbGVzcywgYW5kIGEg
bWlzYmVoYXZpbmcgaG9zdCBjYW4gb25seQ0KPiBjYXVzZQ0KPiA+Pj4+IGZhaWx1cmVzLg0KPiA+
Pj4+DQo+ID4+Pj4gQWRkIGEgcGVyLWRldmljZSBpbnRlcmZhY2Ugc28gdGhhdCBhbiBJT01NVSBp
cyBwdXQgaW50byBTZWN1cmUgVERYDQo+IE1vZGUNCj4gPj4+PiBvbmx5IHdoZW4gYSBkZXZpY2Ug
YmVoaW5kIGl0IG5lZWRzIHRydXN0ZWQgRE1BLiB0ZHgtaG9zdCB0cmFja3MgaG93DQo+ID4+IG1h
bnkNCj4gPj4+PiBkZXZpY2VzIHVzZSBlYWNoIElPTU1VIGFuZCBjYWxscyBpbnRvIHRoZSBWVC1k
IGRyaXZlciBvbmx5IGZvciB0aGUgZmlyc3QNCj4gPj4+PiBhbmQgdGhlIGxhc3Qgb2YgdGhlbToN
Cj4gPj4+Pg0KPiA+Pj4+IC0gZG1hcl90ZHhjX2dldF9wYXJhbXMoKSBsb29rcyB1cCB0aGUgRE1B
UiB1bml0IHRyYW5zbGF0aW5nIHRoZQ0KPiBkZXZpY2UNCj4gPj4+PiAgICAgYW5kIHJldHVybnMg
aXRzIHJlZ2lzdGVyIGJhc2UgYWRkcmVzcywgd2hpY2ggaXMgaG93IHRoZSBURFggbW9kdWxlDQo+
ID4+Pj4gICAgIGlkZW50aWZpZXMgYW4gSU9NTVUsIGFuZCBpdHMgTlVNQSBub2RlLCBzbyB0aGF0
IHRkeC1ob3N0IGNhbg0KPiBhbGxvY2F0ZQ0KPiA+Pj4+ICAgICB0aGUgVERYIG1vZHVsZSdzIG1l
dGFkYXRhIHBhZ2VzIGxvY2FsIHRvIHRoYXQgSU9NTVUuDQo+ID4+Pj4NCj4gPj4+PiAtIGRtYXJf
dGR4Y19hY3F1aXJlKCkgaXMgY2FsbGVkIHJpZ2h0IGJlZm9yZSBUREguSU9NTVUuU0VUVVAuIEl0
DQo+IGNoZWNrcw0KPiA+Pj4+ICAgICB0aGUgcHJlY29uZGl0aW9ucyBUREguSU9NTVUuU0VUVVAg
cmVxdWlyZXMgKERNQSB0cmFuc2xhdGlvbiwNCj4gPj4gcXVldWVkDQo+ID4+Pj4gICAgIGludmFs
aWRhdGlvbiBhbmQgc2NhbGFibGUgbW9kZSBlbmFibGVkKSBhbmQgY29uZmluZXMgdGhlIGhvc3Qg
dG8gdGhlDQo+ID4+Pj4gICAgIGxvd2VyIGhhbGYgb2YgdGhlIGRvbWFpbiBJRCBzcGFjZSwgc2lu
Y2UgdGhlIFREWCBtb2R1bGUgb3ducyB0aGUNCj4gaGFsZg0KPiA+Pj4+ICAgICB3aXRoIHRoZSBN
U0Igc2V0Lg0KPiA+Pj4+DQo+ID4+Pj4gLSBkbWFyX3RkeGNfcmVsZWFzZSgpIHVuZG9lcyBhY3F1
aXJlKCkuIHRkeC1ob3N0IGNhbGxzIGl0IGlmDQo+ID4+Pj4gICAgIFRESC5JT01NVS5TRVRVUCBm
YWlscywgb3IgYWZ0ZXIgVERILklPTU1VLkNMRUFSIHN1Y2NlZWRzIGZvcg0KPiB0aGUNCj4gPj4g
bGFzdA0KPiA+Pj4+ICAgICB1c2VyLiBJZiBUREguSU9NTVUuQ0xFQVIgZmFpbHMsIHRkeC1ob3N0
IGRvZXNuJ3QgY2FsbCBpdCwgc28gdGhlIHVwcGVyDQo+ID4+Pj4gICAgIGhhbGYgb2YgdGhlIGRv
bWFpbiBJRCBzcGFjZSBzdGF5cyByZXNlcnZlZCBmb3IgdGhlIFREWCBtb2R1bGUuDQo+ID4+Pj4N
Cj4gPj4+PiBETUFSIHVuaXRzIGFkdmVydGlzaW5nIEVDQVAuVERYQ1MgYXJlIGV4Y2x1ZGVkIGZy
b20gRE1BUiBob3RwbHVnLg0KPiBObw0KPiA+Pj4+IHBsYXRmb3JtIGN1cnJlbnRseSBzdXBwb3J0
cyBib3RoIHRydXN0ZWQgRE1BIGFuZCBETUFSIGhvdHBsdWcsIHNvDQo+IHRoYXQNCj4gPj4+PiBm
bG93IGNhbid0IGJlIHZhbGlkYXRlZCBvbiBoYXJkd2FyZS4gSG90LXJlbW92aW5nIHN1Y2ggYSB1
bml0IGlzIGFsc28NCj4gPj4+PiB1bnNhZmUsIGJlY2F1c2UgdGR4LWhvc3QgbWF5IGhvbGQgYSBy
ZWZlcmVuY2UgdG8gaXQgYW5kIHRoZSBURFgNCj4gbW9kdWxlDQo+ID4+Pj4gbWF5IG93biBpdHMg
dHJ1c3RlZCBETUEgcmVzb3VyY2VzLiBUaGlzIGFsc28ga2VlcHMgdGhlIHVuaXQgaGFuZGxlDQo+
ID4+Pj4gcmV0dXJuZWQgYnkgZG1hcl90ZHhjX2dldF9wYXJhbXMoKSB2YWxpZCBmb3IgdGhlIGxp
ZmV0aW1lIG9mIHRoZQ0KPiBzeXN0ZW0uDQo+ID4+Pg0KPiA+Pj4gSGVyZSB3ZSB1c2VkIG11bHRp
cGxlIHRlcm1zIChJbnRlbCBJT01NVSwgVlQtZCwgRE1BUikgdG8gdGFsayBhYm91dA0KPiA+Pj4g
YSBzYW1lIHRoaW5nLiBJbnRlbCBJT01NVSBhbmQgVlQtZCBhcmUgaW50ZXJjaGFuZ2VhYmxlLCBj
b21tb25seQ0KPiB1c2VkDQo+ID4+PiBpbiBtYW55IHBsYWNlcy4gQnV0IERNQVIgaXMgbW9yZSBh
IHRlcm0gaW4gQUNQSSBzdHJ1Y3R1cmUuIEJldHRlciBhdm9pZA0KPiA+Pj4gaXQgaW4gZGVzY3Jp
cHRpb24sIGVzcGVjaWFsbHkgaW4gZXhwb3J0ZWQgaW50ZXJmYWNlIG5hbWVzLg0KPiA+Pg0KPiA+
PiBJbnRlbCBJT01NVSBhbmQgVlQtZCByZWZlciB0byB0aGUgaGFyZHdhcmUgdGhhdCB0aGUgaW50
ZWwtaW9tbXUgZHJpdmVyDQo+ID4+IGRyaXZlcy4gRE1BUiBpcyB0aGUgQUNQSSBETUEgcmVtYXBw
aW5nIHRhYmxlLCBhbmQgdGhlIHRlcm0gaXMNCj4gc29tZXRpbWVzDQo+ID4+IHVzZWQgZm9yIHRo
ZSByZW1hcHBpbmcgaGFyZHdhcmUgdW5pdHMgaXQgZGVzY3JpYmVzLg0KPiA+DQo+ID4gaW50ZXJu
YWxseSBvaywgYnV0IGV4dGVybmFsbHkgaXQganVzdCBhZGRzIHVubmVjZXNzYXJ5IGNvbmZ1c2lv
bi4NCj4gDQo+IEFncmVlZC4NCj4gDQo+ID4NCj4gPj4NCj4gPj4gVGhlIGludGVyZmFjZSBoZXJl
IGlzIG5vdCBhbiBpbnRlbC1pb21tdSBkcml2ZXIgaW50ZXJmYWNlLCBzaW5jZSB0aG9zZQ0KPiA+
PiBzaG91bGQgYWxsIGdvIHRocm91Z2ggdGhlIGlvbW11IGNvcmUuIEl0J3MgZXhwb3J0ZWQgZnJv
bSB0aGUgQUNQSS9ETUFSDQo+ID4+IGxheWVyIGluc3RlYWQsIHNvIGRtYXJfdGR4Xyogc2VlbXMg
dGhlIG1vcmUgZml0dGluZyBuYW1lLg0KPiA+DQo+ID4gaXQncyBhbiBpbnRlcmZhY2Ugd2hpY2gg
aW50ZWwtaW9tbXUgZHJpdmVyIHByb3ZpZGVzIHRvIHRoZSB0c20gZHJpdmVyLg0KPiA+DQo+ID4g
aXQncyBleHBvcnRlZCBmcm9tIGRtYXIgbGF5ZXIgYmVjYXVzZSB5b3UgY2hvc2UgdG8gcHV0IGl0
IGluIGRtYXIuYywgYnV0DQo+ID4gcmVhbGx5IHRoZSBsb2dpYyB0aGVyZSBpcyBhYm91dCB0aGUg
Z2VuZXJhbCBpb21tdSBvYmplY3QgaXRzZWxmIGF0IHJ1bnRpbWUuDQo+IA0KPiBJdCBhcHBlYXJz
IG5vdCBvbmx5IGZvciB0aGUgaW50ZWwtaW9tbXUgZHJpdmVyOyBpdCBhbHNvIGFmZmVjdHMgdGhl
DQo+IGludGVycnVwdCByZW1hcHBpbmcgY29kZSwgd2hlcmUgdGhlIEdDTUQgcmVnaXN0ZXIgaXMg
YWxzbyB1c2VkIHRvDQo+IGNvbnRyb2wgaW50ZXJydXB0IHJlbWFwcGluZy4gQ3VycmVudGx5LCBk
bWFyLCBpb21tdSBhbmQgaW50ZXJydXB0DQo+IHJlbWFwcGluZyBhcmUgc29tZXdoYXQgY291cGxl
ZCBpbiB0aGUgVlQtZCBpbXBsZW1lbnRhdGlvbiwgYnV0IGlkZWFsbHkNCj4gdGhleSBzaG91bGQg
YmUgaW5kZXBlbmRlbnQuDQo+IA0KDQp5ZXMgYnV0IHRoZSBtYWpvcml0eSBwYXJ0IGlzIHN0aWxs
IGFib3V0IHRoZSBpb21tdSBpdHNlbGYuDQo=
