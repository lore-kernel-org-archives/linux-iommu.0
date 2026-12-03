Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316750;
	b=r7+ZVwEySpKcbZTEuqQuA43rKNH/8hMrJ3HDnNcf30iv1WflCuJ1iNI4IxGq9bL802Zd
	 cuqefX2hULGHdmHIXCHNMniaZ6DXU/a8sc7OT72SaV+5J9pmN9mWnHjqks2DYMVFzfrzY
	 tx9HXMSgBN+C54MoqElvGcOD4DN8h/zg8FHKeQrQs5QGscH+VRp4lHOFzViay8SA8v8Kh
	 YjyW+afR5TWHvx8B3APdpC5jKBix9CsV5a934emebCco+vZnG3y7Gp/I35gghvI4CZdm8
	 Jb8DO2LxC/nC6C5auZoY0HhVxQYSyzS/gk9DmbGLcBoXv7nn79Gq5bhe/vLE0TmzlGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316750;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=UNx9EbpYQh/aRYZGklERtlsJz2MCLNKVoI3qEk305ls=;
	b=Xw2ZDtiJOGbH+mhYVRS0lbYIn7cqB5nGf3P8dtCBz/2yANEwVM9melrQJdW2+BvjJerr
	 dMvzyBiD0nAZSzWF4zzMB0xh9VGbTZtg06Gso2lkl5dO2+N/JKxsxqvXS6DLlr8QnPk/Z
	 OhMY+fvLs8OsnHf5METkZj2MoOgrEp/rtzpvBQo6Cr4fffoKM7pGQwNrne4qzWUUuxBgp
	 Fl9NLcJiuYkQODyiUD5yxei5Er0B2LrfoPruL36/9pQVFQCa/Y2kRUMSVjweURRKAd4uT
	 /9TgCWLiEMvycU9C5gA1PK+LVQuRFDPgB9uV9vPLPj1MLl+Od2Oy+85nUzl7+BgnXUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RNmy1xiy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.3
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013003.outbound.protection.outlook.com [40.107.201.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBA0606A322
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 16:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RNmy1xiy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xbgZDpkg+wVBl6NogrG5emXZYirjq9kZTgWcEStTzP0VkEswkuzGbYsWzP2b3rJ3pMn6nMclhi2JnqjwiRgJGszILBsq12GhIYxZ1EZWkKoV3jwlMXAiixHI4BlpHjuX00KbL3FM5aP0Ukp5Z+9l9eBDZSKiC9SeN6HBzz0quEbUrLaYpnG3Ujyw27JhqH4VZHPOquU9HWfOS0dDj4feLsDGDRXzCljv6IkvjFY/HyadHifXM6WHgoNzOzAZlM9AshFxw3Bo24Pknnmv1t8gaGygAYttzQDff4OiVtsBhmnJyAn8tjHChfsN8zhIUi90wv1OEhnD3mkwtuTNMLcTxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UNx9EbpYQh/aRYZGklERtlsJz2MCLNKVoI3qEk305ls=;
 b=k+MiiorSroszovkcftRts9ZhU1RkosmCry1jIEvyezSvu+TLcbT9uSoKr62NGgoWfOILy8ev1Hfggvj3YARPyrw/pmFoSw2Adsh/YZvIPeMJ0N3lN43hqTRB3LD9omH0jzWHz8u2dyObo6pEWbNxH/x46jNeOrFC84WJT3O8P1zC8mKhjNIIucmRwULmp/H+N+wMTeKWAB1QkBQtdG/rIqQD9p3SvokBa5HeCOK4uLRYMdhXw+WIQm2Ve+gVONfJL04tBuiHTeLbUXcpAdwWL4EqZB1i8adguvn24mRXFCkCtvCcTtdU0oosfcjl5NrU55xRH0JuwES/9sAHJ2X/cQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UNx9EbpYQh/aRYZGklERtlsJz2MCLNKVoI3qEk305ls=;
 b=RNmy1xiyhT2DmPh9ZgnNDnWObp3ecGfqnc24q06Nc1HQzZWSz4V4is9e1fUM6wYZQXVcUwygZKMEdrASJw2wVctZ6cwNgaCgZaKLr3JChpXOGT3IpM6mmVWP/UF0SUSx8yZ6xzc8znPf8Ni69UNBrZ5cHgRlGqStatnz7eQig+k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by DS7PR12MB8201.namprd12.prod.outlook.com (2603:10b6:8:ef::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Thu, 3 Dec
 2026 16:52:26 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 16:52:26 +0000
Message-ID: <4c42cb9c-48a4-4dec-a349-b54c1342fd23@amd.com>
Date: Thu, 3 Dec 2026 22:22:20 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] iommu/amd: Continue the completion sequence in SNP
 kdump
To: iommu@lists.linux.dev, joro@8bytes.org
Cc: will@kernel.org, robin.murphy@arm.com, suravee.suthikulpanit@amd.com,
 Santosh Shukla <santosh.shukla@amd.com>, Ankit Soni <Ankit.Soni@amd.com>
References: <20261127112233.208738-1-vasant.hegde@amd.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261127112233.208738-1-vasant.hegde@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0002.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:174::11) To BL4PR12MB9505.namprd12.prod.outlook.com
 (2603:10b6:208:591::16)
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|DS7PR12MB8201:EE_
X-MS-Office365-Filtering-Correlation-Id: 43240f3f-4f29-4f57-1e38-08df515dcf79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261102123227099003|56012099006|10067099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|18002099003|22082099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	xWd9UMhwXx2qQDxzNYldGBS8z2J9GC81haoTwSWHs1mWeMVCveZqtVgHHYUcELpy/lNYVugHKj67inpHUSqWx9NgGIFFzynrt734j/y7PcM8I1Olne+SJr3MWRB3xKuCR5bxgQ87vbsKnOpm18cP2uxgaDjWdViaHxFM3t5UAmsjKUa4+Y1BMspB1bDMNSiOLisQHJXcXryGHhxOjeR+yDpHlp1Y5nn1gNNSXTivcXPlRTKp1xEWLiPOXFgFcKQj8zmW4qe96SPc+EIZ7Nct8yjdE95WYNDBoJeCHBlrOmDwwFMHCrlZx3CZV8AKSDlHEATtWfkhRIJZ6qEnTbr2HBH6DompgZw8Ojqn9gkxqLORch8sEgiFjjvlbwk7+9MMq+GEWlnN0xWHYaFO2PpbfBdhQBKmWbXLLFA2/9uHMWAsDKBO65NdJVUmnyeOq8Lg37M6FK2P9RnAjXWIckgNTCJFesJ9VHs4GDFfmNFGR8jMD00nis3jQtppDKFt10ZYaBhm/mkoPt5h8fdkxtIL4i4YdAbVLF7LuihbM2+kC58lXhwnFvHbSwmCV5l3+U+yZbprUcjuY4fz9EFU/dGCMMo5dc2tpV6xP7ltQY4LUi3aRD6Dpj8aTVMe7XpxRvW+cLUyy+IUBWTSHdIjce5bV734h7K+ZSd4vmNVgZOW74M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261102123227099003)(56012099006)(10067099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(18002099003)(22082099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?S1VQTStMOXF6VTMxNEJCcXoxOWtad25Sd3owL2YrSW56MnlkN3VBU2MxNXlh?=
 =?utf-8?B?RDh4UStNUUlkS3g5U3V2aEE1Q2JISis3eTQ0dXZ2TXY4WENPVGI4SlM3enJF?=
 =?utf-8?B?YlloMDYwOU1XcVlqb2VJNTVJcnAvQ0ZkZ09vZHk4MGwyTk45TURpQUgvZ2Vm?=
 =?utf-8?B?Y21zOEVBSjNKS3ArZ2duaGN1WndlWFFGb2QrQnNKMDQwN296eTlLV1hCT2Zw?=
 =?utf-8?B?czdWYmd0azZNSzNEUUtrODk4UzZlK2xubGJwK1hqMnVEZS9yQTY3MzdOcmk2?=
 =?utf-8?B?Yi9JTzhqWmljY2dnbkpybWZrakFLMU1rZmJkcUVWS3V0OEdpU0ZiNU9HaXdS?=
 =?utf-8?B?Q0VoS0VNUDRYRVBxNU1LMXcvTjNYNEVvRUIyTzNzV3lITU1SUmtVRlJEZ1dw?=
 =?utf-8?B?dHJTYWZ2M3RZdExNc1dkMG1WQlY5RFNSUjhrL2UvR1JUQzkzNDIrNEdTNThQ?=
 =?utf-8?B?QVBQbXJ0RUI0ZEZGQWtGT1RoR1VMNlZzSnJsTG5Mb2VXeTRqQ1NiS1FDR1Vm?=
 =?utf-8?B?WnhFek1sTlFKTmQ3VVgvN1FEeEMxb3BsMFBMc2NacTN1L2hjTXlXSFJqRUQ5?=
 =?utf-8?B?ZEdJTk4rbzVXUWxScjVpV0F5am9KaWl5YStFUzg3OGt1V09ra2tUQkcwNzFL?=
 =?utf-8?B?aTlCY0xkN2FNN1ZtTkI2U1VqdS8vOU9wZ2Q1QjdFMEw2U2VqZXJUaU5aVnQv?=
 =?utf-8?B?UVVWa1dDQVJaY0VWYU5hbjlPOVIxQUVnaDFsWWxxR0ZpdU5wVHhieVppcW13?=
 =?utf-8?B?NFUyMU92c0lyODZVeUFPSnc2TllMOFl6TnVlKyt4MXJVdDFReWw4YndMOVZY?=
 =?utf-8?B?MHNaaU5aV1lnM0h4SFpsN2hzaE9BTDBCeTBDUmkzS1V4YmZBQUtVRDlpcWlT?=
 =?utf-8?B?YkZVU0tiUlExR0syNldpZHp1bXJ3QVNMaDBEcGpSak9JQmJRQ1NpZnh2cTRZ?=
 =?utf-8?B?bFBFd3RYMnYyWEV2b2k2dzVpUFpnRy9IMnlodU9wK2xwSENLbU1PaHVMbTZD?=
 =?utf-8?B?VEMzQ3daUTVoa0hNM0hib2o2QXJCZ293NzcyVjdMK1AyWmxrRi9GaURSOHZj?=
 =?utf-8?B?UVZaT2c3ZDlSdmVFZjBDNWwxOHh1bjUzS1RNSmhvNmtuanJxendKQmJnbGhx?=
 =?utf-8?B?QkhZYis0SFZhTFIyTzNDeEtkS1BGeVNUbFNpU3BhY3NOdzdyZ1BzeTBGOFdj?=
 =?utf-8?B?VlpPYUFQblBrY3Z5UVpxRkpzUEFnbXM3QUVhbW9sTDgra2czYUNVaURtT0xm?=
 =?utf-8?B?dHpkc3QzQy9RVGRsTGtBWGdvUU9rV3dQK3RVcjJOeUV6QVdjYkhPS0hSRmdF?=
 =?utf-8?B?S3l4cTcxRnlaSktCZVQ3bE9QR3FnV01SZm5BQ1J5a1JhSlJkbUVpRDd3NjVi?=
 =?utf-8?B?TS8xaXBnY0FzT0FZUERKUHArdTFTamlZTGk1LzVQNGgwc0FmcWNCSnNIZTFM?=
 =?utf-8?B?WHloYnJpUndydlkxMXBqQkY2V04vQ210NHJRQlpKRHk2Sk5hUjhzN2xsM0pz?=
 =?utf-8?B?bjluRFE5L2duQU9UcWpRV29yVXJHQ2dzbW9saTkwaXcxRXJHakovcUhUT3ZS?=
 =?utf-8?B?ZEM3N3BFb1RCb0dNaURXNzJkTlRsbnpJajhocW9lbUtJOGxPdkNTOURDbzY5?=
 =?utf-8?B?dUxBT0dhQmttTzRyQlhybWRBRDhIcVNhZ29NdVhLblhUY250NXozeG9EZXFF?=
 =?utf-8?B?VzdiUStvWVdqWUovUk1sc282ZTNYSmhxaDFzSExsU1psNkVjcnkwZVJwclA2?=
 =?utf-8?B?RGxPSmcyUkhQaUZqM1pPb2NzRERvS3dmQmtSeFVEV0JqczNCZFlwZWdiZjI5?=
 =?utf-8?B?N213UFBQdkhIblllbnozYk9xMnJKd3hsR2tpd1F0b3RYNFNlR28wWG10OTUz?=
 =?utf-8?B?UGRjMS8zMXBUNzR3dzVJZ1k4UkV5ZnhGb1RKOEZCMTE1aEZ6bHloSCtHblYz?=
 =?utf-8?B?WEFzREorRDlvMzE4bW5uOXRaK0Y5NzNRakJGYWpHVjJZWmllSHJDSjc0MzE2?=
 =?utf-8?B?NDZJdlM1dmtmZkpnN2dJS1Z3YlE5cWRBLzIyd2lQdjFxb2xjZ2VueVN5cm96?=
 =?utf-8?B?cWdTZDZhZUNXRE5pUCtQQ2RzeXY5d3VKb1JUWDR5TnZaK3J2cmJsaUJab3F1?=
 =?utf-8?B?YzlWb0Rkd283MzNpenlNendDaEtVNXlKTmZnRlYzbFdTM3JraWpKenRJK3FN?=
 =?utf-8?B?TXVYSUNZdkhnMUlndytKL2RQOHBBMnZubzNzaUxWTGVFOTN4UlNrMjFrd1RG?=
 =?utf-8?B?aE1JcjFtYWhNdFBEaXhpampuV2JjSkdaVXZwY2dZS1Z3YWNmWUhoVGw5WnZ5?=
 =?utf-8?B?L1hUQW40QVYxT1ZBNWtrNFlieDBKWE9ERzV4UUpuMzRQOVlFRU9sQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43240f3f-4f29-4f57-1e38-08df515dcf79
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:52:26.6918
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9IK3cpeCgbz2h1xzUGfRUeZ9INl9sR3T3+r9Y6F5Bfh/GLDphEUzlzyFKkGBOKMEia2lwfIW+lJaKa6udXi7bw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8201

On 11/27/2026 4:52 PM, Vasant Hegde wrote:
> SNP kdump remaps the previous kernel's completion-wait semaphore
> because the completion-store registers are locked. That page already
> holds the last sequence number the IOMMU stored, but cmd_sem_val
> starts at zero.
> 
> wait_on_sem() returns once the stored value is at least the target.
> Until the new counter catches up, every completion wait succeeds
> before the IOMMU has executed the command. That includes the cache
> flushes issued while the kdump kernel adopts the old device table.
> 
> When the old device table is reused, sample the semaphore after the
> command buffer is disabled. A completion wait fetched before that
> can still store a later sequence number. The old command buffer
> holds at most 512 commands, so continue that far past the sampled
> value.
> 
> Fixes: d2a0cac10597 ("iommu/amd: move wait_on_sem() out of spinlock")
> Reported-by: Santosh Shukla <santosh.shukla@amd.com>
> Cc: Ankit Soni <Ankit.Soni@amd.com>
> Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
> Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>

Applied.

-Vasant

