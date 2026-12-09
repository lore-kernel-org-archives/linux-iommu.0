Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795270;
	b=tu1wS9Uo2n/5pm9bQ2crMOjzQ5Vkj0hxLT7KDx375iTzzxYJyWM30z2mMePC/d2Iioyx
	 Y7/k1XO7T/9FC64/mBE05OLj/Zwx3ZH0SpAD2V7q5fQ49gty3qq7R8uFQqnGssWSy3Jyh
	 f3K3ZRDScJg0lszd8/YkQ6KelsH0NZm1SE7JFnu8j/jP7PR9iBEi9+hYLaGyflYV5R+W6
	 etv1FamCT/6OQYxhdPZn3G+j6s3Jm9aLX0F5URo4FSsrsUOAlD9Amr5Q9+4+epNTKje+N
	 XGVrtvix6awD55NAdU/xTwqpqs85Qn9G8dNh2S7LTtJuy0vkblQl3/Ol877hmh8hBbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795270;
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
	bh=xej9YDt13OmmoH3KY5yRofeEFMch8h8DkeTRGibxi8M=;
	b=xgY3R0wIqCu/M4kRipRv3losO9sLRYeW16UMwc4IEsUSXjx7d0OKF/jrEtKd81t8bmjF
	 n6HvclgqCT0LEEWsxvZ3k9cSwXhBunc+ovsjrCT5XNC1pEE9eh9f09bnG14/9x0jG368N
	 W5ec7utGSM7hafHxgY0jCLymyfjgfzmIVSVW4tDn10m+MuoxbcDlPm6Dkg5UU9JzAhamL
	 r4DOZXBkLER2n8IV6S38ZDP8YkJ0H5Y2uMZTzkf38WoPtMqP4ZXuxOjSsASmlsVioQi/N
	 CwTGEjW8iRFfiX0lMfzwv/IdoxuaGcgUkKppNtGyQQzops74jhJwsn1q95VM4nP8ndw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KTUI9Trc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61276606A320;
	Wed,  9 Dec 2026 05:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61276606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KTUI9Trc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796795269; x=1828331269;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=xej9YDt13OmmoH3KY5yRofeEFMch8h8DkeTRGibxi8M=;
  b=KTUI9TrcDpwen2bPt8fZOXaTRLuyKtacc3uqc3laFCragJIPBtoW8mbi
   sc5ZhJAs7MRd/HFuuI1yG/xabmCt/ZAjG9U1qrxRJiFKrFCwMi9um7ndS
   7RakEinS5crPiozeCHuUQNWCprWMnIzI+X3GaHw6IC5nqdQp1aG9ppzpn
   BhC2qlk18T6zZ6e/kbpazyo99yDrHUe5cdKK0VFhSvqf3A8uQnXdLBmkW
   6Gv3RIaSwnOUxiAIL2Q2WNk5GJgmBESz7ZQ+4r5zeMXUJketdid2bKhKM
   Q0O0BGViUCZTj0STKDguptpNIG2Y/nm2i7z38pMg52xPm0qz72Hsz3O3G
   g==;
X-CSE-ConnectionGUID: xSwvEm0HRf23vWZX51bqYA==
X-CSE-MsgGUID: b9qOTmihRX6F1cqUtSFPsA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5760670"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5760670"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:47:49 -0800
X-CSE-ConnectionGUID: NVYdSDJ1SNilmfq6/ljZqw==
X-CSE-MsgGUID: aByfGKVjSpmuljJp32SHJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15281356"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:47:48 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:47:47 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 21:47:47 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.27) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:47:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mSP26t06FMLdHL/S+ezZb+YNYLXjbL9D6MpvKwfhi3KqExulhjseTlRZs//5k3Ujn24ngIl1x2UBocSzF5hBAbJN0aQZHPe4oN53MqTPOWCP+sPrtzL76FCCINBqhEvsKijkK6KvjHighCRLeB9I1hgQUWCnUJ1pHb5CSYgPvSVpQno+7KlyM+05IujBjUf0U6+pBLJBmKZXoTngy1ivmLFyaQqmwf5jShwh4rrpLJE7r2HDDMEv+0WPfnxvaWwDvptbZ7aRBXcb7QSPp/lMVOI95W6eOMYaMs7egCftYv2Ua1/93NbEdNuEvHFOFl5uFtFIeGMU3yNUKYYarK+xGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xej9YDt13OmmoH3KY5yRofeEFMch8h8DkeTRGibxi8M=;
 b=zWC7HSR2riMwA1zXZZHKq3WBvYdgJyGn8Z0OLoWtfTiTHvOdLROBZ8ObFZiIUfcHxAFJP7ZkYdMpjVc/0qItTL+9yRp5IMqJ3TaJS5jnnsJIV+GAjSnqXkNDHkSGKYF6K4vZC7QccHwoHColo9xSeoK7dS7Y3/5IdYhnTxeg60Ni0hoGtwB7w4v9R4ik3338NSLBp5DNLf/7n9vDOVj/RlUkYUaV8ED7s237oD/7T0apEAhO3iWyBH7vcY3lsnRs1i/i4xo4heN6TIFUm9/wzN4XnbHt3W18hnX8lS9VPd5pGsKPmoBsIhRxBLRHcjCKIXtPeiLnB7J3Qqcg6lKUIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SJ5PPFED9C9AC99.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::85d) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 9 Dec
 2026 05:47:39 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 05:47:39 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: Nicolin Chen <nicolinc@nvidia.com>, Jason Gunthorpe <jgg@nvidia.com>,
	"joro@8bytes.org" <joro@8bytes.org>, Will Deacon <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "rafael@kernel.org"
	<rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold
	<johan@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>
