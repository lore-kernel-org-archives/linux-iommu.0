Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796204247;
	b=t3pYf8LhvKTJGp+36qH407B9ew+U9SCKkMy+FM3pt+RYlrsYi5x+mcEg67p3AS+fii/H
	 qz2cmOggjWd5h/IAgPaW3O61oiVA/FyZxwNBlT/L2u1Kx4PqMqDF945NP8WeIaqyDTfga
	 qr9fXF2TrbZKPnVfaBkoszZBAoLd5pTRgVn/dx4O0wvAQfcduuZD+lJmu4chfqDXe8ofT
	 KiARDq7yudTfAJYsvyfOS5s0WPfRgtjRsDCH6GiRkRNtWrvj+t4urBKJgqA2JbVczI22I
	 kOojl/aRUogaZIaICBoAW0pgWEiNSROLoVBXe5BXZxoUzx9YRLWy/2/Otkx4JZNqAXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204247;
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
	bh=bE8Agi4xYZsjWwmMJWd5SBwafudDkKMxJn1veUOeMLs=;
	b=HWcLjA2pR4Oa20+kChXQQvTIgEMx8X6k3WfAAN5HBrLwo0pYH0nmcN2UQVI3sSxySvOG
	 VpbvEuaSEjwhcmLi0OX8rrA1JB/L4TzksRzHawIN6rrK5IO+YrkV9A26BUtUCGNi++JGf
	 uZ57WzSKhvkpYoDJnZzoS8yJ0OzlLJrED8WBB5qJbwboULOMAfNatxcmpC/gHRfcrlJTF
	 wuMrSsKopVeU3DiqtLRzkcIcGm5FxlzK+YH7iDDY2gXyh/rt0hbPUl4l9rJyDwYfL7JBC
	 ip2gCVI4/VzhZF4bWTYP4w5FFIYxhWy2axhGgBCuINMFMm2C3B8Zv1ImPZc8j0L7u7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eufiSZSj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.46
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012046.outbound.protection.outlook.com [52.101.48.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC1E606A329
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 09:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC1E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eufiSZSj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IocBSHawMG7Xy/fZ4zclAJB95cO1Cyehcy4ihwkEXK0ytKxJz6R4J8uJycrtwGj46hVdlUl9S/7XuoBAyrgNBzAB9nv1MZRG6edDBkwyfe7FF8HPnl/FAxKjLMSt1xRLsuMY6drjuc4Zq03NW2uoY1hbDcygGG8wztcjuDiR32V++C7AWzXD0/KWXT9vzakXxfcujrqM8ciD1I1p6DXJ/mFZgnPdxA6IF9hCuzoC6gZpBCLrLe1Yf1t/r9fGCYTZdLHTqMhne3fL2zRLsIudFEOFNykR9Um3Sm/AcF8kEvxBwGKd0fQIev6y5lN+IVhMixszpEsKCkvbPF/d3f079w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bE8Agi4xYZsjWwmMJWd5SBwafudDkKMxJn1veUOeMLs=;
 b=DsFu58S6Az2GnEDzFFAnCA4iF8MKZmnQow7boyuhbZA0MIc8VNpOSH1WPBBR0PonY/dCi3fqKCVGPAewAqagPAEEwfjERt/FkqUzGvjZ0uCP1vpFowpkXPeYcEs7+9GJGVQzhMeCj7XM81RKRlGTC23mrLS9Nj51GvwO2CGQcLtRsGGOsVPZmd0EotunntGlUjfraWYVZ90zKP+AekGvWbf5p3q1STiOgkn9DjMjJCWqmpKy5ELWGFLKY6+8LK8gQgxPA2kn6OXEy2sWUyPSBwcDjeLyJkNmH/MdTypfstMTlYLGa3GwsdbmthMg1lFthnaNv123k+tbRFnGgmGE+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bE8Agi4xYZsjWwmMJWd5SBwafudDkKMxJn1veUOeMLs=;
 b=eufiSZSj15o8lOG6cjN/DRQDKQdMMBGQXa9TwzovjhsCar+AyZVV0E+bhnXnPAaaQ/IWHcmE33yBaSv8Vboat//fB9nX/EsjlK26tg9C9MbpHUFuQ3FZDYuhCppPEexMchfOF2TmcMJBU5FpZ2uwTAlHo2Br1C9m0lQNPbsum50=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by SA5PPFB1A5CE29A.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8dc) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:37:23 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%5]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 09:37:23 +0000
Message-ID: <8215c30b-446b-4eca-9d0e-a0844defd669@amd.com>
Date: Wed, 2 Dec 2026 15:07:18 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] iommu/amd: Optimize IRT cache invalidation for nested
 VM workloads
