Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797907795;
	b=H2rLOfcVq6BTS7gsLpa7bN9HeNNiCZOr0CfJDWLmFPTeWnk1xrfwckpJtP9yDC0ZgQq9
	 5HrJF/JmdKdc0Dhf6WoPczM0VPaSj3s3eZT8NMknurRhovuPbFXdUhU4GQXK06awjMUEz
	 MevMnaXt4DMxo2V6OJ3/OX5EOjdGv8KGzOn2dU6paMIo5eFEwiP5/sjH9s0xUJHR13JM5
	 jC+dBzQuBCxfkJEDVJZhY5MBX4RnbKu3UxUM0p67tuO4kgQu2xnTAGQMyie/um5FFvPwE
	 7WMjGNqtoCKU829t4awPu1eN0FHb2iLXxJ4oQBu0ozSMWkH8R3G9gWpoXRyv8hMHWSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907795;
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
	bh=QkOYhQplM0e9i/oL6JpUOurmLao8mUN7+GPuZ5gCBRM=;
	b=NLfOjXErWLdm+la/U/5PCtnH1hxHl0KLWrCtXTpyyXXa4VzolksMeu+aL4iPW/cxcWiA
	 yBerkylYMIsHOV8BGj8T6PmBiuN0mtz/R/xPLns/5CjZnv+J+YY3mOBR6y/GjRffYbCA6
	 lDYAmPzemonqB4dgd2pq2Rh4d1HUduVhg/CnbYW9AmsWFqqiaL1/J7I1r5agEWIu8MWRH
	 IIpz3OIPJ9yAu4PoRVVCo+144yLnGbDkEa9W5vWzA9vm6KfTuXBWg7uCVo9v/SWkBfXyE
	 QUqvL/TH4C59bx1dzW2REWu18NnLYlAEr+uuduwjr9iHsl4Kk7wU2ccudfmO4XS8tew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M0VCNVMx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA95B606A333;
	Tue, 22 Dec 2026 02:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA95B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M0VCNVMx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797907795; x=1829443795;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=QkOYhQplM0e9i/oL6JpUOurmLao8mUN7+GPuZ5gCBRM=;
  b=M0VCNVMxIvM9g0ywLJa1qxcyo6uQV3mUXg8t8fRk5UXXh/a4nwiRaKuC
   HqWlb2kCZB0RrPsyLVRcLzTNMnZF1fXXmN3h27v3LgwW+FfYZf8lqJSzN
   8Y0dVZaqCZI8bok2nCJZwaldNcuEMVPyYmvGhAMFnRvxi+ARN41P9KUNt
   gwsMhbal3BEjMjqWFvbOIEtVKD7JKIR/fD0FIeAFsQisRwi+2bAKjYdLX
   KXLStq68XudAh55VTEc9G9lByLYvvwTxaMv6q4CLG+X+itksdoaHZlBa8
   aEgIQ3wCempa5lhzCrQ5gzG0mr/XW7ZAZJMLIn1VLcATmvFJVcax2UQ7K
   Q==;