CC: Mark Rutland <mark.rutland@arm.com>, Pranjal Shrivastava
	<praan@google.com>, Mostafa Saleh <smostafa@google.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	"shameerali.kolothum.thodi@huawei.com" <shameerali.kolothum.thodi@huawei.com>
Subject: RE: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm VSMMU
 (Part-1)
Thread-Topic: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm
 VSMMU (Part-1)
Thread-Index: AQHdgWZyjnnaDQ3bmEKIjJYHPnCAordUOvOw
Date: Wed, 9 Dec 2026 05:47:39 +0000
Message-ID: <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
In-Reply-To: <cover.1796069375.git.nicolinc@nvidia.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SJ5PPFED9C9AC99:EE_
x-ms-office365-filtering-correlation-id: faea8d98-0135-4540-297f-08df55b7ef3f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|20052099010|22082099003|921020|38070700021|56012099006|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261028144727099003|261102123227099003|261022075727099003|261021135927099003|261021121427099003|261026121527099003|261021123027099003|10067099003|261026140227099003|261009223027099003|11063799006|5023799004|6133799003|3023799007;
x-microsoft-antispam-message-info: HxFFmnAXGg/YyuCgNTv90a8HZg+BqOcJHMkLlttOhBxANbG7hv2isC0FqJtUKHF/3N6r2fPvpFtWehd++QE2WPUyJ/LPa6RnwLdkI4hLVAOTU86T7mpPNroFfxpMuA03RgpZ5v/GC1GU8V2+Yk//h7Y7mNgmNz61xZu8ImHX3DwyU/znxswkL2dZOPZeoCz4dAoQN1aRjSB9dicHt+F8Zr4JAU2XCzU551+bYjAy4GoS4ir3Rkkp64ovkhcv0vWUkECN2NePtJI8kUzlZvwDkavPoWWD0XQiRgPqVGF/a12AexYcx67zQE7BRssML9aWIHKgDyytvthn6cEn07a4j5OgxISWaGUC7CRC0dzhvGGZEoZYhUSF8aOhZDFfBUyNLvMaW9hSqp9ubenB5ThkNcNBF1dUxmy5seYvBcQt08wSRN1EChIlrjKM5mReDVPONNTWj0a8Clyx/XSRcH88YcV6Uk8dsNBjZ8641HE0VPnqSdc1ayGQyY0wy0H6hKRvQR01GcXDxYzNDDVkjKqtqWHQhnXnOWnlek2SN907nEG6dl3SYw8lRFCLS4PH7ae6au+df327bK9brcqRQcyWOkFeev72JMOLgcH7bcEeTYLeKevcg1GArMs40keU4VVf4jrDqzr9g8Hgadu44jsEe68g3oviV1jAQIzxICbJywZ8/CND0JO9Lfe8KfMzog5d
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4835.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(20052099010)(22082099003)(921020)(38070700021)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261021135927099003)(261021121427099003)(261026121527099003)(261021123027099003)(10067099003)(261026140227099003)(261009223027099003)(11063799006)(5023799004)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?WaiRCNUIL43s5rr+3XojZZFDguBxMPnGisIiWwdbeHJyok1yhk6DDrUIzeF7?=
 =?us-ascii?Q?KlXuWEAu7kbeCAsD9j42CxLUgVKVbRWL7soa8M5EyLVY/Ct5QAnh5Q1GGjja?=
 =?us-ascii?Q?JCwh3u37XUIPlXcX0cHWShGYgqX07MS/+8hyvuGMTur0nEUycgbcmj4SRNft?=
 =?us-ascii?Q?7SEuoCYPW0DlIgyaZMlMHMeJVW2qK2er8Np8LyxvoLReGZZKK4nr0AiYs28B?=
 =?us-ascii?Q?MxGVNhec0K5P61Fq/GxCZOXyWDvIkvmm2fI1qWo22fKONGWr/bQXQN4+piBL?=
 =?us-ascii?Q?aCQSswWBNbqYbzfhlmUgXVsOqoKtSIRwlAfsP1qA2Z3bcihVjP/uY0a+NhX7?=
 =?us-ascii?Q?ZcJuEkk8Z/k4hskZ2hMztYsoAnaZ/ZxGuoT/sFIztF0P0P3kvarQs2kNkLzi?=
 =?us-ascii?Q?AymlopwdRx7ufzwJfPen55qYVf8g85puznEg8Y+PcAiCPNDR10G7J/BX/+w9?=
 =?us-ascii?Q?SJEaR5b8QbLmepc8VotVS/h2lxyA0qVbszZzrqahoU1Habmam+ajEzQFGAd+?=
 =?us-ascii?Q?+ys+xzOncYC0PFEWgHaNo374WFF2WHXiyF/bvSkZFToZdTBArqQJd+plk/vQ?=
 =?us-ascii?Q?AJvDDvoXX4JZmW+pXXOTkSpNbpLSpcxqjTn3aGjtzznwoET4aiNlkj6PydNL?=
 =?us-ascii?Q?DhiPmA2acZjYZzOxia2FeH/aqG8KLA1W0K1jghOxurZlT5ColZST4pfYLm21?=
 =?us-ascii?Q?sorOPW2Zb1K3qE8Jwx52kT+lwpq8PmKUSNT5JUlU402j+URskgKzpnz9STv5?=
 =?us-ascii?Q?98Hfng54zy90rg2cqc8MFSGWfx8Ee/5tAoG32djrJJKr2ssaCEQQp/6o8Sfq?=
 =?us-ascii?Q?zQBUopPhKs2IhQaVkZ1WZzMMO+3r4napw8iPzgCzopfoDG6RrS7aUdDIztaT?=
 =?us-ascii?Q?b5M3rXUWQ7jSPcBtvLPqo3Ow95IMQINZckpkIhXNtArSoNFp82Qo1f6SN/82?=
 =?us-ascii?Q?kL6fkYnKKIW8+oChhmv/FGcXACXs0yIJaDll7D3+KYHf0M9utoklq+/DmWEv?=
 =?us-ascii?Q?QPhwMkdmygHB68wMQXxGMZ+/h65R8tx8FeMAdc5pqFFgqaDTW0vXLWm/7nzA?=
 =?us-ascii?Q?i2kpcKWvhr+vAZIB5wC607Gb42l1fBpOBIiF0Rl/zEsfrxK8yIC5gb+XlAnU?=
 =?us-ascii?Q?T/HnPoTzwkvO+hfCWNOiBg4cBq7axGGY/GgGlQxNynyCZhav3xnwODt4jcqj?=
 =?us-ascii?Q?gOLPZzJqXXPQV/uU7yiWQQCq0YQ438fRMWyoNdv+VFesWq3KQhbGn2hILdL0?=
 =?us-ascii?Q?BVd1kc8smbfP/jJnuZlioop3UoYRH9la4CNEggZt0nbWk/UV9APUSNhCg2Uz?=
 =?us-ascii?Q?gGlAPVIcltLKdfM4kaxAltjL0ONgVLulZ1PKkxmBhbDCssLQmQVZSIFwymfO?=
 =?us-ascii?Q?yL5jJDpiuZoBlCXnWcbVnH/kbFk4X9wTezFEdQWu7aaTTUpYHsgvTVQvgQbH?=
 =?us-ascii?Q?32tV66GU3Qe+yVQkBU0Rg6DWtuXUw8lHbV2wyHE2sAlhlPnrXKyKvwZSEuIz?=
 =?us-ascii?Q?/q6Ms3j5ArBQHe+sYfyx1dOqVmcmsZQcFt2FgqIC4VE3fbOgG8z221ehd3n1?=
 =?us-ascii?Q?LxK+5Xw5VaMdzIWfBGf23PA5pC2NY3+ddQQVmGOYEGWvA9uT82gSGJG+jJpa?=
 =?us-ascii?Q?tuoRAk1eK7Y7oP7SpGDEmZUqt95mhILVPkWXJ2vL7uoPaOBKDiuR6XrsS/zP?=
 =?us-ascii?Q?9BzMobu2TQ5S1zVBmIGSFD+t72DaQoHHGRa9nGnOK1kO8G/C?=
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
X-Exchange-RoutingPolicyChecked: ogr4UrX4Oz3YKbVWK9DCqU2B6n/OBXd7I2SfM39/qylqDSKnICl9hbN2m0CVP3GBFAC55UeINmxDN82k2M91PI+JYFCxSMHGD9E1nwkoRKjkuPqOl8RjfUANNg5VGW/w8Vft28T0Rcl4Fu2bQTzTf0bhaGhp4SNs2qm1GvnFMoe8ferbi94ZzuGAFmljlU7iWIEyoFTGZFw1GWn4ZB2URDf9XW5yUQzIkhnfFWmrztLXFWZYYq/JuIbdrjDYecgO0KwPiUqAcHpqnwM7HbYDFJLTl8xcGnlC+KxbumaPCrVYlIRXvdAhmHhXUNGfAvtfHRUzPYRyTG85rpPMwHsbNw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: faea8d98-0135-4540-297f-08df55b7ef3f
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 05:47:39.0961
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: H3XiIvRFFWQMK0GBBaJxYqJRg/oofcQnTrMNKyMrTxCC2EQ/z+fJmdxCZbp74oXW8mktw/YxM7gpHi8LUNr9AA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFED9C9AC99
X-OriginatorOrg: intel.com

