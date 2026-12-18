Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579756;
	b=XjRxHb3MppP0PCHFXDuqtsK9SOUX+tI+mqoBO6E8gjr4BJ+0APa++EnBc884Fr0zAZQ3
	 VxT6pkmS3t6WOjgaZDDbhg2pRRmHzaXfvuKZv33EfD9hKYelCpo6WMY38ur0i2EadWM/T
	 IUeO4ier1vLJaqlc99pbSCxDRIB8OsbjEpcHShpbJKHS0HSGCstU59E4dI2TdTADWvxwF
	 ziT22U52PduOghq3qMJOwu10Qjbye3W4iHfccATNBE4pxOQFIAW6kuFkrSyvc2faIuNdb
	 dhfMTXldlyKvyOI1dkolisEB5RWrh10iJoomdQWm1kzo9s7/baaIvi8xzvUPOD6o4lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579756;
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
	bh=ZYYhCjyuk20KGo6xjfoc8KvBwK2Ie2km4xjM2Q3rGeI=;
	b=y4FNr/dLwCVMqkg090FZweAQzSLWZ/kjyaAd7LRkzpBXiBfIEElmBaGC2fAVxNJCz00K
	 4yBwdaIctEfdlDDIosyDIg2pRIuLCiBuQD36rkMHd9R4vszHA5uVaBYBcFaRfzJwSDfi1
	 6fL6053s/zZnpfGeLXILdIXrHY1aH/YEOdAVVXI5jsykRgv4SvdKz+zC4nKQevNdo7X7/
	 NAlRa2wro2fKtUhDN8zpns7FL4gI8eqoVjP7c5kwBxdM17oDSk3g9A53X7fNgFCK3H1rg
	 RH/+QJDyeM+N7Zv+oLPlL6xuspZgtm7WkZ9DwgGpuIemFyUyEG06xzgFKEy8D54lIcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="c/GN75+i";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16E01606A32F;
	Fri, 18 Dec 2026 07:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16E01606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c/GN75+i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797579756; x=1829115756;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ZYYhCjyuk20KGo6xjfoc8KvBwK2Ie2km4xjM2Q3rGeI=;
  b=c/GN75+iPt+9K+edQ5JPHyPFhjqQiPjppAzvlj0Dvp+V2kmsbgmfhk4z
   ErhT5QV90HGYrWUVZb7RE7AFtgcZe6dqh6mGFCWxZTYPS2PHS4jMxahdn
   fMrFGjkEi9c+jlr68MUCfWOiHaDWSEe6bRNmbCPmvVdZ5UaT6ut71T8he
   eGWxkblWZMPqgrnlneuqVWK8Y/IJktTb3QFVDGAUb00ulr0/NhDG1HehM
   O+lPVn0QOoo49aNiJ7x2KH7VbtXpFvzH8IuODg+uY4ZDfiPzm+IATfs9c
   pbk3VoPSR/KnZ2R9n/qgQgGR72ssyL9HVTyVsTg8VsBrdhYZ2YufCa/AW
   g==;
