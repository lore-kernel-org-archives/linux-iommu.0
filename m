Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825087;
	b=V8nLGPEGGNQnj3cHvpAC62vC6XwJnckTnwbkA9oGlCUO7hnCkLYKWXAF5PfuFgeaMdEm
	 rHay768sgR+eLIONqWflKHjiFEOkjLZphI/3xA/Y/qXDeWmR5qzRjVC23h4FweHZF7qFH
	 6ygsoIOJqduLTQDBh4PmhE14Wzi1rQrwRLEw+wLGn0lS4NEG1UmUO+bJZy6xs/APKlpvJ
	 1BkyJ+QNmD8ca0qFkFM0FExcXeK2PDDUdMn5KFoXjzDD2iJp/791ubVMDZ9Vewbet+Ejf
	 84mVwJT9asDsxkd/G1V2sAXRj5QyD4W8mXoy9109l7yBgSXg+RMrkqjLOgudDhZQtCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825087;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=d/Cw4QZm1nK3x0bblbXT7zD3oJYA3rPfbY32kNTrN0o=;
	b=aHf65WeGmyyyU1u2SCM6VUn9Ui9FxYxwuRnCH19jiyT52Da/DwIRc4jqr223gzMhj0oE
	 0o+0g02d24eXecmNeVUmrwAHXHbNumcnO9tf9SpLG2NNI3gE2gBC4b6xz2vS9bts90OiF
	 3cDgE/gw755bFtqKrc7ePS0Bwlbwu4D/VwH2xUngF9s7Fcz6LeT9LvMejwoaTDXDARhN7
	 vHhZuaU5cuPA8Ehq9a8Gez+ZDL858WYMe+dKzqwEpKc6lJL5RBvPMOseo7lqUVlylZmdn
	 ZdH+a0BHXdWA9RtV3dqqcegJga9BV9ip9p7zC+0UfIxwrrdIwaWZexxB1egyWt0wU3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="IwtkY/bj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.65
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012065.outbound.protection.outlook.com [40.107.200.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53071606A330;
	Wed,  9 Dec 2026 14:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53071606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IwtkY/bj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dxtwPgv9WYh+P7d9SRQR6UyqBSm0RXGg4HV3DK+x0emRTj6HNS4akmPZPyOrAzBsnQxgmvnAW2W5KleNNuQoldgLNDnLkD/Duy0V/qI13G00wAGsXvlajPN9JWckPwReu8Wd4EMs7WH0+Qzl7LYHDpQzOQxE4+NCQ/l38FUzgKJ89iy6wCQzLNGslksRwNcpp3uyFfbs98kvyu741N/JU5HHyhHLc+FYAJ7XG8dOk+zuzUjOyl7/DKjeofhdX4WKlJeJlMYO4oRymLzmJzJ2n/b6/3SDAD5c3p/PLH9qLfi8Q/FZPN+hpgNkpWpM4Sxk8yDcXm6ecvkPq+iqxbCHBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d/Cw4QZm1nK3x0bblbXT7zD3oJYA3rPfbY32kNTrN0o=;
 b=Tk5iqjMBrD3crmd9P/IvSJpUHetP0SegTi//19im+G9s8+ewbCY48EW9TgTS7KgeRhGmaW+uQQ7Lo3AWX8nVWoz0l5/IzV6Sl5MpUiwAX2a/a9HpiTwVM3t4OEaWxBIGngWTHiC5SgSWjfYV/nnES3O2BErbWVHSpFpAaqk1G8qmcJbWyNN5kqJAP7KU4W1T9JeageAdxrMRxd21dtt6FlWrdBn1F3k46DuFT0JZLuZmwEYzuE2CT4MlktlQwwaDz+sZE5WlPzoUp+cH4wNoassXGUC5/pkyNPaXnWo/Ds9ej3+C/UP5YgtywSu9JxFf9FDsCeoaC3Jy3KnuHcarhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d/Cw4QZm1nK3x0bblbXT7zD3oJYA3rPfbY32kNTrN0o=;
 b=IwtkY/bj3/aqnf8WHNwPvYPEmObNfsgK68w5eugJFThgTO2BQ+57yq2UcxFJfVdq7SJ6ivamv+zqWqOpXFHt7mJoGD08kmfkZleNCyKFXB9HWYNcBHvE5kQoSKsLNGKPJg9e8oKH+gcH57FmP0LOxfrc1jl5CmZnz1r8lESqAkGRj5E34rI1bRlOHHYBcF8vJuoNFb15UhL4rZTcTEwi7OSehbvoZT8YrjS1QQkMgDCyefx+M/rnrDx48Cwz42xtXQeZWfi6I3Rqv2RVFVA6BOUxfvAkryoL7aSnb8suyEtlA44jF5QTWK9ckfPtHWqU3nlutgtxkOZ1wAApyFwaKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS4PR12MB9769.namprd12.prod.outlook.com
 (2603:10b6:8:2a9::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:04:28 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:04:28 +0000
Date: Wed, 9 Dec 2026 10:04:27 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, "joro@8bytes.org" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"rafael@kernel.org" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	"shameerali.kolothum.thodi@huawei.com" <shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 3/6] dma-mapping: Keep DMA memory private for capable
 devices
Message-ID: <20261209140427.GQ139675@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB483569F52FA5BF2896719B028C552@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB483569F52FA5BF2896719B028C552@CO1PR11MB4835.namprd11.prod.outlook.com>
X-ClientProxiedBy: YT2PR01CA0010.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:38::15) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS4PR12MB9769:EE_
X-MS-Office365-Filtering-Correlation-Id: 2586369b-6c12-4359-7012-08df55fd5713
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261022105027099003|261026140227099003|261021135927099003|261021121427099003|261028144727099003|261102123227099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	eiC43FVVvYyX2DP3mNHi7y0RVXxF9fW4L2Y0ctYdeJxeu3/QobEXnIiO7Ebi11UQSg4O6j3J8ZSkwaI4fgaV7dCj2dGPFdfYcSy2rUvFLK5kzMFw6g+j/yFzIAEe/C9NCgQO6Hb3kIVSVMRPBe1VeJTBQtGSDNC03I0Jhv2oCWhrAabePR10KBTHvsg/2Sxs/SgQ7/SBzfLmteMy6sNWkKrncg1qLBHhB43ednAQooEzvwnMgY+98CGLlOglKzRBlHuhJtqA7NxnTsI8XbyJ1AeFKgCVzxZe3kMIOD4EzDBejz4T7ttizgdoRukKvmaGotkZmTSFGulLW1H3KqeICzVGdol4tWlPc+A0oLExW0hpT7k+ZXO76nVkv0SnslBC2Vx7uYKbFxQrQL85UFGtjtufyd84QXlQMKXjqboBiWcRO1/KpK/Abxin4NEszXOCMZX2wKNLn/26xEXdnRSkipvYUx3JlNFfc0Ty53TUrtheTRYMywzBec8cUrEj7RNSRdjeu/4opP22f+ha/UNwImtnp5SDPiZtseoU5OxyK+r7/bb13zhGMPiVhsgmrRKQj1swYCl4wRgl06OEXaDbR+ZRdRaylj6m9QQ+hBdJSxBiWC+RAvbwcqORf2ZgQJO+10k0FhwRy27e2pV0BX9jVGux/8FJw0JWoARjkSu9nos=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261022105027099003)(261026140227099003)(261021135927099003)(261021121427099003)(261028144727099003)(261102123227099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qmUCWJoNHObQfMEhIIDqUnzQutbZ9AF8Fm0homKSZcHu0ItfMaoeUdRbvx31?=
 =?us-ascii?Q?+RGgslBfUQmfL2mUkxC74s+zkzga7YW/gQysc/ACbGqiDpkqkYEAChBne9NQ?=
 =?us-ascii?Q?+NyG4AkMT1Gac570dhNnXM/h7K25g1wHC10wG5baLD/mWcv9Hw1F8elZuO5w?=
 =?us-ascii?Q?uX99ZS+x//huoH2HqABqlHPjeiSjf6MPtTAkJsJFf8uzQRK54iHCDQDHOXMc?=
 =?us-ascii?Q?Hcma0GOTp0RD58QtUXr/6J2nO1HM9kBHKaUe3HOHLGjdCtfsaVf9L8l4Wlk9?=
 =?us-ascii?Q?qa+V1T2YZHyLfeMQ5FoxnSCeAW4gFuABeVyevoLT3toCyE5ctM8LFh+dYqQv?=
 =?us-ascii?Q?eGwbBj6v8W5e+Bb7DrSfH6StoqnUfnM2fLlA9otkOtVOwLrs10KkvkfX+j9C?=
 =?us-ascii?Q?h7uhNnM51kWblcV3+2ZctNZxn5C/ytYMtnanunfIJo4sNxZy1JvWD0Z/ilx2?=
 =?us-ascii?Q?Sd9wwipznKcl9kvUmBFA8xjUXTDLbh0G+rQw3qfjUoiH3fcGs9LAGRxRHCZt?=
 =?us-ascii?Q?n3dTH6RbLX2XX85RVPSPlbIqIf88lTF6/q7v+tzUkrg8KV26ELGdiGiupvNJ?=
 =?us-ascii?Q?RSH5RvmL9m1639ZI0ttqAKhSyNgoDaZ8VI9u8+iWYBdIYJ8rGdcxaT9Sg+Uv?=
 =?us-ascii?Q?U0t0eL0a1t1g0TFUdbfbm7oko7trElNJUV+0YkjEYFbBdRi/T/in6Bo90WWp?=
 =?us-ascii?Q?BSIn3DXz67Z1BznZ+26kSKlnHdva8ghB6zkFEhzIeP6jAn+QURxfBVteTxla?=
 =?us-ascii?Q?lfCO6QMXRxT3AlYX5sYewF6v5H9xkU09Ypf7hmpv9IWX2UaNS/jcfbr6ZbYv?=
 =?us-ascii?Q?evCQ7U71FH31oMzSXVaYq/tCSh/Zza/bFXHo7zev76hqaHyULn5WqcksC2al?=
 =?us-ascii?Q?wjOFdppvLXo1X+H/MrkhATix4SPxzKJ66qE10rXrFlUH9l81fIxbuvgJIL47?=
 =?us-ascii?Q?GCOX4LInMaDEcD/hf10lkSRXoJAB4k8gZoTpdjmo6F5xO9rnYpkNV9kmoMYv?=
 =?us-ascii?Q?8BUz3orjwDrQ/psy9fqkgEf5NLRpZqYOOw+S/fSKwJ07m7L8zj6RF+EUuoTO?=
 =?us-ascii?Q?XbEBdfPKrxn4wxiAq2+jeOANonO3milCZLMZ2Ga9dfhu6vhTL/Ek9WuNssoJ?=
 =?us-ascii?Q?h1nOrPdLU2R1AkKq2XwCZFp3mCIxbQwaRfAPj+a+pO6nD4+tssCbuigRW6D8?=
 =?us-ascii?Q?K/tolKhLpUq2ZIrqJbf8qsfzhkg1n7vUoT4Dz5rOCf90G5vo4dRhZ7VrGGPi?=
 =?us-ascii?Q?SHjk6QpmPyvnkwe7uLxJBnBZb2S7WkhoSOShd1ATHl6gF7yQL4yFxwZ94L55?=
 =?us-ascii?Q?2mkXdJvB5c8lXfUY0HU9+aB1okgdyQT/+7h0YFdGs6OSka38bmQclm3DBKp8?=
 =?us-ascii?Q?gTkPNGTq2zw+lKIaVK2vuonGexBMDBmUX96CKcVTDcN+esCkbTFYKX3L5o+7?=
 =?us-ascii?Q?5l0CwsEqJC8rpvQCiAOjkxm0yUK6xFD8uQuNHIsBKygj+JhHcqc1Ld7Y9qHY?=
 =?us-ascii?Q?6+sDyAshca0a21/UCDlZTQDuLO65lCBlh2NZgHjDWML+VAW5PCYa932eP0a2?=
 =?us-ascii?Q?ysDB9nfM+ztROazTZYBHTCotFFZV0tUkie3R/u8h1u+5Upf4KWDW30aHgUwU?=
 =?us-ascii?Q?d11+ip16/3yd7Rx4snMPjmgOfKno3XzwOzaI6KsZUFQBDl11qaQj2neXDpyi?=
 =?us-ascii?Q?yBUcAOOVBEE3qrYgUaToVM3ucOIenMw/kY6YhJ52jK0kRjYB?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2586369b-6c12-4359-7012-08df55fd5713
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:04:28.6745
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IGMWhi0OVNjhnhsYk2xAgHe5NSPGhVg2AMgwpDtOwjaZIBUVtfWTqnnHuu3a1+7V
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB9769

On Wed, Dec 09, 2026 at 06:37:18AM +0000, Tian, Kevin wrote:
> > From: Nicolin Chen <nicolinc@nvidia.com>
> > Sent: Tuesday, December 1, 2026 3:34 PM
> > 
> > Architecture code can require devices to use unencrypted memory. This
> > makes
> > the DMA API use shared memory for coherent allocations and bounce
> > streaming
> > mappings through SWIOTLB.
> > 
> > A device marked with DEV_FLAG_DMA_CC_PRIVATE is able to reach the
> > private
> > memory directly. Add dma_require_unencrypted() that combines the new
> > flag
> > with force_dma_unencrypted(), and use it in the generic DMA code. Also use
> > "unencrypted" in the local variables that hold its result, to avoid mixing
> > the "unencrypted" and "decrypted" terms.
> > 
> 
> this and patch2 seems not specific to VSMMU. It's also required for
> basic T=1 transition w/o VSMMU when dma is accepted in the guest. 
> 
> means they should go with the guest series implementing dma accept,
> which is a dependency to this series?

It goes here because this is bringing the users. We don't to merge
things without users whenever we can.

Yes, these will be enhanced later to support PCIe TDISP too, but for
now the iommu is the only user.

Jason
