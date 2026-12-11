Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003785;
	b=n0zSeRo3bp8FVfpuLAaUuPaUfG/wyNRhg45PihgiswJ5Gbl54vBAuF9KgmBD7BLy23mj
	 kQGxYBeRwKAnV5RsffHjNEa+jTkd4s0h2I/jKwwdmn8h7nCmcgD63W9nzdpfYuilNkWKF
	 kG3G/xrXHKhocqGDy7wY9i1lo8FeZuX850il0DGBiOAv3a9SCqqUOAACCprPKgR+YWXGk
	 niJLHYr/UCxxXf+EXqOr5RrTS5E4T8j5Y5uBSA3aw6Q1yQ6C+wwv0uJbOOfUJN2Wnyv6t
	 GRywAhI1d/FRQl2VqSALDVhsHSVfRvoTslAnMbGYaGsLKo2INPZYDm+cE6a/upTRPeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003785;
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
	bh=6imrXIwVqRxdFvb2ygHTdGPt7wITTF6MCFRnqyBEHYE=;
	b=i8jvwdzLDlvLQES3Yu8XE5x5gEZLeo2tKs92S+prMEYdpN1b2YVM9IhNN84KqeERcGzY
	 sh1rSM97j0VdewtroE0zO6yif2TeBO+7P4gAmomohW72DHbM4SC7Vz6Dr7Bu2YM8MFf+I
	 FokWOK87e3VITb5faRgCN6AITcfx+pz8s0+CcpTys/AC4P1D8ZVG+LJMk6Cp+Wfi1+C6g
	 N0WX1QuW8fCkDFnCsksulfX3r5xxyIv6mYi+Db8b9Ys9ZCHKjonLvqy8XhyJs1677yCn6
	 RJ6QMpND9c4BCEOLFLjqS/O/LEYjSavMZmAIBTIPvUaj3lRnHtA52kmWMvzBPY+kEoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ioQKGeMM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.38
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013038.outbound.protection.outlook.com [40.107.201.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD50606A31D;
	Fri, 11 Dec 2026 15:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ioQKGeMM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mi4OG/uXZ7N48YtOp0nsZ0QBir/9NgQLI6qsHTwj0glN3Fp9MnniTZdhhDYeoxF6Sz8Ub/b6DFXXcHcIuI8QbVQE8VxAacpWC5R+HvA9y2C9ZXnp5cQnWsqwwaAgB0cnBfm7rFvNqta9leJk4BB1jCyM9gwxPcXRn/Db81Zz5aFeVN/iowodHZqgZpp0geKAzCzjGirzVyA41ioqlkbMHi+7Smu4vKIHrIOjrFU9IVytcHv0w/UZZzkq0rhYQInwI7Z51dxyTnQ9qEpgXKZyA1NZuDcaodsA62c4DfnmMypEeyrwgugW/BuIwUghyZhK+oQFeqIL8k0I8A4AXcrXgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6imrXIwVqRxdFvb2ygHTdGPt7wITTF6MCFRnqyBEHYE=;
 b=DfvaoKaOzmhHWl5EZp/6z3VUeV9p1DDJiFOfH4NybW7JMP7vRw3UkNgtHUpACGSrV+TBlsC6NgXWSCVbZz9Hxy81N+tf/OsxqOavremK1YXr6PRuK4GsgZyl2+2Rd9AnH/UMaoyO2ffaj0WHsArETF6kBkA7rYXBf+l6VxahP2hZD6b6SD6xOIhu5x+nv8R6Qw6wKhVL/F+46VBkq6REOZ8oYNuOWDd3KufS50qUrBKRUL1GRLXy8PbrOmeZe5otTXRrtQ+SOb2KPJ3ojvfqVqbDQcH7xKdhze8xfOf2LKyQgd8BfXfmnoRQh0mhYCH5by0Po4bnlRwAdvkYITyhDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6imrXIwVqRxdFvb2ygHTdGPt7wITTF6MCFRnqyBEHYE=;
 b=ioQKGeMME+3zqlIX061C6UeFctROIB+bxaE0K5R12gP5nL7YQxVvM3ITr/VPsxzGkR9eBBWMctxC9V/L8HWJFL4Q7Rz7qwzeDz4JAAg+2NFkZ6ttUhPjZogInrXfGSC81mtIHxd1W6kKHvyujHAUjXLdGgTFM+3BKqpWQp/LCtvPBCoI2og6PR6s3xD4+1/juFz7cDqIU64r5+xA3vIV03mpf3Ms6JfGAUVY/Ij+n816Fat3ikqzM17Vvm4Vg5a1/Dzrrjfu0XKmqKMyS5y3gPH+4zu7ZgYt1SliEVa70RhHg86WXmON9mxIO8aE1pSVpvym1CmEw9hmtLkjTN4Bzg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by BL3PR12MB6377.namprd12.prod.outlook.com
 (2603:10b6:208:3b0::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 15:42:55 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.015; Fri, 11 Dec 2026
 15:42:55 +0000
Date: Fri, 11 Dec 2026 11:42:54 -0400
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
Subject: Re: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm
 VSMMU (Part-1)
Message-ID: <20261211154254.GB3036521@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
 <CO1PR11MB4835D267410B32D1C8ABE3B58C532@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB4835D267410B32D1C8ABE3B58C532@CO1PR11MB4835.namprd11.prod.outlook.com>
X-ClientProxiedBy: YT4PR01CA0204.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ad::12) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|BL3PR12MB6377:EE_
X-MS-Office365-Filtering-Correlation-Id: 51f06c2c-3f84-4bbe-f83d-08df579d6c9e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|18002099003|22082099003|261102123227099003|10067099003|56012099006|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261102130727099003|261022105027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	GWo4DdZ66+BYxlhvS/AUJh7cYGpgNiSKuIBPmVDTH3pNUhdpmpLq2Ht1RpYOBKXcn+qONT0ikPy96So9AX/zaaOt6s/G54NLmlAv32XJj/nrtWST35qN0kg4pLiDwIzVC/95bLAAnS2d4JATEt9EJV0lVnFpUhFi8F8zuiG7aAhVCS2nspUq3QjoSxGLBlekcNCxWxDxih6ZiIjMHz6tR9iJjD+TGamk4UDO7aTAM9lDsHJMkBiCe8QpRvHvJLFpRstDPjjnyBW4+Y9ea/ZsUkHQkMI+UpZ/cUJpFjLUxn66MsKm+nW/bC9Sh1aVssbmdpYa/AZBswndT1BWOQuXG6dyREoXN3AjU4zaIU6nNLVn37fvS3/bS+znXx+N0xTOzcypx+iBeirETVPUki6DjgAV2vCZc0FYMMTuf31dASAOybBHPBSszsIJ4qBKgfcOiacgWJq4vJ6p/FRCpGKFOfDqB6gj426yg1ofS+cgnVDPFnrHjpE9d4MBocWEiotDQtleL8TjD6wR1/VN+LoFV/5XbQ6iqySVeE5hYwfGbWYuaPofk/eSpXpVsmqbXp1gVM29JCvQy4l3QJFNZhzeagiViJsdY8z/FHs7rrtRyxvmLQkEUVUhS2qsZEJvW3bfodwh6np2dENqcRZODYtegHwOUN5d6gPZkQk/OYEXZoQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261102130727099003)(261022105027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oTM60ZhMxNvxmVo2WPGg6amPt7VJ79h4+tbWDuSXYEKHZThwLt9XfSeTtcf2?=
 =?us-ascii?Q?QX6xgpyJHJ8FmfKOtGhxF1ebptC4/cYkctREIsfqk+VZLulTIK7Cqal8gIrN?=
 =?us-ascii?Q?EsLOoWal4P66/VwFWiSW+B+MtpKBIb9yPxN7uSRPNOL/admC9Ysr5kDBA5Pv?=
 =?us-ascii?Q?XN7rdsLsbsbNlBZYUMLnkdB96EggGKVv2epRuhnIApyb0inMBzcgqVrjgtPT?=
 =?us-ascii?Q?DS9XgxTDkEX0uDZGmAN0GJO4HEJ0zCnYOv53IeEidTV8pqLUsf30NzCT6jm0?=
 =?us-ascii?Q?fQ0/9yc6taHWz7yuX6Db85BH4n4Ma6eXilvS9ZnxzR7bVk4yXKlRPH7CNXLT?=
 =?us-ascii?Q?SRUiFAzyuTCURJA9lPcofrTc4HeeGK7DxrsueNr1CBUYXTW0u39LKjtef73E?=
 =?us-ascii?Q?7ezJ/P/7dqgMSaVmJAK28o4TiCZer3YttePWMeuWlcFmN37iFtimS2UH8qcL?=
 =?us-ascii?Q?uwhvnX+75HoBEjvpt+ZJI0+gXzooKwwEH3PFezTH7nYGZBYxexq/RZQ3l9ll?=
 =?us-ascii?Q?l8tnfO+kGHFkTtw9yQQXADxzfO4ZLhITG7aOlpuzXhTSXm1G4uNl4VZckGM4?=
 =?us-ascii?Q?dsNu94XOqMTM/Z27TkjQdBecIZIBFM5Ow2mrb7p56Si87FI5OfR/DWfZgiJU?=
 =?us-ascii?Q?XN7MkGkiIepWhY0Sr8KY22co74pH1zDen4ZUrayXBBgIuUJniz1s5DO2TWh2?=
 =?us-ascii?Q?NQoZsCVzk0gJxRxg5f3s6jlM0I1qcvhXLGw9BvjV+S9bI38Pmo+99rqbFQC+?=
 =?us-ascii?Q?4lBRrmTHpNX/6PYkO6R9C3po7eXhf1I8efD1UN1XM6nIxpb8AIgTUbaoUi8Z?=
 =?us-ascii?Q?Hsp5tQDctsbn4J6/IMcQxy436e9yrROefa0SKpL+aOhiT2YpZv69FUGdBdTl?=
 =?us-ascii?Q?BINifpyr7raZNxCC/7pBWXny/wiKXHFIabkfliucgXMOkIrMJcRQkXtR7S7h?=
 =?us-ascii?Q?wyA2PRMAthxrVPxoifTJY/emXJjsBeNaHMr6FWOh2dZKPZ8YkYTqW0RQvDRU?=
 =?us-ascii?Q?Ghwod/EjSSjLUhZQYzeKKXgx+4gaGKzU4dGMDpN0e27Pqh0UsBp7IK/vF1nL?=
 =?us-ascii?Q?vgCOTDReaarxU/DHU/jEhnx4QIPkdcfDwTiOK5e60mD8QlILylpI5o/o1MBP?=
 =?us-ascii?Q?4HKJWf/BZVihaLxfEWAYJW112Fo5KIkLI6v2iI4/YejzNq1uEwmZ806+M+Ka?=
 =?us-ascii?Q?J67au/IM5tlOdXbFwu3hhM+ccfB4jQjovvIktyfnH//APHfMLLidHkEbl5qi?=
 =?us-ascii?Q?nU1inn+G8Tk4yHZNgSnQEsMTSuk/oWOs8TAUjafes1GWe4uDywJiRNnPrD0B?=
 =?us-ascii?Q?WFLzYo+TvgQ3mXIA+hgaQPTQna7n4MUTTMhcn3ctBAXvzJ35fg1ptqi3NZzo?=
 =?us-ascii?Q?OeHfL+j2l6bg91ocaxdCUK1YWTnGVHZtKq/dKkTEHVZnPq1oK9hlxed6/xZh?=
 =?us-ascii?Q?ciTkLIIViXuU/yyx/81mpZLXUgFG/fc5H2pkYrsF3FogNsujCYfplFi4CWIZ?=
 =?us-ascii?Q?3kJ6auOnqsRzA8Civt+voc5TexSHjOEe1EitZMXwaj3oWv5OqPUC5owpZ2Pj?=
 =?us-ascii?Q?jAtD+jRVjMxsCe9HuEM17N5j4y2UPEVSpL1+8oUreX9pgCibaQHmnXfJOk09?=
 =?us-ascii?Q?uv89GEUg54xT44HADvP15PJt1co+Nu6FK+Iz8goFK9Mif0KnzEGspLZIhoK9?=
 =?us-ascii?Q?zO30RcBmeB0qMYjwFrOeKVuHy2yIKeAs9eY/FRY/8BR2ATTB?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51f06c2c-3f84-4bbe-f83d-08df579d6c9e
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:42:55.5371
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 87Wj6Muk5YavLAtaP52bTkXLoWl4qfYHjFonFJjhm/ikBKHX4+/7lI2uYWs0pg+u
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6377

On Fri, Dec 11, 2026 at 03:09:46AM +0000, Tian, Kevin wrote:
> > Linux does not support two IOMMU instances per struct device, and we
> > see no use case for a device to concurrently use both IOVA
> 
> just think loud - is it possible an exporter creates a dma-buf based on
> swiotlb i.e. shared pages which is then imported to T=1 device? if yes
> will it be rejected in certain path before T=1 device accesses it to trigger
> a iommu warning?

You can't use the DMA API without a bound driver and once a driver is
bound it T=x becomes fixed and doesn't change. You can't create a
"dma-buf based on swiotlb" because of this.

Instead you can allocate a shared memory dmabuf from the dmabuf heaps,
and that has physical memory that is decrypted/shared, permanently. No
swiotlb involved.

When a T=1 device DMA maps this the DMA API knows both the memory is
shared via the DMA_ATTR_CC_SHARED flag and that the device is T=1
through the struct device flag. It does the right optimal thing.

> > It is a distinction from a PCIe device that has to discover and change
> > its T=x mode. Here we know the SMMU is in T=1 mode already because we
> > asked the RMM.
> > 
> > "CPU integrated devies" means devices that don't go through any
> > IOMMU. The IOMMU itself, the interrupt controller (someday), and DMA
> > done by the RMM/TDX/etc would be examples.
> > 
> 
> this can easily mix with RCiEP. any better word?

I haven't thought of one. Devices known to have no iommu that have a
known T=x IOVA space..

Jason
