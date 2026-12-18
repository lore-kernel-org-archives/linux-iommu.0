Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797579394;
	b=sbcEpOkFL2IDdqeapYi7fLx9eUxKSCZcky4IEZbWWcK+a2rmPR+2I5M1+gPqXD50FOHC
	 5sa8HWiSSwXvUmcO8N9wt3xm3ucxFs1n1Yc72T36cBFEwBiE+kTAhVAf8j09yRopDp7Ml
	 lriI5qYwyu0iVq7Dnj1BvXYi5Hj5d0Snpq8WoJulvpe0zwd4sykY8zaANVZ9gfzjVI7Mv
	 AhvMhewWStYLp28x75HbaEo9OTybszdUjfqqaKM4LEGv+WbhA+MXMEQSAFlfpu/rPvf+E
	 g3l2TaE80kc5P/T222pkxR8P0YHbiDlUxieELvrEkKouIZmFGVQfM9lIB/geNS6M+Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579394;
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
	bh=de1HbM2uw0jlt0k3dDtEuPRKVpBUPG80r2XXel4o9H8=;
	b=JdazQiPGucUWck4oxpHCGePQKf5j+freAedQCPvWkKAUzEO7KqNOQlOF0uM+JRbn0Idc
	 3CTwOamPzEDAA80I3OjfoMuq3gLqET+cilJU3Il1mRKqDQHWKeDlEpCRS+vuj4iBdYhAv
	 q+47g6+vfMVH1eaDRaO/ntkwS89LvEQ1lwL7XSTNED6hBahXaSjAK7g4bHfyoUUBehXAf
	 Mn+qi6v/IvjOnq6lSQfcpNzk8mkdD/g/NW6B7zzpQd4ySNLbyLunAJcl7Ma1Y916KbZrS
	 0pzG+yAyakmABFrHS/kAo170mjG3CL0Qu1YjDFassrtgmmD0arEpTN3LQ8nRRUQNX9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e4oGwPyX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC17606A339;
	Fri, 18 Dec 2026 07:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABC17606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e4oGwPyX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797579394; x=1829115394;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=vaEc7rb5w670siwfUBHLvc/Nzkts2fA0DbG0Bny0aiU=;
  b=e4oGwPyXY2QrVU4JtjPWKBIQ94X39AeLGh1ayzaiByQkK6qBI1SbbwW8
   vxpn1quZMEDGtDCDJee4yqj6+xIVHJ8wH4HnLpjAtY78OYuKdb8nl5PYv
   NTFLOm7cxC4AdTqghQOeXvc6P/uLZP7Li7+3dycsuN7lQEiKj61gH8p5e
   cLq5tCQ0dmftB86Hbdx87CzKjTnTpn1vgJ2VKncHfcF50HbkMMFRWmUsq
   kyKsJuPGQorWfHOzMHjHO2taMm6hbad78f5IFXDCvbCDXsWvfu9SagADp
   RNDoH9TRj+aSv9XBGi+RhFT+w5/pTBQmUCWDalL3e10UkKi5aWp3rD5Od
   g==;
