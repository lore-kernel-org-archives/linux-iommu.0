Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847753;
	b=d1EmuNWSEGvXVPcISp+GpBrmjhUgQCxOXyixjLD58KYPtVTvFLKA8c5xs7mkFbuoL4Ig
	 /0V7cEPBDHwPDHmtgfY+9UuVOKlhfet5T/jm2tedzvTsN40imIKHm+07YCKUM2ufCueLW
	 0FLVtYWt1domIuN87He9CSOb1W0BAnhpt4I8vrN9nqr0pmI/m2t7JUFc7AfA0vDw1/8Ny
	 5sNkEhvNtlfw3UjlWVNPuC4J/3t1IZmz8es+ZN0iA5/qbgRaWtGlk9HqeDjWraMnE7CAi
	 s9AK54kRD3WckyzkM7qgwdqeN2k1v6KJ9qmxgwrEH4SK5Int2E6fI4DksrIEfto1WIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847753;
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
	bh=cCYa8wgSKlkFtVJu1Y5Swaz4rcEi8fUlBoGPFhowGDc=;
	b=Cq5f7k6ocxeWWD1NMidrNKk8qPyutX8K7sAj6FMIH5SPBzHhUyTxoRZzamRMVVfTyShJ
	 sBBHlo2lKax6KNhTmJBsT/hBhq3dXIOK35h03aPoXe5dc73FNGl+qxxuouA23DsmnHoYZ
	 ov5Qzb7P57owPiDqiiO146OiOIpXl8w83XlESuw5iu92BuaMMS15LHlg0Fkq9LYzcmGWc
	 2Tr8O88SV22vJaVQvXjBurJQqMlzQBxGqKbfVqAv1h5awTl49E8Hr/VVaBjn0z9O7Y4WZ
	 1a3oOCxni7Ww3ijq390c+Z4umA9TIDNw6mDGXJM0NkHjEDbYTbmo0oZAZEToAUG4z8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BvitLCQi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.63
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013063.outbound.protection.outlook.com [40.93.201.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B069E606A32D;
	Wed,  9 Dec 2026 20:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B069E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BvitLCQi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Go2wWUjZPDsNcDSZb4R7TOQrCmpcVQbl48SqmNICxX6KX+/qQjph0+fqZhjUf/zbj5gFr6CcHQQIiZ3S0gEyWInW8XqqN5Xmce+5YF+DjG4kHwU/8z0rjk5vPOrGjWj2KNdP0dIHPARX3dxAE+bQ6r66NgV7f0i5b0XNeXVl64URQwAl5izPEeH8NKgpzzrZJJKiMntZh7yIGSjmiJJnyJtXy9+T3Ye1UxrXFsC+8ryv3k3zEyTVEYSdnV9NeKeFUdMfb6j3vX+Nc6jI0RIcghLHQTr3qEhcrZLRoGGwd3TbWvQ7Vk4mESM/yMppRqOhBvk32n7Gom8mzApQry/gpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cCYa8wgSKlkFtVJu1Y5Swaz4rcEi8fUlBoGPFhowGDc=;
 b=i0AHb7GnlLI9LnzxyWD3zHESMa+s+y2P6HzqJ8RsEaZpfp7/1MJOMCVpuRDleQYrQ/itL4ioVXMtvZ02YtezRyXvXzHZLuinhUBmN2L1fojEziGxF6nUh+O8sunGDOZziekCejH526I2m48fA9/KfE1F/92UkbMdM9IUKBDai72tvDf7T57agDW866LjGlmkBsxxRAKWhFVJcVpqKjMjl5qsvpBPh3NxY1B6HoQf6839ZW1f9K8rk4NGkHpDtB9nmtUB60Fzs9kMg7eiOZvyeH3kRqD7rKndf+FFOL7GwQwuXkSiPkudZfcWAbDlbzF7aeRjjXZo9Ey9eo6TSOSx0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cCYa8wgSKlkFtVJu1Y5Swaz4rcEi8fUlBoGPFhowGDc=;
 b=BvitLCQi6oJdnK0I2SfKQzmvHdkKn0Hn/LgaN/cA5DIYGUH6KwCnG9yHUuKzNwLuusl0WsMIaYxY2Cw53swLvtI8/vnbf7PLYslIOPUrkyWL2nuFkuB8oMus7DTB5iUABuPO0cS4/3atUTQEl776//FGtox7VMPr0zLe/aEFFi4e27Xy1BmHfC0gzR5Wo64sgVCgEOhz4b/FGb2DxKnnVQvVaS1uWzIAXug3OAJttwB3V7GLfuWhOtBL8vFKw9Ew/8ZpzoqyIORcInLtE0hhPLYLb8Ja+rYJXfg6iL828zNzc5is65ZvLDgV5qP0j45gWLjKGrYBJUaSLeypRQQerw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS7PR12MB8420.namprd12.prod.outlook.com
 (2603:10b6:8:e9::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 20:22:25 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 20:22:23 +0000
Date: Wed, 9 Dec 2026 16:22:22 -0400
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
Message-ID: <20261209202222.GD1712763@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
 <axmpUpcg4rJB+oKJ@nvidia.com>
 <20261209192305.GB1712763@nvidia.com>
 <axm18tinevsK2w0f@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axm18tinevsK2w0f@nvidia.com>
X-ClientProxiedBy: YT4PR01CA0053.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:111::20) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS7PR12MB8420:EE_
X-MS-Office365-Filtering-Correlation-Id: 9872d4af-8b3d-4a4d-2c6b-08df56322258
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|11063799006|4143699003|22082099003|18002099003|261021123027099003|261022075727099003|261028144727099003|56012099006|261026121527099003|261022105027099003|261021135927099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cO8kSawzkZRhPJvuVdMCjmooKq4a5g31zTy59Ygze2EljZGNaRmc4hc5UQZeac5yS8e9QXTvkmM5VjQZii7Av24R8AvuKqynNCtKODJsfSCsr1+LIznpcpEohBqkDc2osV9PaflA2C5hEJYMWt1qJrdh4J2cjcNOHLQ6+ixT1Bba7YPNoBp5rNBkNLTZcw9hYIIyQDnEUslTHopgaWJHjesee6ngwUvc1mJ2ogx3tnJ3qTnSogsIf2uSQaKDMtRmKcLzr72JfljUURV1N6wJK9agyRbRfblPbsjBHFlcPjqjzOSzYu5mzjc5mG4e8w3w9LZ7hGm6HdE6CHre3hHkSKrBq6NxjBc6lKkjLqxrw9EpJBrJTD7rWKbNObVki4k2J7hq/3ak5AjueYTl+008cUD77ueNX1hxmbofV8DyHPEjA4d1dz6cKBqJRVp5OxmLgcHpJ8IG18j5p7W4Ay88jT1a8TsTsCUn5nerONCYi5C8+M4+Y1oawMXvQzG8m07njp1wsddgpOkGDnkB+SoiH/14G8nXRUODW3AcRAsUfhHE2Irwgxz2G9DWKRV7BEl+REfc7a0RKrKny5Jo/laPj6kVfrRFfw9S1vCB/8vhXrCvNqNsDq3qOWyZfAZIc7ZtsJSwFhAn8u4GuUWr7pacj394fVaYz1u6629YevrxXF0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(11063799006)(4143699003)(22082099003)(18002099003)(261021123027099003)(261022075727099003)(261028144727099003)(56012099006)(261026121527099003)(261022105027099003)(261021135927099003)(261026140227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HDCMGUcl5C6dLGvljyIedwv/hvNPprRvjIz48U1eBxcoo0uyr/Fgaw97veLd?=
 =?us-ascii?Q?4V/Ui9ZImE+TuRJLV+y3Xvqgqr7baYiy8OdMTVvZa9cp0+uuhEem4MJThdCV?=
 =?us-ascii?Q?Bafi7OKIjVAl/R4lfsPnY9hfTJCwH7Il9iw8Dabh9MsvY2qZp56MbUTdY3sg?=
 =?us-ascii?Q?tbnXF5FGcRTll+DcaGdTsULcFwCuixh0CBQ7x0K37TQdDXzjsNruoxkI+LbQ?=
 =?us-ascii?Q?IxnfkbAA6VGR5krBdDKAekNHzvtjW2HMkcBgLe69F9Jy7lAt6TqhVhFjREqw?=
 =?us-ascii?Q?br2YXVE3qKxM4wE39p3cu0k7KZMr3NKHae97NCEQVTsaO54Z2XZDJ+zIFYmK?=
 =?us-ascii?Q?QUkpONVx9QiYDhGYzRigNr3cslZ6R66o5kd5Jn89SJcUstD2AZgmn91UcqiO?=
 =?us-ascii?Q?Pu2KM+GU4kPV6kYG5IoiQYpZeBz9fTuSgOwL6142H4pyfjWayMDjRnIsUp9V?=
 =?us-ascii?Q?eLHKRbHPA8wcc3+GW7hd7n2EnTCZWO4gH/XRekU6GYgKBhnYEuR+w2v1rCUV?=
 =?us-ascii?Q?m66OzKK2X8PTB2bh11oFgb3/L22/V1SSqV5B6B+ynklzc6/TfC7qPlAcnEj6?=
 =?us-ascii?Q?lCsABaVPCNtuzFIcqcp9O25b6lvP3zTp9Jc73ZzrlEhznXVvme8bQeY3Isml?=
 =?us-ascii?Q?fx0gM8iG7hnkCH4hQ6hl0sYRtyRAVQqi6A/69Yu8yGoGq/GtYjEYBCZ2Zwp0?=
 =?us-ascii?Q?Ny1eVQP/tLuMStHN7Lb3O8TwnOnOCtyf6HqQ+kmXh4EQRCQ28wGk1LQI837C?=
 =?us-ascii?Q?nGNVTnmFT5rHqEWSfBsWB88ESAqr1/rDtYERXTRHkO+0DUYPihC1bH4GYvzN?=
 =?us-ascii?Q?mTM83zJvpjE3l4rtXOw04BB2+X6Y9CBkISbvxHG3f4Lb3lv40DO06fj96US/?=
 =?us-ascii?Q?wVYbo62qUGPY0wC312Q3HBoSdFQdYjBY2tggC6DiHgUchcAxvh1N8NRg48aD?=
 =?us-ascii?Q?i9ms87SVt1a5X5AO99k0lVhJICHmfnxsJkPuTza6gIgGY3NlqPSG6OTcxJWt?=
 =?us-ascii?Q?dZBW4LC9ogcdOGsxfTJ8mUDZXpdmbjqrCtUqykPorX34KvUEAvKo4/pNG5+3?=
 =?us-ascii?Q?sUgcQKVzjAQMVFZgt0k4/YqfOq448yE1TvjopMT71mIA9I++MXItYAxO0wZo?=
 =?us-ascii?Q?SJGHwpKrJV2Uv5iL7s8z9R6pjNhQVLhSl/5ljSvcsVc/19g/ZfdUCvipXjRV?=
 =?us-ascii?Q?qmdit1mzLR3xQAE9PwoDYkS5TZAE45o+d6NZdb991uB8OeTci8pN7f0Ei/ss?=
 =?us-ascii?Q?Vqj5YkGTRX7pdcpCHgGy4hlFJn9B7oLQHJ2KdoDF/uEYDyMYP1YZcpAuRFn1?=
 =?us-ascii?Q?Vq6kcfubojxjfyL57lJ5pwi+MljBJNIz4rTu/hrVSNNnylgwg12p+85CPew0?=
 =?us-ascii?Q?eh6H8jghpn28ulkLwQviksIkBWHZnieZizkGoBrIIx6w7awREeNgnbp6o881?=
 =?us-ascii?Q?R0YUrOtcK2hCaeBTodAhLu9OVrfY1KN6jKQTi2+LS/PkknJxG3seJWH01bFa?=
 =?us-ascii?Q?BQqN86XmuWdD5EHybtz6AeWWlQwowgVdk0QZABbPvYfYC1KgZ0y7l8Y5q08U?=
 =?us-ascii?Q?tU7s2jdtIEVY5Xd77+Qx5h6cV+l7HF9dcm/x+wk/e4kHh65Zjob1A3aZdl4Y?=
 =?us-ascii?Q?aji0IscTIeDmYpm659J34DJXchZxsLw60FU32Zsb7jJclo4rsyzIUH5ko8Qh?=
 =?us-ascii?Q?nG2Qb13GaXHRcLtOtHdZpVH/cP2j6SRdNduoipX9zA1p4lcb?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9872d4af-8b3d-4a4d-2c6b-08df56322258
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 20:22:23.5481
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BoTRETtcn8tKZW4OT6gCx3ZQ2p4Vba53rmVEbeUTj1R41wU0UsB47AQ6JXmHxqOS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8420

On Wed, Dec 09, 2026 at 12:11:30PM -0800, Nicolin Chen wrote:
> > I don't expect to ever see it. I was hoping it would be a tiny
> > generalization to the logic and make things clearer. Instead of
> > checking if you have a private iommu you would check if the iommu's
> > iova space matches the state of the active struct device flag.
> 
> Sure. I can change it helper to:
> 
> /*
>  * A vIOMMU translates either the T=0 or the T=1 IOVA space. The DMA API of the
>  * device uses the T=1 space only when DEV_FLAG_DMA_CC_PRIVATE is set. When the
>  * two spaces differ, the vIOMMU does not translate the DMA of the device. The
>  * translation is then identity, as if no IOMMU is present.
>  */
> static inline bool iommu_cc_viommu_bypassed(struct device *dev)
> {
>         return dev->iommu->iommu_dev->cc_private != dev_dma_cc_private(dev);
> }

Yeah, that's like what I was thinking.

> > Maybe some of it simplifies further, like maybe it is the blocked
> > domain stuff that is pushed to the next part as a general leave the
> > device blocked until a driver is bound feature.
> 
> I somehow made such a change before:
> https://github.com/nicolinc/iommufd/commit/60f9f9bfd3a7bf8c0b7534f98ef8c3b2e2c1c3e7
> 
> It was a part of the discussion for ats_always_on bit, but got
> dropped as it wasn't the hard requirement at that point.

Yeah, we need it as a follow up on the trust level activity. Probably
we would activate the feature if the trust levels is disabled.

> @@ -599,6 +599,7 @@ DEFINE_MUTEX(iommu_probe_device_lock);
> 
>  static int __iommu_probe_device(struct device *dev, struct list_head *group_list)
>  {
> +       bool is_pci_bridge = dev_is_pci(dev) && pci_is_bridge(to_pci_dev(dev));
>         struct iommu_domain *old_domain;
>         struct iommu_group *group;
>         struct group_device *gdev;
> @@ -641,12 +642,16 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
>         old_domain = group->domain;
> 
>         /*
> -        * Block translation requests from a device not bound to a driver yet.
> -        *
> -        * IOMMU_RESV_DIRECT (require_direct) is an exception here, because it
> -        * guarantees that the device always has access to reserved region(s).
> +        * Block translation requests from a device not bound to a driver yet,
> +        * with two exceptions:
> +        *  1. IOMMU_RESV_DIRECT (require_direct) must guarantee that the
> +        *     device always has access to reserved region(s)
> +        *  2. PCI bridges (pcieport, CXL) skip default domain setup in its
> +        *     dma_configure callback function due to !driver_managed_dma.
> +        *     On the other hand, they require the default domain for MSIs.
>          */

Interesting.. So "blocked" is sort of euphamism, it doesn't have to
literally be a blocked domain, any empty translation will do.

Like parking it on a DMA domain is fine as well, and then switching to
identity for the driver is OK.

Parking it on a domain with only a RMR is also maybe OK. We need to
decide how to handle RMR requests in this security model, I am really
not sure. They are not expected at least, and can be attack vectors.

Seems like we will need a bit of a think on this.

> -       if (!dev->driver && !group->domain && !dev->iommu->require_direct) {
> +       if (!dev->driver && !group->domain && !dev->iommu->require_direct &&
> +           !is_pci_bridge) {

But checking pci_bridge here definately seems like the wrong thing.

Jason