> From: Nicolin Chen <nicolinc@nvidia.com>
> Sent: Tuesday, December 1, 2026 3:34 PM
>=20
> This series prepares Realm guest IOMMU and DMA subsystems for devices
> that
> are present but not yet inside the Realm trust boundary.
>=20
> Inside a confidential guest, we expect that all the iommus are going to b=
e
> T=3D1 aware; there seems to be no interest in supporting IOMMUs that hand=
le
> T=3D0 only. This means they only work on devices that have been put into =
the
> run state and issue T=3D1 transactions.

there are three possibilities: T=3D1 only, T=3D0 only, T=3D1 and T=3D0

"no interest in ... T=3D0 only". then any interest in handling both T=3D1/T=
=3D0?

>=20
> Today an iommu driver assumes it translates for every device behind it: i=
t
> probes the device, takes a translating default domain, and puts the DMA A=
PI
> on its page tables. That assumption is wrong for T=3D0 devices, whose DMA=
 the
> hypervisor translates instead, so the mappings made by the guest are neve=
r
> consulted and the device silently stops working.

more than that. the guest memory could be clobbered randomly by using=20
wrong DMA addresses.

>=20
> To solve this problem, let the core treat each confidential vIOMMU as bei=
ng
> bypassed by every device associated with it. Part 2 will add the per-devi=
ce
> T=3D1 state, along with the transition.

