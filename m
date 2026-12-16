Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440762;
	b=Ai6aVIJns00gm2pentoqr7zvKXlh1yBYX+h1tfu0FsZrOLRs6llyXI8/xxVkpPD483lG
	 YF5fNq3P03IGNiZ3xG9De7H7bllEEqIwqIuyVziNFXaJ761ir9/kMtC4c2ijb43b9gSNd
	 XljIcA+oX4M33ApY3Sj+V4nw97FHVOSkTRQa7/3+0mHAZ6DaqyCA/w6S+8Bxz3Hz0PWyY
	 W5UNWr9EW5PLpQYCAI4JfWL9vOi1QWghyUw+Jt7xKu1AtoARhqY/5X2zzEjivOL+12HMY
	 ZSJ80a+p9BMDlCMFIV1ZJiY+YHtrRFccY9jxio9QONmJnE4Pj9QOHaLR5HQNOy3IfRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440762;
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
	bh=QLyN9iPz9OLyOwmtaOmqJsJCgUyo7vPDgYysCEQmjQ0=;
	b=vYLdFDay+TKl/Nbu0ZRlAPLle6G+0GJW+l5YjQbSYL3hkEcIWBuSrpArHfBAL9nZPto3
	 xEM9bBu+108wWBLhYfh3nWtOAx+OHDo3Z3vI0O3cjnX+fE4tUptrETSE5KZzaRZGcCGeg
	 0+Bd5CYaWeIx6c/7kMJXWy/GANj5F17ezHFXosSjC5+RWJ/+y3xXBZ7gHe1qMHWtP3/TE
	 LjRGOsFd6lnuywtHMqKA+ZKXjmjDphmE+qNkzpBGG4s5/62iuNEqfFG+v7gcqCxAj3a3F
	 IyscOS79uRQZfT7Thpz9JMOww47zgt5ZzTAkFHtAE0UfDpiDQKOy7Sj4gaMvM2bevyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1SEijLp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EFD606A686
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 17:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10EFD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y1SEijLp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797440761; x=1828976761;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=QLyN9iPz9OLyOwmtaOmqJsJCgUyo7vPDgYysCEQmjQ0=;
  b=Y1SEijLpJqo23wE7RhV+RPIT4yBRcsR4MtNeX/d5oHSimbtG/5/S3dsj
   jcnZt/6hJUBUA/QdTw5w1lwT3b93StmKfpzUORY3IL5qJLw7Otd1GYHYB
   Yex2k9fEnclsb/Fw+XcqzzEWzB48+VLMOFv+1O6Xkt+eiusU/SvBFxlMy
   OsvV007dm6j5M02JH1Rk+4ikmQTXPooX/Cvh/z+8iuHRHt4pBsNrtknlj
   4vzXIO621Px9C9RY90tLVl+dO3q54JSB+2uUswTzKWcNiIr0LO51JLPvT
   FJ3/lm75y8rI0BkfV+RVnRlBMqC4sgfTTgrK8xXJFYoa0kohC0mIQkXA1
   Q==;