X-CSE-ConnectionGUID: F7LyAxwDRRe9tjl0fV5SVw==
X-CSE-MsgGUID: RIsmKmvFQ4G5jufujne9Kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6648723"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6648723"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:42:35 -0800
X-CSE-ConnectionGUID: Vk8dBro9QrCm0PNhTPXllw==
X-CSE-MsgGUID: XqBBCjJ6S2aNTWIOWDejmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9454693"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:42:35 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:42:34 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 23:42:34 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.71) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:42:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sh2Bc9P9vFrnxYd2NmDqQDOPqiTTMlfHc1EoKtrXc92OnuP1/op3l2sGuUgJAE6adQEqAbb+UWB03ZPfSOJCBuoPATU9tnSosbX9LyhHGIh/3GCwNSzYR+hOBGnkn6+0EuzKHJxM+r9Xnyc+hNQ3fWDUuQsnrFAyWkNOeIBnoX+8pUhPOX2dCbnBj+Mov7lzhy2z7x8EiS+UEis0CJxTYPS2w79cvcZy1xLxhaKT0W7XVLhABycOfvmx8QomTebfdVNqy3fEyrPXdRrlju2+OAiH80IR6XmUs5OElVcZHMArvoXbtU0YpzL0PZWcMfqwDDqBORT99ybLpGstDuo1Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZYYhCjyuk20KGo6xjfoc8KvBwK2Ie2km4xjM2Q3rGeI=;
 b=XaKPe+T99c98R55QyP1YjOaPI3fyH9KIXBdx54PsE+T5xTZ/WPYY0yoDan1wHj+GZXOFtT8E0RJzddvF+LkNirOdPQ8z/0XYWWhCjQLu2Nd7jCWuX4ULuwsOdZmhc27ZEKUjGygBMjFk8flBrYjt1hzc7c9YsZhDdr/ste+RsmKY+lyPAIS8FgLTQ0gyhTQj93udthwxni/6LgSokCxXfc9PWZTCT7jFnK4IcyapVw/Nq/ovv2RDZ5O9e627mRU+RzR2cWqCKA55Kg1WCNAzatvDauAiuwBhKicQwopfxxtGpIxglmI9WPDB2Ayb4Vw35PAOP0WrwGUP1CMDVqLKkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB4844.namprd11.prod.outlook.com (2603:10b6:806:f9::6)
 by CO1PR11MB4867.namprd11.prod.outlook.com (2603:10b6:303:9a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 07:42:31 +0000
Received: from SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb]) by SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 07:42:31 +0000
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
Subject: RE: [PATCH v4 2/6] iommu/vt-d: Block GCMD and ECMD writes while
 acquired for TDX mode
Thread-Topic: [PATCH v4 2/6] iommu/vt-d: Block GCMD and ECMD writes while
 acquired for TDX mode
