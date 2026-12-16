Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419954;
	b=0bwI0TMtsfmDCID4bh182aZJtKKNBVlg91Is5p0v4bmtGX8QpZUg0RbjJCm+CzUjiiIq
	 rpdMWV92J7WKWawi8GqlCnpopqy9j5WDc4fShttgy1r8KLBIdM695dwG/2hlDOQZzw+Jr
	 rPzQQsZYVj76LtMZalb/8clno8i9au2fj5szQ/i7doLVLcXGx5uc4kZXdrzhQXHAo4Q9j
	 BOpB/DxCl9GNK0eusGxJRJG/U5m1FnY1Cy6LNCUcblCiHk2C+SXMKrWGfNP4v1Q4fhtjK
	 Xf6rG4bk99HOJXsl+K2ldoBF3R1NffcuzxS6Jzh0KYFXhNo0qK2ccTpbTFfkRBASkNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419954;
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
	bh=apclZP1dPqTSs3Xf8qP0754Glk0RaxhhimDxWG7J6Qg=;
	b=31Kn73QNCAvKGuWS/Lo64V8Sbeek4ZSa8dxDsWf1wy42DVC9FRHYBDz6Hg9aXFnLmJ3w
	 5GeEfxaCGilxFP2kZw8mDZpyHDqjQ8Fcc04eruYOcvHTLoaaJJinwyyOdIZHi+b5vcr5W
	 IiZefnlu9c7B70e8jrgHEq0IM7h1mjpdlo54IzsdK/tRHznKlu7ejx4MDwLrD5uHs4epN
	 Sp4boskaXeBqNu8WYLVFRvFT5wia7iBujhsIOvGMIe+2uOTQ8E53Prfvev71dMaBTajbz
	 eSBDjJrbuvpDxbECDQTEKSkN1Dm6x/zmM5PtaU1pELHdMgtwmSCERjrETjE1AKy5Bvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FBJaTztV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.7
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010007.outbound.protection.outlook.com [52.101.56.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3ED606A31F
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FBJaTztV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dARJhE6gnK+P7sCrMRQE9dUdPv/LAZRpO2/I8q2BmmpkBPmcblG/UNv4gLfGksBz2yJ4ZDuszYq1gAsGO9khO8V+QLHJnyK4F/WTExZUXfhunDrLhSLVbVWD0ftlbyttpvHw4xFhmVNZudCCeIiNh52oUBgQWBxtr3G0pkAgykzy67fPgKhA2ldg861cNdU7vZ+lIsGrXTVm7R9dkrguDYwsmCv+PDYwM50rQYHkMW8y5h3k7pOLz3QHRbOcuHUGXxs7cDDmp5cySKRah4Xgm27vDqHNaKHBCtbzcLUH1c0rdYXUnabc3hvvK7emncpgQBWCPNvJGBEfRtRO471tlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=apclZP1dPqTSs3Xf8qP0754Glk0RaxhhimDxWG7J6Qg=;
 b=fzR9my6WkP/AKQxb40WJCyF+3L07aZK3eFzylo5x0TM6AilidAozPqlEkXhS+u7Nw7IswOMvbsFKOiK07iN3qnpwJYutgAN4iqEDmdlixaTmCNmuSXG9wiM7z31iEzO3MKCOX7pxWE3C1U0/gqptouunLI+/GrtasDguPOuWEl6xABCCODcULOxhDf1iWGu+l5E/7FTvcAY5Rx2TW5ZLRffP2qK1gler2PtwZUlcOwm0Rt1qpG3Oxk+FCMB5zXCa+de2p32hKGNq+LLvlpBlJAQeqOf5Kxs368EGFxuBqvVaWDNbpFnJUtaaXB5aa9zrPHD5WgOpdLTEXT9QCexFvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=apclZP1dPqTSs3Xf8qP0754Glk0RaxhhimDxWG7J6Qg=;
 b=FBJaTztVBz6BHYv0E5EIqNA3yDUloTmua6mdtweZ+UnSeHW4ChM4bCUtXUnc/Qpy9ly09HHMKzi+t2/aPNGSHvf2lYQn/F8jPnPX0j1VLxSRniLX5zTh7VO6XNCdIXSe59LiWydhbtBJC9Liph1uvzwDWwAJtGOF8QkEEB4ewgY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB6837.namprd12.prod.outlook.com (2603:10b6:806:267::10)
 by CH9PR12MB822637.namprd12.prod.outlook.com (2603:10b6:610:310::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 11:19:07 +0000
Received: from SN7PR12MB6837.namprd12.prod.outlook.com
 ([fe80::42e1:d1c1:d50d:b2d0]) by SN7PR12MB6837.namprd12.prod.outlook.com
 ([fe80::42e1:d1c1:d50d:b2d0%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 11:19:07 +0000
Date: Wed, 16 Dec 2026 11:18:54 +0000
From: Ankit Soni <Ankit.Soni@amd.com>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
	Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, David Matlack <dmatlack@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pranjal Shrivastava <praan@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Nicolin Chen <nicolinc@nvidia.com>, 
	John Starks <dev@jstarks.net>
Subject: Re: [PATCH v9 13/18] iommu: Restore and reattach preserved domains
 to devices
Message-ID: <gcvvsh6pecwxrtreg7aohbm5dvryrpceepsh5eo6oggu5gusau@67fcmkaslplr>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-14-skhawaja@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214011648.1324877-14-skhawaja@google.com>
X-ClientProxiedBy: MA5P287CA0141.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d2::6) To SN7PR12MB6837.namprd12.prod.outlook.com
 (2603:10b6:806:267::10)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB6837:EE_|CH9PR12MB822637:EE_
X-MS-Office365-Filtering-Correlation-Id: f746af24-abbe-4cda-179a-08df5b66666a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|11063799006|56012099006|4143699003|261009223027099003|261009221227099003|261009221727099003|261009223327099003|6133799003|261009220027099003|18002099003|22082099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|261021135927099003|261022113327099003|261026140227099003|261021123027099003|261102130727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	p22X1hjds1huNM/+qm+DtA1L1PY/DRWi6cg2ezx5SvUG0tpRuSDeaXh6ky1gdCrhB2v+uZtrQInn/hiaRfRlYjp65MQGnHGgoLNtqIaZ4HmkOzniBvJPoiUPjSHNKtpk/6iG+NSnNsn+csqAZxgvcjYyraoP46QkD8zn4C8qybM1wjhlL+gQn+GP0+WOjxDc4zzGgt/Rg1VsOfxL8DIav6wsG9s//DdmW6a2NMSnmvJzJUMU66yfOl+RtjXNN8EtPiS4gEmnwL4Ywq1W4uw49+uV7/Qj2d76r73rzJDQvQt1Qrz6JcyPYpJSRvjxDvgRUFoVezX/TAOkhjYVgLpCww/IsQVdtGta+n1uU845QuZ81djT2Bg7+WVrO+iMsShLbIg8ZkqKgRlxjWjny5ExqoPjgpv9bmU1yN+XHpB+wq+JGq9Nl8zMba3AOvwNxq8VIzQ2hM3s3VSoEkX+Hdu0SDkI7iOtqCdkIb7JPujEY+QJ1EJGBec+MLeKt1OfKmFhFLWUPIEkP6KLlG4iWBSHtoW7dChcVv6cKoSoJY3PCopN05oR4TF7wP4IFWDjWwkeFCxfdHjnL6Ba++JIgtjNwJ79W+YpqzOx/zxn26NQAkrrQ3ALF1X2Jz7mI5FTKG22POt8TBd4caNOO91Za7Htwr1w03pdFLaUf+ijmZPVY5g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB6837.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(56012099006)(4143699003)(261009223027099003)(261009221227099003)(261009221727099003)(261009223327099003)(6133799003)(261009220027099003)(18002099003)(22082099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021135927099003)(261022113327099003)(261026140227099003)(261021123027099003)(261102130727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qUL1UIAtskVdd6+lGZbcyBjq92BA0TKwJ740s9VY/sWeoMMR246+aSefg/Uj?=
 =?us-ascii?Q?+2d8V8i/g6zWq8GOMc4hKphmqHVvwE4jIBz4S0lccwbNAKO/ydaFFAxq8AvY?=
 =?us-ascii?Q?U1WYBq36e3MI9VK+iFxAWrfNrclAIb0YVbAdoKn5O1eoWnptM8PlXeptOAku?=
 =?us-ascii?Q?ksggMI6AAxcwUaCfWRJeFbK28AjQ5WOGZ+eQdjfA6UCWPyO+IuN1JVMO//aK?=
 =?us-ascii?Q?yZPtklk/XI9k0LKPJjS3c2+qone7C/iBba5HYDfPzBV/e7CxDbaz+2CtCBLc?=
 =?us-ascii?Q?kXOol1cRAmZCZ2wOfyehlMtEy9xTy/QYhKLZAGhmHSQsas9tKJEniURtcfWM?=
 =?us-ascii?Q?iDAcPJr1tW/oa0UrSOcb0jMv8Vbh0587r4MUbC6PvzaJSrVsJoQAP8XT4i+q?=
 =?us-ascii?Q?JwLuh9OA8sWSn5bFyTn1Bdcj26gqdxytOMV7YRwIq1WG3qUGraEuP4fyim3A?=
 =?us-ascii?Q?E7GSirZSjHFcds2XnIb8OpP0oKIcoIYQmZgNR6h+4ty1H1JOmVLHK8QWfFbv?=
 =?us-ascii?Q?pdolRd7LemMWPxLqaHxdDDP/kOQZu8Mp6++dEwki/UXgvT9dMfOxnxMPnGki?=
 =?us-ascii?Q?8mvhhgH7WB37gRIAac9nRlOaz7qfs1xalWyY2LCiqT9umfeNI6fIIjnymCGj?=
 =?us-ascii?Q?Y0M8ATo4IghQr3zi+CzW4MLI7s6DSeTcuV0vD3M3p65uveCAS3+ZT6VWpRWN?=
 =?us-ascii?Q?ldGwBOwwiy2aQHD4wyMNgtgacOVpTaMruifOhzArqqL9llh7fXhwPM43/u7E?=
 =?us-ascii?Q?r/BQnUNjsBuqIdUFj7HLrotzwDD6DzSiGHsQNfw+Vn6AhTKlpXLStgdETMxE?=
 =?us-ascii?Q?ZsHmA9ykp+qpkJzi4vwTLLs/LO9CTTsU07B5OkebHorCfyVt+Zk/XtQjPDVc?=
 =?us-ascii?Q?VRC+MX37dhDwpuIDV80BjHzSR9BUpSFyQ0CnH3u8pAElAIn3uqNKDD166w+N?=
 =?us-ascii?Q?cvfB4lVphqDjff/0eeobPIy6E3GcrMxY+R7WcYJLtSy5n/GZ9NV8030T65AD?=
 =?us-ascii?Q?qNhbFx87N0PxzVDrg36QCthOreusT6TNIwmbBT3q18JsVTrwZe5TfZpEg/cg?=
 =?us-ascii?Q?WFIIcNK4VY2tTg8rSf4wMMf7waH809d432ujZrBemzaDgO4v4RsfgOGVtjTW?=
 =?us-ascii?Q?W6MMX5ZZnINfhsou3PFUf6qs6o9qkcrwZjsSKPSCP2fQMJorblCEW1WfMTC+?=
 =?us-ascii?Q?8Ng0+/kivwOwLmJ3oGYD51kON1FvdO5REOwk7qe+RhIea4MuJGlih333AyLW?=
 =?us-ascii?Q?pcvvQBNjlUSOp8dsiVGAhvr/MsCOOUBmM3O2PkmrZiu2j5mzHTR1RtCGWjBQ?=
 =?us-ascii?Q?jzRbeVQurGYWs5otOyEyzj3Q+BLZHbtgGcQltP07QzeIa0rxDDul1k14epue?=
 =?us-ascii?Q?EJFz1354bTxiM8kIgB90UBmaPXb9B1h2cw6mLeXFU0ymRn3VRjhlkAg0+f21?=
 =?us-ascii?Q?Gla+l+pj1n2voQoFm7zZ9VJeVCaed3cB/NAlzr5+OViMh1h3Lr3B/BKF3v8t?=
 =?us-ascii?Q?Ubn76EisemV0VE0nfNxDqymGGR7xV/W6Vu8bcEqrjx4qTlAYpzZdW5ynYGKI?=
 =?us-ascii?Q?BMieaDSC9jbuQRz/b5zJPXkhaGtMxmthnXpWXXYFIQg3MYlnIMkPVexDLN5f?=
 =?us-ascii?Q?FS1v6UhnrssPiVWbbTRSd1mglnOqHJE7/1JR7uOyj8KRwlUfN3zY41NM2IGZ?=
 =?us-ascii?Q?lWl7X2deHqtMlFgyuOChTZi/OdR7wEIJOD0xWSx0WBLHAx9K?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f746af24-abbe-4cda-179a-08df5b66666a
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB6837.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:19:07.6319
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xE0EfnhLvm+fFh1+uE0EnBBErpzXpOPPkOqHyb+hg3nn2wYihsO63vg7ssy88HY2o6+5BlSibqspyx0FWaFeoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB822637

On Mon, Dec 14, 2026 at 01:16:43AM +0000, Samiullah Khawaja wrote:
> During default domain setup, restore the preserved domains by restoring
> the page tables using restore() iommupt op. Associated the restored
> domain with the iommu group of the preserved device, and reattach the
> domain to the device.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> ---
>  drivers/iommu/iommu.c            | 181 ++++++++++++++++++++++++++++---
>  drivers/iommu/liveupdate.c       | 116 ++++++++++++++++++++
>  include/linux/iommu-liveupdate.h |  19 ++++
>  3 files changed, 303 insertions(+), 13 deletions(-)
> 
> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b1c9fe854ac9..76d677221d7e 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -163,6 +163,8 @@ static void __iommu_group_set_domain_nofail(struct iommu_group *group,
>  		group, new_domain, IOMMU_SET_DOMAIN_MUST_SUCCEED));
>  }
>  
> +static int __iommu_group_alloc_blocking_domain(struct iommu_group *group);
> +
>  static int iommu_setup_default_domain(struct iommu_group *group,
>  				      int target_type);
>  static int iommu_create_device_direct_mappings(struct iommu_domain *domain,
> @@ -513,6 +515,10 @@ static int iommu_init_device(struct device *dev)
>  		goto err_free;
>  	}
>  
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	iommu_init_device_restored_data(dev);
> +#endif
> +
>  	iommu_dev = ops->probe_device(dev);
>  	if (IS_ERR(iommu_dev)) {
>  		ret = PTR_ERR(iommu_dev);
> @@ -577,7 +583,8 @@ static void iommu_deinit_device(struct device *dev)
>  	 * Regardless, if a delayed attach never occurred, then the release
>  	 * should still avoid touching any hardware configuration either.
>  	 */
> -	if (!dev->iommu->attach_deferred && ops->release_domain) {
> +	if (!dev->iommu->attach_deferred && ops->release_domain &&
> +	    !dev_iommu_restored_state(dev)) {
>  		struct iommu_domain *release_domain = ops->release_domain;
>  
>  		/*
> @@ -635,11 +642,39 @@ static bool iommu_group_liveupdate_reserved(struct iommu_group *group)
>  	lockdep_assert_held(&group->mutex);
>  	return group->liveupdate_reserved;
>  }
> +
> +static int __iommu_group_reserve_liveupdate(struct iommu_group *group)
> +{
> +	lockdep_assert_held(&group->mutex);
> +	if (group->liveupdate_reserved)
> +		return -EBUSY;
> +
> +	if (!list_is_singular(&group->devices))
> +		return -EOPNOTSUPP;
> +
> +	group->liveupdate_reserved = true;
> +	return 0;
> +}
> +
> +static void __iommu_group_unreserve_liveupdate(struct iommu_group *group)
> +{
> +	lockdep_assert_held(&group->mutex);
> +	group->liveupdate_reserved = false;
> +}
>  #else
>  static inline bool iommu_group_liveupdate_reserved(struct iommu_group *group)
>  {
>  	return false;
>  }
> +
> +static inline int __iommu_group_reserve_liveupdate(struct iommu_group *group)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline void __iommu_group_unreserve_liveupdate(struct iommu_group *group)
> +{
> +}
>  #endif
>  
>  static int __iommu_probe_device(struct device *dev, struct list_head *group_list)
> @@ -679,6 +714,16 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
>  		goto err_put_group;
>  	}
>  
> +	/*
> +	 * A restored device keeps doing DMA through its preserved translation,
> +	 * so it can't join an existing group: attaching the group's domain would
> +	 * replace that translation, and failing the probe would leave it without
> +	 * a group, so any driver could bind to it.
> +	 */
> +	if (dev_iommu_restored_state(dev) && group->default_domain)
> +		panic("%s: restored device added to a group in use\n",
> +		      dev_name(dev));
> +
>  	if (iommu_group_liveupdate_reserved(group)) {
>  		ret = -EBUSY;
>  		goto err_free_gdev;
> @@ -723,6 +768,9 @@ static int __iommu_probe_device(struct device *dev, struct list_head *group_list
>  err_free_gdev:
>  	__iommu_group_free_device(group, gdev);
>  err_put_group:
> +	/* Without a group, any driver could bind to a restored device */
> +	if (dev_iommu_restored_state(dev))
> +		panic("%s: failed to probe restored device\n", dev_name(dev));

Hi,

If iommu_init_device() fails after the restored state is looked up, it
frees dev->iommu and returns early, so this panic is not reached. But a
later failure, such as -ENOMEM from iommu_group_alloc_device(), does
reach it.

At boot, the intel driver still catches this. But if the device is
removed and rescanned before userspace takes it over, a failed re-probe
seems to leave the restored device without a group.

If above case holds, then same check in the iommu_init_device() error path 
would cover it:

err_module_put:
	if (dev_iommu_restored_state(dev))
		panic("%s: failed to probe restored device\n", dev_name(dev));
	module_put(ops->owner);

-Ankit

>  	iommu_deinit_device(dev);
>  	mutex_unlock(&group->mutex);
>  	iommu_group_put(group);
> @@ -748,6 +796,25 @@ int iommu_probe_device(struct device *dev)
>  	return 0;
>  }
>  
> +static void __iommu_group_remove_restored_device(struct iommu_group *group,
> +						 struct device *dev)
> +{
> +	struct iommu_device_ser *device_ser;
> +
> +	lockdep_assert_held(&group->mutex);
> +	device_ser = dev_iommu_restored_state(dev);
> +	if (!device_ser)
> +		return;
> +
> +	__iommu_group_unreserve_liveupdate(group);
> +
> +	if (!group->owner_cnt || group->owner != device_ser)
> +		return;
> +
> +	group->owner_cnt = 0;
> +	group->owner = NULL;
> +}
> +
>  static void __iommu_group_free_device(struct iommu_group *group,
>  				      struct group_device *grp_dev)
>  {
> @@ -759,13 +826,16 @@ static void __iommu_group_free_device(struct iommu_group *group,
>  	trace_remove_device_from_group(group->id, dev);
>  
>  	/*
> -	 * If the group has become empty then ownership must have been
> -	 * released, and the current domain must be set back to NULL or
> -	 * the default domain.
> +	 * If the group has become empty then ownership must have been released,
> +	 * and the current domain must be set back to NULL or the default
> +	 * domain. A restored domain remains attached to the restored device on
> +	 * removal.
>  	 */
>  	if (list_empty(&group->devices))
>  		WARN_ON(group->owner_cnt ||
> -			group->domain != group->default_domain);
> +			(group->domain &&
> +			 group->domain != group->default_domain &&
> +			 !iommu_domain_restored_state(group->domain)));
>  
>  	kfree(grp_dev->name);
>  	kfree(grp_dev);
> @@ -778,6 +848,7 @@ static void __iommu_group_remove_device(struct device *dev)
>  	struct group_device *device;
>  
>  	mutex_lock(&group->mutex);
> +	__iommu_group_remove_restored_device(group, dev);
>  	for_each_group_device(group, device) {
>  		if (device->dev != dev)
>  			continue;
> @@ -3201,6 +3272,66 @@ int iommu_fwspec_add_ids(struct device *dev, const u32 *ids, int num_ids)
>  }
>  EXPORT_SYMBOL_GPL(iommu_fwspec_add_ids);
>  
> +static struct device *__iommu_group_restored_device(struct iommu_group *group)
> +{
> +	struct group_device *gdev;
> +
> +	for_each_group_device(group, gdev) {
> +		if (dev_is_pci(gdev->dev) && dev_iommu_restored_state(gdev->dev))
> +			return gdev->dev;
> +	}
> +
> +	return NULL;
> +}
> +
> +static int __iommu_device_restore_domain(struct device *dev)
> +{
> +	struct iommu_group *group = dev->iommu_group;
> +	struct iommu_device_ser *device_ser;
> +	struct iommu_domain *domain;
> +	int ret;
> +
> +	lockdep_assert_held(&group->mutex);
> +	if (group->domain)
> +		return -EBUSY;
> +
> +	device_ser = dev_iommu_restored_state(dev);
> +	if (!device_ser)
> +		return -ENOENT;
> +
> +	/*
> +	 * Ownership of groups with preserved devices is set during boot. These
> +	 * will be reclaimed later by the entity (iommufd) that preserved them.
> +	 * Claim ownership first so that even if the domain restoration fails,
> +	 * no driver can bind to the device using default_domain.
> +	 */
> +	WARN_ON(group->owner);
> +	group->owner = device_ser;
> +	group->owner_cnt = 1;
> +
> +	/* A restored device must be the only device in its group */
> +	ret = __iommu_group_reserve_liveupdate(group);
> +	if (ret)
> +		panic("%s: restored device shares its IOMMU group\n",
> +		      dev_name(dev));
> +
> +	ret = __iommu_group_alloc_blocking_domain(group);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * If attaching the restored domain fails below, the domain is not
> +	 * leaked; it remains cached in domain_ser->restored_domain and will be
> +	 * reused if the device is rescanned.
> +	 */
> +	domain = iommu_restore_domain(dev, device_ser);
> +	if (IS_ERR(domain))
> +		return PTR_ERR(domain);
> +
> +	/* The restored domain is attached with the restored device. */
> +	return __iommu_group_set_domain(group, domain);
> +}
> +
>  /**
>   * iommu_setup_default_domain - Set the default_domain for the group
>   * @group: Group to change
> @@ -3217,9 +3348,10 @@ static int iommu_setup_default_domain(struct iommu_group *group,
>  	struct iommu_domain *old_dom = group->default_domain;
>  	struct group_device *gdev;
>  	struct iommu_domain *dom;
> +	struct device *dev;
>  	bool direct_failed;
>  	int req_type;
> -	int ret;
> +	int ret = 0;
>  
>  	lockdep_assert_held(&group->mutex);
>  
> @@ -3259,6 +3391,18 @@ static int iommu_setup_default_domain(struct iommu_group *group,
>  
>  	/* We must set default_domain early for __iommu_device_set_domain */
>  	group->default_domain = dom;
> +
> +	/*
> +	 * Preserved devices need to be attached to the restored domain. If the
> +	 * restore fails, the group stays owned, so the default_domain is never
> +	 * attached or used.
> +	 */
> +	dev = __iommu_group_restored_device(group);
> +	if (dev) {
> +		WARN_ON(__iommu_device_restore_domain(dev));
> +		goto out_free_old;
> +	}
> +
>  	if (!group->domain) {
>  		/*
>  		 * Drivers are not allowed to fail the first domain attach.
> @@ -3629,14 +3773,10 @@ int iommu_group_reserve_liveupdate(struct iommu_group *group,
>  	if (!group->owner_cnt || group->domain != domain)
>  		return -EINVAL;
>  
> -	if (group->liveupdate_reserved || group->recovery_cnt)
> +	if (group->recovery_cnt)
>  		return -EBUSY;
>  
> -	if (!list_is_singular(&group->devices))
> -		return -EOPNOTSUPP;
> -
> -	group->liveupdate_reserved = true;
> -	return 0;
> +	return __iommu_group_reserve_liveupdate(group);
>  }
>  
>  /**
> @@ -3646,7 +3786,7 @@ int iommu_group_reserve_liveupdate(struct iommu_group *group,
>  void iommu_group_unreserve_liveupdate(struct iommu_group *group)
>  {
>  	guard(mutex)(&group->mutex);
> -	group->liveupdate_reserved = false;
> +	__iommu_group_unreserve_liveupdate(group);
>  }
>  #endif
>  
> @@ -4189,6 +4329,18 @@ int pci_dev_reset_iommu_prepare(struct pci_dev *pdev)
>  
>  	guard(mutex)(&group->mutex);
>  
> +	/*
> +	 * A restored device keeps its preserved translation across the reset.
> +	 * ATS is never enabled on a preserved device, so there is no device
> +	 * TLB to protect, and the restored state doesn't change while the
> +	 * device is present, so pci_dev_reset_iommu_done() skips it as well.
> +	 *
> +	 * This is checked under the group mutex because the state of a
> +	 * preserved device is only freed after its group is unreserved.
> +	 */
> +	if (dev_iommu_restored_state(&pdev->dev))
> +		return 0;
> +
>  	/* A preserved device must keep its translation until the kexec */
>  	if (iommu_group_liveupdate_reserved(group))
>  		return -EBUSY;
> @@ -4304,6 +4456,9 @@ void pci_dev_reset_iommu_done(struct pci_dev *pdev)
>  
>  	guard(mutex)(&group->mutex);
>  
> +	if (dev_iommu_restored_state(&pdev->dev))
> +		return;
> +
>  	gdev = __dev_to_gdev(&pdev->dev);
>  	if (WARN_ON(!gdev))
>  		return;
> diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
> index 22a42f5abe96..df14c5ab7af6 100644
> --- a/drivers/iommu/liveupdate.c
> +++ b/drivers/iommu/liveupdate.c
> @@ -680,3 +680,119 @@ void iommu_unpreserve_device(struct device *dev)
>  		iommu_group_unreserve_liveupdate(dev->iommu_group);
>  }
>  EXPORT_SYMBOL_GPL(iommu_unpreserve_device);
> +
> +static inline bool match_device_ser(struct iommu_device_ser *match,
> +				    struct pci_dev *pdev)
> +{
> +	return match->devid == pci_dev_id(pdev) && match->pci_domain_nr == pci_domain_nr(pdev->bus);
> +}
> +
> +/**
> + * iommu_init_device_restored_data() - Initialize restored state for device
> + * @dev: Target device
> + *
> + * Looks up incoming Live Update state for @dev and attaches it to the device if
> + * found.
> + */
> +void iommu_init_device_restored_data(struct device *dev)
> +{
> +	struct iommu_device_ser *device_ser;
> +	struct iommu_flb_obj *flb_obj;
> +	struct kho_block_set_it it;
> +	int ret;
> +
> +	if (!dev_is_pci(dev))
> +		return;
> +
> +	ret = iommu_liveupdate_flb_get_incoming(&flb_obj);
> +	if (ret)
> +		return;
> +
> +	mutex_lock(&flb_obj->lock);
> +	iommu_ser_set_for_each(&flb_obj->device_set, it, device_ser) {
> +		if (match_device_ser(device_ser, to_pci_dev(dev))) {
> +			device_ser->hdr.flags |= IOMMU_SER_FLAG_INCOMING;
> +			/*
> +			 * The incoming FLB data is only freed when the live
> +			 * update session finishes, which iommufd does not
> +			 * allow, so device_ser stays valid.
> +			 */
> +			WRITE_ONCE(dev->iommu->device_ser, device_ser);
> +			break;
> +		}
> +	}
> +
> +	mutex_unlock(&flb_obj->lock);
> +	liveupdate_flb_put_incoming(&iommu_flb);
> +}
> +EXPORT_SYMBOL_GPL(iommu_init_device_restored_data);
> +
> +/**
> + * iommu_restore_domain() - Restore a preserved domain for a device
> + * @dev: Target device
> + * @ser: Serialized device state
> + *
> + * Restores or reuses a restored preserved domain for @dev from serialized state
> + * @ser.
> + *
> + * Return: Restored iommu_domain pointer, or ERR_PTR.
> + */
> +struct iommu_domain *iommu_restore_domain(struct device *dev,
> +					  struct iommu_device_ser *ser)
> +{
> +	struct iommu_domain_ser *domain_ser;
> +	struct iommu_flb_obj *flb_obj;
> +	struct iommu_domain *domain;
> +	struct pt_iommu *pt;
> +	int ret;
> +
> +	ret = iommu_liveupdate_flb_get_incoming(&flb_obj);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	mutex_lock(&flb_obj->lock);
> +
> +	/* Preserved device should have a preserved domain */
> +	if (!ser->attachment.domain_phys) {
> +		domain = ERR_PTR(-EINVAL);
> +		goto out;
> +	}
> +
> +	domain_ser = phys_to_virt(ser->attachment.domain_phys);
> +	if (domain_ser->restored_domain) {
> +		domain = domain_ser->restored_domain;
> +		goto out;
> +	}
> +
> +	domain_ser->hdr.flags |= IOMMU_SER_FLAG_INCOMING;
> +	domain = iommu_paging_domain_alloc_flags(dev, IOMMU_ALLOC_LIVEUPDATE_RESTORE);
> +	if (IS_ERR(domain))
> +		goto out;
> +
> +	pt = iommupt_from_domain(domain);
> +	if (!pt) {
> +		iommu_domain_free(domain);
> +		domain = ERR_PTR(-EOPNOTSUPP);
> +		goto out;
> +	}
> +
> +	ret = pt->ops->restore(pt, domain_ser);
> +	if (ret) {
> +		iommu_domain_free(domain);
> +		domain = ERR_PTR(ret);
> +		goto out;
> +	}
> +
> +	WRITE_ONCE(domain->domain_ser, domain_ser);
> +	/*
> +	 * The incoming FLB data is only freed when the live update session
> +	 * finishes, and iommufd does not allow its preserved files to finish,
> +	 * so domain_ser and the cached restored domain stay valid.
> +	 */
> +	domain_ser->restored_domain = domain;
> +
> +out:
> +	mutex_unlock(&flb_obj->lock);
> +	liveupdate_flb_put_incoming(&iommu_flb);
> +	return domain;
> +}
> diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
> index e79c92245e9c..8b5ec686fa82 100644
> --- a/include/linux/iommu-liveupdate.h
> +++ b/include/linux/iommu-liveupdate.h
> @@ -13,6 +13,12 @@
>  #include <linux/liveupdate.h>
>  #include <linux/kho/abi/iommu.h>
>  
> +/*
> + * Internal domain_alloc_paging_flags() flag to allocate the restored domain of
> + * a device preserved across live update.
> + */
> +#define IOMMU_ALLOC_LIVEUPDATE_RESTORE	(1U << 31)
> +
>  /**
>   * typedef iommu_restored_device_iter_fn - Callback for iterating restored devices
>   * @ser: Pointer to serialized device state
> @@ -85,8 +91,11 @@ static inline struct iommu_device_ser *dev_iommu_restored_state(struct device *d
>  	return NULL;
>  }
>  
> +struct iommu_domain *iommu_restore_domain(struct device *dev,
> +					  struct iommu_device_ser *ser);
>  int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn,
>  				   void *arg);
> +void iommu_init_device_restored_data(struct device *dev);
>  struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type);
>  int iommu_preserve_domain(struct iommu_domain *domain, struct iommu_domain_ser **ser);
>  void iommu_unpreserve_domain(struct iommu_domain *domain);
> @@ -130,11 +139,21 @@ iommu_domain_restored_state(struct iommu_domain *domain)
>  	return NULL;
>  }
>  
> +static inline struct iommu_domain *iommu_restore_domain(struct device *dev,
> +							struct iommu_device_ser *ser)
> +{
> +	return ERR_PTR(-EOPNOTSUPP);
> +}
> +
>  static inline int iommu_for_each_restored_device(iommu_restored_device_iter_fn fn, void *arg)
>  {
>  	return -EOPNOTSUPP;
>  }
>  
> +static inline void iommu_init_device_restored_data(struct device *dev)
> +{
> +}
> +
>  static inline struct iommu_hw_ser *iommu_get_restored_state(u64 token, enum iommu_type_ser type)
>  {
>  	return NULL;
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