X-CSE-ConnectionGUID: YKLT/YOYQ4+gMvYEeHnEuQ==
X-CSE-MsgGUID: FYihYrwXTgann2nQkkOKYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6507081"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6507081"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:06:00 -0800
X-CSE-ConnectionGUID: 0T23eUDoSfifxVUMMXSNVg==
X-CSE-MsgGUID: 6cQNPrqMTXmpDN8b0sVJTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17486733"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:06:01 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:05:59 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 09:05:59 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.8) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:05:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BsuwZdcNAcPhkhI9ZiNUia5/VD0GcMvkQUPhcCGBmqiKXe9NifOQemAxqS6Emp9dU4M7+9puhsxbcSxVySjqjxxjGMtXUoD5GjjCVDFXgNcz887N7vM6qjUWHXOAOddA7DHSQ0RC5DUN0++6mNvOAy/PmX5UyBLZe52XW6cmQMjLd34JmwSY9RVymU7khIg11heBZQAjUNh9JUdvT/tyAGy3TutF7VoEqiMloU15G9Y/JZ1WetrgRlemm3rL/503SjmCIMdanFNeYUSKRZvptqx3wfOfepE8UDAhodiG3cZFVVeetIZAnaOOenwc6lQL9nWFErnfd/NCm5A8rImB0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QLyN9iPz9OLyOwmtaOmqJsJCgUyo7vPDgYysCEQmjQ0=;
 b=Pep5/UWWcbLiJbpw4R1Gd8o1K03INqjW08BPCPodNwiZ+VdydidWO+HjNt9tnmDSa9LY8WqBC6+K86i8qImktKpcuGg0A5w8iT2P+i4laRM2Poq66IKoOlaMs6q5KkWqBDU7pDcWj+SqSD2ZipP+CG613heaD5Rrpv03BibPx6wBZdCNhBcXxBIJEIKUGLUATCmqcnO7WIE7hmb5xjeaafezyHajNl9kPhBUX2LHx7igV52D+NZEHueLZsG7pcMkcygoNSw58ZAQksGu/SLwW4GC6UcDO71pIP/y0TBLV+2YVERRvgX3EVEIhTERDcaA/fltHWIJTysVBpD9du/Uog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH8PR11MB6878.namprd11.prod.outlook.com (2603:10b6:510:22a::7)
 by CY8PR11MB7363.namprd11.prod.outlook.com (2603:10b6:930:86::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 17:05:39 +0000
Received: from PH8PR11MB6878.namprd11.prod.outlook.com
 ([fe80::1b78:2633:3b3:e4ca]) by PH8PR11MB6878.namprd11.prod.outlook.com
 ([fe80::1b78:2633:3b3:e4ca%7]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 17:05:38 +0000
From: "Sun, Ning" <ning.sun@intel.com>
To: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>, Baolu Lu
	<baolu.lu@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, "Borislav
 Petkov" <bp@alien8.de>
CC: "Camacho Romero, Michal" <michal.camacho.romero@intel.com>,
	"x86@kernel.org" <x86@kernel.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "tboot-devel@lists.sourceforge.net"
	<tboot-devel@lists.sourceforge.net>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Mowka, Mateusz" <mateusz.mowka@intel.com>,
	"Pawlicki, AdamX" <adamx.pawlicki@intel.com>, "Randzio, Pawel"
	<pawel.randzio@intel.com>
Subject: RE: [PATCH v10 1/2] x86/tboot: Add support for parsing DTPR table and
 disabling TPRs
Thread-Topic: [PATCH v10 1/2] x86/tboot: Add support for parsing DTPR table
 and disabling TPRs
Thread-Index: AQHdiWYPGeD47wXEDkuAcC+Dl3Bedrddll4A
Date: Wed, 16 Dec 2026 17:05:38 +0000
Message-ID: <PH8PR11MB68789AB7B3EE9FF31D5D2A52875E2@PH8PR11MB6878.namprd11.prod.outlook.com>
References: <PH8PR11MB687830DCDAD96872D1F9111A874C2@PH8PR11MB6878.namprd11.prod.outlook.com>
 <f7b7d50f7e1603178f77f8f00ed98c7a5f1ee2dc.1796385173.git.michal.camacho.romero@linux.intel.com>
In-Reply-To: <f7b7d50f7e1603178f77f8f00ed98c7a5f1ee2dc.1796385173.git.michal.camacho.romero@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH8PR11MB6878:EE_|CY8PR11MB7363:EE_
x-ms-office365-filtering-correlation-id: 9cca058c-7371-496c-4263-08df5b96ced1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|10067099003|261102130727099003|261021123027099003|261102123227099003|261009223027099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261021135927099003|261026140227099003|6133799003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: hiHxPMjUhTNbH+U6KVpn9M/MnbcJGrggwdUjdI6Eq2xtSGMSSleXv4VGEs9p1cgGNiSLX9/xrSTQqS7Z19al3LCNqRpLvqrvLH1I9csLfjGltv0WsnpAmgfwLdodyPXbWTO5ZdJdgaiynF/AAH7x9XLboz3d2LhFWl3wUEBevIPEIozTpNFch+t05XcnWJlW5J6sjB+1RskKa4dGi2N0ferNvxi3w135gocB0QVTcEXZimda/1vilbQPtRvzHShkpId0YCqJbVCTopHpXBBvUnP2aZE9+NN52LILi/P9T20Rrhnz29L35HFbWP64wHsWH7JtUD444gazKb/lVMVF2a0Xdj2mNqfmdhxNJKzXfeB2uCmMyJxamw0oe2/2M1TUHrcP/8rLPbzMqJJs1iX8SR/iQmTKdVamIHM4V8acZiHkKOmPxqgW7AA0uzZuyEGY1Ub7vphWoDbrQu37uwJChC2byEW0h+v6/KyLeoObmqjAV7OGdVBBFdd684cwJXNJN1+Cnipf4cGwSRnAo19eaRc3l+LrMtiT9EM1tvyHRRJJ+ieFSAo3JAfzYrM9aujDlaAjkWmLNd05QIJKfbTCR7FHNbDj9mxw6uFizPHOqKh72nkqzRNbv15d6niqI8XWKGTMjSj7CjsWxwYYR9cmctvVG1s7dgh8IjhWnDMMpIKP10MCdKtzf1OIKILxjPdp
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR11MB6878.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(261102130727099003)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021135927099003)(261026140227099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?wlm9QnhHPr28lRH+fJpZ8Wxo5RGclHWVqsBEcsEBJBbKfufvZJUA6YJazbnz?=
 =?us-ascii?Q?FXasKcrCIWXE1qU7/vg+zKGt+rREJAzqJ14AK/3r9E+GmgEupV7UZbaJ+H+A?=
 =?us-ascii?Q?Ss77eZeKVLILrXKS2E8qbhV207H4z2trvdmEaWIFryO6KE1oDquEMsJe+YLa?=
 =?us-ascii?Q?lEfNOMErLiID+IMpaazzZ6OQfi04a7ce/vqwI0KgR56EIKHDXfrrvb7gyFbV?=
 =?us-ascii?Q?iVOy2NRNKeX80piM8oU/aAdUgy0R8mxAQkOMIyCCKorYCjtZ6gVc9oVRw2ib?=
 =?us-ascii?Q?HbuoVJw7rTypiDpduStFwputzkyXgA70Up1v/fRVS+HZyXhojgS4g/YjJSsv?=
 =?us-ascii?Q?6Qo/XURoU+yYuoEBzUTwGM76do42wkfKGr8S9nvLcd5zpVEyUbNtuyCbNGQR?=
 =?us-ascii?Q?jKzZ/agQAkLEponPZmE2XGE8OWOFwdCmNeaZtowi4L+TLlsFiZCY+OZZ3ISB?=
 =?us-ascii?Q?XnMOBOrh2GLB6452rKzNdfdvAL6q3YGe/Neup7EXcft85lu9qrBQUGUYw2jA?=
 =?us-ascii?Q?P10f9zVWZqnpf118P/MYHKcn1NpvSs4KzQD79P/74kMLxWeiJGbgxo77+6lW?=
 =?us-ascii?Q?A1Sh1ieumE3ENY1Ykgt1Ebtot4PDVf7nV9gx9cCHXGZkPZho/ORpheMcGoqp?=
 =?us-ascii?Q?JJZNb0H4tZnm3EQmzmztqPh912FnPCnuUrwP03hqb9gmu06M3FjGzOMrrwb2?=
 =?us-ascii?Q?unNJZBkgSYVz2kEuSesDhPpzdTWyFFmnfW54bRXkSqIJJpeesO+VIUTp5UFL?=
 =?us-ascii?Q?gSjLi9Pjkcgi4mvr9Azh4we8YpsYBRhHTDtou3RzmmamaKdEa1s0NC7Vp+Mr?=
 =?us-ascii?Q?pbez/7eWueG3/d1UQNZuOzzDxQYmIWBwrtWZA4FdFFryP5qdawYX76JVjzKs?=
 =?us-ascii?Q?0EWd6FTLo9F0uUMiLxfVIiArrz0f9omeDWn9clQyAFx2Y+Bh9/e9nWS12dpC?=
 =?us-ascii?Q?Ch1VYE54HPc9iRJwWAJ4vVgEwDYJGi2y8qZLyZNqmtl82npoLSeUbSL8usH8?=
 =?us-ascii?Q?XznXfHKIZza4P27X/35eFmKIT2OFk2w/UIrc//yrrXKCPzjFyTLZk54VcTDH?=
 =?us-ascii?Q?jUNR3khpa7MkMlnh1bxvLMCrhWYWoac2x3vnsaK1z5eKyQuOslUeX17Ye3VQ?=
 =?us-ascii?Q?rwQMK+J2KbJHHQp8H9XMEKUX7cL42sSxuMoRdxF2yW3vsabfkaFP8/DlJ1e8?=
 =?us-ascii?Q?B75mg3ubavLvvFZ6TadNNAEik8CraG3a4vQg03cMZDQpvpNnBOano4IMV9X0?=
 =?us-ascii?Q?E3o6nq73r8KWBB502EBEcGsXBnj1RDTv7RzoeVw0SQVHe1uSfEVBxo5JF8V8?=
 =?us-ascii?Q?TGIgKEjNQzDz+MNXOs0LOqaX3lswHfeL237E58RRvQmIpwAy770CBaUal6kZ?=
 =?us-ascii?Q?DykR83bibjN4mlbZleB5GkNCsrb/puG7A05Ua0P9T8rOUs9zSrZDFIBb7LuY?=
 =?us-ascii?Q?hrBWpER1ARQyi86EueCBz0xIr2VA8wCu3Aj3M4vgVcCKbqpApZ24apdGJOwN?=
 =?us-ascii?Q?ymiZNn5vrJhslF72iLu12kTw4MCT7JnLvreYaVHI2Kwp0BO8xs1JVIRbTBV6?=
 =?us-ascii?Q?t7Xn0ghRSyFzv7Gry3IyjWwtDt/FRv+cXDzL0GpmRRS6qUy2jv3fvRQHxvWs?=
 =?us-ascii?Q?JFcj2d5T280w8VV4EXOOYH6m9DTmbg7BH+RHe3594MFgLr7eoSk1HfePbozR?=
 =?us-ascii?Q?T/Y9PHZM+/0gS1nvUnGOGIeqMlv8i9pRQS+BLiX0uV61XDIx?=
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
X-Exchange-RoutingPolicyChecked: KEa5gKNPWKMQqw/WC/ZURvdOqMe2c7+8wt21aCk5mCRDEyasfwqfsmBp0ISW4TXtwsjiFRIRKBDPLpMSA0u11EFxmUy88iFkUgOmAUv5nzDER9Abx3XqpaKFkqonHkUm2qm9MmAscF55OC0GyRhVUGwOix2bNz81CRt0IU2dfP2iK2xGFHTNsZUaR8f1Vxm1TH9uODlBzUfJEtjctP4atAywyvHgYRcnoNYhPglBSBwA+wQBvMtjc8g4cab/X8W6IBUwFJ9JeGoQNXWAJMwcR1Rqx/6UiFQgxQ7Ck1WTK2p1CE/MtFQ2WyHoDzuif6Hiy/5cIZZ043S1wxFDax9qnQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB6878.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cca058c-7371-496c-4263-08df5b96ced1
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 17:05:38.2274
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: UnY8WKWPqYga72dfS3OV/MpMbuNq7M2yr/wGEL3ZTLbAcRIxPiFDmgVDrUlQr2TH0goDDWXN2koCgt5tBzSMTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7363
X-OriginatorOrg: intel.com

> -----Original Message-----
> From: Michal Camacho Romero
> <michal.camacho.romero@linux.intel.com>
> Sent: Friday, December 11, 2026 3:48 AM
> To: Baolu Lu <baolu.lu@linux.intel.com>; Sun, Ning
> <ning.sun@intel.com>; Thomas Gleixner <tglx@kernel.org>; Borislav
> Petkov <bp@alien8.de>
> Cc: Camacho Romero, Michal <michal.camacho.romero@intel.com>;
> x86@kernel.org; iommu@lists.linux.dev; tboot-
> devel@lists.sourceforge.net; linux-kernel@vger.kernel.org; Mowka,
> Mateusz <mateusz.mowka@intel.com>; Pawlicki, AdamX
> <adamx.pawlicki@intel.com>; Randzio, Pawel
> <pawel.randzio@intel.com>; Michal Camacho Romero
> <michal.camacho.romero@linux.intel.com>
> Subject: [PATCH v10 1/2] x86/tboot: Add support for parsing DTPR table
> and disabling TPRs
>=20
> Add functions to locate and parse the DMA TXT Protection Ranges (DTPR)
> table from the TXT heap's SinitMleData extended data elements (requires
> SINIT MLE version >=3D 9).
>=20
> * tboot_get_dtpr_table()                - function walks through the
>                                           TXT heap to find the DTPR
>                                           extended data element (type
>                                           HEAP_EXTDATA_TYPE_DTPR) and
>                                           returns pointer to the DTPR
>                                           table.
>=20
> * tboot_check_txt_heap_section_bounds() - function checks if a given
>                                           TXT heap section is within
>                                           the bounds of the heap.
>=20
> * tboot_check_tprs()                    - function locates and caches
>                                           the DTPR table and counts the
>                                           number of the enabled TPRs.
>=20
> * tboot_clear_tprs()                    - function iterates over TPR
>                                           instances and disables each
>                                           active TPR region by setting
>                                           TPR_BASE_DISABLE_BIT (bit 4) in
>                                           the TPRn_BASE register via MMIO=
.
>=20
> * tboot_is_tpr_protection_enabled()     - function reports whether any
>                                           TPR region is currently
>                                           enabled.
>=20
> * tboot_tpr_active()                    - function reports whether any
>                                           TPR left enabled by SINIT is
>                                           still active. The DTPR table
>                                           is located on the first call.
>=20
> * tboot_disable_tprs()                  - locates the DTPR
>                                           table and disables any TPRs
>                                           left enabled by SINIT.
>=20
> Using these functions will allow the kernel to deactivate SINIT
> ACM-established TPRs prior to the Linux OS launch.
>=20
> The TPRn_BASE/TPRn_LIMIT registers are 64-bit wide and are accessed
> via
> readq()/writeq(). Those accessors are not provided by the 32-bit x86
> asm/io.h, so build this code with <linux/io-64-nonatomic-lo-hi.h>, which
> resolves readq()/writeq() to the native 64-bit MMIO accessors on 64-bit
> builds and to a low/high pair of 32-bit accesses on 32-bit builds. The
> TPR registers are programmed by the SINIT ACM and are static at the time
> they are read/modified here, so the non-atomic low/high access is safe.
>=20
> Link:
> https://uefi.org/sites/default/files/resources/633933_Intel_TXT_DMA_Pro
> tection_Ranges_rev_0p73.pdf
> Link: https://cdrdv2-
> public.intel.com/315168/315168_TXT_MLE_DG_rev_017_7.pdf
>=20
> Signed-off-by: Michal Camacho Romero
> <michal.camacho.romero@linux.intel.com>
> ---
> Changes since v9:
> - Validate the TXT heap size read from TXTCR_HEAP_SIZE before passing it
>   to ioremap(): reject zero and values that are not representable as
>   unsigned long (i386). Check that the mapped virtual range does not
>   wrap the address space using a subtraction-based comparison.
> - The SinitMleData size includes the leading 8-byte size field, so
>   the end of the section is computed from the section start and
>   SinitMleData header is checked against the payload size, excluding the
>   SinitMleDataSize field before reading it.
> - Check each extended data element size against the remaining
>   SinitMleData length before advancing, so the pointer addition can no
>   longer wrap on i386. Use the same subtraction-based check for the
>   element header and the DTPR element and end the walk when the
>   element pointer reaches the end of the section.
> - Return a negative errno, instead of 0 when TPR disabling fails.
> - Fix checkpatch --strict issues: wrap lines over 100 columns, align
>   the ioremap() continuation line and drop "extern" from the new
>   prototypes in tboot.h.
> - Fix sparse warnings: use __force casts where the mapped TXT heap
>   is accessed as regular memory, declare the config mappings in
>   tboot_get_dmar_table() and tboot_get_dtpr_table() as
>   void __iomem * and declare ext_data_elts[] as a u8 array to avoid
>   an array of flexible structures.
> - Fix the i386 allyesconfig build: include
>   <linux/io-64-nonatomic-lo-hi.h> for readq()/writeq().
> - Keep the TXT internals out of the IOMMU driver: reduce the
>   exported interface to tboot_tpr_active() and tboot_disable_tprs()
> functions.
>   The tboot_tpr_active() reports, whether any TPR is still enabled, so th=
e
>   IOMMU driver can take over the DMA protection, before the TPRs are
> disabled.
>   The tboot_disable_tprs() locates the DTPR table and disables any active
>   TPRs internally, returning a negative errno on failure. The DTPR table =
is
>   located and the TPRs are counted only once.
> - Read back TPRn_BASE, after setting the disable bit and count a TPR
>   as disabled only if the bit is set, as a locked TPR may ignore the
>   write. Treat a TPR whose registers cannot be mapped as enabled.
> - Make tboot_check_tprs() and tboot_is_tpr_protection_enabled() static
>   and rename the v9 tboot_disable_tprs(), which disabled the TPRs via
>   MMIO, to the static tboot_clear_tprs(). The tboot_disable_tprs() name
>   is reused for the exported wrapper, which replaces
>   tboot_teardown_tprs(). Drop the tboot_is_tpr_protection_enabled()
>   prototype and its !CONFIG_INTEL_TXT stub from tboot.h.
> - Drop tboot_teardown_tprs() and tboot_unmap_txt_heap() along with
> their
>   !CONFIG_INTEL_TXT stubs. The TXT heap mapping is no longer released:
>   the DMAR table returned by tboot_get_dmar_table() lives in the TXT
>   heap and remains referenced by the IOMMU driver (e.g. RMRR headers)
>   after the TPRs are disabled, so unmapping it would leave dangling
>   pointers.
>=20
>  arch/x86/kernel/tboot.c | 501
> +++++++++++++++++++++++++++++++++++++++-
>  include/linux/tboot.h   |  22 +-
>  2 files changed, 516 insertions(+), 7 deletions(-)
>=20
> diff --git a/arch/x86/kernel/tboot.c b/arch/x86/kernel/tboot.c
> index 46b8f1f16676e..049578e72a681 100644
> --- a/arch/x86/kernel/tboot.c
> +++ b/arch/x86/kernel/tboot.c
> @@ -18,6 +18,8 @@
>  #include <linux/mm.h>
>  #include <linux/tboot.h>
>  #include <linux/debugfs.h>
> +#include <linux/io-64-nonatomic-lo-hi.h>
> +#include <acpi/actbl1.h>
>=20
>  #include <asm/realmode.h>
>  #include <asm/processor.h>
> @@ -42,6 +44,15 @@ static struct tboot *tboot __read_mostly;
>=20
>  static u8 tboot_uuid[16] __initdata =3D TBOOT_UUID;
>=20
> +/* Global pointer to TXT HEAP base */
> +static void __iomem *txt_heap;
> +
> +/* Global pointer to the DTPR table */
> +static struct acpi_table_dtpr *dtpr;
> +
> +/* Number of active TPRs */
> +static s64 num_of_enabled_tprs;
> +
>  bool tboot_enabled(void)
>  {
>  	return tboot !=3D NULL;
> @@ -223,6 +234,140 @@ static int tboot_setup_sleep(void)
>=20
>  #endif
>=20
> +static bool tboot_check_txt_heap_section_bounds(const u64 heap_end,
> +						void *heap_section,
> +						u64 *heap_section_size,
> +						const char
> *section_name)
> +{
> +	if (!heap_section) {
> +		pr_err("%s section is NULL\n", section_name);
> +		return false;
> +	}
> +
> +	if (!heap_section_size) {
> +		pr_err("%s section size pointer is NULL\n",
> section_name);
> +		return false;
> +	}
> +
> +	*heap_section_size =3D 0;
> +
> +	if ((unsigned long)heap_section > heap_end || heap_end -
> (unsigned long)heap_section < 8) {
> +		pr_err("%s size field exceeds heap boundary\n",
> section_name);
> +		return false;
> +	}
> +
> +	/* Read the size of the current TXT Heap section */
> +	*heap_section_size =3D *(u64 __force *)heap_section;
> +
> +	if (*heap_section_size < 8) {
> +		pr_err("%s size is too small\n", section_name);
> +		return false;
> +	}
> +
> +	if (*heap_section_size > heap_end - (unsigned
> long)heap_section) {
> +		pr_err("%s exceeds heap boundary\n", section_name);
> +		return false;
> +	}
> +
> +	return true;
> +}
> +
> +static bool tboot_check_dtpr_size(const struct heap_ext_data_elt *elt)
> +{
> +	struct acpi_tpr_aux_sr *tpr_aux_srl =3D NULL;
> +	struct acpi_tpr_instance *tpr_inst =3D NULL;
> +	struct acpi_table_dtpr *tmp_dtpr =3D NULL;
> +	u64 dtpr_payload_size, dtpr_offset;
> +	u32 i, ref_tpr_cnt;
> +
> +	if (!elt) {
> +		pr_err("DTPR element heap extension data is NULL\n");
> +		return false;
> +	}
> +
> +	tmp_dtpr          =3D (struct acpi_table_dtpr *)elt->data;
> +	dtpr_payload_size =3D elt->size - sizeof(*elt);
> +
> +	if (dtpr_payload_size < sizeof(struct acpi_table_dtpr)) {
> +		pr_err("DTPR element payload too small for a DTPR
> header\n");
> +		return false;
> +	}
> +
> +	if (tmp_dtpr->header.length !=3D dtpr_payload_size) {
> +		pr_err("Mismatch between DTPR table length and
> payload size\n");
> +		return false;
> +	}
> +
> +	dtpr_offset =3D sizeof(struct acpi_table_dtpr);
> +
> +	if (dtpr_offset > dtpr_payload_size) {
> +		pr_err("TPR header exceeds table's declared size\n");
> +		return false;
> +	}
> +
> +	if (tmp_dtpr->ins_cnt < 1) {
> +		pr_err("DTPR table declares no TPR instances\n");
> +		return false;
> +	}
> +
> +	for (i =3D 0; i < tmp_dtpr->ins_cnt; i++) {
> +		/* prove this instance's header is in bounds before
> reading it */
> +		if (dtpr_offset + sizeof(struct acpi_tpr_instance) >
> dtpr_payload_size) {
> +			pr_err("TPR instance No.%u header exceeds
> DTPR table size\n", i);
> +			return false;
> +		}
> +
> +		/* point at the current TPR instance */
> +		tpr_inst =3D (struct acpi_tpr_instance *)((u8 *)tmp_dtpr +
> dtpr_offset);
> +
> +		if (tpr_inst->tpr_cnt < 2) {
> +			pr_err("TPR instance %u has fewer than 2
> TPRs\n", i);
> +			return false;
> +		}
> +
> +		/* all instances must carry the same TPR count as the first
> */
> +		if (!i) {
> +			ref_tpr_cnt =3D tpr_inst->tpr_cnt;
> +		} else if (tpr_inst->tpr_cnt !=3D ref_tpr_cnt) {
> +			pr_err("TPR instance %u count mismatch:
> expected %u, found %u\n",
> +			       i, ref_tpr_cnt, tpr_inst->tpr_cnt);
> +			return false;
> +		}
> +
> +		/* advance past this instance's TPR array */
> +		dtpr_offset +=3D sizeof(struct acpi_tpr_instance) +
> +			       (u64)tpr_inst->tpr_cnt * sizeof(struct
> acpi_tpr_array);
> +
> +		/* verify TPR array size for this instance */
> +		if (dtpr_offset > dtpr_payload_size) {
> +			pr_err("TPR instance No.%u TPR entries exceed
> DTPR table size\n", i);
> +			return false;
> +		}
> +	}
> +
> +	tpr_aux_srl =3D (struct acpi_tpr_aux_sr *)((u8 *)tmp_dtpr +
> dtpr_offset);
> +	dtpr_offset +=3D sizeof(u32);
> +
> +	if (dtpr_offset > dtpr_payload_size) {
> +		pr_err("TPR SRL count field exceeds DTPR table size\n");
> +		return false;
> +	}
> +
> +	dtpr_offset +=3D (u64)tpr_aux_srl->srl_cnt *
> +		       sizeof(struct acpi_tpr_serialize_request);
> +	if (dtpr_offset > dtpr_payload_size) {
> +		pr_err("TPR SRL entries exceed DTPR table size\n");
> +		return false;
> +	}
> +
> +	if (dtpr_offset < dtpr_payload_size) {
> +		pr_err("DTPR table is smaller than expected\n");
> +		return false;
> +	}
> +
> +	return true;
> +}
> +
>  void tboot_shutdown(u32 shutdown_type)
>  {
>  	void (*shutdown)(void);
> @@ -454,7 +599,7 @@ struct sha1_hash {
>  };
>=20
>  struct sinit_mle_data {
> -	u32               version;             /* currently 6 */
> +	u32               version;             /* currently 9 */
>  	struct sha1_hash  bios_acm_id;
>  	u32               edx_senter_flags;
>  	u64               mseg_valid;
> @@ -469,11 +614,14 @@ struct sinit_mle_data {
>  	u32               mdrs_off;
>  	u32               num_vtd_dmars;
>  	u32               vtd_dmars_off;
> +	u32               proc_scrtm_status;   /* version 8 or later only */
> +	u8                ext_data_elts[];
>  } __packed;
>=20
>  struct acpi_table_header *tboot_get_dmar_table(struct
> acpi_table_header *dmar_tbl)
>  {
> -	void *heap_base, *heap_ptr, *config;
> +	void __iomem *config;
> +	void *heap_ptr;
>=20
>  	if (!tboot_enabled())
>  		return dmar_tbl;
> @@ -490,15 +638,15 @@ struct acpi_table_header
> *tboot_get_dmar_table(struct acpi_table_header *dmar_tb
>  		return NULL;
>=20
>  	/* now map TXT heap */
> -	heap_base =3D ioremap(*(u64 *)(config + TXTCR_HEAP_BASE),
> -			    *(u64 *)(config + TXTCR_HEAP_SIZE));
> +	txt_heap =3D ioremap(*(u64 __force *)(config +
> TXTCR_HEAP_BASE),
> +			   *(u64 __force *)(config + TXTCR_HEAP_SIZE));
>  	iounmap(config);
> -	if (!heap_base)
> +	if (!txt_heap)
>  		return NULL;
>=20
>  	/* walk heap to SinitMleData */
>  	/* skip BiosData */
> -	heap_ptr =3D heap_base + *(u64 *)heap_base;
> +	heap_ptr =3D (void __force *)txt_heap + *(u64 __force *)txt_heap;
>  	/* skip OsMleData */
>  	heap_ptr +=3D *(u64 *)heap_ptr;
>  	/* skip OsSinitData */
> @@ -514,3 +662,344 @@ struct acpi_table_header
> *tboot_get_dmar_table(struct acpi_table_header *dmar_tb
>=20
>  	return dmar_tbl;
>  }
> +
> +static struct acpi_table_dtpr *tboot_get_dtpr_table(void)
> +{
> +	u64 heap_end, heap_size, sinit_mle_size, heap_section_size;
> +	void *heap_ptr, *sinit_mle_end;
> +	void __iomem *config;
> +	struct sinit_mle_data *sinit_mle;
> +	struct heap_ext_data_elt *elt;
> +
> +	if (!tboot_enabled())
> +		return NULL;
> +	/*
> +	 * ACPI tables may not be DMA protected by tboot, so use DMAR
> copy
> +	 * SINIT saved in SinitMleData in TXT heap (which is DMA
> protected)
> +	 */
> +
> +	/* map config space in order to get heap addr */
> +	config =3D ioremap(TXT_PUB_CONFIG_REGS_BASE,
> NR_TXT_CONFIG_PAGES *
> +			 PAGE_SIZE);
> +	if (!config)
> +		return NULL;
> +
> +	/* now map TXT heap */
> +	heap_size  =3D *(u64 __force *)(config + TXTCR_HEAP_SIZE);
> +
> +	/* heap size must be representable as unsigned long (i386) */
> +	if (!heap_size || heap_size > ULONG_MAX) {
> +		pr_err("TXT heap size invalid: 0x%llx\n", heap_size);
> +		iounmap(config);
> +		return NULL;
> +	}
> +
> +	if (!txt_heap)
> +		txt_heap =3D ioremap(*(u64 __force *)(config +
> TXTCR_HEAP_BASE), heap_size);
> +
> +	iounmap(config);
> +
> +	if (!txt_heap) {
> +		pr_err("Failed to map TXT heap\n");
> +		return NULL;
> +	}
> +
> +	/* the mapped virtual range must fit in the address space */
> +	if ((unsigned long)txt_heap > ULONG_MAX - (unsigned
> long)heap_size) {
> +		pr_err("TXT heap mapping overflows address space\n");
> +		return NULL;
> +	}
> +
> +	heap_end   =3D (unsigned long)txt_heap + (unsigned
> long)heap_size;
> +
> +	/* walk heap to SinitMleData */
> +	/* skip BiosData */
> +	/* get BiosData section size */
> +	if (!tboot_check_txt_heap_section_bounds(heap_end, (void
> __force *)txt_heap,
> +						 &heap_section_size,
> "BiosData"))
> +		return NULL;
> +
> +	/* skip OsMleData */
> +	heap_ptr =3D (void __force *)txt_heap + heap_section_size;
> +	/* get OsMleData section size */
> +	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr,
> +						 &heap_section_size,
> "OsMleData"))
> +		return NULL;
> +
> +	/* skip OsSinitData */
> +	heap_ptr +=3D heap_section_size;
> +	/* get OsSinitData section size */
> +	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr,
> +						 &heap_section_size,
> "OsSinitData"))
> +		return NULL;
> +
> +	/* jump to the SinitMleData */
> +	heap_ptr +=3D heap_section_size;
> +	sinit_mle_size =3D 0;
> +	/* now points to SinitMleDataSize; set to SinitMleData */
> +	if (!tboot_check_txt_heap_section_bounds(heap_end, heap_ptr,
> +						 &sinit_mle_size,
> "SinitMleData"))
> +		return NULL;
> +
> +	if (sinit_mle_size - sizeof(u64) < sizeof(struct sinit_mle_data)) {
> +		pr_err("SinitMleData size is smaller than expected.\n");
> +		return NULL;
> +	}
> +
> +	sinit_mle_end =3D heap_ptr + sinit_mle_size;
> +
> +	/* jump to the SinitMleData header */
> +	heap_ptr +=3D sizeof(u64);
> +	sinit_mle =3D (struct sinit_mle_data *)heap_ptr;
> +
> +	if (sinit_mle->version < 9) {
> +		pr_err("Unsupported SinitMleData version: %u\n",
> sinit_mle->version);
> +		return NULL;
> +	}
> +
> +	/*
> +	 * The SinitMleData extended-data area is a self-describing list of
> +	 * variable-length elements with no stored element count; it is
> +	 * terminated only by a HEAP_EXTDATA_TYPE_END element.
> Traversal must
> +	 * therefore be driven by each element's own size field. Forward
> +	 * progress and termination are guaranteed on every iteration:
> +	 *   - the 8-byte header is bounds-checked before type/size are
> read,
> +	 *   - elt->size >=3D sizeof(*elt) enforces a strictly-positive advance
> +	 */
> +	elt =3D (struct heap_ext_data_elt *)sinit_mle->ext_data_elts;
> +	do {
> +		if (sizeof(*elt) > (u8 *)sinit_mle_end - (u8 *)elt) {
> +			pr_err("SinitMleData element header out of
> SinitMleData bounds.\n");
> +			return NULL;
> +		}
> +
> +		if (elt->size < sizeof(*elt)) {
> +			pr_err("Invalid SinitMleData element size: %u\n",
> elt->size);
> +			return NULL;
> +		}
> +
> +		if (elt->type =3D=3D HEAP_EXTDATA_TYPE_END ||
> +		    elt->type =3D=3D HEAP_EXTDATA_TYPE_DTPR) {
> +			break;
> +		}
> +
> +		if (elt->size > (u8 *)sinit_mle_end - (u8 *)elt) {
> +			pr_err("SinitMleData element out of SinitMleData
> bounds.\n");
> +			return NULL;
> +		}
> +
> +		elt =3D (void *)elt + elt->size;
> +	} while ((void *)elt < sinit_mle_end);
> +
> +	if ((void *)elt >=3D sinit_mle_end) {
> +		pr_err("Reached the end of SinitMleData without finding
> DTPR nor END element.\n");
> +		return NULL;
> +	}
> +
> +	if (elt->type =3D=3D HEAP_EXTDATA_TYPE_END) {
> +		pr_err("DTPR element not found in SinitMleData\n");
> +		return NULL;
> +	}
> +
> +	if (elt->size > (u8 *)sinit_mle_end - (u8 *)elt) {
> +		pr_err("DTPR Table exceeds SinitMleData bounds.\n");
> +		return NULL;
> +	}
> +
> +	if (!tboot_check_dtpr_size(elt)) {
> +		pr_err("Invalid DTPR Table size.\n");
> +		return NULL;
> +	}
> +
> +	return (struct acpi_table_dtpr *)elt->data;
> +}
> +
> +static void tboot_check_tprs(void)
> +{
> +	struct acpi_tpr_instance *tpr_inst;
> +	struct acpi_tpr_array    *tpr_arr;
> +	u32 *instance_cnt;
> +	void __iomem *base;
> +	u32 i, j;
> +	u64 tpr_base_val;
> +
> +	dtpr =3D tboot_get_dtpr_table();
> +
> +	if (!txt_heap) {
> +		pr_warn("Heap base is NULL.\n");
> +		return;
> +	}
> +
> +	if (!dtpr) {
> +		pr_warn("DTPR Table is NULL.\n");
> +		return;
> +	}
> +
> +	if (!tboot_enabled()) {
> +		pr_warn("TBOOT is not enabled. TPRs weren't set by
> TBOOT nor SINIT ACM.\n");
> +		return;
> +	}
> +
> +	instance_cnt =3D (u32 *)(&dtpr->ins_cnt);
> +	tpr_inst =3D (struct acpi_tpr_instance *)(instance_cnt + 1);
> +
> +	for (i =3D 0; i < *instance_cnt; ++i) {
> +		for (j =3D 0; j < tpr_inst->tpr_cnt; ++j) {
> +			tpr_arr =3D  (struct acpi_tpr_array *)((u8 *)tpr_inst
> +
> +				    sizeof(struct acpi_tpr_instance) +
> +				    j * sizeof(struct acpi_tpr_array));
> +
> +			/*
> +			 * Each TPR base address has already been
> verified by the SINIT ACM,
> +			 * so it can be treated as trustworthy and used
> safely for I/O
> +			 * mapping.
> +			 */
> +			base =3D ioremap(tpr_arr->base, 16);
> +			if (!base) {
> +				pr_warn("TPR Instance %u, TPR No.%u
> verification failure.\n",
> +					i, j);
> +				/* Its state is unknown, so treat it as
> enabled. */
> +				num_of_enabled_tprs++;
> +				continue;
> +			}
> +
> +			tpr_base_val =3D readq(base);
> +			pr_info("TPR instance %u, TPR %u:base 0x%llx,
> limit 0x%llx\n", i, j,
> +				tpr_base_val, readq((u8 __iomem *)base
> + 8));
> +
> +			/* Verify if the TPR base is enabled */
> +			if ((tpr_base_val & (u64)TPR_BASE_DISABLE_BIT)
> =3D=3D 0)
> +				num_of_enabled_tprs++;
> +
> +			iounmap(base);
> +		}
> +
> +		tpr_inst =3D (struct acpi_tpr_instance *)((u8 *)tpr_inst +
> +			    sizeof(*tpr_inst) + j * sizeof(struct
> acpi_tpr_array));
> +	}
> +
> +	pr_info("Number of enabled TPRs: %lld\n",
> num_of_enabled_tprs);
> +	if (num_of_enabled_tprs > 0)
> +		pr_info("TPR protection is active. PMR will be
> disabled\n");
> +}
> +
> +static s64 tboot_clear_tprs(void)
> +{
> +	struct acpi_tpr_instance *tpr_inst;
> +	struct acpi_tpr_array    *tpr_arr;
> +	u32 *instance_cnt;
> +	void __iomem *base;
> +	u32 i, j;
> +	u64 tpr_base_val;
> +	s64 ret =3D 0;
> +
> +	if (!txt_heap) {
> +		pr_warn("TXT Heap base is NULL.\n");
> +		return -ENODEV;
> +	}
> +
> +	if (!dtpr) {
> +		pr_warn("DTPR Table is NULL.\n");
> +		return -ENODEV;
> +	}
> +
> +	if (!tboot_enabled()) {
> +		pr_warn("TBOOT is not enabled. TPR weren't set by SINIT
> ACM and BIOS.\n");
> +		return -ENODEV;
> +	}
> +
> +	instance_cnt =3D (u32 *)(&dtpr->ins_cnt);
> +	tpr_inst =3D (struct acpi_tpr_instance *)(instance_cnt + 1);
> +
> +	for (i =3D 0; i < *instance_cnt; ++i) {
> +		for (j =3D 0; j < tpr_inst->tpr_cnt; ++j) {
> +			tpr_arr =3D (struct acpi_tpr_array *)((u8 *)tpr_inst +
> +				   sizeof(struct acpi_tpr_instance) +
> +				   j * sizeof(struct acpi_tpr_array));
> +
> +			/*
> +			 * Each TPR base address has already been
> verified by the SINIT ACM,
> +			 * so it can be treated as trustworthy and used
> safely for I/O
> +			 * mapping.
> +			 */
> +			base =3D ioremap(tpr_arr->base, 16);
> +			if (!base) {
> +				pr_warn("TPR Instance %u, TPR No.%u
> disabling failure.\n",
> +					i, j);
> +				continue;
> +			}
> +
> +			tpr_base_val =3D readq(base);
> +			pr_info("TPR instance %u, TPR %u:base 0x%llx,
> limit 0x%llx\n", i, j,
> +				tpr_base_val, readq((u8 __iomem *)base
> + 8));
> +
> +			/* If the given TPR is active, disable it */
> +			if ((tpr_base_val & (u64)TPR_BASE_DISABLE_BIT)
> =3D=3D 0) {
> +				writeq(tpr_base_val |
> TPR_BASE_DISABLE_BIT, base);
> +				/* A locked TPR may ignore the write. */
> +				if (readq(base) &
> (u64)TPR_BASE_DISABLE_BIT)
> +					num_of_enabled_tprs--;
> +			}

A TPR whose registers cannot be mapped during discovery is counted=20
as enabled.=20

If mapping succeeds during teardown but the TPR is already disabled,=20
this branch is skipped and its contribution remains in the count.=20
Consequently, tboot_clear_tprs() can return -EIO even when all TPRs are dis=
abled.

> +			iounmap(base);
> +		}
> +
> +		tpr_inst =3D (struct acpi_tpr_instance *)((u8 *)tpr_inst +
> +			    sizeof(*tpr_inst) + j * sizeof(struct
> acpi_tpr_array));
> +	}
> +
> +	if (num_of_enabled_tprs > 0) {
> +		pr_err("TPR disabling failed for some instances.\n");
> +		pr_err("Number of still enabled TPRs: %lld\n",
> num_of_enabled_tprs);
> +		ret =3D -EIO;
> +	} else if (num_of_enabled_tprs < 0) {
> +		pr_err("Number of enabled TPRs is negative, which
> indicates an error.\n");
> +		pr_err("TPR disabling resulted in a negative
> count: %lld\n",
> +		       num_of_enabled_tprs);
> +		ret =3D -EIO;
> +	} else {
> +		pr_info("All of TPRs have been successfully disabled.\n");
> +		ret =3D 0;
> +	}
> +
> +	return ret;
> +}
> +
> +static bool tboot_is_tpr_protection_enabled(void)
> +{
> +	return num_of_enabled_tprs > 0;
> +}
> +
> +/* Report whether any TPR set up by the SINIT ACM is still enabled. */
> +bool tboot_tpr_active(void)
> +{
> +	static bool tprs_checked;
> +
> +	if (!tboot_enabled())
> +		return false;
> +
> +	/* Later changes are tracked by tboot_clear_tprs(). */
> +	if (!tprs_checked) {
> +		tboot_check_tprs();
> +		tprs_checked =3D true;
> +	}
> +
> +	return tboot_is_tpr_protection_enabled();

TXT configuration/heap mapping or DTPR discovery/validation failure=20
leaves the active count at zero.=20

The failed inspection is cached as complete, causing tboot_tpr_active()=20
to report inactive and tboot_disable_tprs() to return success without=20
confirming whether TPRs remain enabled.

> +}
> +
> +/*
> + * Locate the DTPR table and disable any TPRs SINIT left enabled.
> + *
> + * The TXT heap mapping is intentionally kept: the DMAR table handed
> out by
> + * tboot_get_dmar_table() lives in it and the IOMMU driver keeps
> referencing
> + * it (e.g. RMRR headers), so it must not be unmapped here.
> + *
> + * Returns 0 if no TPRs are active or all were disabled, negative errno
> + * otherwise.
> + */
> +s64 tboot_disable_tprs(void)
> +{
> +	if (!tboot_tpr_active())
> +		return 0;
> +
> +	return tboot_clear_tprs();
> +}
> diff --git a/include/linux/tboot.h b/include/linux/tboot.h
> index d2279160ef39d..cf68dd7084d23 100644
> --- a/include/linux/tboot.h
> +++ b/include/linux/tboot.h
> @@ -24,10 +24,17 @@ enum {
>  #include <linux/acpi.h>
>  /* used to communicate between tboot and the launched kernel */
>=20
> +/* TXT Extended Data Element Types */
> +#define HEAP_EXTDATA_TYPE_END   0
> +#define HEAP_EXTDATA_TYPE_DTPR 14
> +
>  #define TB_KEY_SIZE             64   /* 512 bits */
>=20
>  #define MAX_TB_MAC_REGIONS      32
>=20
> +/* TPR Base Disable BIT */
> +#define TPR_BASE_DISABLE_BIT  BIT(4)
> +
>  struct tboot_mac_region {
>  	u64  start;         /* must be 64 byte -aligned */
>  	u32  size;          /* must be 64 byte -granular */
> @@ -58,6 +65,15 @@ struct tboot_acpi_sleep_info {
>  	u64 kernel_s3_resume_vector;
>  } __packed;
>=20
> +/*
> + * structure for tboot extended data elements
> + */
> +struct heap_ext_data_elt {
> +	u32 type;
> +	u32 size;
> +	u8  data[];
> +} __packed;
> +
>  /*
>   * shared memory page used for communication between tboot and
> kernel
>   */
> @@ -122,6 +138,8 @@ struct tboot {
>  			 0xaa, 0x19, 0xea, 0x4d, 0x5, 0x7a, 0x8}
>=20
>  bool tboot_enabled(void);
> +bool tboot_tpr_active(void);
> +s64 tboot_disable_tprs(void);
>  extern void tboot_probe(void);
>  extern void tboot_shutdown(u32 shutdown_type);
>  extern struct acpi_table_header *tboot_get_dmar_table(
> @@ -129,7 +147,9 @@ extern struct acpi_table_header
> *tboot_get_dmar_table(
>=20
>  #else
>=20
> -#define tboot_enabled()			0
> +#define tboot_enabled()		0
> +#define tboot_tpr_active()	false
> +#define tboot_disable_tprs()	0
>  #define tboot_probe()			do { } while (0)
>  #define tboot_shutdown(shutdown_type)	do { } while (0)
>  #define tboot_sleep(sleep_state, pm1a_control, pm1b_control)	\
> --
> 2.43.0

