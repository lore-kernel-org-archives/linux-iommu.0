Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844196;
	b=s7wnO49UkQZXbrhxW35dHqMyhQGFs5iQORPjXsJ0XUv1sNugCMRIE8YeYlVSYZujZdht
	 TtvxaurrUQHsDkVX+IwjIfx80rdFaZ92uatFVDwEP/+sWmsHWFiiy/M+cSDXcd1coSKS+
	 P/Gm2uUI7KDY0PFXmXTPqqR2HZ6lBQ137SXzMI/l9uQ0sX9czZ3CLG5+HdCq3egn13yVz
	 GOH039hdtmnz8tif3W/lFfWx2BulqNcmvTOUbiriMHU/NQSrUE6iHZ5VibV6b3A/9eEA4
	 JZx7mzcCTSE4ChpXxqepAR5lcLgUEFugF+zOlRBGC2VzwZfNHIXd2fzs8WNcxP8kK8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844196;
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
	bh=U+kCp/g/AgShcLWe0bc3T78nRrKmtSd8oToIUYzQabw=;
	b=u1Lz7rTeAZ91ESKWP+7161eh05Gz1j9iGM1bdqe3p8DZK3W1OVDUTiimHacGjLPz1GQn
	 NHJOLugjing8bJIdf/zEv0oXeVDGjXcJXlRNqVflduyRx/rAwUbHqZootNT6OBp7zBoZd
	 E5wjfJ6pMmebMX7/VKTvWUuhTGWFeZvL9LWds8C8Wht1PZNhfn7XiOKG2Xp0VffLfKAjQ
	 HdVyMf3QhsQWjMQANEXekdUKml6yaVAJjq+9vxSx+n3XRLhcSa4iU+wfTk50CXKxix5Kq
	 xzioa3pbnUfG66BvdS98fy7GdBz7ZU12VV7JRPMjvTgHjmLq+XNnIeLxxKlS+7tLZyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y0CFcHln;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.65
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012065.outbound.protection.outlook.com [52.101.43.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81716606A32A;
	Wed,  9 Dec 2026 19:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81716606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y0CFcHln
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GjWUFlWst1atmJ9cGOuBu2mZK81LzzyhdFtRAZ4h5fMq3cb471R3eMdqK/YlE/2lhW1ks2cib5WVtBrCHdoiI/CLmgYEbHiYgOl8BKCSkcweadr0tdw/uZEyF1vTyBOVz6wrRqXqozgSV7g/TF476hFF87ZZDquRLYdXlxtxB0pKJ4FDU5WqxOl6mi+ChXA41diZZjH981qVDSXhC8b3b0wUL6L3WPgkmmMyO3x7kg1dDoWGgsm2YPyaTOoJUjr0AN0Als5ApKmpduCZ9z2bIQpoGn8vSubg+sP8swtKRnz4UtzRR3r4ShwzmKhFNuQksoGfxzua3+dY/00Le2eLcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U+kCp/g/AgShcLWe0bc3T78nRrKmtSd8oToIUYzQabw=;
 b=bLWvM8MRR7TnD84CJpX23kbLL+EhGHfB5QeTpS+/Bg0fJlEBaUMsUF+ID/Yv7f/hEUiE8BMb193iYQ52Sh78Yp4EdfJHEE+q3MMlP9293NNYF2uy0Gooq6RSP+9ld7EmdP5sX8BYEflCD+RmCG87lz2pxgS6R1AXKOq/4p6QbLbRkaSd4RQz1GzWlnKlidsfjMLdCal1j2ku8Xvv9k8b6/Asf+0ecmgFw/FpVRhPHtH9iJCNJZ4MZ8YcIKhi3hY6MBaJ/J6+9aX9TbKxnB7zEYUEraU+hUI2NJHeYjaDo2n20+7rGhzFvYHFHiwd/JjpWYq+igY5MDkaY8nAeRpPaw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U+kCp/g/AgShcLWe0bc3T78nRrKmtSd8oToIUYzQabw=;
 b=Y0CFcHlnZlJMyKYinjlY529oZ6nGJJITswOP397X/lw2iso2VgN87cyadfBJKA4UkO1h4YptoyAVqyWtkUdX2uk4PT4bhOVQ/icfWGrm7KGMLr4omqpfJc3k0WNjo+8jtIqOQ7rNvCkXL/ll8nj11c9gfrGP7f2tFK9af3FgvzPUgLPdN9n5FpyJfh2ov3EuCIeS0CGf7eEJgprWdGCQ8a6tPQMenIHlHJ9e7p8wdEjaybFvNEUUo9yvXeIm05coOCtgDBJZL+Su2GBjV5ahbuiZfuZb7uf1uZBE05NO/CxjVxdv8MYSV7yRfIbu6a0LGXhEUMAvP5hvwQ5YdfIufg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7122.namprd12.prod.outlook.com
 (2603:10b6:930:61::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:23:06 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 19:23:06 +0000
Date: Wed, 9 Dec 2026 15:23:05 -0400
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
Message-ID: <20261209192305.GB1712763@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
 <axmpUpcg4rJB+oKJ@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axmpUpcg4rJB+oKJ@nvidia.com>
X-ClientProxiedBy: YT4PR01CA0275.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:109::26) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB7122:EE_
X-MS-Office365-Filtering-Correlation-Id: 8c6cbff6-44ba-4655-e846-08df5629da32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|261021135927099003|56012099006|261022105027099003|10067099003|261028144727099003|261026121527099003|261026140227099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	sQzLvwKqts/WSe1ZgEppVjqm7TXX3ziy8QZ8J6eo+WGdevWoGmve77aiVEW16S9IneTqVMcRjuqgzbGWCvWnfFLTvVn8TYO2kKyuoyXv9aq7EhXR0fK8oo1QhXvD8QA1aHm3tnU26KdOm7cfg/ISO2jqTaJQmIDAJDrlJZXGzUq6zRUUO1zwBoRFDuKU7GLHScDVCQx6vKrcnBLNTmJTlucZQpyZv/9N4bH4EvpTV99l9/+toZT2dfmDKksY12GULcq+QoxhSVsb6JH8Zoy5e8Tt7PwFhx21rpG7cX/IlAr2Qn2ZINYHrgLZ1Uq3WSZGwTRFeQTN0sjAPXtsXF1pftDriOue8W9YW0rlpfdc/rmh7TDDx8fzaDaPLvBUUjk0jTOqwG3qGoyHwjd+MbWpkJcke5zUWE4MjWn6rQVGvjMP+CcOO3KzuNA/yw/OoyZyWTnxz0AF761FaC9+mFMIqI8P3WBLG5SMEY/fDYVtM7gEDhww8eqS+R5tLnc8iEkGgOkUhALFyhr1B6zC9ZQfzeO5hgvX0Z/MvQ4f4yeOUorWUp7tv6N4wOYT/jPmkUkh/cHe1w1B0jSk119/WsSNGlPOGluiHxn9ZiNBBpEAqLSxMdfCf1hCVHWiZK+KgBqRK7jcTj91VH74NAUlGQlmKy9zJR5g2RtvD5FJf//ZPWY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(261021135927099003)(56012099006)(261022105027099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nJoe+4C0KBzt570H3Iw2td0vtBHGAd7JzXoysGnsbVKZ/cnxNAO6hLklFPSD?=
 =?us-ascii?Q?NI8KXhakRvkUSdt5LAPOvcYmNTOVLnJoMlqgOGouqspQzsu6hYFf52hBNQFw?=
 =?us-ascii?Q?u85ZkEoNimYYFYEFU4j8gYKDC7W+6VnFg+0gIGSHCaBOzeRWuMcc0le7c9nu?=
 =?us-ascii?Q?0DUQq8QVYNp+y3P2WOCar2T9tGSXODND/FaGc8KK2Pgin7m9mbU5gxJdjmLY?=
 =?us-ascii?Q?Sc0DhPh7Wrb5qHnKdSzzVQLs9aWGIR50TjS8eWf8gh1G/SE0JAuAkVwbe+KV?=
 =?us-ascii?Q?iENmcRCdNJN/2/TU5MVIq6XU9RLNkfIVKiAA4Bi4C2Z333rRc+Kv7QVSSGjt?=
 =?us-ascii?Q?pTabVuPmvwxEPxxF/SSPHsU3QPILSDgtTwDscpMzAE2ANlHfiODQr2bZpwK/?=
 =?us-ascii?Q?vH/ML+s5yJoC7u1VlSUEZijCg/4NOd+zKf15WuO6nmQsU06YDVwlZTwZZT9p?=
 =?us-ascii?Q?fINgIQBk9lKIqM77RdYgGCi0yr+3elBcWq5FCQq6Vz7QV4vReBK1P0cnu7kT?=
 =?us-ascii?Q?kj7Qia4DCuhyExLzWa0EbwZ8IoInyA3BDhHWAPtNI78PuxmGxYFUSQlTfz9P?=
 =?us-ascii?Q?Mb8Uz9Jd3pzW54ECCvuDk0wVZJNFA9ElRWdSeh3f4ox5CcQhaejfbsvWwNnV?=
 =?us-ascii?Q?CWXgBff8SfBuBOIEXxWI637St0kpLxfujsGtmtW5U2zMP99M+AHKuzGMu6hf?=
 =?us-ascii?Q?wN3yZdJf98innHRddTdq7FXbiAhOp6tRtMBSBNUhRcE0QzKSitvFafxUd/lB?=
 =?us-ascii?Q?2XZPzlojqDLFtXxZjZjoO2z7m/c0w55xTogRMWGZPIrv6OMuW/VTjeZZlS7C?=
 =?us-ascii?Q?3RqRQiOFLWI8DXWVER8CjP3tioRAD3PcHJRKSzHU/dBKJNhKxrTYkFVrIGsF?=
 =?us-ascii?Q?BnbUpR11eTAyWKTkxjsLXxotembFJb0KdFHMY/DbFquN2jT9oHnYd2dDyqy7?=
 =?us-ascii?Q?ZQIPTolrLzqrlazQ4LoZ9AuYNXnezo7iryu3oZCmuuHXe8q7caEEJTxkhzq1?=
 =?us-ascii?Q?UPKvWTfOEDdCOJBmOAjKfdyAUo4oBWHgighfP9p1+0Pnxz6lpWI62fZR/Pw5?=
 =?us-ascii?Q?wjpq8MKMTwyQ6CMqdJANcxESjS+hf3XgNRXBjuV3xggnDCAx5X3K+QQ+fCOw?=
 =?us-ascii?Q?nVTzUexiKaC+jCQnBQch1IWPepxAc4l6M4r7CMgtnIlsUSHrVdJthRwzeBMf?=
 =?us-ascii?Q?xlTXLyWA1IF8EYrrwMoEFIbDgcLSQv1VjYF7ckBPqyjhDWA6VlEye/Ey5gzy?=
 =?us-ascii?Q?99Yckr/i5+fOmCyWOwOlJ4to0CaBWl86Nljv59cAartCszOb/9tIwWzlnLQ+?=
 =?us-ascii?Q?QOa3fNdw+ZrecYQex4fX/LvPWPmSYEtEIxtl8v/XGJprDm+mAk2H4lmX85Jk?=
 =?us-ascii?Q?/GvtJi0/+ZnR2LHRBTjs9sjEXgLO7UDfYrmGQejmNicvb/Fs7PY40Mvf26q7?=
 =?us-ascii?Q?NOWdY9IU4xOUnbjvU1gSUcqAlvFDk9ZFSD7XwpiGYjmkV8CdPLt8iT1fYlgM?=
 =?us-ascii?Q?udRTefwbsfIniyYBCljrblhbPZ1xyQTWbQej3Z14+DDM90X6Kqt89PkjsPtp?=
 =?us-ascii?Q?i+cT0uFI1TYYnFj1wqpxi/mBDyltWZhUGghAaOpVTkY0YXpld8Z5dirFeBz4?=
 =?us-ascii?Q?hocHcmm5neMVMAk+1mIb+TMIrLPrzLrXiu+gHIMyIjdzcanU9NrUb0Dpnnz3?=
 =?us-ascii?Q?bzqrpeV3ydD5n67YetcfpVSmV3VD5wNa4MQ/x/JPd9qSpbqD?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8c6cbff6-44ba-4655-e846-08df5629da32
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:23:06.5342
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 53F85aQ3oTZ/ScLjISWzn4VFvOweUC69OCq9Y0JuMWz8gwH98BvcjAtbiLW0X8xS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7122

On Wed, Dec 09, 2026 at 11:17:38AM -0800, Nicolin Chen wrote:
> On Wed, Dec 09, 2026 at 10:01:13AM -0400, Jason Gunthorpe wrote:
> > On Wed, Dec 09, 2026 at 05:47:39AM +0000, Tian, Kevin wrote:
> [...]
> > Provide a way to probe a vIOMMU, understand what its T=x translation
> > is, and then handle cases where the DMA API is not using that same
> > translation space.
> 
> I took the entire writing. Thanks!
>
> > [Nicolin it would be nice to generalize the code along these lines and
> > make it so a VIOMMU that is T=0 works correctly if the DMA API is in
> > T=1. This series only handles the reverse..]
> 
> I somehow recall that we didn't plan to support a non-confidential
> vIOMMU in a realm VM. But it seems that we changed the direction?

I don't expect to ever see it. I was hoping it would be a tiny
generalization to the logic and make things clearer. Instead of
checking if you have a private iommu you would check if the iommu's
iova space matches the state of the active struct device flag.

Then there are only two tests, if the iommu is confidential so certain
things like RMR don't apply to the T=1 stream and then if the iommu is
actually in effect for the struct device based on how the DMA API is
being told to operate it.

Maybe some of it simplifies further, like maybe it is the blocked
domain stuff that is pushed to the next part as a general leave the
device blocked until a driver is bound feature.

Jason
