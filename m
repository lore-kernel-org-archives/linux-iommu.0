Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068511;
	b=KF/lPU+gKqh+0nJvv7t1aH/KpDlVnZQMyv31mjR85NKy8glGDw9K0UPsMNWxm5S3U5vt
	 n42kCili7ZRK3jtC0LEXpa6ejOe5teZDB81/tE4vZKe7XwQ1R4hVGroDMFGwj2Kni46h3
	 5hHY77JzJ53hqlMymiDoZkUWEhTrwF2hsG3rOdzoN8j8S6G1IFVVxxdoDGrDDHXkPHBPk
	 LUKbXun/JaSdKWxmtu14LpNASK+V8zP3funDMCMEgMY4PRD6VpvWkqfRmcn8jwWJndlTv
	 gpslLdc56yluyEeUbEYy7FK3jPw9Mj8ci9SCKQguVkc58V6pL3zN1Wc2goLRumjUU6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068511;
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
	bh=3/HDPPrWQXrUs+paQ5wyzeD4R8gSZvaPg3mffRi8C48=;
	b=iFMjeQhHwYJZyPvlu5qfvoPg32KIensTxv7AT4kImHebFuBvjka1LT77w2F2HEth0rGP
	 ki9JETnFOl15BwaRCBf7LykKdjwVqNlo1eP3s/g1Dzju4DD79ElNz+0t3M7/spkBNEA0s
	 XOyTsqVmJq5KagWoscRV0evcCznf0FmMFBQSqlElkAsaCY5hoEpPSM+y3CBTNjWN7PbJi
	 mlKHGV0uKZB9vSVZSK+ftj8TTsG+SILiKWDj/MebBrsF8CEqD+V3V0ERBcTejab3Cjw0l
	 2EbqTDB25R+3/kzWJ9otsIqbvXVGTxixKBOF2VosRo+DAVCNAHf6mhrbLZ4fuyPw7wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AIH7kGmk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.67
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012067.outbound.protection.outlook.com [52.101.53.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFB6606A320
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 19:55:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFB6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AIH7kGmk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CHoD+4/nrd2NsVpvTOCzAWKMJbWgdw6xyMSgYv2DbsoKv9MATWMubfgN7bomtQHkuBUpIdU1ByrPDEcLwBip/Z7Le9Vwlgx2f7JMOkz7tRxBD5ITYkajkXs0joljJU3FmYkSnlZq2Jd+f0cwyEUhbxnblCikuJhEvuAiwYUBkD6fcIaGI3LVTSZ6XwH73w5k6bK4VGV4NOkd2e3K373DkuTpJ8NmLhS5QlT6p1JtvJnnoe2TyxcQ/aUcBEUm+J/ryNVl1e5YCWXm/2havOwT+wyN1LkVusqbzj4NsEf3qoolZOJRGtj86EWRRs590/QobBxgs11O0qFQb5PJt6qMNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3/HDPPrWQXrUs+paQ5wyzeD4R8gSZvaPg3mffRi8C48=;
 b=pMlVd5wBUuEe5KfL/f+DC4kGYzJORtg1OlFPdI4Dh1XxsscK44jY34ynFeV1WhZZ5Uxg1rDJ/KBfAVSITeDyWVbTfW2Qg4zCcV8+++BbAkvWu6vAE67qnyUVyLFasZersZUQ0hmr9VoEUjjChTsqekzoZ2ibVonR/OyuS7HnMJAoIcaeh0NY4p5Nqi8Vco+knnziWD1TrY2avpDGnFTBu1ABQSgw3ajrdNeRSOYxgcY5DMVJfftDBdqQFi7hAgIrXx004H0qaPg8+ahxcyvVXJ0gsmg/nL+od6AzDppIBIn3eUmEJIEuW6ztK+jJkyxdMNB1MQCYmPf6dhpVoxe2HQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3/HDPPrWQXrUs+paQ5wyzeD4R8gSZvaPg3mffRi8C48=;
 b=AIH7kGmk4+tAco5oulz0jj9D8l85L0R3znShG9qz1QBsPVDfBqGlsjAR8XIOKgm+EBu2H1TzB0piSuq2eSWpdCSod9/SgQcNx74EMvyYZ5oYBHWbwdycmAmrRx1s1ONgcjMmnQXPlRH+JIjl8hkgdzfgLdWjeGIlOm6Ge98DtI8L7ZlsCfptzkEwuSnNsgS9nBLmcE2iULhzk9TnzWwnIVj02IxQsz6lJ8Srfw5elON0L3cgZobEPlnU3DSisQz/z2OQVX3W9lmsaJ/Cef+w5ZCf3GTYcOuCuxyrbfWChBtbe6f2rGHVQYmAOrP7AyS9S9AmOrH/6BoWwHULkt69Pw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by PH8PR12MB6820.namprd12.prod.outlook.com
 (2603:10b6:510:1cb::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 19:54:58 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:54:58 +0000
Date: Mon, 30 Nov 2026 15:54:57 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev,
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
	Robin Murphy <robin.murphy@arm.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Honglei Huang <honghuan@amd.com>, prakash.gupta@oss.qualcomm.com,
	Alex Williamson <alex@shazbot.org>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] media: venus: use dma_iova_size() to check the
 reserved IOVA size
Message-ID: <20261130195457.GW114472@nvidia.com>
References: <20261127115849.2780625-1-m.szyprowski@samsung.com>
 <CGME20261127115859eucas1p1ae20b01eec39080daf19dbd71aba10e9@eucas1p1.samsung.com>
 <20261127115849.2780625-2-m.szyprowski@samsung.com>
 <nohVXMHveO5nQuD8sOn0QoENkIUC-GQzMCh8HTX6v2eezbtW6OM5gX5JwJ7_MSwfWj3bC4Zmfz1CrxTDKJeFGg==@protonmail.internalid>
 <20261127142912.GK114472@nvidia.com>
 <dcc8689e-41bc-4a18-87fc-2fa76e11eab1@kernel.org>
 <20261127172626.GQ114472@nvidia.com>
 <jk8KC4TbYLfUJ3WnOhkB8TdJYegz6BL9hXHNDJ-BDxox8Z7CgeESIHpc_5o0pQXOtc1k7LyPXk0xM2kNM9YcrA==@protonmail.internalid>
 <0b76ccad-877d-41b9-a7a6-02266a7bfd56@oss.qualcomm.com>
 <21a54a2a-9df8-49c7-a7a2-e0cadd075270@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <21a54a2a-9df8-49c7-a7a2-e0cadd075270@kernel.org>
X-ClientProxiedBy: YT4PR01CA0432.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10b::27) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|PH8PR12MB6820:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e0082a9-0fd1-49ba-f88a-08df4f1bcfce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|1800799024|23010399003|4143699003|18002099003|22082099003|56012099006|11063799006|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pURiLmcdJL1EmAR5u6julE4pxT9R6NA9Z2akdASLUWacl3kaUjcCf1f5JuldHN5ahy8EDDuX8xklL0mq4SAn4qSSxXA82i15v54LVOpR0gPHAgiEp3mbZVEpJ0UFz21O9vO6oUW3jdEXuiAXLKWtxCGdDFvDk9hht7IMxdD5mKF+pNOo21K+tPayR3AYdeJuNO8b7DinVzFefqLgQS3sjRwYa/MMSke3Nd3CHHXEFQKJauKjGo8M0lvvyFD3c9nezo0Xejg6n33iL1lO3sbQpbBWUbSWeEy0tYh8m+IFB0q15k+cQkJ9n2E5zNRnRV5gUaOL5oeD1fI7yZWG9nqcy1fcfK1fhPc5hsiewZlLwd54VN3aE4a8i1VUW9JD4WX3vg4veTYvJdzKsBm4GCXTFyMOR0bMFMu7d12OEtJSD+zCroouF33uO8AZOlh7F4x9kIjaF8mKt4ZWw6L9qbODRkr6Ka48P98hvFhXHa711ncrEQMEr9TWaPVoGbWZMlRJgSSvEPGuFQ/519hfTkI1LBiuDjptDCyZuw1GOVinP4R8CsiALnQ02IaBGVJDHTwtVOIC5G59HZPRVRlGTB/ObDpRphpMmGEOlopfgVLUwy9ZimQT5myeQA/kiCHjv7+JhAdiouz9qnHtKoo3HIahTo4PseWdExDpmc3TR9mxSyA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(1800799024)(23010399003)(4143699003)(18002099003)(22082099003)(56012099006)(11063799006)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Mbqxj5vQIV6sF5BpJQzThziN9ekabxtNi/NjJlBSbn8W2DTuxHqtMzO84aiY?=
 =?us-ascii?Q?F3exY7OkeTJ9awb3grIF7XD0mJA/Qin8Ips4vnIKJaxUpd7r38ul6syYqExm?=
 =?us-ascii?Q?PX9YAScumHaqQaXTiv3ChBzUQytL4NK6/zWs5yWTnWJKfEMLxUn1OwaAZ/My?=
 =?us-ascii?Q?n9RhPwdUgSEwjZX8xx0fihzvOtRxwcvbrWFkZVSJV31ld31BFR07GHZCL4TH?=
 =?us-ascii?Q?8lGxCrnkMY6zTiJA4PoJbdtUFHV0NCU+lE5u7v0sipfuixtbeFXLg9/2OHDq?=
 =?us-ascii?Q?WrvJet0KDWolenXBtuv9b/zOB1LCkHmSBcspn/FgDw5gSZJpBVI8U5vPmBBH?=
 =?us-ascii?Q?gYx+X+2IqmwzfKl4jhfoPypKlidulFYOetT7TJx7PjdKJInR4Z7OKk1cHk8d?=
 =?us-ascii?Q?Xgw9RAapSmuTckbRBw/iAfVaQIvtT9/MZXGpLfHVx/2dD+EoIO1N6WID2RbY?=
 =?us-ascii?Q?3UMi6CTPpTF64qKw4nNjAUerHgo694bqUo2ZulpLXFBvQwbiNNSjFp2P8RHR?=
 =?us-ascii?Q?qAtvwmwUrbmAe3SUbhfWTD7dgJuII0sPNUoO8uAJXMcVy6SfySipFjKBIJ0U?=
 =?us-ascii?Q?W/CANsEi9AIxevUixpgLp2xBN5n5FTEglS3d6suOVBerAIo6Ind/CddMb3Ee?=
 =?us-ascii?Q?enGi5tnE79BNPUSE3Is/ARRjG8YFtw2RKJRtKPYSryjglCjzc0BMi69L16jP?=
 =?us-ascii?Q?Ky2Wh2sMUykN/tzm3X0OBfrDyMMbYNEXHKk2TT3IRBu5q1MJa8SFeRcM5Ma0?=
 =?us-ascii?Q?VR/p37e/LmtlHCK4XsoIn2M5sSiZJfwQaj6mAD0OMg2LURBzk1cFyZWrARk2?=
 =?us-ascii?Q?QPvgI9Ti2YQv4OLNlz+1exozTI9jzLz5QTelJX57X7M1fG6oMvAqD5LZJzN1?=
 =?us-ascii?Q?axxluqUFOU71klA6oj63krEYnQVZPMd9hSCmi33jvlcX5ut/uwrj0Gpk20Gt?=
 =?us-ascii?Q?B90D/ol8AKAU/Q0UK6Ps8qJHKNfVKISybsZ+Qu8jN3npMbc4JdHUKPC+BA1g?=
 =?us-ascii?Q?cSXwTYuhh6ciXcl2kfTfPeEMfjnnMj7ScPAPOgB4EA08ohpb3QLvfPqH0oxw?=
 =?us-ascii?Q?ItEEdHxgKB6EV9JfL7/7gqaWyhn67jzqELn67lnxWQa4LUo4Pf7Bh+f0Jly2?=
 =?us-ascii?Q?9rQUJVvPt3UkyuN0gG3Sul23wD4/UEh7s51e4umSU099CFD+yofvRhJRvnVJ?=
 =?us-ascii?Q?mZ94LX2qzPX8Kbwk34/81GLAQtg48Kkkp0IRNPBxh0x7dXxqODB7sG5rOAZh?=
 =?us-ascii?Q?Kwqgunge0F17Ov0cZ2bvAPXdPfFSVWWuXTC9l5G+wIX4m7Y6q7Uk8ZnRpmuH?=
 =?us-ascii?Q?fQB34sC11jPRaG0wttMdVOl727BvBodE0VGOSujxEPAoO0pLbGRT4ucrTAoo?=
 =?us-ascii?Q?eU63krjGfhuHq7huUvhE2QjI7HzieCEdxxK59Ej+ASqId4sYKiMaYWucjTiX?=
 =?us-ascii?Q?/cUXWDeRcH7YnIgtz4e02TOtVWn4MYVxGyB0qrdJW9uYnkktlBmxasI8faHH?=
 =?us-ascii?Q?7n42WZJS0YEbeqmxUAW8zmX39arEY/bibSrcv5nAYxBEs5Sqg7PHqYNWtG47?=
 =?us-ascii?Q?cTFFVGYOoUq1SrjS9eusIbAAVxDn8satdumCTfVnhn7fqoCBdcPbqS1xRz1/?=
 =?us-ascii?Q?lpmDaPodL5xpIqZCg/jZar6faeT5OHdoiXGdYO9tYQaw03tqvgelOl5gJmLq?=
 =?us-ascii?Q?otDFalFIitMO5wubFRzJnlCq8or8JgL34uSdnJUoWpLChf26?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e0082a9-0fd1-49ba-f88a-08df4f1bcfce
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:54:57.9938
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2CPM3UHrD0lH1BvzHJLR4W18TF0FXcDsWigrcK3BnFr132NuB+24HiOKHCJm/BUk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6820