X-CSE-ConnectionGUID: SNPd5N5ITHGFTd2R11g8cQ==
X-CSE-MsgGUID: 6EZ+GN/7SZ+ZOceXsxXo1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6609337"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6609337"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:49:54 -0800
X-CSE-ConnectionGUID: dzHFyAfmRsGTqMpo8a6N6A==
X-CSE-MsgGUID: e/wsalAARheDAsLtXMvfvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18966144"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:49:54 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 18:49:53 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 18:49:52 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 18:49:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h/DongT9p//DjpNbDeQSvgdv3Kys0JeIVNu4FLiBRGmzwI6U9VImu/Pby6oyjFVyKhkFJ/ZCt/Fy3wIE3/GCU18o4rWCVnXjaWZXj+74+yG2ARg4171WW1cr+zoIanlFSNWPaojcCy0j+SNe42FURYM/KDKWTFWPnxDi0rpUgF1CblmvESuTVZ8NZJh2yCpiCSPGPq810tMAHBi+yxGkK5N57Qhbi36WkhOzc1fPrd4bnJT6xETr5Vf9nq016ldE5eUaFx71rqg6v03ftNmWNr3oDz9yH5bbK2hI696wAqk7YS1JzI4rRPTWlWFa7Kl68C3Pfx1cA1g3qIbA/mvkHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QkOYhQplM0e9i/oL6JpUOurmLao8mUN7+GPuZ5gCBRM=;
 b=nGU60o5/pfFH+4apgFgLtdml7R7fnhcUl4ptdgzNc57l8EADQ7w/p79lDxA4sWV8B1A6Fmyxz0ZfmNPcXPm+F0/h3dwYw7KuKUFR6glpXtBKoD9bNQfAk24v/USPz5IavjslL4hHlnlSuw66I9+2YFVGWoov3dXHqlz94NfQ/ngCANp8Wgvl1Z89QkrUplSZfTaz3eoCVpmqYdK1+60xfl3Gygz6JGwV6r7rVV6Tkx1wyg2KMKwIgUQsXphSdgoeQe1EjVPu1YFk9S3tu6wKRJmBGljPidFbINlk/M8mvb906fgQ0fW9a7hoJpJda8kNOT0e1+PjqoLXcPQKL618eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by LV4PR11MB9516.namprd11.prod.outlook.com (2603:10b6:408:2dd::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 02:49:49 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 02:49:49 +0000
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
Subject: RE: [PATCH v4 0/6] coco/tdx-host: Introduce trusted DMA
 initialization support
Thread-Topic: [PATCH v4 0/6] coco/tdx-host: Introduce trusted DMA
 initialization support
Thread-Index: AQHdie8fRqBwFIQXQ0O39raFmR+YpbdoZy/Q
Date: Tue, 22 Dec 2026 02:49:49 +0000
Message-ID: <CO1PR11MB4835F27145693782DA1458638C58A@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
In-Reply-To: <20261212035940.504658-1-baolu.lu@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|LV4PR11MB9516:EE_
x-ms-office365-filtering-correlation-id: e04bdc63-e72d-4772-6f3e-08df5fd63f01
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|6133799003|10067099003|18002099003|22082099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|5023799004|11063799006|56012099006|261102123227099003|38070700021;
x-microsoft-antispam-message-info: qmsbQtEfTIZVssE3tlWyENoIKQzC7GxVPROkr/ceolXMy45CodU7CWlMgPLMYHgCF9Ofmj07I34FjU7OdUrPVAdWxkDSc9KJ+Ow5jTUHoJXf9B9eMgtpiS64dB7e8rr5FNEG0bYq9uXM1tDa/2BkiWTlnQ9lAp/XTaj/62cX8eKfVmgSeNceautdvQMUSpLZAxeziTC2QVvJxh8f4rCRB3qgWffYIr9WD6SVjIF77pA72NCo592ffw+fs5PqlEXkS7dkcaxup/owznWI5BWRxzLSi2O/mDf3wgFbuBpvuZj2hxIXOKFz38a7VPlXaHUSqRl0E3TSfzN/UFfevC8jzkc6IbwkLCfinvj0GxsBDqFL/n3FRZUKrsUj3Z3/+rNkNHlDfk7/bAFICTGNyhICM3c+AqO2BQCCbSclxIqyDlU7i4fZ9+WkXGTJlxsErCEInwrtvJxzqfbljd/lW2E0T/kLXAaGE2z7O2Pd0gIS+ck7SakC4NhyXlPp7w+NjnrqcTATcwLVHOMcoljJ3wLJTD2qzwEpuWBuryqBG1qFu1Mx8wbtuwK3pDpUz7Rty/hr9uiFtuAxVBOVfrAe/GPt7uBv+C72dxUP+REnGahadmKOqZYoTpl1yaJMr5/VoDSvIENVWtUDbConU+2g3w22eAQ2NtDzZUibQYjZ5gfO/u+CR4LP7VvsvwG9a90jJm2UOf5UowU83jQMRlL8MHt4uBWyFJUIhPnywPeYCv220fs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(6133799003)(10067099003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(5023799004)(11063799006)(56012099006)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?5ajOIwvp2BdW0Ht0VVEJKz2OWpDeVRFE+I1XNqEQsHv9Zl1RpjE+Q6lGFKPQ?=
 =?us-ascii?Q?/OEl8MTY+FL9+L7OfAjnfNbPmIUsJQJiZMyu59Crz1UAEBtmapVEY74wfawh?=
 =?us-ascii?Q?ykudZDAFpWA4hQ4WUkuVSN5RTcIF+R088wbkP/zRL/+6vvUwv7eXobgLTcda?=
 =?us-ascii?Q?k+TQ2S2GTrp+KI/MouzzYWvqd3ao3mQu6iTv/AbXke/2rOkzJhLG8ONwAGdI?=
 =?us-ascii?Q?LcebhkBFtccWZ63ALX9kwrFG+q2iFHMhkkC2gp+b8Jvb2XmOh2crb05Yqbnf?=
 =?us-ascii?Q?dEflKhy3QC9yusacg2qq+L27QjtwTg82qauaYM89jBO4m7H38pdINpD0NfqH?=
 =?us-ascii?Q?rsdjoij4v6Zc3QiWWzlFbWWFa4HkFkNb9YZDuW7M+s6wGoeoAk/tPTOrjALo?=
 =?us-ascii?Q?cqbWwGa30GAbgWbcEGlPVbS3AWwGiJcvdQxTpRh4cndGOHXvoRUijpdsd73k?=
 =?us-ascii?Q?lxNDZcq635+YNb/TQRiopSlu+IvCezylENh3P02XtAJwMQVgBvJMEs6uJzzM?=
 =?us-ascii?Q?wdRSc5pUsxSTmfPUlPIFu1Q6PMCbqXVU7qHDD7EJbzQAltlsM96Y1kGZijKw?=
 =?us-ascii?Q?0iUkM5O3H7owZnGiXWBOSZHMH6Rh4+wLzqFqVjWnLEsQ1q2kfJWC740wodjS?=
 =?us-ascii?Q?Ub0G+mfJZKu/eTAHbcdcH6TD+a0OFgMPXaUAwNtGuALo3Q8G+Wi1HKiKGrQ+?=
 =?us-ascii?Q?3QTHTnhihZ6CnjgitW3GmiyaG0SbYc9KIIUBnmt6VfzRXl/kgn2Q0I8Iur9o?=
 =?us-ascii?Q?bfRCzihboAwN15bcFCS7n6flLqrrLjpQOtUsb4mI/gbGpUagVe1dYZMe0KHq?=
 =?us-ascii?Q?FOvSKQDHiB+rJIbnEVzZUtTEZ08A5ytLMIUiq2woLw1CgbmvdFAstPil3ODL?=
 =?us-ascii?Q?duIM5rb9+tZidgFCmfCTyHuXMtz24681VTyt1vZaIs0pG6915kWILYCNfQt2?=
 =?us-ascii?Q?nutaGvDqxQ48Ksg6eICgyEdOCCSjgQRYeBRon7MYWFUBrDhFQpVHrwfTuSDz?=
 =?us-ascii?Q?z9Jl6AS7ObSveMCKQKmLvO5zydsewFl1IqZ8uVpmBfC3Kh96qDZdOFl8uBZ1?=
 =?us-ascii?Q?YO0/sdxYaJiE+ruGS0y9cZxc5lEbJb7erU6EHnkALgAzQHELot2arkc3nBBm?=
 =?us-ascii?Q?L4L2oBFlnWdybe2uEgg5e714u3hb3uS6NqZfy/QnXFwm0cDS+IYUDBK2BRKu?=
 =?us-ascii?Q?19blMWqfrvN2gyv96tAFSjkaWURwj5oaNzwp775bIn2rRQKBLBO6G8jCnFiY?=
 =?us-ascii?Q?imstOpx9tfvE9ZCrLfc4cafbQO4BziG2lDVM8vf36QOdZq3jAMVEL/hfYrBA?=
 =?us-ascii?Q?eJknNs/GQ1yWdMudjhl4fVYmgiAdC/zzFbez4Z7tIm8itmkYmRFbf7Bswq1q?=
 =?us-ascii?Q?MpJB6Lj03hQo761v7Vepm4/nGzmq/RHFlHoNfG3Lkj/rzexlJzWlufXWFZwS?=
 =?us-ascii?Q?DL5WKYDXK+FNqNHLeTrVTqX2pRnBcdwO495dfoACqcOUjUh476TUwD/ZeO96?=
 =?us-ascii?Q?dWIa+E1hHdKqWSGEXYPv/aOxqAJM1ZzuKJ+OtM7xpNSAe2rCIhyqcoZlkQfN?=
 =?us-ascii?Q?N1sQU15u8Ws3QhohAwtI9T31gkYCSX2jQkhdnew6n/u4gWt27f4zqoRwtDWA?=
 =?us-ascii?Q?/U/+DzIAcmJBkMveh4NH0UivhPmAYEqJ1t5l3KQJsIm3ICWNmlxM67uGXAd9?=
 =?us-ascii?Q?7Ots0PAR8FR/p+y2YLu59ECqwmnGjULeT9KyixrpahXUEhte02Z+BgP583Gs?=
 =?us-ascii?Q?id/UPDF/nw=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: Ubgwf2/O3ZSyxTJgmKQBRaZSJSNzeMfyvCoNZ8bTJYTm88d2VKsGEH5apHujNokRmYk/lSVdxE87UYmajX3wFeIlUq2k6/qU+kDM7MFQWyFDXRr5n9pLMToDxQEh4vSQFaa50OZ2K9GkppektigUXMUXjfhicp0cCWKLKI9sWtjeuGsTg18BmrpO10RVLJnU7gKpPW6oM+adZ3QWR9I+weiwvlGrNzIrVQ7xSP1NV7OKzSoytqLHnVXTSydXw6UdmAgd/Pv564R/4VDTrtaBqDyi7cFBEoX2XlTAoltjBfSmTYCQX1lM76k3fieOV90ctt4scB4XY60MtKaCF8AlYQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e04bdc63-e72d-4772-6f3e-08df5fd63f01
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 02:49:49.4265
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: xgrMW/4xzYY4yqT2EPKSghrc0KzwZnv+SqJKRMo3Pd5y89z26mawMz/opt264BnpzgLajzOxTwtgY1ajLJR23Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV4PR11MB9516
X-OriginatorOrg: intel.com

> From: Lu Baolu <baolu.lu@linux.intel.com>
> Sent: Saturday, December 12, 2026 12:00 PM
>=20
[...]
> TDX mode also prepares the IOMMU for trusted DMA. As described in the
> TDX Connect architecture specification [2], VT-d provides:
>=20
>   1) A trusted DMA translation root table
>      - A second root-table address register restricted to SEAM SAI.
>      - The TDX module programs it with the root of the trusted DMA
>        translation tables.
>=20
>   2) A trusted invalidation queue
>      - A second invalidation-queue address register and dedicated
>        head/tail registers, restricted to SEAM SAI.
>=20
>   3) IOTLB / DID isolation
>      - The TDX module owns the half of the domain ID space with the
>        MSB set. The host is confined to the lower half.