X-CSE-ConnectionGUID: FTfrsxveTZyrnDVF2hERUA==
X-CSE-MsgGUID: 71UsTbxuSyGibFz07cnYYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1490360"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1490360"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:36:33 -0800
X-CSE-ConnectionGUID: MvtWDDCESgiRMP+keZQCdA==
X-CSE-MsgGUID: KfoUjZZ+TU+0Q20f4mXZhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19624018"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 23:36:32 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:36:31 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 23:36:31 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.55) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:36:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P0EyG7lej/kd3r9C6ZPFJtM0C+1/CPvcbs+k4zFXlko0ppQmWc6S0bhAQIGkX7IdS1vDndyel3J38USmaP4LVhdOmN7bTLcx/sTuk/cebCvdjronHB7jOKdGlfncM6YZhTYMxhnJYhg8V/DFjDMgt6g2AFSmRcVH+FJeISM4fHjEn5jgxK7XuACQ1dL801He3EE9C3JWDxLJ9p/XliPJIXxg4r/pNMhNf5nfyuR/l9xNvpDOxxRWm1pqcnytblqa2WDsmvhFxy4/ifVC+M9Ja0Qxb8zu2VDO1iTRjG1NERu8z0EDKfkgX2Lf1NhUF5h3Cpp3946NTq26Xzu3KUTUgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=de1HbM2uw0jlt0k3dDtEuPRKVpBUPG80r2XXel4o9H8=;
 b=tRamCZAtcvloTkkb2HFn4QWF9rUzt9ad6Vbw5IpWw2OZhtKP++tMHPHJNoXqXsBpRokQ4USDOWvX8b+isMgJzhsy2+KQVySU5IUHRa+T75DQ9uk1a3dyRYs6aS+5bh1EGQmiAUK1be/Wi+FqQwad2oK9ezb8vmOa9TQ2ZE43pCLsATh1Bzl3FPz6gUtmlcdZdgfeTTCJv892e7q6wHvbZEh2st+DXcq4fglvj/RPz7AcZS8xeYBrbsG8jBsbydA5YeYH33D6NiVOkovqXu2pjFUAN05rwn4CBvFOZrCWoDyv4uY5jkJXa95NxiB/op67VWZ1YB/R3PNKNK74xttqow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB4844.namprd11.prod.outlook.com (2603:10b6:806:f9::6)
 by CO1PR11MB4867.namprd11.prod.outlook.com (2603:10b6:303:9a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 07:36:28 +0000
Received: from SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb]) by SA2PR11MB4844.namprd11.prod.outlook.com
 ([fe80::61e5:7b38:b8a4:1abb%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 07:36:28 +0000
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
Subject: RE: [PATCH v4 1/6] iommu/vt-d: Add interface for tdx-host trusted DMA
Thread-Topic: [PATCH v4 1/6] iommu/vt-d: Add interface for tdx-host trusted
 DMA
Thread-Index: AQHdie8hQf/xcTRnA02lLlwHJ0znb7diacYA
Date: Fri, 18 Dec 2026 07:36:28 +0000
Message-ID: <SA2PR11MB484404DC69229FE5FAD7A13E8C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-2-baolu.lu@linux.intel.com>
In-Reply-To: <20261212035940.504658-2-baolu.lu@linux.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB4844:EE_|CO1PR11MB4867:EE_
x-ms-office365-filtering-correlation-id: c4344064-0019-46b3-a6eb-08df5cd9a0cd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|38070700021|261102130727099003|10067099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|5023799004|56012099006|4143699003|11063799006|3023799007;
x-microsoft-antispam-message-info: 20nMCjVX5BGdHQt8bwMnTLQCvSkoRxfnzYVyi5uciRA8cFo8S6nfa5HSQ9REG7SOCptGpaA/bk4PRrn0er2o9lpklOT0L0cgmoVeGui7Grp0imwgVmcaySIjQWSrgDY2s5gmc11oxf7/YevnAdLO9rQeK+8pMuGI7YwRAp7PdL5kKuEc5UrEhg+1NmQXWWt/wf7KQD+iZTSVgIBqvHHYLfPDVccQ2HfzOQLUWemHA5RUucB+0w+k8ZEJzW+EhxHjCkfNh3WPZ+jnspO5h1br+vvJ9ZdGeG/0XGAHojR/60x9GYfsXfteqtbkFx6vJdoPeFsth2wudGqwE65QhR3HFf3UupqTznqTRhJ7LiDJ7/iYqKkqvn4+1xrqM0Iggqtxrjx3iSe1z0F8g42gADiA79dYt14JT8+UVwbve0EUbLVm4jiNydYc0qiIkOr97PbkexYZwghHWmUuV5EuPloYQSKFifiqphEwb+AA3l/zGV2eqECS62I2vjODQd0c0WqXYDKalajdeP2f+xL/sliEmGL+tXNGfysFL/m2PhMVR1JWNDSo2uJo6dEhFrpc3kj7do/XUn4NYkOZES+pOPY5oXh9S6Ci3S831+WqoF94QIydbaKXfQYg9FUbuDMsyaP6XgzXerc7Waro2UvbYZrvw2/8ofNUTGZCB1yX3zqZof4eVsLQKingtNgnPe7iYUuvOm+PBhcP+TxTEZvQNkj2NgtjP4usonmYj5gPOI+BKas=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA2PR11MB4844.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(38070700021)(261102130727099003)(10067099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(5023799004)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?d0Gtz9xOj6bXh4su+fXgVBX2bRtaxlpyjZcd10oR6f3SH3x9D9N65QOB7l7i?=
 =?us-ascii?Q?8zx4XI5PafLOGakH8NWv58z0rzcxYhFeSLAk3gOtL0mepCi7e8TAivHWzIG8?=
 =?us-ascii?Q?hbuRqcAIIErzS4vVg0984jdjQ38Wcm8vTvU8Ykrd1IhbhbY8lbzwWLczqE8w?=
 =?us-ascii?Q?oCXWufJEw6BckKXda8H1ZAPR+dIe0fgSovJq7e1avBP/HL3qZsurY2GAgGBZ?=
 =?us-ascii?Q?ZUfc6yLu1EFjiKfsFVGMoWniswxOUbe57FWMWo7W0ezUjZAbAl3lwLftu/7D?=
 =?us-ascii?Q?8DoLzbexYUxJ+i4qfmP8TuGvHQy8HiKggRMLtytkZ58VDDV2MPI2PVg3N2I9?=
 =?us-ascii?Q?+EOAFsLbybxHcQRdWc1coTsklx86oJ+MbmHjSBqHKYVxXyQg/GLD+qk38u7I?=
 =?us-ascii?Q?hFmotZ4+8bC01AgIaL11Ph0fgBZH60/TCaQtOwjTZvXBFV6AlDE1U1CWQVce?=
 =?us-ascii?Q?aypkIYJOt+G7NKF8bq1a/0AypNMxSUtz4L9bNpMstKrMLmL572xoAeajG77w?=
 =?us-ascii?Q?o1lS//d5qYGoUNalGBVqCB8mzgbnSxFQj6YVC7welw+l8Do6r4KokzlC88y4?=
 =?us-ascii?Q?EXlZDfDk8dPylivWLCl0msPxdZZBpL80kqTZPTPkY7TytsWZNvmux2tkSqbl?=
 =?us-ascii?Q?4N31szvOLwV1e66ZISczyimuZU4/x6mPjRqbBKdBuaSa4s3d912YaTIePPPa?=
 =?us-ascii?Q?q8XawG0kKX2QFm4lVCico7vpYxhrZwh/gAkzLlq0SNwAk1m0pDbH02EgwgEQ?=
 =?us-ascii?Q?jXrkY6F4WdvkVESovKVL27AMJSBKbsruCnKLNLu+Y7hxsEcPee9+2ZeTd7oi?=
 =?us-ascii?Q?0DMvCBZJE9ZSz4R2S4JW/nEtBGGR8iVSk5NGK6ygHGMl/eZs9RFa/yd2ZHdV?=
 =?us-ascii?Q?41X/LXO3FlUq/rULj4y3XDRua6D0Y54hVptuoogH8cLgfnARb6B6SxBVSMyz?=
 =?us-ascii?Q?TrvRjrTA2QcqYfmQPbwxghL5DI3W7KwBy0XjTQNfIa8CsmFEbwW2Yuh1IxTt?=
 =?us-ascii?Q?Wmha8OnRInaxNtznrWiIY5dmh8qLqHVI4wNte9xHVZauXwchmrFzXJEjQvBV?=
 =?us-ascii?Q?k1JtxIr7HXynd6MwknRV1qEEPA2mH8VzU/1nuvyGoHOjvBDn2kUI0EgB+dH8?=
 =?us-ascii?Q?YI5ee97elL7b/EItQEF+JKiwynmVHamckpA/GUtlTmCg6Xsne3Ot8JdJrlPo?=
 =?us-ascii?Q?m2i0XgBbRL42cCuMjEkPorN8+UpnaH/sXaLXp7iX1F+Do7Vv59zCIqJRETpz?=
 =?us-ascii?Q?XM7E73CZbsg/vXchJQYUj/4fEvtN4+TdvVV4WYe0TizgQ96k5Y9Ojb1Z35Rb?=
 =?us-ascii?Q?GFdSlGr0FDh4rtxjKAL1CUHCA7ylluTymyDUoGaa2sYEReq1jV2VDLIUQa22?=
 =?us-ascii?Q?oAaJdbthR5pR/OY5IHXTHAQhnzyElJlr0doqiYJ4mulrq91h4c69RTmBpBDI?=
 =?us-ascii?Q?s8z0+RMqO8IN8XMtnVvr3g0SA6i5iB81XPoZHKoZpUN5Zj/1m5I6mgFy50Tz?=
 =?us-ascii?Q?EnH74lwkBzm0mSd7VHZhaxvqlaNsNwEkSjaK1K/I4tjurzRWQDrO/cSNGIve?=
 =?us-ascii?Q?JUFo56PvekXOiIUQVADcHpSxOld6L8HkjHYFaPz7jZOCj4/wBRNnMwlTpNy2?=
 =?us-ascii?Q?/vJ+lB2717Xzq/aifdf1Fclku0FfL9j96eyoYoXSrYa3aJVdZIlJCVBTcTgM?=
 =?us-ascii?Q?LsjFTusy8WeNHLZ6/CHp8S80WUBYUGY/mUIwK3KK3RlCvNTg2tjCqZwq4XTF?=
 =?us-ascii?Q?ddqdtrogMg=3D=3D?=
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
X-Exchange-RoutingPolicyChecked: XR3kRb8oDZ59gxbPGIj4pxSQ4ouBbakMCKw6Wwxn7YQVV7R4s+jM4ikf5EsaP1yLJfd04ylOdP0vS0bRntzH1Q8/jg3lnNtRXhuPE4saEPU4BU6WRYlIfclMlBncSiqZ1sGLLAscZ3bNDFT+tlwI3V/s8S2t8eyx87oeaexgwqGyiQrLUc85lAnqTHb/Z5RrDf3Q0vB5pgUhsp/jFehuvOc8fuqGFn8jF9ck1TmNH6JiE5PdcMGDCHVUkPiQF+L/GZBsooaz5685x0dK01UKuxU9Q8fxRPfMYZZGZE0SqF1rlm4EGXtgRYz4cQrtT6qqzJZVl8juXm2zm16oOQFohg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB4844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4344064-0019-46b3-a6eb-08df5cd9a0cd
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 07:36:28.4866
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rBtdnHBwoKh6Suv8ntH+60zOnWnKgUGTO0SPW5wYVxYwPVGR6WQvVAknNmhO0BcfN4c/R/USr1TuvUIjB1vfjA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4867
X-OriginatorOrg: intel.com

> From: Lu Baolu <baolu.lu@linux.intel.com>
> Sent: Saturday, December 12, 2026 12:00 PM
> Subject: [PATCH v4 1/6] iommu/vt-d: Add interface for tdx-host trusted DM=
A

remove 'tdx-host'

>=20
> An Intel IOMMU supporting trusted DMA (ECAP.TDXCS) provides a second
> set
> of DMA translation resources managed by the TDX module for devices
> assigned to TDs. The tdx-host driver puts the IOMMU into TDX mode via
> TDH.IOMMU.SETUP and exits it via TDH.IOMMU.CLEAR.

"An Intel IOMMU reporting the trusted DMA capability introduces a TDX
mode in which a new set of DMA translation resources, managed only by
the TDX module, control how a device accesses TD private memory securely."

>=20
> Because the VT-d driver holds the IOMMU hardware information and owns
> the

s/VT-d driver/intel-iommu driver/

as commented before, let's try to minimize terminologies. This series goes
beyond the IOMMU sub-system so we really want to be precise with descriptiv=
e
words for others lacking IOMMU background to understand.

> host hardware state that the second set of DMA translation resources
> depends on, add an interface for tdx-host to query these parameters,
> acquire that state before TDH.IOMMU.SETUP, and release it after
> TDH.IOMMU.CLEAR succeeds:

here we want to say that the tdx mode entry/exit is managed by the
tsm driver which needs an interface to connect with the IOMMU instances
enumerated by intel-iommu driver. The architecture also imposes certain
restrictions on the host-side operations.=20



>=20
> - dmar_tdx_get_params() resolves the DMAR unit for a PCI device and
>   returns its register base address (used by the TDX module to identify
>   the IOMMU) and NUMA node (for TDX metadata allocation).
>=20
> - dmar_tdx_acquire() runs before TDH.IOMMU.SETUP. It checks required
>   preconditions, reserves the upper half of the domain ID space for
>   the TDX module, and marks the IOMMU acquired.

I'd move DID reservation into a new patch.

>=20
> - dmar_tdx_release() undoes dmar_tdx_acquire() if TDH.IOMMU.SETUP fails
>   or after TDH.IOMMU.CLEAR succeeds.

I still dislike leaking dmar into interfaces consumed by drivers outside of
iommu. 'intel_iommu_tdx_" prefix looks a lot cleaner IMHO.

and let's move them into iommu.c.=20

dmar.c should be really about init/enumeration/hotplug/etc. iommu.c then
includes everything about run-time resource/operations around an iommu.

previously we didn't pay much attention on it. but gradually we should make
it split more cleanly.

>=20
> Reject DMAR hotplug on units advertising ECAP.TDXCS, as no platform
> supports both features and this keeps cached DMAR pointers valid for
> the system lifetime. Export the new symbols only to the tdx-host module.

" Reject DMAR hotplug on units advertising ECAP.TDXCS " should be in a
separate patch. It needs nothing new interfaces.

>=20
> Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
> ---
>  drivers/iommu/intel/iommu.h |   3 +
>  include/linux/dmar.h        |  19 +++++
>  drivers/iommu/intel/dmar.c  | 139
> ++++++++++++++++++++++++++++++++++++
>  drivers/iommu/intel/iommu.c |   7 +-
>  4 files changed, 165 insertions(+), 3 deletions(-)
>
[...]
 > @@ -47,9 +47,28 @@ struct dmar_drhd_unit {
>  	u8	ignored:1; 		/* ignore drhd		*/
>  	u8	include_all:1;
>  	u8	gfx_dedicated:1;	/* graphic dedicated	*/
> +	struct mutex tdx_lock;		/* serializes acquire/release */

this can be moved to struct intel_iommu once the majority logic is moved th=
ere.

[...]

> +
> +static struct dmar_drhd_unit *dmar_tdx_find_drhd(struct pci_dev *pdev)
> +{
> +	struct dmar_drhd_unit *drhd;
> +
> +	if (!intel_iommu_enabled)
> +		return ERR_PTR(-EOPNOTSUPP);
> +
> +	guard(rwsem_read)(&dmar_global_lock);
> +
> +	drhd =3D dmar_find_matched_drhd_unit(pdev);
> +	if (!drhd || drhd->ignored || !drhd->iommu)
> +		return ERR_PTR(-ENODEV);
> +
> +	if (!ecap_tdxcs(drhd->iommu->ecap))
> +		return ERR_PTR(-EOPNOTSUPP);
> +
> +	return drhd;

can we use device_lookup_iommu() plus a check on ecap_tdxcs()?