On Mon, Nov 30, 2026 at 01:10:03AM +0000, Bryan O'Donoghue wrote:

> The other direction is to have venus and iris register their own IOMMU
> domain and then the address allocator they will provide places the floor at
> 600MB for the SID.
> 
> Jason, do you think this is the right approach ?

There is yet another thread about this too, and you shouldn't this
because you loose the DMA API and all the cache flushing it gives.

I suggested that people who want this should follow the old design of
PASID to get a dummy struct device just for the DMA API to use with
its own private iommu domain.

However, that still leaves us with the issue here that the DMA API is
not aware of the weird HW limitation.

> drivers/media/platform/nvidia/tegra-vde/
> 
>         vde->domain = iommu_paging_domain_alloc(dev);
>         if (IS_ERR(vde->domain)) {
>                 err = PTR_ERR(vde->domain);
>                 vde->domain = NULL;
>                 goto put_group;
>         }
> 
>         err = iova_cache_get();
>         if (err)
>                 goto free_domain;
> 
>         order = __ffs(vde->domain->pgsize_bitmap);
>         init_iova_domain(&vde->iova, 1UL << order, 0);
> 
>         err = iommu_attach_group(vde->domain, vde->group);
>         if (err)
>                 goto put_iova;
> 
>         /*
>          * We're using some static addresses that are not accessible by VDE
>          * to trap invalid memory accesses.
>          */
>         shift = iova_shift(&vde->iova);
>         iova = reserve_iova(&vde->iova, 0x60000000 >> shift,
>                             0x70000000 >> shift);

Is this HW or software that is motivating this carve out? I was never
clear on that..

Jason