bypassed only before the device is transited to T=3D1

>=20
> While T=3D0, the device remains outside the Realm trust boundary. Its DMA=
 is
> translated by the host or hypervisor:

DMA is always translated by pIOMMU. Just about which page table to use...

>=20
>     [device: T=3D0] =3D=3D=3D> [hypervisor] =3D=3D=3D> [memory]

so a DMA doesn't go to hypervisor

>         |
>         +-- (guest association) --> [confidential IOMMU: blocking DMA]
>=20
>          Legend: =3D=3D=3D> DMA path; --> guest topology and control

what is 'guest association'?

>=20
> After reaching T=3D1, the device is inside the Realm trust boundary. Its =
DMA
> may use the guest VSMMU after RMM binds the device to its virtual stream:
>=20
>     [device] =3D=3D=3D> [VSMMU: S1] =3D=3D=3D> [RMM/PSMMU: S2 + DPT] =3D=
=3D=3D> [memory]

what is DPT?

>=20
> As part 1 of Realm VSMMU support, implement enough core infrastructure
> to
> manage a confidential vIOMMU:
>  - Detect and mark it as cc_private in the core iommu structures
>  - Support devices in T=3D0 mode by keeping the DMA API in direct mode. T=
he
>    iommu is up and running, but parks such a device in its blocking domai=
n
>    and translates for nothing. The hypervisor owns the whole T=3D0 path, =
ATS
>    included
>  - Keep it parked: refuse a translating domain by every route in, whether
>    through the default domain, sysfs, group attach or replace, or PASID
>=20
> Then implement SMMUv3 support:
>  - Let a CPU-integrated IOMMU declare that its DMA can reach private
>    memory, so coherent allocations and streaming mappings avoid the
> SWIOTLB
>    shared pool