Thread-Index: AQHdifA/yP1er0lzO02+ets4G+YqnLdicSLQ
Date: Fri, 18 Dec 2026 07:42:31 +0000
Message-ID: <SA2PR11MB48440989E5BC99CC756177D08C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-3-baolu.lu@linux.intel.com>
In-Reply-To: <20261212035940.504658-3-baolu.lu@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB4844:EE_|CO1PR11MB4867:EE_
x-ms-office365-filtering-correlation-id: 1cae3d58-36b4-49b0-ed02-08df5cda793e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|38070700021|10067099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|56012099006|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: 97aZzjJECJjhmSb3R8U3exoegh4fs85X8Kg650KEe/LMOveUReMbyHMX32TViLg8JxGFCejokW2710Y5FIk1JS1TB9HtyXnFqK3LuNUi9EbvV86oXEbx/H4qPJcTN1N5Mcjoit1UZg4L+R1ZZEwN8dbM9g7xM7kbB6+IAW2usB/pPPPqC8OZsjpvRZwfg7UeHZBrdL3sBnU7XhsdBNrx2ICnGqO5VTZbUbkAq+vwBeDMLYRz98J4tcNJcqY9kBBJnjVOCSz91cM9EXK1oai40e2OsbPvu4zD/3VMrfJR6UroC2RCmqoTYiEAecwWFxOo3tKnKppWRLxIqRWy4HRwA1v+ZaeTg9fLOYgglm5WR65ksdAYeuUcWXwlNJI9YZwVamPM3CHi/vWzwcdyPoHhRvNmHGu1Xl2m9f1WZ5z+FqpsinCAXu56vHGJNzt2sE3geWb0MS4crnvpNELF1phMsKFzx5301uWF8/GG1dSux9VM5SoAP+VKzj8Xj+7rb6ByLn50Xq1uCxmNYAVZsVN9EFnEdCmB5naLTWlCasOFDGzo6TV7B8AaxP05goXPw7/N0ndLUa9VTHRR0qRLcpxgM75YzV1nhunAlIBeIa2PgambRDLu8GqlFdNX3jQD597pTfZJZhPkrN+bf28iEPxsE7VyCh9OUMIow+3nkR4S85CPVrdLYpXA8ew/Dt0nlz+aojoQEa9tMFXv8Q0MSWGe47OLyZ1ZrFVPMO8DaQ4oClo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB4844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?RHrO0ohfB21YTJn1RjdN1BdRzg5w0WixXbGLp3LGF6XH3BuCHx4icfWWUAxA?=
 =?us-ascii?Q?FkWI6kjVdbpv0bRB0hZeVF1YOa8eBbmPoLasMRvIH3m2lD+81JTILTisahxQ?=
 =?us-ascii?Q?aKrZqZwHGc6Kb0X2vGjIfVh0MSbQxdwHi4FRnglt80ob3LUEHNpL4kEKYQzI?=
 =?us-ascii?Q?mc3nfDJLaT7dPf5up6goSnTa6q6VyknDlG/nbJgjCdgcgXgkXoodOJbhPfzk?=
 =?us-ascii?Q?bL8vmdqibN0PL766ZqPagiV7U/P5U317eAVxaA5cPpIoJ88uxMZhtBtC3uWU?=
 =?us-ascii?Q?BPIhTO6F4CFSi/K9OqKiXisADR8JAeB9AMHPvX01ouc+uPQ5g3hxmS+NWot0?=
 =?us-ascii?Q?FHXfTIJpDBz7FZrQ68KZU3vj/014dmnB345xmbLa1mWI3OXHolADI1l5UEqo?=
 =?us-ascii?Q?9K50+Pir1IX5ZX6gBkcXPZzFFYILQintmrXeyq9fpFxHKC3gpDYE7kIA2fBv?=
 =?us-ascii?Q?XqXkhJwc6Br2wNVOldI4VlY4wox9j42iY66PdlQglNw/YE+jd5Llxcpl4jgQ?=
 =?us-ascii?Q?fdoj94GSLAmO91p5/zB/BBLF2+nQDEA2v+gEWfK4QAMjtKeDIrqMnWAlXTE0?=
 =?us-ascii?Q?duSFwOHq7H/VZEPmdpv3ITYIPvsv6N3Xlr1NkqZSaHPflyibz7A65uUR8gU+?=
 =?us-ascii?Q?8qGJOFp4TvY+luorCbevAeLZ7XUVg5pgWe9U7XUWyqvzajIQDYQ6TQYbv4L4?=
 =?us-ascii?Q?/MF6CXUyT1WJXK0GD6nDJnflv7JHd8hid6fSyAt580HO2gJoGEwPO+qQymKb?=
 =?us-ascii?Q?FbtWY2b7cD/1r+W3RZpAgNwHLIHgcBAuGLaA3CISLI9PKu7Bsz5wcWa90l9j?=
 =?us-ascii?Q?vd65VM6OS396ZLv6sDuH3jKbiA7/susYzudZaZVJ0y9o/QcxtYUHJbbwDDjI?=
 =?us-ascii?Q?npD1LftedGi4dfTnJfp7peg0dcD4no162kNui9WZRRE4VIcnUDNHhVwdLVEc?=
 =?us-ascii?Q?9fW8MJlW5FIO5fZnzOiCeNllKl0R1zCrmZzx9A1ggP7/jBL84SVa5tftq6L9?=
 =?us-ascii?Q?0mc9ESxwKLp81JJrNHu9znOP92kZQN0bubkZ2WRXidkGpP62jIZX1x7E0PSq?=
 =?us-ascii?Q?n/r8GLk/b0OJblX/ei5gVtwtQpA486nN7URdPzhy2wPFdT+jnHi8EEK3Imrt?=
 =?us-ascii?Q?OM4Vq/cS0zmESQ8zmyR21ETpIKLA+h09Fw31LTOEqvsvZbj/cjVCUQ91Iv5u?=
 =?us-ascii?Q?N9dBoc+M/Ww0hxlGTRaPzs5CPxrzeL51q823SeWAtTcJ6OGomrx2Iz/UPtdg?=
 =?us-ascii?Q?M/xe73BkCGB7ZlXeCZEJyMXqQpz/WvowDFok0l/5UejALze/n/eEeIs9IKyW?=
 =?us-ascii?Q?386dh1xGPuOUDP5G875VEvniz3OqkwBcgIBVBdyROTfJgV0Ksc2626IbngUm?=
 =?us-ascii?Q?mKarnrIXInKJ8OOggieW7kXCVZC//O+DbxryncIyUiflc4QNxmIXiAuwTtcz?=
 =?us-ascii?Q?mC+BwPpJBhtfpfNrNuMRE5QbSw/oxcFaWVakkD3KEwy9AbYVUlb3UmaD86Lm?=
 =?us-ascii?Q?HmCRpsirT4JBpvJ5utDYhYfCk0KAlgqbli48EIcI4oeY2AMyqiRcCysICE9E?=
 =?us-ascii?Q?DZOTVqnsgb0yaCx9Q7UCPpLwGHdWJlfZGWglN+eszixYy/OkwkHIlOKWPTLw?=
 =?us-ascii?Q?F0XInfeb3b0/bdqDkZGEZ7jR5GmMFJJEMu8omZVAZbnfS0r7VCrghddUgSai?=
 =?us-ascii?Q?XlGhJYRBiO1iOIYSh000tpBhLTWxsK1/I8oUMbi6eWpQ8KflHkZV0FEcmPeX?=
 =?us-ascii?Q?c/xFT6JyYQ=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: gd94Z/XkOFSqJTCnimebuS0c+gDxKSKlEMtQ11LOyuO4/bhoBqFINVT/w1Ti9/R0b1H64xSkdxRgLBlcO7R9jzTyBAGAwWQ8sXnAtfXjOfJMuYQ4D2uISaK3/SLWSJjllsd7G5At3z5nQuG4uuALu1q0BZ2sHlVzDRJgpui0fyoQCErwniKToAHd92JnyU96ITfL+VWbKdj7OSluSAOjZtINhSezZSO/2Ph1tWCjtzq9Z22tvUodf+OCg5H4oTzbhCUNZhaw3Bgu+Z51OwOWiiH0TTL/467vSfKX7rEpENhrF+LNX+gNq+Y4vF1wq/HLAWzP1NWFAo7z9jslSPSNDw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1cae3d58-36b4-49b0-ed02-08df5cda793e
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 07:42:31.5551
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bXxacgKhcF22t13fwYxcz99c3vThinkTJFTsa1+cHTj3VE889jsNpIFpW8jllQkOf0qSHP+iM0GPEmCu7FNM9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4867
X-OriginatorOrg: intel.com

