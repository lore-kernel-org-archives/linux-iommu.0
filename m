Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204499;
	b=mnzxH9vvx/KxNwFKqTuZAO98bG3Ncez1vGKdYAeST/p2jduKgDFaVkcMNviFBWLK2tQR
	 eotJOzDIZgbUEkPctqWCwrGGLS9+pIlUsjX4cKjv+Pi8yYAjjyA+5ENKcUBhrWlhEyEW8
	 ZdYS0uuKzzaO7i0tc7d9iJGMFKs9xexeDTCwmDkTA+BDMKunZ2VSunrWgJIzbf360gMwc
	 MkzQGKdQQhFukVNBK1b7nIDCg0aqI0ooEaE4VBA94v55FvbFBirjl1q1GmkgG56ZsoaaG
	 EZbfEJQYpmLhrR/VWz1YiDjiNKu1QuEYvdMEHOmGNpErb45kTqMJv06vpfA1/GUe4Aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204499;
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
	bh=ezKo6wwsmQx5yLbwZuu1suWOSwVrKavL02RcZISfCSo=;
	b=Q2XorZHr5S6NaT8NlC4kDQDiNjAzrIf6OU321OKwFwq66xwGmh9ibyoq2dAgSo+wwTDS
	 CTtXxnoW7Spje8CdHmnGyDOlThbY9JY/+nbU/gQkJ/IqCdIXDNxD+Z4SkAzjhDa+IFGy+
	 LePBCoRiuhEb/rOHkWJwNyKplfTYtd22G2i9ulPmgvFkQdlOQ7atYHhGnjurDaqpEyBjx
	 eDQLLzdENT3Ba7ifjuwFiH5Vq1Kn0tUQEiyseoyJ18XbYsydEn6z5VinLnnPvV/R8JEfI
	 rXn5lfJOFg0+69bBbFv/7uXBVycQUfmITwCt3xZG3rUOrjTY0wqaP0Xj+tySjDmVecQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=00h7WENz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.49
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011049.outbound.protection.outlook.com [40.93.194.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF8E606A322
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 09:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF8E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=00h7WENz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x9QYTCr20CnJw25WNXvzUGvCT1Sqy9LrHicKfGyvXkK0l3+XG/Iu17hG1FT0u0HSzRt6jxJsaQJf1Ns56m565Z2aVfGYwHJwFL0g1uog6qo3Hs6ttSzqOoA8LRh9By5hMMV8zu0SZnIv3uTfC5+xkS2YAyQ+uKBt9JIRPjUPsmW61hRyM2FvAOXKiwxUaaO+Ere2nkPh2qWI742dcG8lJyW+Xh7NdhqZL4asWZdLk2bA/6cYWjPm5Q3PNEKY3lkU5lne0AnorSBCl7mUkNTVCt4tOM4mmhbmvExdbo5r41wRx3TUYYvcn86HJY/spBixv98toov75DiBNih2iKfPDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ezKo6wwsmQx5yLbwZuu1suWOSwVrKavL02RcZISfCSo=;
 b=lzeajiQT5uhSwLt3c8V1/srO+GvslmFMgj/fgwEHnAGP4euOh95GM8SpSJsRPxaNxnKWNbM/PlSKEECf6OVwFej5VeWwQgNr29QPWqqjQAUpwfbi/CFkCk85ZthGA2g5QoqZU1kszWgwaGhMJRUDOd5H+ygWyioe+/dMvjCkr2J9E6nD8vuSIHK2INqEdK5lpE5OY7Cv8zIEZrlYB93sFJ+39iKSRHSGPRwCG8XBu2lj+YRzoJVGmFP7Vx5bnZnvjPXhejrqFdsmNAsn/+DbpDV6Q69AzMXh2hM1yI2+jCurEf3IfVqw/WhMTaJWYn3x1tv7ghquD7/yKWutaFm7JA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ezKo6wwsmQx5yLbwZuu1suWOSwVrKavL02RcZISfCSo=;
 b=00h7WENzRHoet7ujpZv86evRmafeIzLISlZ0iZNG7mhTyqhSMnke90eE8hZqi5Vj5R+u3UV5ZYRerz8iLaEohlLqDusL6NHWWMQ7eZh6g5RnJ5+4Y+OKq4KIN+YOWLNU8ozQTY0LG2jU2GJzPD+y2NEFaE+XoOgTGAYWXjHpF/E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by SA5PPFB1A5CE29A.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:41:36 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%5]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 09:41:36 +0000