No need to talk about 1) and 2) as they are not touched by any code
in this series. and nobody knows what SEAM SAI is.

let's just focus on the content necessary to help explain this series.

>=20
> The intended TSM connect path initializes the I/O stack on the first
> device connect behind an IOMMU. It then stays in TDX mode until TSM
> teardown, avoiding repeated setup and clear operations on reconnect.
>=20
> While an IOMMU is acquired for TDX, the VT-d driver confines host domain
> IDs to the lower half and blocks writes to its global command (GCMD)
> and enhanced command (ECMD) interfaces. TDX guest and device flows will
> be addressed in later series.

details like this can be left to the individual patches. otherwise there ar=
e
too many knowledge points to be digested in the cover letter. this can
just stay as a high level description about restricting the host accessing
to certain registers when the IOMMU is put in the TDX mode.

>=20
> Known limitations
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

it'd be good to split below into real limitations (due to architecture)
and TODO items. Now they are mixed together.

>=20
> - TDISP connect operations are not fully implemented yet. TSM registratio=
n
> is
>   currently disabled.
>=20
> - TDX TDISP is not supported when Dynamic PAMT is enabled.
>=20
> - DMAR hotplug of TDXCS-capable IOMMUs is not supported.
>=20
> - tdx-host now depends on CONFIG_PCI and CONFIG_INTEL_IOMMU.
> Disabling either
>   also disables its existing version reporting and runtime update service=
s.
>=20
> - The VT-d syscore suspend guard does not cover hibernation-only
>   configurations (e.g., CONFIG_SUSPEND=3Dn, CONFIG_HIBERNATION=3Dy).
> Addressing
>   this in a separate thread is planned.
>=20
> - A failed TDH.SYS.DISABLE may leave an IOMMU in TDX mode, causing a
> kernel
>   panic during shutdown. Refining the IOMMU shutdown path in a separate
>   thread is planned.
>=20
> - Dropping VT-d PMU counters with inconsistent capabilities leaks their
>   capability arrays. A separate fix patch is planned.
>=20
> - VT-d PMU overflow status may remain pending after unregistration. A
>   separate patch clears this before the PMU is re-registered.
>=20
> - According to section 2.5 of the Intel TDX Connect Architecture Specific=
ation,
>   certain PCIe Root Port and Root Complex registers are also locked by
>   TDH.IOMMU.SETUP. Addressing this in a separate thread is planned.
>=20