To: "guanghuifeng@linux.alibaba.com" <guanghuifeng@linux.alibaba.com>,
 Sairaj Kodilkar <sarunkod@amd.com>, joro@8bytes.org,
 suravee.suthikulpanit@amd.com, will@kernel.org, robin.murphy@arm.com
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261113095017.1835921-1-guanghuifeng@linux.alibaba.com>
 <9bb63df8-29b5-4b0c-9758-3fbbdb61dd06@amd.com>
 <3cab44e0-feff-45b4-8565-32e25dbc0da2@linux.alibaba.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <3cab44e0-feff-45b4-8565-32e25dbc0da2@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0242.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:223::9) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3668e8a7-2ace-4683-5b72-08df5057de9e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|6133799003|22082099003|18002099003|261009223027099003|10067099003|56012099006|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261021121427099003|261021135927099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	AxzCDFle1LR/QxuVXhbCGlvzmY5RolDIIkA/YJIeTPPopKN3hYepZKWybMuZ87EwfKGzagUIV5kTS542flzUx3Yv5DIE9xSEttmhGvE5l7JoPm+7rG82qQwSXwey9iXkwYslbO8UP12IZzAGa/WsMZdWhc6McBoqVJeqCl+eF/We8aCxPVAYBIA5YuacxwGIC2D3z2kWgjtGtz/WgpJVtw++M4mEuvDIi/5A6LFltV0XDKDiEsH0jzRNvNK5FcS5fQwMhYYP6rviAfHJcGn3cfyXoMhFghJj415Jk9kjX3BSW4lbeW1nZqvIwvaJptkXmBENgrAXE4W5p7wcQUeSV2HXFKmvYEUSaxzhEIEDQYalT9FjzxY3+EsdWrmS/DE4p+TkyXTo5N1ebgr6low1jC/FqpZ9ysGgaWgnfP5mgeGGX4nqML3ualYMj7wtxBXLxBIMmJ6DmitcuYabKb7KaK+DNP2cRQC1EVi5v1gnWqvIrXiO8H6FbyAdxXyCo7vfApsReUr8qvFTpoWXbrnTZZpTqpGQZJFJEp/zor9bq8v3TGfpq5Xff38qOVgGX1ydKAtVOpib0NZmZZ9vbg6VFQDtUKdOD49hU+hKgQUts7UZ8047xbMxU1pseELI2LeDpu5FZ9SYMetd6lJvPQrknPRlUzdNp0eaBnRyphttv6w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(22082099003)(18002099003)(261009223027099003)(10067099003)(56012099006)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261021121427099003)(261021135927099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WWUwcS9wT1JuYXhTdi9qYXo3QjZWYURjdzhIOXhyZWxaKytlaFcrNy96aHov?=
 =?utf-8?B?dm1ISVhrMWg1OGN3Wk83WlNhVEdYaVd6K0hKaTE0cWFTd21zSThQUVpRVUJU?=
 =?utf-8?B?am9VZDdZeXRqaVNzcnpWZXFGUXZmTjBYb1VMUGFRdHFRZUpmN1lEVFErRUhG?=
 =?utf-8?B?UllDUnp1QmpVR2dOd2VmN2FoRUt5SXg0WEJkcFNPdy91RCsvYXJLUGZya1Iw?=
 =?utf-8?B?S1BCQmhLNzlNM2o0dHVNVWNlMzl6K0hyTTN6YUFwcGh3dmFwVmFiZDJKT3Fw?=
 =?utf-8?B?S0RIRU9wZUFXaW9acWtFUUNTNElHUTJpeWtOUVg1VDZpNlk2YnBMVzdyRWNr?=
 =?utf-8?B?STlnMmExZHEzZEZQNUVrTy9oVnQrNnUxTnJ0enREaW91WTc0akNwVGFaQ3Vx?=
 =?utf-8?B?RVB1aGwzQnZjTmZIVnU2TkdDd1RXYW0vWlRsL0dscGlOMVlPa2J1VVBPbWlB?=
 =?utf-8?B?bElnMThHVmpsY0V5RjFUekQ4SW9SYVVVUlo1bGtCb0l4MEl6ZVpFeVFqc0lY?=
 =?utf-8?B?cDJqWlY2SFZTSnRRbHhybFgwa2pkd2VmelBtbEVmN2E4NUVtMjJ0QnVVUzh3?=
 =?utf-8?B?MUZBUk9TajRaMEl4YVczZFIzZEl5WmZUaVFNeWtwUXZSVkx1SWFWTndtTTZL?=
 =?utf-8?B?bmZ4MXIzbUQ0ZitXS2E4MVhNYlZ6Yi8wcm9ncm9xZEM3RUYvSVJIakE2QUdl?=
 =?utf-8?B?dXlWRTZxZml2djJQaERmQWlGb0N1VEpxYnFWUm5TMDlCYmdUc0xuUnhwTE9s?=
 =?utf-8?B?dHVuZ0Q3TkZBamVBb2piQVYvVEFnL0ZrRlV3YzZybTE1V2xGRHdrWTIwajNU?=
 =?utf-8?B?Z3RMc1VBUTdBa0ZJc1dkQktIYzZ5V1pNRmVkN3oxcXIvdVFxbEZuSnUvaENm?=
 =?utf-8?B?SWJJaWtkL05pRjdWZ0FiQVhnM3pWa21LSUdiYm1QbEw3NmdlOERwS2ZUK2ZU?=
 =?utf-8?B?WnlEaEJqanRCZVVXSUFibkEzcUNvbCtLdXhVTVgxMnpsR2hPd2pSNmxaeTNh?=
 =?utf-8?B?ekgyMHY1eWNXOE56SGJJQjJYam8ybGY0MHpERzZqcEhYYlRMTXNSMUNxdDVJ?=
 =?utf-8?B?bmFKU3EyYnZCTGNvbkl2K2M0TjlCVzljTm51a1dReVZJdHNJQ2gwbnh4NlFQ?=
 =?utf-8?B?aE9xU3NnSWJwb0hyQnAxaGRMTDhzdDd3YUxtUmxJelhCZ21KTjZweml1YWE2?=
 =?utf-8?B?SktmNDlObnR4OHR1Y3RMK3l0MmszUzdSYlhmUm9BNmFSR21qMFV1MkRKUlh4?=
 =?utf-8?B?cXhiTGVmdjNvVlFSbzZ2WVNqdVpwK3VtV0FmdDM0WnFESEV0QTdQM3ZxSmRy?=
 =?utf-8?B?NDRyT0VNL2tmLzE5ZkdDRExCeVUvTmF0THRtR2kvem9XdW8vdDVtQ0pYbXQx?=
 =?utf-8?B?WXRHYlBNQ1ExbWVGc1dNRXpkOFR6N3dYL1Bmd2dDcDN3MkVLcmJrTEgxejdL?=
 =?utf-8?B?U1k3d3lSRFIzK1ljYkl2WGNDZlk2bkowUlR6L0wzV2pQOVJyemF6ejJVRkM4?=
 =?utf-8?B?WVNPV2E1ZlM1SWpDemlyQ08waHQwd2laNWtsSUdQYkVDTnhMcUZKSStpVHpj?=
 =?utf-8?B?QmNtVDNJMzZoL0trSUgxOG1SOEl1RWNNOHYwdkpFWjhwMHY4amkyeXJzNitD?=
 =?utf-8?B?cVdMZ2Jacjc1RFdnSEUycUxuSzd1NVozRnVtVjVFTGZBTGpzN1Zza3JONXVN?=
 =?utf-8?B?OGkvb2xWQnRRaWl3SXNqR0JwdzFyR2d4MjV1eitNUkpTVlBxRzZmbWtvak15?=
 =?utf-8?B?dFpIMGM4M2NUMHhOUWd1OUtvNkptdmVYblZPay8xUzFqRGsxRnZ2dzlFU1JN?=
 =?utf-8?B?TkJMbGd2OUM0a0pBS2d4bHBxQlVwQlV6R1lLL3VFU1BHV3VkdkhVZXlUNWIz?=
 =?utf-8?B?dU5vOGFnckduZzVCc1pnTG1ZaXg5NVRmQytSeHo4T0ZkVkRMNWR5NHE4eFpC?=
 =?utf-8?B?eHZYelRqM053ODh6UlJNcDVHWGNZTWIwVkFob1NOdHBMN3VVK2g3TFFDNWlT?=
 =?utf-8?B?T0EvZnBWSnRGUHNDandHcVB6RDJjS0FxUUMveExDcEtXQWoxRGpsV3dFV3g3?=
 =?utf-8?B?UmtHdDR6SnFRTkE2dHNXZXoveWQvWHF3RzQxNmdHUDBUdGtrcU9mNTYwdGFM?=
 =?utf-8?B?eC9FM243akRUV1pxU1hoWVdUU1BXVmM5TzJ3THcrZUVpRzE3bU8xb0F2NEhw?=
 =?utf-8?B?Skh1cVV1bC9pUEljMnZiK3dlYWV3MWRqWmN4bjdOMmpZQXF5NkwzY3hhMFF6?=
 =?utf-8?B?S0Q4WjRDNnRUZnNDaGcyTVhSOHZlbHM5b0gzTi9qdDdQNWJkNS9VU3pUUUJH?=
 =?utf-8?Q?5B86jsc2iS2B5NdS8/?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3668e8a7-2ace-4683-5b72-08df5057de9e
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:37:23.8216
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gFcKS5Z7s+ffUy6mEypbNod1PLi41/PcAzESa4Ii5CV3zZGUFSLsCv5b0M/lnU8HSAl2KZGMH/cybDAU/hQRNA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFB1A5CE29A



On 12/2/2026 8:01 AM, guanghuifeng@linux.alibaba.com wrote:
> Hi Sairaj
> 
> Thanks a lot for running the tests and for the Tested-by.
> 
> Your numbers actually point at an important detail: the flush path
> taking 172546 ns *including the COMPLETION_WAIT* means IRT caching
> was ENABLED in this run (amd_iommu=irtcachedis not set). In that
> configuration iommu_flush_irt_and_complete() still issues
> INVALIDATE_INTERRUPT_TABLE + COMPLETION_WAIT, so the lookup is indeed
> a tiny fraction -- and this patch deliberately keeps that behaviour
> byte-for-byte identical, it only drops the redundant list walk.
> 
> The primary target of this patch is the *cache-disabled*
> configuration (amd_iommu=irtcachedis). There, the function returns
> early:
> 
>     if (iommu->irtcachedis_enabled)
>         return;
> 
> so no command and no COMPLETION_WAIT are issued at all, and the
> search_dev_data() walk becomes the *only* remaining cost of the
> whole function. On the reported system the dev_data list has grown
> to 4334 entries, making that walk 22-33 us of pure waste on every
> nested VMRUN/#VMEXIT that toggles AVIC. This patch removes 100% of
> it, not 0.2%.
> 
> So both measurements are correct and consistent -- they are two
> points on the same O(N) curve:
> 
>   - your setup: short list (~tens of entries) -> 373 ns
>   - reported setup: 4334 entries -> 22-33 us
> 
> The list is append-only (alloc_dev_data() only does llist_add(),
> there is no llist_del()/kfree() in the driver, and dev_data is kept
> across unplug on purpose), so its length grows monotonically with
> SR-IOV VF churn and hotplug.

Suravee's hw-viommu series enhances dev_data tracking. It will be moved to
xa_array instead of llist and we will add remove device support as well.

Having said that this patch is the right fix. Thanks for tracking it down and
fixing it. I will pick your v2.


-Vasant

