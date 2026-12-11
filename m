Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796959239;
	b=1DLUem/1pYoXQEZUCZBSnoU6E+tdkjpxN97ZoLmNJlgxAA+9DO7wpX0ELemANCnHqE41
	 jxpPfnRq+O9VK+6b4wCVZF6aQjG7PFRwB3fH3CsrbnIDw0sC+bQlvaJhSMRNGJMmBtIrM
	 eDRyjeITm2hXPhziPRuGaWkLDUL2Vqh0Ak5N8kyHJ24blmV4a6LO8rojYcvvQGSCT0jSm
	 L5wtqXhi7ReyKkH3XNdeznh+lefNcBrnD37/m/J1KYZEGKHRBZuDfwLyb7HieswnJOTsJ
	 HYWH08rZhyLkmitXKGV91dHQSQw/VBGwX6rZP7JAAHgIElDE4J4H9QEwm9EjUfvbIRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959239;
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
	bh=OhpNGxLIBiEH778tj/sFs+MKALmBm9Hrl5hsCMi+LSk=;
	b=H4GAsi4/LmPek3gDeb+42DpbfEqwZubqlJv/8nFrLgqe7BmM+o++PAGPwYA20aP0MaVg
	 DaKPqx1ntYg8+9GrlXT/Mfb9MkKk3w0mKQjp7KKN1iWhNQ8FUilkHP+Ke7m7zBNbdfYAy
	 GyNs9i1ISMUX/wOouHpTQILyDHP8wtWhOtZQY+5sPG+YJGpAzEPvSY7A+Sk3cdq6LRfkp
	 FHQtnFrWWrgKWPwsPWAmgoZ9KRJ3tbIDu5ZwHZv+635eoXRFugX4BRFvUA4FsBLRRJkiz
	 /lzcEdXTdRxMmMusX9IddsD47ayG8gHQmvRXjhg60PmENniGkuU1VgNbGKUuNeliesQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dhCs7xYw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C690606A31D;
	Fri, 11 Dec 2026 03:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C690606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dhCs7xYw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796959239; x=1828495239;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=OhpNGxLIBiEH778tj/sFs+MKALmBm9Hrl5hsCMi+LSk=;
  b=dhCs7xYwXviukOcgC3tz1GWINLu17Xeb9gKgdmyazVKw2uMDVLGGCchG
   wePMxGMsMAQ/8ISCmL5II6k++Gf4iBNofL0o4oKuWHn3wKVQWfTqsVRQc
   dxivisZtiNQ/FIhd6UipCPQOgrYo9PX7XUR7iAQrmIqbzNIvHp3rmdxc1
   wNb4kluVULBGE2KlPE1GbD40CGl4FAvlpcj5DL/8O/qxYn3bep0bzEGB1
   Gaj9qw8U99og+ACWQCWi42kZOqqjSizU/yvgWTHuRlSzVJRX39PKJEdj8
   WvyvzH1S5ifOs5pWknrnhcL0MNHSHcyTsTkOBMDlZQEp5nuxxyyzxbHny
   Q==;