Message-ID: <a0a9d7e7-99a4-4710-8657-9b773261bcaa@amd.com>
Date: Wed, 2 Dec 2026 15:11:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] iommu/amd: Reuse device data for IRTE cache
 invalidation
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: iommu@lists.linux.dev, joro@8bytes.org, linux-kernel@vger.kernel.org,
 robin.murphy@arm.com, suravee.suthikulpanit@amd.com, will@kernel.org
References: <721a92c6-fbf3-4f92-9812-3765dbe4af6a@amd.com>
 <20261124121518.440906-1-guanghuifeng@linux.alibaba.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261124121518.440906-1-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0209.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ab::6) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|SA5PPFB1A5CE29A:EE_
X-MS-Office365-Filtering-Correlation-Id: 5154eea2-1559-4ef3-842a-08df505874fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|261102123227099003|10067099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info:
	7SBOI+RnE2jWVVyH+O62rkr+ny4DMZRLA7fhEoz1W+vJU8X1GI3Gk2WpmH6tOwvzcx2wPoR3eyK4dhnwfGk+EZpycul80GPnmw1wuFyxCv1yzAcN8GQXAxd0X9sCF16swJNh5uZAIH7Ue8qtUT+35mCIVD6buT6T7swRHc/8/gs6OelA/Zj/o5azqfyoIrqZ7XzU3RDrSu1RnNVeswcGIMzEbVyfIhX2PTOE9VfA/h6iouHE9FRHSMsN+TixjY3T3bAPrLegM+dxcQY9NzimB/UA5hqAIGa/x4Z/kMzvaAG2kpdWy/xHPE/wvCcsI2MpQfZosqEBc3YEHvnsUukoRF+FX9ySPxHbnb4AZICPaRgDM1NHJtbLwpRvILsSCJAct+DAqvr8qi/mxNDajCu0DBY3sQcqMJ9XN5jLjePmSGwwdt71lQVuSG9MW0A7f5EfB87fSlypR6ui0NZxddPLoMHe7XKRllBcG1ltO6Yyvah40IeOzSSEuk16aAGBXwMzhC1Y79maCuz1rwpjDgLgBfg/jesVGF8HhJXCsTuO9ib1yZa8OjJIjpMzTwapnHB0OKge906flMx2cp0eqj15bGPrrEiSAI6uXMzkkZ2dtowo+63sPOXC84t2p4DtAplkfNRmrxQOTc14AK5NLJRIlvYa2kdLZdmYoV4YpTiDLCQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(261102123227099003)(10067099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a1NlbVlGelZRNlo1SDd4ZXdNMEUyMGk2Y2s2ZFlFMHo0MC9WbWk1cGgraUN1?=
 =?utf-8?B?dERDbGh5U1Y3dUxwK1dPSEpKQU4xVVFjMTYrRS9OV1dvTU9XcWlhcEhkc3c0?=
 =?utf-8?B?NEZTZ1JKMjl4bStIRlZPNjY2WXQwalhWa21sU1FZSG1SNFdCTUhpUTF6Q25t?=
 =?utf-8?B?ZHNLOXErWDZEREpzNGFtSDZoSnE4OHdWQWtNRkEvNC9YTi82T0dkRHBqQnVm?=
 =?utf-8?B?VmgrRGpsRE1sdWpTcDFGTUNUSS93c01QWDMyWGtqYmoyRi9YTmRFNHVQZEcx?=
 =?utf-8?B?cXJVSDkwTjhVdy81ZUJ4MEtVaU16U3Z5NTdCOHYzSS9ETEt2K0YwajMveDJE?=
 =?utf-8?B?MncrbEYwQy9udlMvVHo2d3dFQ0RiWmRUSFY2bnVwSVJZelJ5d1pCbzNDMGE3?=
 =?utf-8?B?bjNHQkVjYzMyZEVYYlo5NHg5V1RGOXZvMzJFRnZqZkVoblBMdHNVbFZaQS9p?=
 =?utf-8?B?aldiM1lDc2N3c08rTVpxajU2bklQS04wYlZTaTV1b2ViTUl2cTlzamRkUEdF?=
 =?utf-8?B?MFlnSk0wQ0x0ZlErRnpiQ2lFNm4vanlheDVZY3p1SXVJTm1vU2Y3MHlHenAx?=
 =?utf-8?B?MnF5ZmpqV1VQRkMrZjFQQUhXc1BJei9OblBzOWU3bjVqUTNNeVQwWG80M3FT?=
 =?utf-8?B?dUV5SEUrd3lOa0Yzait5OEZjSWM0WmdyOGFMWTFISHQ1aTBUaXpDSU1XUEtN?=
 =?utf-8?B?cWROUDA5R0F2SDV0OVY0a0hEMjJhTXN1bGtlSjhldVQvcnJvL21ObjJBQUVl?=
 =?utf-8?B?NW4vRTJPQjZpYTM3aTEraDZuVVZsNVFiY0EvN0llajRLSUlWV3NzY3c2UGI2?=
 =?utf-8?B?YXBXVFkreHlkUldlZHZlUFlqVFovWVhuSEZVTHdTRHRLaFZPMjdkcmZwNm9q?=
 =?utf-8?B?Qno2RFlyOEpTYjBrbURoSGpoQTRORUlKQlkwdlVWNVBvUTJZbmlBeDN6cWhl?=
 =?utf-8?B?MFhRWGZyeDI5YnB3OWg4S1pDTEh3dmx2eVJtL0VQUTFUVDkzTVlnM1FBRXVq?=
 =?utf-8?B?ZVpGNlBWS2RGZi96U2FiVFZ2MGxMS1FkK2VWQ0JVZ2ZZb1R3S1hCU25KKzNC?=
 =?utf-8?B?bXBIMytseWgyejU5QllyOVZxb2huS3NrM2hwNEo2VEtEdjAxN0JIMjNVT2p4?=
 =?utf-8?B?YmdSemRlbi9MQ080T1RtSUtFZUZ1WHQ1SE1lcGVncFdlT21RNXlEUTF6Y0RS?=
 =?utf-8?B?dUMyNWlmRTB4ZUlHalVCMTU4ZFZCUzZPVUMzRnRKZnlZajg2QlpKM0VyK2VD?=
 =?utf-8?B?YVpHeTN1U2RrSm1iMHQ0bThNbVpVVkJhUi9oVGtqdEx5S0dGU3FPTytpeVRL?=
 =?utf-8?B?azZqME9Ob0E5d01zRkdZKzhBeDdzUDl0MXpOQWttZTczN2s1bTgzbjI2K3Vl?=
 =?utf-8?B?YTltU0pYKzMwdEtrZFY3YWJwbHBaaUYrcFhidU9jS29UVTFUZER0TGdGWUx2?=
 =?utf-8?B?dHRwMm5QVmxNbWs3QUlaazBhOEtCN2wvcWpxaFE0VlhUemxtTmFDbldvQVd3?=
 =?utf-8?B?UVA5cjYydGZWZnA3UVBzeXFsNGtuT0tYT3dReWNvNVp2UXpaTHJINjhNYVpS?=
 =?utf-8?B?Z1dpOCtCQzRtVnVYeGQ0UU85dHo2eVA0TGZaVHh5U01ydG9tSStmcXhlYWNJ?=
 =?utf-8?B?ZHNFQnp6LytnczA2QS9JaHZ4K0dDS0xBcnpWUE1KZmR5L3Rkc2NZQkRGQUc5?=
 =?utf-8?B?Y0IvTEo5R0JndHkzK2thRmVDcXBDOWdFVG16cWZvblBpTTB0c3ZEaXRqNjlX?=
 =?utf-8?B?cEM5UHB6VVk2UUNVU2pEZ2dOVkZBYktYTzlnVW0vT2MwYllobmJicXhwdUlx?=
 =?utf-8?B?YVkyZHh0Q1c1TTk5Zk16VGlZYVFQMVRiNWJWTVF3bTBITlovSWVUYld4TEp5?=
 =?utf-8?B?QitMdTRoek5XNmRRVWExTGNVQ0xmaXZ6TkpBUkZlQms0cFhwQkg5cFU1SlA0?=
 =?utf-8?B?VnBXd2hlTTduYk9kOUhOS3B4TjUzWndZQlNodlc3S1Q1MnlYbVNLNU5sdmh3?=
 =?utf-8?B?VVgwYzVna0tYVnI5bmEvNG51ckJkdTlUYUxraWw3RnBYa2RmL1ZIYjNVbklX?=
 =?utf-8?B?RkJzMjdIYndmcXNqaXZzYkxiNUZKQWpKNVhxSTBLMkFHcDNlZmloRVpVSUlS?=
 =?utf-8?B?SERBcDlOZGIvRWV5czF4RFR3b3pBVnY0dUU4ampLclFYRjVERlpHbkhzc0pI?=
 =?utf-8?B?bGxpdkFXTW12VG9BQml2MHFxRlFrcVpjekJtR0lCc2wwSmV0aEtTWnZoNmxu?=
 =?utf-8?B?OWlZWmJLam9LWHBNUjB4YWczOERGOWRxaFYyZ0FqWTJyRFIvbC9sYnJLUG81?=
 =?utf-8?Q?7fGC7REeNy4wBFOe07?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5154eea2-1559-4ef3-842a-08df505874fa
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:41:36.0829
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 70E4gjbZ+jSkiPNTflteC3aCu+rJIHBkg/lBQkXMhcG95Rl2UeZlO6QmmBDN7aRAtNAjNFTvsOYTcfvq9Ku9kw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFB1A5CE29A



On 11/24/2026 5:45 PM, Guanghui Feng wrote:
> The DMA alias invalidation path in iommu_flush_irt_and_complete()
> performs a linear search_dev_data() walk on every IRTE update.  Nested
> VM entry and exit can switch multiple interrupt routes between guest
> and remapping modes, repeating this lookup for each posted interrupt.
> A reported workload with 4334 device entries shows median lookup
> latencies of 22-33 us per invocation, even when IRT caching is
> disabled and the lookup result is unused.
> 
> Save the allocation-time device data in struct amd_ir_data and thread
> it through all IRTE update paths:
> 
>  - iommu_flush_irt_and_complete() accepts a dev_data parameter.  When
>    IRT caching is disabled it returns immediately without any lookup.
>    When dev_data is NULL (IOAPIC/HPET allocated before PCI enumeration)
>    it falls back to search_dev_data() so DMA-alias invalidation still
>    works if the device is later probed.
> 
>  - modify_irte_ga(), modify_irte() and free_irte() accept and forward
>    dev_data.
> 
>  - The amd_irte_ops callbacks (activate, deactivate, set_affinity) are
>    extended to carry dev_data so that amd_ir_update_irte() and the
>    irq_remapping activate/deactivate domain callbacks pass the cached
>    pointer.
> 
>  - amd_iommu_activate_guest_mode() and deactivate_guest_mode() pass
>    ir_data->dev_data directly.
> 
>  - amd_ir_set_vcpu_affinity() reuses ir_data->dev_data for the vCPU
>    affinity capability check.  This path is only reachable through
>    irq_bypass producers (VFIO-PCI, vhost-vDPA), where device probe
>    always precedes IRQ allocation, so dev_data is guaranteed non-NULL.
> 
> Device data is retained in the segment list across unplug and reused on
> reprobe, so the cached pointer remains valid throughout the IRQ
> lifetime.  The PCI device is still resolved through dev_data->dev at
> flush time so that later device association is observed.
> 
> DMA-alias invalidation, command ordering, locking and completion waits
> are preserved when IRT caching is enabled.
> 
> Fixes: 5aac28784dca ("iommu/amd: Invalidate IRT cache for DMA aliases")
> Reported-by: Yifei Ge <geyifei@linux.alibaba.com>
> Co-developed-by: hr567 <hr567@linux.alibaba.com>
> Signed-off-by: hr567 <hr567@linux.alibaba.com>
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>

Applied. Thanks!

-Vasant