> From: Lu Baolu <baolu.lu@linux.intel.com>
> Sent: Saturday, December 12, 2026 12:00 PM
> Subject: [PATCH v4 2/6] iommu/vt-d: Block GCMD and ECMD writes while
> acquired for TDX mode

"Block certain host-side operations in TDX mode"

>=20
> Once an IOMMU is in TDX mode, hardware ignores host writes to GCMD and
> ECMD, so waiting for command completion would hang. Block GCMD and
> ECMD
> writes while an IOMMU is acquired for TDX mode.

let's list all locked registers then explain why some need special treatmen=
t
while others don't.

>=20
> Use register_lock to serialize GCMD/ECMD writes with tdx_acquired state
> changes, blocking GCMD writes whenever tdx_acquired is set:
>=20
> - Write-buffer flushing is the only GCMD write on the runtime DMA map
>   path, and only old hardware needs it. Reject acquisition in
>   dmar_tdx_acquire() when write-buffer flushing is needed instead of
>   checking on the runtime map path.
>=20
> - intel_iommu_shutdown() is an exception: normal shutdown and kexec exit
>   TDX mode earlier via syscore_shutdown() and TDX shutdown, so clear
>   tdx_acquired there to let translation shut down.
>=20
> - TDX disables S3 after syscore suspend runs, so iommu_suspend() can
>   still be reached; return -EBUSY early if any IOMMU is acquired so
>   syscore_suspend() aborts before touching hardware.
>=20
> - Other GCMD writes only occur during init or hotplug, neither of which
>   can run while an IOMMU is acquired. Guard those paths with
>   WARN_ON_ONCE().
>=20
> The IOMMU PMU is the only ECMD user and issues enhanced commands
> from
> perf callbacks that cannot fail. Simply rejecting ECMD calls once TDX
> mode is active could leave active events stuck or unstoppable. Instead,
> dmar_tdx_acquire() unregisters and frees the PMU before
> TDH.IOMMU.SETUP (detaching any live events), and ecmd_submit_sync()
> guards against unexpected calls with WARN_ON_ONCE() and -EBUSY.

this should really be split into multiple patches with each fixing a
single path, with a clear explanation for each.

after all violating paths are fixed then come with the rest of this patch
to warn on undesired operations.