why highlighting "CPU-integrated"?

>  - Identify a T=3D1 VSMMU using trusted RSI because firmware does not
>    distinguish it from a normal T=3D0 SMMU
>  - Validate the firmware MMIO range against RSI before activating the
> VSMMU
>    and allocating its queues and tables from private memory
>=20
> The series is on github:
> https://github.com/nicolinc/iommufd/commits/smmuv3_realm_guest_p1-v4
>=20
> Changelog
> v4:
>  * Add Reviewed-by from Jason and Acked-by from Marek
>  * Check cc_private directly in iommu_dma_prepare_msi()
>  * Move the is_realm_world() checks into the probe helpers
>  * Explain why a realm guest cannot use the Tegra241 CMDQV yet
>  * Reword the DEV_FLAG_DMA_CC_PRIVATE commit message per Jason
>  * Rename iommu_using_t0_stream() to iommu_cc_viommu_bypassed()
>  * Rename "confidential" to "cc_private" and make it a bitfield
>  * Keep require_direct, and skip its checks for a bypassed vIOMMU instead
>  * Drop "Introduce TDISP T=3D0 state", as the hypervisor owns ATS. This a=
lso
>    drops the PCI reset hooks and the tdisp_t1 flag
> v3:
>  https://lore.kernel.org/all/cover.1794343501.git.nicolinc@nvidia.com/
>  * Add Acked-by from Marek
>  * Disable and enable ATS for T=3D0 devices across a PCI reset
>  * Rename dma_require_decrypted() to dma_require_unencrypted()
>  * Explain the minimum STU used to enable ATS while TDISP is T=3D0
> v2:
>  https://lore.kernel.org/all/cover.1793676742.git.nicolinc@nvidia.com/
>  * Rebase on v7.4-rc1
>  * Drop Assisted-by tags
>  * Drop Aneesh's firmware patch that was merged
>  * Skip Tegra CMDQV implementation in the realm world
>  * Use arm_smccc_1_2_smc() to zero inputs as RMM spec demands
>  * Add missing iommu_using_t0_stream() check in
> iommu_dma_prepare_msi()
> v1:
>  https://lore.kernel.org/all/cover.1789010941.git.nicolinc@nvidia.com/
>=20
> Future work
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>=20
> Part 2 will add the T=3D1 transition after validation through:
>=20
>   - TSM, whose guest-side interface remains under discussion
>   - RMM, using the Arm-specific RSI VDEV command
>=20
> For a multi-device IOMMU group, the first device accepted into T=3D1 clai=
ms
> the group. Part 2 will reject T=3D1 for every other member.
>=20
> The current RSI binding validation returns one VSID, so part 2 must rejec=
t
> a firmware specification containing multiple SIDs upon the T=3D1 transiti=
on.
>=20
> Nicolin Chen (6):
>   firmware: arm_rmm: Add VSMMU commands and fields
>   dma-mapping: Let a device declare that it reaches private memory
>   dma-mapping: Keep DMA memory private for capable devices
>   iommu: Let a driver mark an IOMMU as confidential
>   iommu: Use the blocking domain for a bypassed confidential vIOMMU
>   iommu/arm-smmu-v3: Probe a guest-level Realm VSMMU via RSI
> commands
>=20
>  drivers/iommu/iommu-priv.h                  | 11 +++
>  include/linux/arm-rsi-cmds.h                | 29 ++++++++
>  include/linux/arm-smccc-rsi.h               | 20 ++++++
>  include/linux/device.h                      |  4 ++
>  include/linux/dma-direct.h                  |  7 +-
>  include/linux/dma-mapping.h                 |  4 ++
>  include/linux/iommu.h                       | 10 +++
>  drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 78
> +++++++++++++++++++-
>  drivers/iommu/iommu.c                       | 80 +++++++++++++++++++--
>  kernel/dma/direct.c                         | 21 +++---
>  kernel/dma/mapping.c                        | 23 +++++-
>  kernel/dma/swiotlb.c                        |  2 +-
>  12 files changed, 269 insertions(+), 20 deletions(-)
>=20
>=20
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> --
> 2.43.0
>=20

