Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183805;
	b=ZlOZ9e93wKDPUsOx5QaxdGVexTMNscIEUv3+qG0vdpt3CJH1rd4kYbjxIc2pxC2XI9uG
	 9Kk7LLlpAOSLDXYzvPRgTqHyPo256bKw5ZujbPu+xruY0bLxXZ+kro3jGip9wVnLqkJS9
	 6ROs4g3SLg7pNitu0ihP+VKKfPZtg/04neBndSknTVc6ayDHGQlnAJayseohLU6fq1Zxl
	 BZeb+TIOrrw2/e9qXy1wNzbgqvd9Dmu3tUwCdvJUsTS/akqRP8j9SvVtY6t1tsRyWr5ni
	 OA1V97heTKs92bOqSFv0GX0FWrpX4xou/KZ+3dWsIzWnOnyGv+cl11Jor+4BWgvB+XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183805;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4q2JUSc88TbRLpYfSoy1a/BlJ4Yh21xcOCIIJreFuOg=;
	b=bsmw8KeINnBgkVmZ/nQMZIESh4f1h/pl4OLGoppLEx1fy1bEnNyuLtH3v9lJLxu9z67d
	 KxRM6UBcKU4Lcoz9RXw9fxn/D96kQcIAnkRNEC5vRNGAgi4Cn+EcS1o+fdoTXmlg8Tn3Y
	 c9Y4sFi02F8Ke9tes+QvxhVqsDZ1BYulbeKH7OjFh+IGCY4j8XSx4M2J1tkT02g6yYVKW
	 /AniJ/CRQTgB27TuOi9USTXEU0S22VImXdJF0EozibqpXu0Tb2vttJ9owMtXDRzVrNKi/
	 WJJODUYRLqkrTajKuf/uzAMjKiLqQs9d38MlhScSNMAdGs6iCdGI8NjGMgRGWvkh/FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=erX4xRSD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.57
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010057.outbound.protection.outlook.com [52.101.61.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A4B606A325;
	Wed,  2 Dec 2026 03:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A4B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=erX4xRSD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gh2zj8ky5rdxAcPkFi0CB3O+9Lh4qVfBkfQOPYffrNdNm/z9Xv2Kek1vk4lLvmh3w/7KbFl+vNuWgH4KX/LOiTmVg3iwHMq9E5L0TB6HMDoa2vsDSqyVFbuwZ5MMhrt7i1oc8ljLghZcD5+QwWtv1iwpAPd0vLIzDFL8QmToz85F8RLNFi9Brk3aDALCB69eq+fksd3uV7kKZAt9uEMGowkGNNgUsuWo4EprJi/HDArJ2Zo0CUZePihrwxHv9WWpXKT7CkaI6BzFzhEoACTkYJTvlME46vU+RALGfb26363VxGXkLbygjGp8/bT5AY8d8VKg2Kogq9w/T0EscX7kQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4q2JUSc88TbRLpYfSoy1a/BlJ4Yh21xcOCIIJreFuOg=;
 b=LX7tVBfLaw4iVW3ZpNhepC3QqkqcWBvbp3e2xSFbI6wSYTp3g6Px52i1OhCwQnYpIiIwqxd6J3H2o6NhoyCaGhaqhgSqOJ8Rm5FVSp88wcHYnRlCcQlbiD6W/7fLyG81b5ofbpB9JWKOcgkG6KVxW2VFHqe9TkY2DGDVKjI6bnIGbrleQkMkFU+VtJoY3PhgMQCKuDka4Y++GBQydR536AeMWRfOVW27ZAplQVorVhzZ95B/bo4ga6hA+cF+qExhCKaaY/4JGMVVKx19ze8HTm+AJ1XUFKtrLv67+jz556ZXVR7Q9mXBcA5fXGvl2P7gwS8imqEjisScPAgwUtgRTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4q2JUSc88TbRLpYfSoy1a/BlJ4Yh21xcOCIIJreFuOg=;
 b=erX4xRSDhc/H+nNSR0iwpAo4jEUdrvACu6c2ca7UuA7o0E9HueOvmtU8huq7TiK4V2r4UyEuop7F0opNVI3J+VLyleIjCGv5jPP+NJCQ8AJk+QCvZcdAdWqoUG1OLGoQG0KrTJaRQSnH+atAsC4DHGxxABlrEVKoD3DM1SPu76kDLr4XiaRmRzxerduqIslVIaCyttbXB/paplrXYFGrIWiSTXyxO6PNT/2ZV5g+zGBPr7LNq5zZToDzlc3x4x3DxvPzuUFdPcVzP1oCDfAUvKEw9aPGhZ0zb/f0Sw9HbZRED+kz3R5UEKD4PrPMxd2pHGg4bDVtoJOhCHLDNKbCRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by FT1PR12MB268176.namprd12.prod.outlook.com (2603:10b6:170:3b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 03:56:40 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 03:56:40 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: Thierry Reding <thierry.reding@kernel.org>, Will Deacon <will@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, llvm@lists.linux.dev
Cc: Krishna Reddy <vdumpa@nvidia.com>, Robin Murphy <robin.murphy@arm.com>,
 linux-tegra@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 irogers@google.com, Elkin Cruz <elkin@google.com>, stable@vger.kernel.org,
 Elkin Cruz <elkin@google.com>
Subject:
 Re: [PATCH] iommu/arm-smmu: Fix use-after-free in nvidia_smmu_impl_init()
Date: Wed, 02 Dec 2026 12:56:08 +0900
Message-ID: <5tkbn5f8TCyEvQByV1C01g@nvidia.com>
In-Reply-To: <20261125222433.1442338-1-elkin@google.com>
References: <20261125222433.1442338-1-elkin@google.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: TY4P301CA0049.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:36b::7) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|FT1PR12MB268176:EE_
X-MS-Office365-Filtering-Correlation-Id: d55dd611-5f99-4264-681f-08df5028456e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|366016|1800799024|376014|7416014|11063799006|18002099003|261009223027099003|22082099003|56012099006|261102123227099003|261021121427099003|261026140227099003|10067099003|261028144727099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	yCPHV8pWdoMniFKXHTBwvwDBJp51txAi88LudeZBi6HMst0BJOxXi09Bj4oZj2kMv0nktszbXOtFjTTjOoR62wOHssAQ1lgv1ypNmmOOpWTJW7JoFgDEpGVWFACs5ZXa472p3usWaSbDLHL3bPFIZjq0qqAflnKwAw0dPqpoNmSJU8R4ti/xiRdNMM2iToeyvo/cVfWwvK8J0pzmlEDd4vgypeJzNggfkyXNEti1oDZ4hm0oW2QtGIUsCyxAAfcXiqX2nccSqfhEi/Xii8Zu0qmdZd+Pwkd2wLUepFRz935AVjMrFi9Cd3k/0l2i1QP5pG8MJxFl2xTMVwO+FMkG1ALgUoCvh7z66RI6PWPP8Mm1BaxfDfAiSJVQ5lAS+kwc7agmJKR/WkpfP0uwv5x2Yu5SYii+sN70YJo28xQfeXE8zvqSnetou2xp6F88DtKr033xx//9o3vsiD37sW9wy9cb2dj/KQvn82wWt7y7/Gcy4ijzrXQAMLkpfkK5U9vb0PNseOJH+6ajUHey+gTqL4oNZ0YtAYbTkPrx7kdxBJgvl9uadvXClmDT7gSbaBpwq/2VKIq4EEpDY8VPPWobghsOUJakoKo9MYoprG5xxrpXaM51cC0bAPZ9BeHKn8tLExiNL5F618jlsh0xB3tDdFgZa+jpNrrxiBpYwhcs6dM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(366016)(1800799024)(376014)(7416014)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(10067099003)(261028144727099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RDk4UGRTalJESSsxcVJma0pJSDVJSjFIeDZFK2VFTWIzMy8ycG9oSElpdVdl?=
 =?utf-8?B?Ym14VTNoUkZZRFdsZThsd21PRW50T0cyVU8vNTlhNmFNWW82U2RBdk90Z0V0?=
 =?utf-8?B?UG9NMkJKL1pzWDVqZUpINTEwcW83NzNJUEZHc0NXRVRnVFZHQjdvaklLaS9Q?=
 =?utf-8?B?ZWVqdFAxN0ExVmhWSm5RU2pzK3FJUkttZ24rWW5WenJvaGlKY3g2RUYrQXF4?=
 =?utf-8?B?M1NVZ2Q2Y2dBcUxiMmVaV25VdWFtbXVMWkFFbHRmblhDaGt1M0d5b0cycmg1?=
 =?utf-8?B?ZURMcjkvRktGQjIxVmMvekV0MTIyalorZnpnRXB1TzQrS2dIbEVPSXdMS2VU?=
 =?utf-8?B?Q2crQm9lU25aZ2tnclR6V0xnazZFM0s0T2xKQTdGMFpycGw1YUJ4ejIwVmxk?=
 =?utf-8?B?R0J2eENIVEpFclZlTVZxZUNLOE4xaVMrbm1HU3MrV0hpUWNTQ0o4cFJTaXBo?=
 =?utf-8?B?Q0xLVy9PV2xNTDRBamNUVHZsUVFKRDAzT0VjTkJqUkY2cmQwUkFnTWcxSzUx?=
 =?utf-8?B?ZEdYRmNPK21TN2VCNkZOQnQ2MVVHcmk2bnA5YURqZUszY3ljR2JvdXQreklx?=
 =?utf-8?B?cjEvWXVuM0tzMU1mU0tBUHl0VjBxQk1SZldESlhhTnd4ZkcrbWNmOEJLZXFU?=
 =?utf-8?B?K3pIcnYwQXd0U0p2c2Q5RU9uZ1cyTHNIdW1vc2U0T0UzaUZIK3BPQlpFYkNG?=
 =?utf-8?B?NWRWL0FscUg0b0NGUVJFSHZwSlBMWnZLNEsvcVR3ZFhhdFZNbXl2NnVBOVJv?=
 =?utf-8?B?SVpXajV5Q3cvbi9tNHg5UkxzTVQ5aGwrRzkvUWxvWTJVeDJFK2Q3MDdHQ2Zx?=
 =?utf-8?B?R2I5WlloZyt1dm1jb1JLd3NLdmhseDVnK2xEZ2ZyQ3N2Y21RaU5DWFF5MDFs?=
 =?utf-8?B?bHdHbllEcERhblp1Qk5DUURoRHhWL2kxOGJNQ0hHTW13M1VyWi9iM1c5K1Vz?=
 =?utf-8?B?Sm9SK2Y2ZWxBVW9TRUUySFc3RzBVRUU4eGNsSGJHVTFTRThsUElXSXVnNDBo?=
 =?utf-8?B?ZmhjMzd0OGgvWENHM0ZCcWY5T2IrVmZJMjUwZzZpbkVmWVo5NTZyUG8vQmpz?=
 =?utf-8?B?MFowTitDQXNmSkIrb0V4aEdJM0tFWEVDR2dNZm9Sc1VYU3VObWlJaDdJTDhY?=
 =?utf-8?B?TDEySXI0K05vdHM1MHRNdWh3K3BOcGdkZ3RTc3VIMXRLODJqcnA0SGVSeU4r?=
 =?utf-8?B?dkVkYmxvNlJETmNTVXhaQjJSNWVkejN6SWkyQnlBYzBsN1NZZzEvNVQ4c3dY?=
 =?utf-8?B?WFZoNFlpanlrckViQ2VySGhxV0hBbWtRcjNPSXI2ZUNNTmZTdlZvbFF2LzVX?=
 =?utf-8?B?NWpsVUhDK1ZFajdRb0lFWnZHUlduZmdlZVRZQytOM0cxYndiWE04S2RTa1lw?=
 =?utf-8?B?ZVFwUnBHWGtWbzFCYk1mMmR1Z3F0NGEzOEJ1d3RGc1ROVlVvZ3FCK2VzSi9t?=
 =?utf-8?B?WTk5c3BJMWNya3R2eUs0WjdZZ2JXNGc0Y3UzaGQ4S1ZlS3NZZys2ZFEyd0lv?=
 =?utf-8?B?WlNKd0hKdm1FdU56MjNSbXcyWjhTc082aDkxZHFsekY3U2R2dTFsb2g2SXhQ?=
 =?utf-8?B?cmd6R3lPREpyRGdBaG9xeXhIK0RuQlluSElFMXFGYkJreWx3eEkwc3pYNkVp?=
 =?utf-8?B?YjJvWFZQdFVabU5IWnpCVmx1MEV1WlVtUnBxcURLSVVZbGU4RDYzR2dPaTNL?=
 =?utf-8?B?V1BYdmxqekpzTnNYeUVZWUFiOG1Bb1V4ZXF6ODc1akd3M0p5NXkwRjBDQTJi?=
 =?utf-8?B?OWZYaDNGRXN5d2hlVmRSVUpKS1ViN1BFRVVJNC9UY3ltSEswWnZnVU8raFlY?=
 =?utf-8?B?ZktWZ1BERjRMeDNXeTJmZUtiZUxLUHRiUUIydXhReEZ4R2d3M0xhUDN1RWxh?=
 =?utf-8?B?anloSG16aFJFeExVdWlFZFRzKzB3S1Z6MmZpZDlDMWMyZHNPK3daSUJGZExq?=
 =?utf-8?B?dlZiTlJlZ2Z4aUp3RUhleGk1S3ltM2VTUDE4Zy9BaVNkb2pDcmVnOHcvK1FB?=
 =?utf-8?B?aGJNbVNKUGh6bjRIeDU1Q3ZJQVZhZGp5eVlxcThmUXcxMGY5MFJGbEZ5NThx?=
 =?utf-8?B?aWNHeTFTOVlaandUeU04SDdUOFQvOXNmcmhmczM0bEFpOTR3Y2Q3NHBrUk5B?=
 =?utf-8?B?cEJabDhpSTZzcjZMb2NHZlRyZ0Z4QmdGZUJKNWhaZUk4a0hBdEM5bVpmWCtD?=
 =?utf-8?B?TEtsYWZOeUpmSUpSLzVYZGdseGUwbFVlak1IQ3pmVVF3RVlCSW1SMUVhYTcx?=
 =?utf-8?B?Qm5FdWtMb2tHZUd0d2JDR1hRVXRualNYamFOdU5TdHRyeCtMdlR0Z0xkdjJa?=
 =?utf-8?B?M2IrcVNDeFF3NHpRK0hjcDRRaW1IZmxxTWpnNWJpUU84WTNpTFl6SXdEaHVD?=
 =?utf-8?Q?CYqm8BWD5Qj8kjkoYI++TO2FLWGMG6zz0U0FhjwMdbHfE?=
X-MS-Exchange-AntiSpam-MessageData-1: VQB25NVl4RpAww==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d55dd611-5f99-4264-681f-08df5028456e
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:56:40.6533
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sPQdWvu4n+zHU6uet1y3dggdrun+5+w9eXgjUz5hpFcfQTEwJSaKq3+sCYeH8c4iAQDvrxPujAu0YQbtZn6kfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB268176

On Thursday, November 26, 2026 7:24=E2=80=AFAM Elkin Cruz wrote:
> In nvidia_smmu_impl_init(), smmu is reallocated with devm_krealloc() to
> embed it within struct nvidia_smmu. When devm_krealloc() moves the
> allocation, the old smmu pointer is freed, leaving nvidia_smmu->bases[0]

I would add "the assignment to" here, that is:

  leaving the assignment to nvidia_smmu->bases[0] dereferencing the
  invalid pointer.

Otherwise

Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>

> dereferencing the invalid pointer.
>=20
> Read base from nvidia_smmu->smmu.base instead of the stale smmu pointer.
>=20
> Fixes: af9da91493e5 ("iommu/arm-smmu: Use new devm_krealloc()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
>=20
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
>=20
> Thanks,
> Elkin
>=20
>  drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c b/drivers/iommu=
/arm/arm-smmu/arm-smmu-nvidia.c
> index 2fce4f6d4e1b..a3884966dc29 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
> @@ -319,7 +319,7 @@ struct arm_smmu_device *nvidia_smmu_impl_init(struct =
arm_smmu_device *smmu)
>  		return ERR_CAST(nvidia_smmu->mc);
> =20
>  	/* Instance 0 is ioremapped by arm-smmu.c. */
> -	nvidia_smmu->bases[0] =3D smmu->base;
> +	nvidia_smmu->bases[0] =3D nvidia_smmu->smmu.base;
>  	nvidia_smmu->num_instances++;
> =20
>  	for (i =3D 1; i < MAX_SMMU_INSTANCES; i++) {
> --=20
> 2.56.1.839.g22a8290db9-goog
>=20
>=20




