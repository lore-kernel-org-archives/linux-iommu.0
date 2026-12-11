Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004500;
	b=rQ77k3IOr8nTVDZvvS2hbdW6qVK5jhsuiA5FM8ZhleOwBgaqL4jpkydT0FrRIE64AC3Z
	 vbnl2bRgeJj/cmIetoJs2pOvnNTgnKRps9CgaXokioOvC+N4KiKcreWsOJxYSWOtfE07U
	 Iep0SXU2znogyw5LcqL3B5MUYkSSp8PFgdqP+oCv3yKGGramYeLdt1YMMmRKTq2ucF+Wq
	 2AlKhO0ZZB3/7L+y2dkbmwP1a0kvyQYAPwaXcc+849sl4spuIPT1/KofNNyn6xLT9s7lt
	 HnMXjVvtzNwf5HH6uE6P0WNVgctGG79fo4p6nI2Pb4JnT+Raz7+WGnDIyzdqKNKmo9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004500;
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
	bh=90MXmobi6OvEpSVGe4NeNyW14Pyp1UYj4MuYgG6eOMc=;
	b=s+8n2L97pJJIaX05XU1t30NAV6KpJi0Yq0j5viwZsB4gz0pi/cxYzNKJue/uyis2ccgI
	 PI6/vE04HlDVMGO/6FlYuclh784g0Q6XYRU8bOCZS1rGfQ4H7AEvV0wixGXoMe7kKXUga
	 fzTW5IYQHn9imMCKjB21YaSwmkVP9QOiA9Z6P+L92Cr9LLLrj5VaQFTB6Uwn/WfoPaNfA
	 xMVayd7v2ICV0CMorxHun3asl2CRgOoByLIn1sedGiWss1aATaU4bVCR4T3jhq5Pn1ZHU
	 6+b4PgX2qKeiLveW1ljPasRbzUBGp/XyzUn73fXXGRnauhA9/RSrULJhpbKUcuToJzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y43KFemm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.27
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012027.outbound.protection.outlook.com [52.101.53.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79541606A325;
	Fri, 11 Dec 2026 15:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79541606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y43KFemm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cdZMd15ydVXqxpfKHJOXESmBAJ4yFBNZjDLYpcTv2VV0zY1UNOC8wO19r0Y+RSsgViO8CbX7B4bVpZNr7BrNr3eumYdzHuuSONOhO2piODQdGCZ2F7B+pr3RXbO/XZ97hI1k9yIky0ES7CF79ThsFuGBM2DZNnM+JvoSz9l+UElwbBMBtQGWhhDrtqMjZMaz6WtN7+3DsyCv8xhSYYx98HS5JYe5EMXSGHHyhk86tMwYDGdxe9OYD6ReP2wnPJSL2hvC7b6QgSGUzj0GCtymBPh71XsvCfVGzyc4XLOtf6WAP/2OSx4V7ZNl5iOZeRWBmS13USInIPw8JmudyZimiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=90MXmobi6OvEpSVGe4NeNyW14Pyp1UYj4MuYgG6eOMc=;
 b=x7t0DNeetuPPgtQsa605k1x+0pFhI7MHzETO4FK0q3gt0TvIUxTbnd2bL3IWE7xFq3Td2NKrLs+BmmsiVcu2uB/lJ2BfBcyf4+AvJqcl+BkfYIrRgl30zvo+M6N9S9uV7F3dFfy7LQZGbC/ihh6CncaKPMreUXeIFEdsRwnRALNRmb8jD12JQuFgXXbBYCrm6ho177bmIdHxDwAmRZPHC2C1T++OnFSkzmA8BCVFwYW/pqMLTnbPv7edHdvkCwdsS/CDOjbpxPL/b+4xuBSXVJ+P0Nf9Qaw4YufOeC2nMoamF7AgC2qTAbUhA53SjdiVYdYB2xbFYWZpaV2qxJUPCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=90MXmobi6OvEpSVGe4NeNyW14Pyp1UYj4MuYgG6eOMc=;
 b=Y43KFemmQ8sKRFamcuvvD1+VC2WPEu/tlpJ/oySPQhz0LJNBy7+OQhGYQvu8NY4pxnDSxowGLGebnwd31aTbTe/DpOhu/LAq6D+jMgrF3YGGV4RQrtYIrgdUA4fcQ7CIXzF+FK+v6qs4T8ZT/mnO16FzDsJigBjA16tzMYsMvjDSo6bmV9BkswwOLY58ZxwDnEsbekXS0856D9v7au518vP022lnWW9HjguiPkGn7kx2t3AV+mQvi/tBadyRmnWKegBiuJMyhhf9H1+zscHZOGViTjBF8ZKaOc5Yi1WTd1PdmnyBk/6qNmyu3vX9/m0RBomkxayN8rP+dJs+oA9X3g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS5PPF23392922D.namprd12.prod.outlook.com
 (2603:10b6:f:fc02::985) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:54:51 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.015; Fri, 11 Dec 2026
 15:54:50 +0000
Date: Fri, 11 Dec 2026 11:54:49 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: "Tian, Kevin" <kevin.tian@intel.com>,
	"joro@8bytes.org" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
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
Subject: Re: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm
 VSMMU (Part-1)
Message-ID: <20261211155449.GE3036521@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
 <axmpUpcg4rJB+oKJ@nvidia.com>
 <20261209192305.GB1712763@nvidia.com>
 <axm18tinevsK2w0f@nvidia.com>
 <20261209202222.GD1712763@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209202222.GD1712763@nvidia.com>
X-ClientProxiedBy: YT4PR01CA0346.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fc::16) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS5PPF23392922D:EE_
X-MS-Office365-Filtering-Correlation-Id: 51d0d15d-783c-4af6-3b7c-08df579f1704
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|22082099003|261022105027099003|10067099003|261026140227099003|261028144727099003|261026121527099003|56012099006|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	CMKrtJg8sLSa8O2PQ/1iDz+c7DwQOFmj2qjz2ulnf1rxuJDF5+NokvIR8AiCelOsm26i7YMEd8hs91CKFkdazvMG1rFvzeO215bOczTMYApCF9HYxtHQ31jkD7CqeqgzPXSQL5iSh/sh5vcI7zk7nKW3oE6bARN0fDJBjCmlovW2RUlwqvHU4em4F6ty7URkApa5LqgGjzHUphDdlr6duqRTOWvVYhW18rdVU6eW86NuUmUtSZrF0Om5L44exm1sBZ/iGDDbp9FvncKzbvn5YDUxICJrT6erofvlJUxBF8KhkHJGI5Pir4NN3kdNRViT10zx/YJY9/3eyefQrgzqH+ECFfM+VVEnq3OnyDPebQndiwsezPF0XVgPfgXsDCfx+2IPa3EeiNVVRH8AV8L9c1ylOIktiT2kmdk1E1sR/abxlELgD5sZaxVsgr3luJWoHWbckNjMdEBJxYjNAu596wiRmfc3AtyFQl/97gkMFBpZMzkSjO2rsTAlF8/7mzLFg2M0VcjLdaJM8MSHTfZ0LU7aCU+bClBaa7qDc9tEAJ2X5jVVyrZ7HYgnqlpZHxEEGgOXcK2CldBUWMJMoaZ1h2A8/f+BtqdJbNqdXlFphJQPbr5SzzvoyA0pRXDenRANu4ogQvTYJPsUkPZw3LZjW9JR7BpHs14BYPvvxrl0p2s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(22082099003)(261022105027099003)(10067099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FH8o10r2p9nCyEiCdzOJc4hZA5sROB1YRw4OApDWigJxsv5bRFer7BjoMDxQ?=
 =?us-ascii?Q?0NXnzV19hq0lkYhkf3OjpUAKcNb0waP0VmKLgbosAj8NvXJV7D5UTDVzTIbL?=
 =?us-ascii?Q?Er9YIaea593Bs/oRiarvEeUv7tEKrf01dwIlFuAOP2HVjDEDdpjzQ6Ebfbrk?=
 =?us-ascii?Q?3RUQWkhpjrO1qj1g4V5gHW8r2BRF+R83adnHYt0TYvQYpAMVC+vrih9Vp/cW?=
 =?us-ascii?Q?sLfozwW1ynxd83AE6op8/2oVHccRzIdi1gDtlweUkUsLSGBI/mkc0iqC2RKZ?=
 =?us-ascii?Q?erVaJC8X7GcEdVulUYAuZENIz5Ge2mJE/3Kjd/faUZVJ/HzW1ZxdtZyVtMJX?=
 =?us-ascii?Q?RFmKo6p4pVjkSeLl5QJCXbVW5VLQISjFOuV3ZW15WvA90Jynj1gPUitY7akz?=
 =?us-ascii?Q?xVLnvDPbRU2kgmntttLk6P3hTuZu8Ol0T36kOz/+2qzrMMk2F/pBxJd1HcM5?=
 =?us-ascii?Q?t+fwhWZ8Awrox8ucVK3cFcoO47KyaiNdC7CDSBmHmwVnCtBiR/QNemM6XgP1?=
 =?us-ascii?Q?03FiK7nm0Mjwn+LT5lWpfTFf4NkI5otc5pN9DoPRRo/cUenbO7sEjbfXVfLb?=
 =?us-ascii?Q?Ji01cDN/FmpJ0foWbU4kmztb0Cc5SRff7TuiAjMJfRGS2w/MuEywZYiy5y6x?=
 =?us-ascii?Q?EwvIGP29EIxwn1EeNwk5dLq+/6cw86Kqvem1hy72urknxaZLKxV5LDRccjcr?=
 =?us-ascii?Q?UQuHC+RTqVj9ekT3pq5hpHMa0Heowukqi5aEwX/VP/NeoBWfg4d0MyBi15J0?=
 =?us-ascii?Q?p8b1NEzo7zOQ+ouE7ecUq7sE/ybzVSj5zTtsvx2OzxJ6H/s+ZKjJmKlQPBob?=
 =?us-ascii?Q?67tVcS0ZaZr7bAn8L2X6tVazh0VZgbiKHMxxL1YoUc00D1gwBJyja6IACvx5?=
 =?us-ascii?Q?misX+Em46J6OmOd1YtA35ZMabewadf0maUqWyotbeRQrz8+9Ta89mkkRFnER?=
 =?us-ascii?Q?yjpMZ9muo3nF1XMGta2hxQ3BTSeksV/ioGxqiOq/MbCS9dpuKAJJKB8dM+81?=
 =?us-ascii?Q?ytpkSJrLKDMJZtL6qdR8dkYw7A96v9cRpg7TrC7H6K8rxIh/raJAUZ6TW2gb?=
 =?us-ascii?Q?ii/NXzZym6UMYUvCet0CFt2PHVA+x9o+PpjXJPSHxQNn3aQD+EmTJ3guL7Wb?=
 =?us-ascii?Q?XDv3Fd8Cbob/KStl3GVkDeKegKBAHvmTjgIH6qTyEHil8Qpj6bRHabb87XTo?=
 =?us-ascii?Q?bW8rIOTrCnEx+KKcdQ4v/ybV7dlvo6vRUYZqi7v5A8yUvg+jVOfetF4ndvmx?=
 =?us-ascii?Q?38IdmRKddpl6yA4kUb3lz98+lApJy/a8n/kg1bR99v2fU0yCXPHZaOqrlYV1?=
 =?us-ascii?Q?krnJy/G/rZXTBOJey6iEl7CtLUuDgdL+Nfy58gBBfhAn0frGXsyHb6zLYjhj?=
 =?us-ascii?Q?KnWM/A2fkSQrSi59FI+Ro8aW74DzUtKfceCCxppD4Pyg0OPSPzUjEqGQn/Xz?=
 =?us-ascii?Q?JHCRXo9mBOMsehWtTBVk5fRRTgitpQOKAUFBJ5Qb3Y1B7oGVheAKeytl3V20?=
 =?us-ascii?Q?cqwsoFLPcmvV//RdZEUzSxdS6VgB+Vf/+gJfgmHqtf8fYxD0z3qDb0qaSbOK?=
 =?us-ascii?Q?cR40WVeqmOLRNYyaExZBoRuQbP6HecpPYo5BIsdxTBbvzjuge7fVeZZikqRE?=
 =?us-ascii?Q?a1p/g1n8XamIW5WQsuh9O5ea5jkyDc6v5SKnnQpLbCuk668TR4ciMYIMZr2R?=
 =?us-ascii?Q?9lcActk2lDj4fXoT42JIhdNfD82XTHbbQRLNkuOk1q/p21cb?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51d0d15d-783c-4af6-3b7c-08df579f1704
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:54:50.8527
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5N8gq+1jCJUgyNjGms/xVNGnIkdrCMJsiJeiJgCE+sZe9bo+7WSDLkM8kH0S2gbf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF23392922D

On Wed, Dec 09, 2026 at 04:22:22PM -0400, Jason Gunthorpe wrote:
> Interesting.. So "blocked" is sort of euphamism, it doesn't have to
> literally be a blocked domain, any empty translation will do.
> 
> Like parking it on a DMA domain is fine as well, and then switching to
> identity for the driver is OK.

I should clarify here this is fine only if there is no ATS

If the device supports ATS then we need the IOMMU to block translated
requests fully until we bind a driver.

> > -       if (!dev->driver && !group->domain && !dev->iommu->require_direct) {
> > +       if (!dev->driver && !group->domain && !dev->iommu->require_direct &&
> > +           !is_pci_bridge) {
> 
> But checking pci_bridge here definately seems like the wrong thing.

And this case where some of these devices expect to use the MSI while
the translation is controlled by vfio just don't work sanely. Once
VFIO takes over the translation it blows away the MSI mappings.

It is different from ARM and we designed this really with just x86 in
mind.. Arguably if you set driver_managed you should loose interrupts
on ARM too.

Ugh, we probably need to do some surgary on this mechanism to create a
way for drivers to say they won't use DMA but do use MSI. Maybe
driver_managed_dma becomes an enum?

Then we can create the exclusion ARM needs and the permission x86
needs..

Jason