X-CSE-ConnectionGUID: Oy2lW6JGQYe2wTh9dz97HA==
X-CSE-MsgGUID: 99xLbIEoR1iuLRpSr1RBuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5924658"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5924658"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:20:39 -0800
X-CSE-ConnectionGUID: ZIFlC+9UT5KNa76/uuKnVA==
X-CSE-MsgGUID: kY3eMOKNT1eMtxUC+Z6KoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15667614"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 19:20:38 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:20:37 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:20:37 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.8) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:20:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JNKD0n3SDX5BrkTkXM9+E6ZuURhLkCRxxP+LeT7Az+NdX2vMraTBF7ptrpkCF9GleDKUgpdXdLKl56HE8hBp6bhomr16ECfmYjpxcTQqUpYpsc5Apn7cv51+YjJIfQWqf8UcQTf2EKHjx/WdzuFxKjO7HEYZ397Jd3KY3WDw/WZTtI3h0+xT0yBzXFwoKBVduFAeHupqyj1R1t5a5W0L1FObou+c9cP0Ww+xptvNT0gvrLc0x3d4OxbfFBQ8sy3pMHcm6R4F5s3MS/zM4BPdNjIw1I6fTm68Pn3iPomt5pkTwaDIqZP4YR2Px0OHnzFudAT5E/QQGFEmZEJKDbLjaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OhpNGxLIBiEH778tj/sFs+MKALmBm9Hrl5hsCMi+LSk=;
 b=K2ofQ3RYlm5N/AX7XK1Y/If9N/kFT3I7BIXVDu4cYmSX/eJ32Pwh5/Obs+UR4T+62FDt18h/og0WIEXZz1CgjU/u5ziiBA8HQhdBq47goa7q4nhYyvhTAvW/rb/joqFFDmmlZxXv+9A/gXPVtYttNAdhX26vlAmRDot6OUU3dRa3oAzbWxtDXLX015bvT+KFHGZscu+Q2LrGh7iZ9p0DGahYt2ilcBsUGY0ncbeRtPXAYMIXYMTgjwKWkaWN9sbIdfNnOX+FCH0gC7U/dgsN6Op3ZtBrXYxPaElhbbnhBPFKMIa9KAxtNnQsWStTyqWNs34KxifM16u/luPU2wYRmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by IA1PR11MB805944.namprd11.prod.outlook.com (2603:10b6:208:5ad::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 03:20:30 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Fri, 11 Dec 2026
 03:20:29 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Nicolin Chen <nicolinc@nvidia.com>
CC: Jason Gunthorpe <jgg@nvidia.com>, "joro@8bytes.org" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, "Catalin
 Marinas" <catalin.marinas@arm.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, "rafael@kernel.org" <rafael@kernel.org>, Danilo
 Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "aneesh.kumar@kernel.org"
	<aneesh.kumar@kernel.org>, Mark Rutland <mark.rutland@arm.com>, "Pranjal
 Shrivastava" <praan@google.com>, Mostafa Saleh <smostafa@google.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	"shameerali.kolothum.thodi@huawei.com" <shameerali.kolothum.thodi@huawei.com>
Subject: RE: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm VSMMU
 (Part-1)
Thread-Topic: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm
 VSMMU (Part-1)
Thread-Index: AQHdgWZyjnnaDQ3bmEKIjJYHPnCAordUOvOwgACNwICAAFhoAIACFnPAgAABnACAAADWsA==
Date: Fri, 11 Dec 2026 03:20:29 +0000
Message-ID: <CO1PR11MB48359B1C1CBF3D70031D46F88C532@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com> <axmpUpcg4rJB+oKJ@nvidia.com>
 <CO1PR11MB48353156D0F827ACE240F21F8C532@CO1PR11MB4835.namprd11.prod.outlook.com>
 <axtrAC+uHLtTNZHy@nvidia.com>
In-Reply-To: <axtrAC+uHLtTNZHy@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|IA1PR11MB805944:EE_
x-ms-office365-filtering-correlation-id: 77ae7204-1d76-49e3-b475-08df5735b53d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|7416014|376014|366016|4143699003|11063799006|261009223027099003|18002099003|38070700021|22082099003|56012099006|261028144727099003|10067099003|261022105027099003|261026140227099003|261021135927099003;
x-microsoft-antispam-message-info: sigC7aR4JwoKBZlcgWgzGfi6shvfDJfVmwT3t5vfr9+4GNh8YLEPQecINLlOTIFsfKPvjy1qLzRJr/AJK1Dj7AZXmIgOwA5MsV6Jkc9/3QN3KcCp7v95HvDDEu13o5THFrYAsy4Em6sWrE4EnHhnPK4TuJEq3L82qOveru2+k5o8Y2UrIQffT1i9+GrBUWKE2TLnCMN05hy85iuqUsbOf3STc7+23FRa3+W45VTcEZ33kgk723nwd2okKU4OE+REyQUPSQkG7R+mEOfRozvn7wMrURadoMwDnOkE+pKUzlfG/TLwRW2Y6nXnJRooczl/vpPjMN0yclqKh6tsQiMhnrsKbkZxTdIKIx4Dx11ScpJU/wC+/jLPpWROzW+oDBUBqKW8s9uH3z/zS4BdnBWLcajQWetA/WIaH2nqfwAQQ+wbEcT/NhhutQ9uYH2OIMuJRBvKi0rKRRgpqXYkKFC0a8aYLXhYoplPAIG6Ud4YPZ1aXqxA98Cj5DUhVXauZBxQOM56nJ0PpmKOiyuN7+2qDs/F9e9ybFlZsZ90X75MDkQiqRaRnq+4v0uIP9lvgoxSg0k533/gbGZWjgMeqk5akTY1FLNtje60FagxHOt+b+FDdJjDLgjuZXcFBd3gkD4W9vcAHYSk0WxRbnz4sKb5+3AyzpqwjtcemybZqRZbzxeLsbkmP7YwHJWBCXWH/f0bAU8UYnVl39Casd6uGYdXAo/UhwETnEL4X/bbZTEBkus=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(7416014)(376014)(366016)(4143699003)(11063799006)(261009223027099003)(18002099003)(38070700021)(22082099003)(56012099006)(261028144727099003)(10067099003)(261022105027099003)(261026140227099003)(261021135927099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?OeN/J5+depoZK2qFo5O7OqSU/0mhp7dmxvmvLS5stshf+/HBcr7whJBqEZEW?=
 =?us-ascii?Q?G+jCtfVMv59R1RKtc2K03JvvPWvKPcKdEvdLiJ9+sJSTa74VCWsvTfA59SkI?=
 =?us-ascii?Q?8xOS+n04Rm1uUdNluvkhQZzy5iT+kDFw8QG7MeyWbBFBWnfIDVZRLd+6FHAA?=
 =?us-ascii?Q?i5RJs1gcI19DeXcpYXL9StFHdoiVWFbzmlbWAK7xLpycV4Cvn7D9x34h4pKh?=
 =?us-ascii?Q?404HvUifYjHr1d+ldDlp8vXuHJaTRFnoSSKjY3FoFGBI35F55iO+9ukdO8Fe?=
 =?us-ascii?Q?Z3K1DRuIRov4iR0tf50SbJ3AebSQNXbqkmdH9vcHwsDBvYt2g5UmqiLC5hzK?=
 =?us-ascii?Q?ZERh3OlJwhbo6v2C/REbcwatuFdOMxlNjBUcfLxZ0jbT8sYslDBnRNq+mif+?=
 =?us-ascii?Q?s9rPZtoOCc2jQXaisI5X+X5q1Up+irxi2vmhEnVmWeJleBY4SXlNIVbAN63E?=
 =?us-ascii?Q?Li3lWGJJqtjfSrRcbfnQRNCZfOzZXTaGd6suu3sIVOcbULnB0qrO2Xhsd6Mm?=
 =?us-ascii?Q?61QD7LvNjOWY5BrCa8aZxucg40TNYn+ulSgueDKiAbfBdsizdL3eJ44CMjFy?=
 =?us-ascii?Q?iTJjb8eWP8Q49bSDDQmusIZ0tiQaK7ValhW+Mooznuny9/wxeyV7woHWJBQ4?=
 =?us-ascii?Q?RpRvUAT8cXr2kffu0R3P0NregWdvgUN2gj2OwbKt1CQI6ueXmRfZXt5OtH8W?=
 =?us-ascii?Q?FFK5nWoZgfVWTLJQQoebGcA6qJ0ghdgguDgc53bEusP/j7PTO6D+3kdj7Y5V?=
 =?us-ascii?Q?3gKm9Pj6FSUV7FkevP0RjedW4u/ElJcQgolgLrty9MWkTXR5M/9K6n5O57jU?=
 =?us-ascii?Q?KHHc0oFTAYU5fnU4e7UQy4Yhtv6k7Z9MsCIricIG3WhXV2BaQoTykoRKb3bx?=
 =?us-ascii?Q?qY6n3XAr7u+FRdar0IURwbMUGR8qstv5JO/1NSz4gWxl3JL8Ck8Lw85PETR0?=
 =?us-ascii?Q?Xvvm8pnkM9NL8Bc7g8RZlwrYLTr7XEatzTBxSWqtMN6AOzh6muyWOuTtRgvB?=
 =?us-ascii?Q?N2O21ZKTexsczgEKhfHnSDtCNw4Y6ajFzx3UEv0hEp/0qI3Xbe2BeK8qIzJG?=
 =?us-ascii?Q?bQiCdn22qUeDxd34yBKjab6srQt8qwejQXRJG1ko/d8X0lJdf3+pczbVWDZu?=
 =?us-ascii?Q?XvcPWx12pXAqi5U/PMbZtmLrBzHn+n06VHB8ox6AET1HJUqAaoSh0bmLGtjU?=
 =?us-ascii?Q?taoqub1GnV8fWv1cpsWLFyLvrQB+nSaxhCMmcNYnDnbQLc/qbYB5Cru57hk7?=
 =?us-ascii?Q?DjhHoLDsgKFI1WKA7J086EMOMhF6RJW7SzQkzI5T2IARaYAI99o9yN6Ym5rK?=
 =?us-ascii?Q?Vm2Q6jwD08LpOAJL+6sWKwVGsJrjC8MZyLAbY8Oh9Z5TGtBKlgYEXXXfEQv0?=
 =?us-ascii?Q?zmNvBPU6uDHyGudk2+KZJW5JPq8UQ199+dS6WGJeS9jutYyk1y+AYUmlQnKX?=
 =?us-ascii?Q?yOa/m9GMMqMCJA8kivr8SEXrcZD3LIJXNfIPH3XQ+hTnpxU4mL9QPQ7OGxws?=
 =?us-ascii?Q?sb9ONt1D69fdlsMQfTz8CmQrMjbwumG4a3FlBCwqZ7dZ1bbr3Nl1tYiGKMD5?=
 =?us-ascii?Q?AUPgBWgwqwBoDcP66pCyD+Ehl1SB94JpXLdgONsQtYecV3ujl1Yz7JH1C+Qk?=
 =?us-ascii?Q?AfG7AoH4El6hrqPvdZ92Sr/zCt6uTGoHty4ceuCtYJnQ1s5Ubf4o+wnksY7i?=
 =?us-ascii?Q?P4p5Zkd6HF8PTb1QbcsAHGKk4Xgl9pFUe5PvNI4GGCe8bX11ABclm9JufoLl?=
 =?us-ascii?Q?H9m5PU0Hbw=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: H2ZnUoNdYZclc+fIvhRhlZi0Wjj5e1o3COJzn9cKAbL1RxuZaXwAROoatZLCfAI71zXV4O9vUuEuPiMbZI8EE0bfTkttnnkLz6QgOIG+cZDn2DoUX2g4ItTTyUv4tUk+/n4yntDJr/2gC2MCwdPy27iT/t8GBNyFsiz0AEfJf5IjwqcnLj6c9MsD4JfvpU3ZoVD4enEbhKQpaHZtYK9GmnR7FY5BkJHWcwNiNIQ96VUDYu/RvwQ3w5oxuc9HALFEXxOur2QaHseg1VTHWtRcI0++JoUFBudJDMh0l4PKDBMcihhMH8Lrj+zX/Zanh3JVMynggKLeM7DKZAJmHrsR2g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77ae7204-1d76-49e3-b475-08df5735b53d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 03:20:29.5094
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uYcnKTx+D73NzqeNXiGgIMkmCEXZvkz4Nx0cTwIFTre/H8/9tmFlV9/3MXMqjH2W+XwlbjEeVi6YIUCgAEgvEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB805944
X-OriginatorOrg: intel.com

> From: Nicolin Chen <nicolinc@nvidia.com>
> Sent: Friday, December 11, 2026 11:16 AM
>=20
> On Fri, Dec 11, 2026 at 03:12:44AM +0000, Tian, Kevin wrote:
> > > From: Nicolin Chen <nicolinc@nvidia.com>
> > > Sent: Thursday, December 10, 2026 3:18 AM
> > >
> > > On Wed, Dec 09, 2026 at 10:01:13AM -0400, Jason Gunthorpe wrote:
> > > > On Wed, Dec 09, 2026 at 05:47:39AM +0000, Tian, Kevin wrote:
> > > [...]
> > > > Provide a way to probe a vIOMMU, understand what its T=3Dx translat=
ion
> > > > is, and then handle cases where the DMA API is not using that same
> > > > translation space.
> > >
> > > I took the entire writing. Thanks!
> > >
> > > > [Nicolin it would be nice to generalize the code along these lines =
and
> > > > make it so a VIOMMU that is T=3D0 works correctly if the DMA API is=
 in
> > > > T=3D1. This series only handles the reverse..]
> > >
> > > I somehow recall that we didn't plan to support a non-confidential
> > > vIOMMU in a realm VM. But it seems that we changed the direction?
> > >
> > > Anyway. I think this would be a part-2 work. I'll add to the cover
> > > letter in the "Future work" session:
> > >
> > > Part 2 will also generalize the bypass, so that a T=3D0 vIOMMU is byp=
assed
> > > when the DMA API of a device is in T=3D1.
> > >
> >
> > what about preventing transition to T=3D1 when the device is behind a
> > T=3D0 vIOMMU?
>=20
> We finalized the logic to cover any mismatch like that one.
>=20
> static inline bool iommu_cc_viommu_bypassed(struct device *dev)
> {
>         return dev->iommu->iommu_dev->cc_private !=3D
> dev_dma_cc_private(dev);
> }
>=20

I meant if T=3D1 transition behind a T=3D0 vIOMMU is prohibited then the
T=3D0 vIOMMU will never see a T=3D1 device then all existing logic just
keeps. No need to handle bypass and any other corner cases.
