Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796753209;
	b=u9JdqBxpA1PlfHB+Z1J6Zx8QOvTtCpmrxvEdq8YtMD6U/fPjxUGVgPPAe3/E3bWIoveG
	 i5qSZknXtAX8Epy4Ho/hQSmZLiNB9TnwKBmAujWHjI5/Gsyz6skhESzCG5+HMjGlJr3n9
	 oSmgsLwgvaObE3m4KtvzTQ/LS1Vvev2uMB2NzCIyn/bWBKAH/AW7uzZTyRfruaClH2fh1
	 PAKR1fKRD7iUkQGn2r/EjvAGRGfmHjYFwgR26kkE/B1978lRd9+/Ms+o9NKTTuCUkTtKk
	 4YhxqTkpVxiCHOTyEFW8Pl6eb2cJEWdIPSQdw/vAaf+4khYPrnDUkJsR+vY/yDoG09Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753209;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=aPfFWB82oU1OVtJKXcwI+T8q6t7WL/drgpIbEJWpha8=;
	b=M/qwjVrKHsjulvu2Mo7gqTGMNyoYV1yeCMdIR9xdhNei+7CWW2ghrJGek92XIu2clbOm
	 tiD4LNpr6Lt5yuFDE7UE1LpkljXf7Kr+lnQVM1Acgq0GV063hc8D6xzambkU5QiY6c8gM
	 qal+d8IoQASLqtDPb4cNS9EM0dUroEQS5XN+HNbC0y4o06B8dgW4mAiZZRQfQoC9GiO6F
	 OKEolhxfsO4sEWvJiQha5xDOeOcxdqabgLb9T0XcBx8k5S3gLBhx6JkrZy84/ooOyfzOY
	 f5+yIms6CmJYDjmwv8LFbYKQvE7Td7vSF63zGMc+aP8OQ3jSkT+87bPMbsL8uP7el3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lYTOGV4I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.67
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012067.outbound.protection.outlook.com [40.107.200.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853AC606A33C;
	Tue,  8 Dec 2026 18:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853AC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lYTOGV4I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KNfEKSXbFEkyIaUqDEypIFERAtoloSfchcJkEmGmUCRxHtRbYdMviTFgA3NTYsjunR3fRFcW3vrCyWZxCWn/AW2rn+0qPFPleEE9+C6k5GnqBHIpuQZzZ+/8FKht701Z+CHl620BLQg/UmsAZLJJStloljdKaHboTfypWYEEMCgUhhluqAPrQaVWVSTlkKIAbxcTXAs8I70BGxKYTd3YBhiecj2DSTUZ/tDSic/4O+DsIHDqj6Gw/93Fr7pf4ljRhc6Nxe/CRoVlQDOWj5B2lHFqG3DXy6CZUdu2h8Fn3RUXtLbwrKe2cFnw3h87ajVBqM0Q+3ib9BjbspxD6Cxmsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aPfFWB82oU1OVtJKXcwI+T8q6t7WL/drgpIbEJWpha8=;
 b=Zk8A2T7eccLN6IYP1AvMLY2H6STqngoXzFcjzVU59XdAhSqsWtWaJvSQ30zsiQBUPaNUzp4F5M5gVpoal8ctDvapc8viZxE65dyTsmd5hF85j3yH3XjFEl4m33OS44VvxMyqLfV2fH3d3hq7FUSxWWFIRuXt5x60Oz6yma0Ozq/t+l+p8z7Q6z/Svp6XvSVKvMqRzwe3lNEZ/fVBC/dISE4qfKZFbVzBhB10IeR7dF3ELy6/7MF5X4+EZ9IAflfEgjP0HIZCFZGx4fjfWCMLnXBdlJ0eA8vkToWANZTWDNJEZmOTckQyoiVMWOpl14bQ0okq+Lm32FkFkVnUjHuD/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aPfFWB82oU1OVtJKXcwI+T8q6t7WL/drgpIbEJWpha8=;
 b=lYTOGV4I6EEPHeuFxuvx2xmCkSP87XFIwXkwbKiDRet+hLJQlxv18QesT+OxDNrChgKSUVuVr4Wvp4JXMzWotfq6zO9ebv3fVRyFhOxOLMgByEE1/PcYmEkffS4aWTTQVQuwVhF7ZYDejSq9P9F9hVLzrToy5bwknlJxg+2jvzHcdbN8qGwaAJGU3JP/hz9/Jn1mjRSdYjscm3PnFMdYDX5SkZ4nNUOc93NBn8CJQzYm8AkpKwo64CwqYAnJZw0MwDCP9SPRpp+QMAiZWaqHWi2014sj8sVA+gwLNV3uNRQh9sC3jyCxOTD6UHsVJOyeyBRAzH0/UfRaukjhCqA7zg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CH8PR12MB9791.namprd12.prod.outlook.com
 (2603:10b6:610:254::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 18:06:42 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 18:06:42 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
From: Jason Gunthorpe <jgg@nvidia.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, joro@8bytes.org, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, aneesh.kumar@kernel.org, 
 Mark Rutland <mark.rutland@arm.com>, Pranjal Shrivastava <praan@google.com>, 
 Mostafa Saleh <smostafa@google.com>, linux-kernel@vger.kernel.org, 
 iommu@lists.linux.dev, driver-core@lists.linux.dev, 
 Sonang Patel <sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>, 
 shameerali.kolothum.thodi@huawei.com
In-Reply-To: <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
Date: Tue, 08 Dec 2026 14:06:38 -0400
Message-Id: <179675319894.947151.6138163221081549696.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT1PR01CA0077.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2d::16) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CH8PR12MB9791:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f88eecf-fb05-4582-216a-08df5556030e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261026121527099003|261022075727099003|261028144727099003|261026140227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	FKzGfvRIX7kog7p61T0BmdDriBVMhqaUCAFmLUKykrmMGLZTbEOL49w+qyW20wwXIxnqM2tnxy/rJ3DabRlcf1vJLVlb/ZoW+jhEz8jlfoXob2A3REVHYpJ15ccgYUW90Fw1gO+MCxNkChikX+QNlQOK35x3+QPULL01W33PMS9a4fYqa8l8bwC9YfsqyVGndPTK43WKzTJ2zjdhDaAdG1F2ShblP0vTvqacr6tNisFm4HzGkDzCg8C7jpTZyvy4yDrcKP+TbDuxRroneZN1qy+paXbi5dKxCQW0Q2ZVKFBX9ivtHfV4gM/Ub/8lJGXc/ydtr/6mLJwkwlIek1u0eTLINwJn+HTQs0qTlR3Nki4QR/uIIR9AgIKmuvAJfxt8H7/qGo5owUjSeVtkSRuCs4EuSBIy5tIdgZBlgN2O3Nj/2+6sTUIyu6jhL4FyMAuPBHdqAUgFueng0Yf9fH93C+VbVHHZx34g2U5+sZe5scxT8IiUKMGrLNW8KI/rywN1QlKV3ygL+/ZuMpCi28RDvgqEaefDbH71yk+IIs4Psf5SR48UZXTuuTDGljmvPAZvCJXeVesO+WDMgom11+fwkQnq4mAZ89+DcsBDmdEzOModZVyIQ9HZHKt4+0FYphaIf31P6AIFleUWQ+t1hT4zcZOXpkjRqSDyaFq2puHgFmM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QXR4b2FidE1CVE0reDFrWFQ3Y2tqc0pxdTFtZFd0U1h2c1BQTnl6aXUwakM1?=
 =?utf-8?B?aFlWSngvdjR5cjZMZ2Zqb2R0Wjg5SmJuY1BabkpkeW5FWURRNXFmWjlmcGlR?=
 =?utf-8?B?KzlXOFR0MjlFL2dtOE5UalpYZy9JWkJtckRDcGRSMlJpS0tSVDBLM01QRGtV?=
 =?utf-8?B?aS9OR2dkVnRORjJFKzJ3ZmU1em9vOHA4ZVNOVTg1ek00K0lPSzJMaGZiNUg0?=
 =?utf-8?B?R2VHQ1VPd0NEaXpaeVRrVVJsek5wTWs0S01yMS9kZkZTWm1wK0lNMGpaVjdq?=
 =?utf-8?B?b2JIYnIvbUtVSTllWURwbklrWTRlUTc1d0JhQVBGTWwrWkNrY3pZcWM4Yjl6?=
 =?utf-8?B?a1VSVHdTc1AwWWtieTY2MDF6eVZQY29hc0t0OGlpK3d3VEMrK0pQK2l1WlVr?=
 =?utf-8?B?TFBha254WXg4bndtejdFL2N4THRWbzhMNmhETUhkcDc3djlTSWRLVForcGhm?=
 =?utf-8?B?dEdtYktxSzVYWXcySGtyZFZvT0dsaDRLdVo0dEVNcUdHcHVYeVlxQW1QaGRN?=
 =?utf-8?B?dTRLcVVaaXJiN21lM1RBVXNzTSs1YWR1WEtsb0xFNEFmTEo4RGg3ZlRyQkNu?=
 =?utf-8?B?aFMvRVRWT3hLV2NIWUYxU1BxNnlGYmxrbDdGM1Q1N0VTK1FZQkZET1REVVhS?=
 =?utf-8?B?eWNvdWhvZ0lRTHovWW5tcTYvOXlKbGpGL3dPb0Z2djU0cGZUMjh5TVIranFl?=
 =?utf-8?B?OVFDSjFPMjAvNWFJUUxRY3lYd0hWcFN2dXlYNFNZVzRkUFVjYmVHbFE3WTZq?=
 =?utf-8?B?UmduenZKM0lQaEE3eEpEQzJoK21tenpTYnFXR2wvV0tRS3RVd0dtRkU5eVdv?=
 =?utf-8?B?YVg2elFMOWFpNGtTdlBiYUQwNW1LQ3BOTDVHVWY1cVRUa3pLMUN5bFBFcWx2?=
 =?utf-8?B?NTRVSHYxTkdVOGJ5eEt0cGpnTjV4NnhGcm44NmFPZzh2K0hwNTZTaTRSNzMv?=
 =?utf-8?B?T1R2bWl5TnNQZFhIRE1zaW1PWDBBb3Q3c0JLekxrMTlXdS9FdHpqWU5WZU1l?=
 =?utf-8?B?SkgwVWdVUVMxcVhBWkFQaGN5RFowalJ2S0thNHZteTZYQWthRmZENElvamFq?=
 =?utf-8?B?QmpOMlh0WXVIT3B1QmM5MzJiY3k5RmYxak56dHhkUi9xVk5QMkV1SmxndmNY?=
 =?utf-8?B?cnZZN2ZEMzR4TC9BY01HUlRUZnRsaWVhdDJPMkx0cEZydTVrWFpadm9lQ1Nh?=
 =?utf-8?B?SktDVk5vOGorVy96SnYzZXZHRlo5Kzh3dmszZVRFVlhTWWFJNjFzSHpQYUN4?=
 =?utf-8?B?dGRNK3RZWU4rdU1wUDdjbGUvSEpXYW9JNCs0c2xmYzJFbUtvWVJjRFA1T0Mv?=
 =?utf-8?B?dzVQYWVqY1FjU0cxV0l1c2FPMkxxNUVwQnRLc0FOd2RSbnVxZ0FBRU5pWVdG?=
 =?utf-8?B?VWxTalRtd3FkYlVpQWprb2RzWDd0anBSRERabDlaZXAwTnhsSm1mT2NMUnZo?=
 =?utf-8?B?VXNiejJHb2h2c3R1SUl2TGNxQndXbEo3ejZpcENrUjg1QnpLNkJiVGlZUmlU?=
 =?utf-8?B?d3oreDlNZXhBSnIrVTdmMHdhT3h0blZ1emxNaWw2a0ZYMUw4Y0laSGRWaStx?=
 =?utf-8?B?SnBZTzZDNzNaaDEzditDb1RzaGNnQ3RaLzVQeTJ4U3h6NERFU1lyWVlEYXMx?=
 =?utf-8?B?ak9QZS96LytLR3Eya1NtcFRLSHZlQmlYV3NjcVBlR0NvNU82d1ZOQWMwdDJG?=
 =?utf-8?B?QktpaXlySFJBTGI5VS9aNUpCN3daYlJuTXpkTzJZdmpGSVNWc0NWRkYzQzF6?=
 =?utf-8?B?M25udS94NGJFblN3UGtJSldycERNQ3JHeCs3RUhKZzR1SEZKcWgxS0JwT2o0?=
 =?utf-8?B?T2F2cHdkaWIzWUlnY0c5QlE3N2lxTDJPemVxNGZoOFJ2ZkRLdUxZM2N3Zi9R?=
 =?utf-8?B?cUJucXVuMlRLSWwrSUZnSStHZHhLNGxRQWIyUUZGZzduRlNIVi8vWmVOeTgy?=
 =?utf-8?B?bHgyanNaaDVYa0t3UTFaWi9kWkhmQ29pMmNYTEVKVXl3d2sxWUNaR3lkY1Zn?=
 =?utf-8?B?Q1ZXS2g4N1lMMTdEZjFFRzBkaC9xOEZqM0RobFNsbDMyY2lFL3VwUFRsZjYr?=
 =?utf-8?B?ME4xTndVSVpraVE1aEpuV09OeHEzR2s0bERYNzJoa1Z5TlhlbkltVlNObCtN?=
 =?utf-8?B?WVM4VkpwbG5Fb2daTGwwWXd6RU91OFJHb21uWSsvelBjS3JlQmRMM0YzMkFP?=
 =?utf-8?B?MW9ha3NFaXBxaTJaZlkzOS9ZMDVTNnJRbkZQellpV1JnUk5iNnlNUThTRnVp?=
 =?utf-8?B?dDBYZFBUc2U1c05wUUJibWRmWVZqZUN2eTdMd0g3NGNGNkxpeUk5azAwUjF4?=
 =?utf-8?Q?dBUfOTOVeT0HFD5fBz?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f88eecf-fb05-4582-216a-08df5556030e
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:06:41.7468
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hegZu8h8869hFjAPCBCV9K2vsJQTet5d8E/i8yq9HLN0sMll1syPziyqa/ZEl7p9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9791

> [ ... 14 lines skipped ... ]
> Linux's model requires a device to either use T=0 or T=1. Aside from MSI,
> it cannot use T=0 for normal DMA once moved into T=1 mode, since the device
> will have IOVA's that are not valid in T=0.
> 
> A strict IOMMU_RESV_DIRECT region sets require_direct for the device. One
> such region is the MSI doorbell RMR that the VMM creates for an accelerated
> vSMMU. The core then refuses the blocking domain for that device, and the
> IOMMU fails to register. At release, the core also moves such a device to
> an identity domain. Skip both for a device behind a bypassed vIOMMU. This
> vIOMMU is not in the DMA path of the device, so it needs no 1:1 mappings.
> Keep require_direct as reported by firmware, for a future paging domain.

This argument gets a bit lost.

We need to decide what RMR even means for a CC device. IMHO RMR is
supposed to mean a translation that is continuously in effect from
boot and into the OS. The only translations that could possibly meet
that have to be T=0, so implicitly a RMR must be describing a T=0 DMA
as well.

It has to be this way because the T=1 translation MUST be blocked
during the period of LOCKED -> RUN, so it is nonsense to ask for a RMR
on the T=1 space.

Thus if RMR only applies to T=0 traffic, by our definition, then we
should ignore it in the vIOMMU driver that handles only T=1 traffic.

With that explanation your prior approach to just fully ignore it
(don't read it, don't set require_direct) looks better. When I looked
at the last version I was thinking we'd want to set the RMR back up on
the T=1 flow.. But I can't defend anyone doing that..

> Reject sysfs domain changes, driver-managed group attachment, and any PASID
> attachments that would install a translating domain. The state is uniform
> across each group, since all devices on a confidential IOMMU bypass it now.

I think this will not last, we need a way to set the target domain
policy before we set the trust level and bind a driver. That should be
done through this sysfs.

But, I think that can wait for another series which should more
broadly make it so the iommu domain is left at blocking until a driver
is bound. The default domain would still be allocated and can still be
manipulated.

> [ ... 155 lines skipped ... ]
> @@ -4268,8 +4315,9 @@ int iommu_dma_prepare_msi(struct msi_desc *desc, phys_addr_t msi_addr)
>  		return ret;
>  
>  	mutex_lock(&group->mutex);
> -	/* An IDENTITY domain must pass through */
> -	if (group->domain && group->domain->type != IOMMU_DOMAIN_IDENTITY) {
> +	/* An IDENTITY domain or a confidential vIOMMU passes MSI through */
> +	if (group->domain && group->domain->type != IOMMU_DOMAIN_IDENTITY &&
> +	    !dev->iommu->iommu_dev->cc_private) {

I would reword this comment

An IDENTITY domain must pass through. A device in a CC VM must always
use T=0 for MSI, and T=0 is always identity if a private IOMMU is
present.

-- 
Jason
