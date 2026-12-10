Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931837;
	b=UPIizzBLhzpjAmBcBEaqVvI1SEVU1QsjKBFIHZOeuABrmkqdZT4PumaXD8ls9WV0GUV7
	 864xwEShmtUzyXooYEO62YeluG4eymT5pNBsiZVBtdWknfN7fdRP0g2p0LFNB9TKsBWq0
	 hZXNFXpIg7MNxisu1xb2kepVE8KmzoEHJuelH7FBCCNaQutowsGb3lWL2ItCyMkuT2yJ8
	 M0pAMn/h0PnUq86EaaRzIAsMBIH0/dno6UUUUAAA+aCiwUSJenQkchsGJ0N6HSTaaVdS5
	 z5yBdEAtzgO4w3nPGeWA+L8MN4xCTx+OVey1XTzs8hfjYJUjr+rZGhytB+HhB4NW3Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931837;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=15ld8VOy117QIdunCI3lOLBLMEXv9MNOFrjOtyRpTqM=;
	b=Iq9J+TgOfTSQCFR2UkFJ3GP2d93zcIfAFbGhi6m/N+XIQPJu4kOLNwTLq/VJjbPTiyBd
	 t88vemGZyOTG7GGVci3MEV33KzU4A5PFk4dj2s6Qn/iuLbWmTpuTq5z9kL74cG4wB4ije
	 fzvVZBf4abdanRP/plEAycXimpe/niWF0CLrj+LVnk9vSfA12mn46/ZAwfXHEpMWaAX4w
	 lp7YyMkx3bvuAeQiWFPbqWftl2mD3EdTc4PF/3LlLrwoDjdi+/WAj0Kl8NQ/Pr3W712t/
	 CmDB5ECpNzVhbzvF5QPAitlLOwjlHV5omzeIPQNymv1WbQujct0mQlt9JCGzQ8r5mzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DDpKnkPV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.35
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012035.outbound.protection.outlook.com [40.107.200.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71541606A31A
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 19:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71541606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DDpKnkPV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vG/IHbR6MIHJPw9sn5w1+wmerzUZcYtcF77hljUt4KVJHylWPOZ4hE5XEDQ/sJrkEt+Z1KiSoosJev1Q+UGgW0MI9GFijp1FBrUOrLmfaNNYj5yfWOMHrKMw0cb/vAfR5d/8DoiI6bxXRDhjwKetg0mmnWDl36MgqbiCQ9rcE0tw933/Z65SjapzuElldZ55G4gY9fJz7FHOsm5EQEozWO60EHCU02vPPaMUqUEoIIUUTlWfzxs+bK8fxvravPKGLyB9uP20nysIUTSo8kkxTjXARdFaySdKOtqCkEO99yWFPz4UAcrdHuyzSc7qfGlLdbcs9KmavlTAMo7e4iHndw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=15ld8VOy117QIdunCI3lOLBLMEXv9MNOFrjOtyRpTqM=;
 b=EbRFNX+qokhY4ai5xbp4C2GEKr0UPn1dfjq3V9XyCWRUK/xwyXmeP00cw+wvxKdOWIT+g0wvgwhECMKsAXcrTLbF60O5DHdCpOdQHMh6lb3QS+IsAwaV5r54/CEK34G0gjvb9S5xX8nqtDmV6g8dzhugGvpoqZQaDUNqJq0vFyVvVXfluF3dagosKEu8MLjc/YqBQVL1ONU8eYqOkC+m2hpKMu1HaCFO75qquEIRwcK0evwYs4un655n0NS1caAcMPL5ryalSKuh4uLV8+U3jVIeDGklfHoL4aDlrI/+KhT/HGe9fgTvxW4Crv6Svupr6D99wDqFRInqQ4nRLvW5vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=15ld8VOy117QIdunCI3lOLBLMEXv9MNOFrjOtyRpTqM=;
 b=DDpKnkPVBnUNAmFTlGoeoXaRXr5ZwSPIVbxOPmKyqXu253EA0uyTMLr75uAHnBAKMXdADxCVB2JUuWVSMSomPp3OYmsnHUe8KvIF1iKOImgCFD6/leO6KsmQIHz7EtNmxjhH7qRFmhLaZQ1WuS9GddeU+oXx3883aj/rnAC2XFw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 IA0PR12MB9012.namprd12.prod.outlook.com (2603:10b6:208:485::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 19:43:44 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:43:44 +0000
Message-ID: <63e39c22-8bdf-4923-8dac-0bb6833456b9@amd.com>
Date: Thu, 10 Dec 2026 13:43:41 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/amd: Keep PerfOpt off while an iGPU is assigned
Content-Language: en-US
To: Chris Mason <mason@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Vasant Hegde <vasant.hegde@amd.com>, iommu@lists.linux.dev
Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 linux-kernel@vger.kernel.org
References: <20261210190452.31717-1-mason@kernel.org>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261210190452.31717-1-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR20CA0011.namprd20.prod.outlook.com
 (2603:10b6:610:58::21) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|IA0PR12MB9012:EE_
X-MS-Office365-Filtering-Correlation-Id: 786ecc5d-55c5-44c8-1983-08df56f5e617
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|11063799006|5023799004|6133799003|22082099003|18002099003|261022105027099003|261028144727099003|10067099003|56012099006|261021123027099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	+nYLL6CIz7HDOhWAM6wlTgcmxlM0iAnX+sVuEI+vCVXTzOOQxc9wB5ZuxVYBN6UUfIQu9a3+2CnndoHdnhrdlFQ6yTmys45YFOA6vN+V0osegkza/AahUY7OUhGzq+AYoJ6AFJQ0sfIRjE6T/G51fRVLEqqx9uyiyL/tiZXLfZT6WWbo8MtZT1JCCsvs7tilXYDdGacraSZIJ2VRU1i//uhsZNkgfRh57eFjzOHKxNqzTrqkjXLQ4Tbl9Y7IEiP7HchXjc69AFhqA9Eio7drh+d/lYJ3tup1wrwReCK+f1ACeCqT56gZddLxr1a+Qv1C2l5c+hYwh0O1GbSrnpz3OwherHwVj3YLWNKio+KvDGIP+6OsRTinP9nmcOvXALDp6dDP1dyvqM255j3AO34bqcOjWNefk1xpd3Lriajzgp8+RVXgaeEat3dWCp/AIqNTDOyrEMdoYSDVYjY1tq+Zs4neVKgi/UPSGyxteo1MbQ2hfZRKNY8wpAxsxL00gS93CZgSooq8qbx4NyAeew4dFxnvVWy7t+ReilXalWg4aqMlgACfF3/lsOpyfayvBsCWylTyZtRm5iZgwyF/49Smv/63PTmfTGcu1zL887oyB6I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(5023799004)(6133799003)(22082099003)(18002099003)(261022105027099003)(261028144727099003)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T1JXbzBDSzRwdWQ2WjhFcU5DbVVWNURDaDF2ekNhMVdtdkxBZE5mZlNJOXZh?=
 =?utf-8?B?VjIyS0RwMzRpemJhZmE0S2Z0aWNlVGZaNjk1TEdRYzh6QkNBR2lhRzVIdHB3?=
 =?utf-8?B?eXZZUzNuMFNaenFKUnBwTXptWmlFbU1wMVo4UXZWWHRqVHRmTERqZ2J2TmV5?=
 =?utf-8?B?NitnY3I4azhyNXFPQ2RSSDBmR1Z0WHVNUEd4K2VDWlBDazJpdy90V2FONGtt?=
 =?utf-8?B?L09kOG4yTmhrUGdtOVUyNTh1RDQ5bnQ5Z0RtRmVhckRWZXRjdWlYdmZlVEhX?=
 =?utf-8?B?L1pGZnpCM1h4T2ZqSzNKVlArdjg1RnBmQWhmczhpaVJsenRVS2E4eW5GYis3?=
 =?utf-8?B?cmNwcXRRTTBVRzB3Q0hFc0NJdGF0V1paeGJUdm5oNXdQTGZlZGhhOVM0cG1B?=
 =?utf-8?B?UUJjOUVXd3dPT2ptWGR1R3F1WS9hbEtSYUZtYjZDejFtbXJwWE8rZ2Q1c2tI?=
 =?utf-8?B?d3lXMCs5YXFnUUFpK0hWQjVjSVJnREE4Ylg0b21XQXhHOElxWWJBTkJXN0lk?=
 =?utf-8?B?NDNGYzJ0bUY3Q0FpaE9HL21Gd1haQUg2bHZMZDVZWElpbE40ZDRiKy9INnBy?=
 =?utf-8?B?TlpTVXVOLzNnR3ZNd0o1dGs3WVlYa2puYTQvVDZBb1RFR25xZmZIcmpBQlgz?=
 =?utf-8?B?RzhpZWpEL1ZiaUNwWWRUYmpialRUYyt3RS9ESFh0VmptVHk1MmVNNlhyMWxx?=
 =?utf-8?B?dWVmN3IyclBYT0tMK0Q2WFhjdm5GTkxLb0d0WlVDYk1qZlhiLzJhd2VaWmNq?=
 =?utf-8?B?d1BHbjd1cVlBam5VUkhoc3plb0VYZXAvbmhFZ2dIR2k4ZlhLK1VuZlNQU3hU?=
 =?utf-8?B?WENhSUQyM045OXQ1WG12bXd3NDY5M051aVQ5Ulg5T0xkSFhqUHM2dUxzVWJh?=
 =?utf-8?B?R1lRSUcvQmdJNzdHTk43MDBkalNLWVhQM2F1bkdBMGpjbnFrUjE3aVFPRnVS?=
 =?utf-8?B?QmthRElLWE1JSGNHVFhpS3hreW5BR0hHZ2IyclJ1aVlBQmtpeVVlcFNyYjNM?=
 =?utf-8?B?UHQrQ1RQcmtjTHVwbEloWWV1eEdEakZDbzNlc0VHdWpYWU02SjB3eko3TWFV?=
 =?utf-8?B?TEl0OER0SDdtS2hKdVB4RW1hUkRSaXNZRDRnWU14cHEwMzl0VzJIdWJ5eFNK?=
 =?utf-8?B?TXFESjFQcWFHT2dtQTZablduL0kyM1ZNQ01Hd25OZUZUR1BndU1oN1J0NmZI?=
 =?utf-8?B?TTYrQVhCUTJWYlUxeE1MVDFFVUI0YStaMDJNeHZrb01NRnB6eWhra1FGQk5W?=
 =?utf-8?B?alBQQ2RMSUxPVjdFVHI0TFNlQW1DYjNGdXgvZFVLN05lNkN3MldrOWFaYU5G?=
 =?utf-8?B?TTNLamNpcXFXV0hnN1FmcUhLcGx2Y1M4ZDNFbnYxMjRoQW42cHl3ZTAzWERO?=
 =?utf-8?B?MG9JbHJiREYvd3lHSGdTWUpiTi95aFhVSTJHZC8ySDhKanpEcnE5RzFteEc3?=
 =?utf-8?B?dUUyWVZ3Z2NwZHpYOU5Tbzh1dTAxYThWamhRQlFPY0lyaDl3dGdzMjFYbDRM?=
 =?utf-8?B?WlpNMHJQcXBlU0R6RGF2MUFvQm92NVJjNUZRd3RkbVdYM3dFMU43MTlCUDhQ?=
 =?utf-8?B?aFJ1SElnRVFMTEROU2NrUHJTSHpIVk9XOWhnNXU0cUFvMGhESkVJOWxYVWxD?=
 =?utf-8?B?djk0OFMreVZSV1p4cVNydGdQYmp3WUFmczFCNlNtR05WVjNER0lOdTZ5Tk9O?=
 =?utf-8?B?RzUyRXdEdUZXKzZ6Y09WemM1bXI0UHRHMEZFRG9WaWc3NzZmSHloYldZVFZl?=
 =?utf-8?B?Vk41YmhLMUhwbm05dDl0blpHenlZNGRSeExVUFB5YWFSbUxqczdGZUg2TTJu?=
 =?utf-8?B?QmJWdllsaGN6K0NMc0dPY1lhTi91Z1MvS1lMc2duU0NUYjR5WUNDTzFOWmpG?=
 =?utf-8?B?ZG5HQUlWWFZPSVFDcmdRSGdxT0VZVjZmN3lscytRVFJqb1czdlFZUE8rZzRR?=
 =?utf-8?B?eUtUV1cxbU1TZ2J6dnFwNjFPaXZFTjlzVVFLbU5nWTlraGNaUTdoS3VzQUQr?=
 =?utf-8?B?WEFXQU9lNU5vbExyNUQwckF2UEU1QW1aV2hOVytUYUZsYnk0dDBaKzZLZy82?=
 =?utf-8?B?TENaSWFCWXZ4cFZUb1Myd3pIVHF6MVJRRlZrUHgxelRpTExPaDNSd1gxOXVF?=
 =?utf-8?B?MmFER0ROd1lFbHozMnR1dTBaRmhFanVCcEFXTVBVZjhOMzVNUUJhMHBTS1RS?=
 =?utf-8?B?OTRhbHMrTEJqRVFZOWJVUWRtbDVkbUdld0QxY09pbjQxRTRQMkZURmpUeWFy?=
 =?utf-8?B?cGI5ZmdUbWJ2MldoemNKVEduM1I1N2JtREQrNzdaamo5YVZDOVlkT3pacnZl?=
 =?utf-8?Q?+9deR4narP9GYEWsn2?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 786ecc5d-55c5-44c8-1983-08df56f5e617
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:43:44.2403
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yT42rSYqY8lIQXaj4SNUonGKRQmDmL4mptU8lG4mtFFd9ajCFL75XSsCL5uXzyQ+k1JdU1WqvGDOV4I38sh7bw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB9012



On 12/10/26 13:21, Chris Mason wrote:
> The driver turns off translation for a guest's integrated GPU when an
> older discrete AMD GPU is returned to the host.
> 
> set_device_perfopt() assumes that only the integrated GPU toggles
> PerfOpt, a per-IOMMU bit that lets this GPU bypass translation. But the
> driver misidentifies older discrete GPUs as integrated, so they toggle
> it too:
> 
>      integrated GPU is assigned to a guest
>        blocked_domain_attach_device()    /* PerfOpt off */
>      discrete GPU is returned to the host
>        amd_iommu_identity_attach()       /* PerfOpt on again */
> 
> The fix used here is to keep PerfOpt off unless every GPU that might be
> integrated is in the identity domain. The discrete GPUs that radeon and
> amdgpu list are recognized by device ID, and no longer turn PerfOpt on
> or off.
> 
> Fixes: b32ecac779bb ("iommu/amd: Enable PerfOpt automatically for integrated GPUs")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix for a regression in v7.4-rc2.  It was only
> tested in QEMU with an emulated PerfOpt bit, not on real hardware.
> 
> Mario's "iommu/amd: Don't force identity mode for dGPUs with a ROM BAR"
> also avoids the bug for cards that have a ROM BAR, but it looks like it
> misses cards without one, and virtual functions.  The two patches don't
> conflict.
> 
> https://lore.kernel.org/all/20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com/
> 
>   drivers/iommu/amd/amd_iommu_types.h |  7 ++++-
>   drivers/iommu/amd/iommu.c           | 40 ++++++++++++++++++++++++++---
>   2 files changed, 42 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/iommu/amd/amd_iommu_types.h b/drivers/iommu/amd/amd_iommu_types.h
> index f98770db00902..eae0dc18aa641 100644
> --- a/drivers/iommu/amd/amd_iommu_types.h
> +++ b/drivers/iommu/amd/amd_iommu_types.h
> @@ -663,6 +663,9 @@ struct amd_iommu {
>   	/* Saved PerfOpt activation state, protected by @lock. */
>   	bool perfopt_enabled;
>   
> +	/* APU GPUs that are blocked or translated, protected by @lock. */
> +	unsigned int perfopt_blockers;
> +
>   	/* PCI device id of the IOMMU device */
>   	u16 devid;
>   
> @@ -824,7 +827,9 @@ struct iommu_dev_data {
>   	u8 ppr          :1;		  /* Enable device PPR support */
>   	bool use_vapic;			  /* Enable device to use vapic mode */
>   	bool defer_attach;
> -	bool perfopt;			  /* Device is eligible for PerfOpt */
> +	bool perfopt;			  /* No ATS/PRI/PASID in identity */
> +	bool apu_gpu;			  /* PerfOpt may affect this GPU */
> +	bool blocks_perfopt;		  /* Counted in perfopt_blockers */
>   
>   	struct ratelimit_state rs;        /* Ratelimit IOPF messages */
>   };
> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
> index 0f04013f590d4..e03cfc0064679 100644
> --- a/drivers/iommu/amd/iommu.c
> +++ b/drivers/iommu/amd/iommu.c
> @@ -2931,19 +2931,34 @@ void amd_iommu_domain_free(struct iommu_domain *dom)
>   	kfree(domain);
>   }
>   
> -/* Each IOMMU has at most one PerfOpt-eligible GPU. */
> +/*
> + * PerfOpt lets the GPU in an APU bypass translation. So it must be off unless
> + * every GPU that could be that one is in identity mode.

It's an IOMMU wide feature that only applies to the integrated GPU.

If a discrete GPU is connected it will not do anything differently.

> + */
>   static int set_device_perfopt(struct iommu_dev_data *dev_data, bool enable)
>   {
>   	struct amd_iommu *iommu = get_amd_iommu_from_dev_data(dev_data);
> +	int ret;
>   
> -	if (!dev_data->perfopt)
> +	if (!dev_data->apu_gpu)
>   		return 0;
>   
>   	guard(raw_spinlock_irqsave)(&iommu->lock);
> -	if (iommu->perfopt_enabled == enable)
> +	if (!enable && iommu->perfopt_enabled) {
> +		ret = amd_iommu_perfopt_set(iommu, false);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	if (dev_data->blocks_perfopt == enable) {
> +		dev_data->blocks_perfopt = !enable;
> +		iommu->perfopt_blockers += enable ? -1 : 1;
> +	}
> +
> +	if (iommu->perfopt_enabled || iommu->perfopt_blockers)
>   		return 0;
>   
> -	return amd_iommu_perfopt_set(iommu, enable);
> +	return amd_iommu_perfopt_set(iommu, true);
>   }
>   
>   static int blocked_domain_attach_device(struct iommu_domain *domain,
> @@ -3227,6 +3242,21 @@ static bool quirks_force_identity_mapping(struct pci_dev *pdev)
>   	return true;
>   }
>   
> +/*
> + * Discrete GPUs can pass the test above too. No APU's GPU has a device ID in
> + * these ranges.
> + */
> +static bool is_apu_gpu(struct pci_dev *pdev)
> +{
> +	switch (pdev->device) {
> +	case 0x3000 ... 0x743f:
> +	case 0x9400 ... 0x95ff:

Where did this range come from?  Even if it's true today (I'm not sure), 
I would worry it might not be true in the future.

> +		return false;
> +	}
> +
> +	return true;
> +}
> +
>   static int amd_iommu_def_domain_type(struct device *dev)
>   {
>   	struct iommu_dev_data *dev_data;
> @@ -3254,6 +3284,8 @@ static int amd_iommu_def_domain_type(struct device *dev)
>   
>   		dev_data->perfopt = get_amd_iommu_from_dev_data(dev_data)->features &
>   				    FEATURE_PERF_OPT;
> +		dev_data->apu_gpu = dev_data->perfopt &&
> +				    is_apu_gpu(to_pci_dev(dev));
>   
>   		return IOMMU_DOMAIN_IDENTITY;
>   	}
> 
> base-commit: 15e8f9651c2027eaee7a0db01a8a219876f47287

