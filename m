Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796893238;
	b=fn3T2xjYfCO/+FGiXW6j/q+3feIdOYaLIUOokZQDH3jl3smOpiFyKRfGNdYEl0REUb4g
	 ThZgEpzhD4ayEk0z6Wsb3xTuj8lQtrQia/uVDRfONSIk360aOXUcA1vDFdYbOEAW3aDDF
	 Sr/6cig1mKMsPew3YO3e1ppGDsJ/v7WFHAlwvHTv7fCNTcB8tXT1pyXb/+PaZgB0A7M54
	 +8M15pAQEe4UpblwY9P0ZfCCR+0d2kx/FOlBvvQZer2E//9bYQX32xnTbpYP3h5l33X+G
	 oluHION5D5UQE/+JefZxEgj6t771/dm3gIqartqsLLtl8dOJPwKK63Z9j2EI1m1OykA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893238;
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
	bh=0OZm1PVROjmvDvC9qMyECFCYFgcv8EdrrkD5dyU2370=;
	b=XYEg7RhsOa6F8m3lNMuMBcrgjC29wQmzd8++7jEXmCkk5Ae4yRIgggRupAsJg5PM0k5a
	 IdxLq/xzD34TxDSMDV/fnYA9FblRAZhTg1lk9x2sGEkYu/IQe5GFFgVqDZUkygzoMzudP
	 uCVRfJ+/14NryXWLvuXqgi70a3RzSRY8LIracfL47LwDGOMnPrg/aA6hTjV12b0qpHvjl
	 uN4RKNm142VcXgmIK+kDGhCLGUYrI42egDIlof+1K7pUlQPr3Ux9uqJANkUfjRu0OMMTz
	 gRJrRp3eMPm5M4MMJOVbqA67hfwqqM+ux5fD272NvpW2gC9l+UxX84Lb9kgFjGO4naQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LhdbZe3m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.31
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010031.outbound.protection.outlook.com [52.101.85.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68319606A31A
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 09:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68319606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LhdbZe3m
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pz3lmXpMBF96q2d6ZA2ZbvE3mjcB0ujJWhX6RA4q1LLOtZ4ImUwxN1/RaxW6qr3+EGeZlvjFMsofQX0P1kYqHJz2ufvPSA2B0Va8TWH0x4Vl0+tv0Hq4TdRb8wArAcVI+jMN7q9YDDsWl2wEyyZ74naookWxvTnBvAqLFIm1/NO9MEvHH4nabCZrgYgWaoUPsdzfzbcqlrwLUUO6gtTOwUGzQRyAaBxbTRsX7JP8hoTF5BYGpkHW3aBWUHKvA80INenHjfv/AgWKU6nicWu4QNaCTwMACl9KOMpViItEs5KMvdIrmY5U0yXPeHckim1Ds4hgNCTkYQX+hOb1Tg97AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0OZm1PVROjmvDvC9qMyECFCYFgcv8EdrrkD5dyU2370=;
 b=lbb/ZtVaux2U2N4sp2m/R8J5SYJAy/uy4Jsw1F6y6j+guvT4oeKGcid1d1C9Bf9gd1Gr9t4aRTFhIEfU0/dfnDvqa9ouKo9iyUYy0k7ui8Yllp01LYUkyk9VRhWAuWjjeWyyMvmNshabQi5RMLzx173fLR/30X8zS4pE9by/MGRK27cL3bmOT1cQfz71uad0RBbI/bSTMYFDvwX6r7vf7SIu9ozAVaOC1l4gX48FbIrrr89vJxacFM5otBCp2vLGf7fKWo9XDt/qYZWLTBvhIhi6iVRyJasoq6rNkqbYYpd4b/d6bOpckbUgvMH/3noTsVN6bRk7PyNdkxbvE3N1vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0OZm1PVROjmvDvC9qMyECFCYFgcv8EdrrkD5dyU2370=;
 b=LhdbZe3m06GRoGFAXnW+gbPJyfO9hXIvtGlq8rmywkNWSbZLSp1AdQXYtRLGq9pl36HSlzkyyD0YMaptaxpJdloJ8ynM4bdUURasxAeXR3e6MsK7whcL/eGX8X6+xaA/II4DMosFrZoSwo1hBGn95wXAi+GXx12B2Dh96gcT1j4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by PH7PR12MB7869.namprd12.prod.outlook.com (2603:10b6:510:27e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 10 Dec
 2026 09:00:33 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:00:33 +0000
Message-ID: <bb225cab-d576-4e51-847a-531509948e08@amd.com>
Date: Thu, 10 Dec 2026 14:30:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/amd: Don't force identity mode for dGPUs with a ROM
 BAR
To: Mario Limonciello <mario.limonciello@amd.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Cc: iommu@lists.linux.dev, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
References: <20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0308.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:220::6) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|PH7PR12MB7869:EE_
X-MS-Office365-Filtering-Correlation-Id: e46b79e4-c299-47e0-bb78-08df569c0be3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|261026140227099003|10067099003|56012099006|11063799006|261022105027099003|261028144727099003|261026121527099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	OePom4T1wXCSwrdLpkCtooINHUXtwdZbAuF6ymz1kVdeMy29pje9Si9NgTaEPZqhHksNcoOzGiUACHQ4QbPqwXLZIfqhTyo4SbeIl1nYCJdLAxYFw2vOXS5NsNgHz4H5I66ceO2HA694S/KD4SFkCm9aHugMgDgt4fDDDR4tSzcUqY2TePI8RvAmyFHnXwBVfl2DIEWS/QbNhKeMIv3rWCB0x3n2PCl6vh9xvpyUQkWYeDQs/6wbCx7+sZgutQkn5lwRpbks/8aF7UdLA2RjziQ4LtownbFAxdqkgI/vavJh6bovgXx5SKVP4F0azJ7rrzll1SM6QgIm8HY9W9SlL8FUgQLsIkBiJMsu8GjBp4UAtnaL0dE2rUMbPwevoz08gtP9CmJeDSc6mnLM66RJ+obrmc7eKhd97hBLbL6SrgaIYpEiyv460ZwswBqPG54B8uZB9s58v8nVXTXSH8PDGppqk0vbMNKyrBVjKY0GGYzjJxQySH8RGrTNwRJ6/5KvauNpWfgz6yJIFkUeA1vjg4SfQBpGmdE+ptcBUmPpjNbLls6NHEDdhjxIPcbivJC9IE1o3Bdb5nPy/MHTrQasB5Bvd8RXtuYFN+86HfGS6bEOw6cYhevn6H23Pub2MSvTbQuPreroyIO5cx+INe48CBeyvvI79NWnQpZdHfFhUrw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(261026140227099003)(10067099003)(56012099006)(11063799006)(261022105027099003)(261028144727099003)(261026121527099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?empQdE4vRzJwZzc1NXptRXpGK0ZwZlIvNlJjQ2M5bUpod1NwZGd2bnpXYWpj?=
 =?utf-8?B?Y0Zudm5ENmpKSWVBWVdzdXZJOEJhWWR5Vy9LTTN0YlVKRm5lbnZ1ZnExdFov?=
 =?utf-8?B?cXY1WFdPdDdXMXhDaHpTdEU5emhJMndIZjFDd0Q1UkdVT0hESFRsRjhXUEZn?=
 =?utf-8?B?VXFsQ1VhMm9zRmhuWU1EaEQwcjFZV2RJQWtyQzQxR0VoVHNudFk1VFNOdk1T?=
 =?utf-8?B?WlhZK21aL2RUbWpQbTdKbVpYZ3l6RzNHOUZOQ3luMGp2WkpaeEVDVFNWRVpm?=
 =?utf-8?B?YUpKSWw0eTVxQWN5TXFCWjBsUTVHMVRSV0Ixc2lKSjhpM1d4alFFa3A0T3pJ?=
 =?utf-8?B?VENsVTZzN3FwUXhpR3Y4ME5DNTUrdnZDZERqT0RlVHd4eHdRUFdaL3ZEWkhH?=
 =?utf-8?B?cDVJbEYyNnpyUy81V2ZNcnkrSHNiNTAwOENRSE4vRDBBTDg1dnZjNXA3TmNq?=
 =?utf-8?B?UFRVeS9SMjdBQUp5ZWxDR29HdDk5M0EyN1VaTFFBRHFHWWxTQldLRFc4eGY3?=
 =?utf-8?B?anhGMHlvcXlVRjJGakNZOVNPS294U0owZnp3Y3JvM0FHc0NMcktwWEV3WnN4?=
 =?utf-8?B?TEFiZXZNK3V0YjV0T2FzOXdLTWVQTzJZSWVQL2Q1N3FSdDZnRDR1WUt4ZGNt?=
 =?utf-8?B?V1d5Sy9KdDQzM1NOUExpNXdrcHBId2N5WWhLSkVJZ2FCTFA3UXVnYWo3RUU0?=
 =?utf-8?B?Qms0Z3FHQTRoNVViM2pCQVZKOWIwSlRkUGRDbHpUZ2lFWEtoSFVaQ2xvNnR3?=
 =?utf-8?B?MzVodVk5eUhFcDdTTHU5QTJMeVN4akYvUjVBMThXV0xRM1VaQlJUZllXTGo5?=
 =?utf-8?B?Q1hWdDVORC9XWjg2RG4zSHlOS2d2SnNiQVF2RnJPL2QvVEt1Q2xpZGpDbmJM?=
 =?utf-8?B?U0hkRXA0dEhwVmM3WG95U1NKRVUxYUdpTTFuTU9pbGhFNnJyb0phVW1lVCs5?=
 =?utf-8?B?NXg0VWlxMUkxZ2VOd1cybWlzcDdnZjRGUHV3ejV6ZHpvNmNWcVZSd2VWL1Vv?=
 =?utf-8?B?bzBKRE1HK3U1V3RUWGw5OUpXMllqQkVCdWEvZVhlT2R3ZExoRGlEd1ZCb3VW?=
 =?utf-8?B?UWZiRkN0Q2V2cHBpTkxudGZQbTY2WUhUVzcwU3J5dThwTDMvTkt4a3lYTkxx?=
 =?utf-8?B?Z2dKdk16WGN1TjFqL3paQWtpNk9jeEFPOTcya2FJQ1B4VzVVQkMrdWc5YjJs?=
 =?utf-8?B?TG1BOFNhNFg1S1BINnNiOGZsRUlLOExmVkJFZWtoYjhZbmV1NDlKaWtOY2ho?=
 =?utf-8?B?MFZ4ZDBkd3pQL2FxY2Vsb1Y0VVM4dFdiZ3RmNzZWcURWSmRIcGt2SklvWmtS?=
 =?utf-8?B?SVRvSTZ5b1VyckZTTnpYWGsxNlZIeStJV1Vvek50RnpnbjdJUU5iSUIyZzJU?=
 =?utf-8?B?Zm02VnhjU3RBS1F4ODNlUG9kM2VIQnhQNWJCdUFtOFRhMG5KWXRiSnBTMnR0?=
 =?utf-8?B?dllJMUk1cWpvQ3lpZXloaVVrWlppa1Nqdzc5aS8wNCtLOEM0eVhMNXBSRUFj?=
 =?utf-8?B?QWcybTJkRUQ2a3lvL25wMjl2a1Z3eFNXYmJEdEVKNzJFODFHeEIyOElwenQ4?=
 =?utf-8?B?R3VpSEx3QXRwdWxTSHdCOEwwR0d4cFJmU1FBbCszY2xmejFzeGJhaURrR0RS?=
 =?utf-8?B?dDQyQTZJdWtSd3VjWGpuZkN4V29TM0NRWUdYZHZWTThyWmdMc2pvaW1sd2hF?=
 =?utf-8?B?bzJEVjJwTElkdWxiM1RoL0FMdURXcEpHbEZUYmRDcVMyVVNoa0YzaVJoWHdO?=
 =?utf-8?B?UjVmcVFHcUoxZUlCRE1CMW1ENXdjdHV5SGJMQkEweit2dSttTkk2ZDJocm5J?=
 =?utf-8?B?VlJ3VWcwcWRVZ1R4RWd0YmdGY0ZxakFld2s3cXAzbXlmUGJ5Ym1oTnBnTFY2?=
 =?utf-8?B?L1Vsa0Rmd0FqUXBnV0paWVpKRlVhU0tRVldEeituSzRYQlZ4amtPdURUNzRW?=
 =?utf-8?B?dllsc290aHB1R2lPbC8yT1dreTJzWTZxR0JIbnVqRDhudFIxMmdzV1o3eUpR?=
 =?utf-8?B?MnI5TDE3UlB0U2QyS0VSK0c0RVpWdUJDSnFRWXhaaTczVXh0ZU1EcWdkc2Nm?=
 =?utf-8?B?bUhCZ2R5ckg3YXYwZHhCOHkxTUVITk5BbytHWkR3VTRHVWtLRnpMNk9ZV003?=
 =?utf-8?B?bnJkOGRyQWMyTUd2WU5WWnplMUpiUk11QVE4VndRRm5YNXFxRjluMG54U3Y1?=
 =?utf-8?B?WjBnd0xXUEpGOTQyN2d4cnB2Vmk0cXpmd0JQUGRMM0gveWtrRXd4aDNZM1lG?=
 =?utf-8?B?aS9iZXFPUmdXdlZldWlRcmpjMjllbEtFQUI0bVVYczVpYjZmNUYyNWdVUW1R?=
 =?utf-8?B?dHFVZFVJb0xRZ1dHTkxvVGVqRDFZVE1KUzdKdlNwcnlyTGRZU3dNQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e46b79e4-c299-47e0-bb78-08df569c0be3
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:00:32.9170
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xsx73P3QDeBaWCAoQQvB8ls7YuaBZ7K6h2VWsgQBNbxziY41OD0QWBEZ6IqGY+Kks24W9H+t56fMFEGanoL3RQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7869



On 12/5/2026 2:21 AM, Mario Limonciello wrote:
> Commit bf5bdfd1f8d4 ("iommu/amd: Force identity mode for selected GPUs
> only") identifies the GPU in an APU by checking that its upstream bridge
> is not an AMD GPU switch. Older discrete GPUs lack the integrated switch
> and connect directly to a root port, so they are misidentified as APUs
> and forced into identity mode.
> 
> APUs don't implement an expansion ROM BAR (the VBIOS is provided through
> ACPI VFCT), while discrete GPUs do. Skip the identity quirk for GPUs
> that have a ROM BAR.
> 
> On x86 pci_fixup_video() replaces the ROM resource of the boot VGA
> device with the legacy shadow at 0xC0000, so the resource can't be
> trusted in that case; size the ROM BAR directly instead.
> 
> Fixes: bf5bdfd1f8d4 ("iommu/amd: Force identity mode for selected GPUs only")
> Reported-by: Krzysztof Wilczyński <kwilczynski@kernel.org>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

Reviewed-by: Vasant Hegde <vasant.hegde@amd.com>

@Joerg, This is the last remaining in my list for this merge window. Can you
pick this one?


-Vasant

