Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796930870;
	b=mGJHT14xDWT14oFWdvhDfsIJ+zfPkqEjyk5lrobnp1sfGgFK+CRhW2eWu1mEWhDk7O1b
	 YhkSGvxjUrsGgFPbGRAqygaa4/nMJ+EUbyDJTNzQ3UZnz6rUAHhOx7KBtKU+jSy8C7Lfq
	 K1S7wOp9xuKhS0GTGTMXQ/P2W3Mk50A4ysK5SXqc73+yzOez0nBsphyRTOY0Di7b6h4m7
	 3SPR+wMOhQizs9wDWd6rUnovM4aey1dxHfP/zN/5429wnJ65eje2QFhvLqGZpYsSud0bO
	 ybHISgH15Q6l814u/jG6AtxXJm1a4x0eWOoX3mIMCPAWqz/cZFrxenuF4msCYus4EUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930870;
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
	bh=34SHIUIAtR1Fd7PaL5PgrLnOFynQlozWmyiiw5gk+fA=;
	b=PLYmK0bhDef2JZFB8ELaCWrYAHDVLUQ99U79GxIO/4lUkE4DLG+Y63T4mRCYdneLWiAZ
	 0qOA8nQFETi9gRjb/I5Iba1qf7/TikqJ1loxb7w5T8Q3JUCSV/TQy1aTvve8gCY4VUuyS
	 MRJxs23DjSLAaxtGAzEJ9Ku+pJ//JnglzrYEn2kmBsAqtBnA1YOOzl9/cDxr/vsPynYSX
	 NLGPMNMwQu3l7JSyYqQF2vGDv7J6VB/X51svlSWRG7LAxVadHixvRfTyuXkJd8EynU56g
	 EIuD9W1XydPRxZh2YN86gZJmupXwvTaqiOnvjIeJHUKwmVEWeKuXbUTWcZiMF8bogTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5KY0kjXV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.26
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012026.outbound.protection.outlook.com [52.101.43.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91CB1606A31D
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 19:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91CB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=5KY0kjXV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tnBzdECF2LCiHa5/IMawYWnwW/dHmghxzWYB+G3eQxEXIUhRnVgD1T+XBvuCfVtJPBL8B/WnecS9c7PKufE8G8mhRihqJQA6TA8/EUOvGpis2IKsk5+wVbuSDhCVXWb65jEtvbZsukdS5b+1E8j2hgV6AB7pQ1O7Q3z/LD0LzeqiG3dC4TBc5TbANc0IW3syzIbfGm8FXZsXvA4mbjmPmsa7h9Fwyxx25YhQE4n93I4BEsk61rhgF5qE60XiDKa9LGjNOx3LC32+30Y64SmKAXCJf1AslaxBpk87Y/sQBDToL0Sm15iMRrEmVYnYICwtMXqaV1eks9nBE3sbzd/EiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=34SHIUIAtR1Fd7PaL5PgrLnOFynQlozWmyiiw5gk+fA=;
 b=KfT8U/ZPqY7QNIH7vONKpQvXLy4MwwfCfU7COKvXKL4QXAvtUGFMYVf80JLzbjotOqDiDSBujmnVuzIxDCqxHojaspEQYXiR2D0Dbfln5WtYWZPgPXl+X9qmGVqg63LwKacTJ4t0dEIDzsqGytwaniye/ZMpUfBqsHAsdhNdYLM9j/0EASUdhGw964SL8c50tcr4Dz314pHdaMjZ7BtGrNw3bGQ5IwO4T6ytumEc78fdRdzZ12P2jgjZyQzwnVIEGUTCe1r98WWfBtB80bG4/mbZgvFsIXMflpwv4vGnQG7efCof5gHcmkZcYyN75m+j7JQA/6EYhthMhFq5qgwUbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=34SHIUIAtR1Fd7PaL5PgrLnOFynQlozWmyiiw5gk+fA=;
 b=5KY0kjXV5WEVUvNOUyJRX1BAOLpxWmX2Gtx0AK3N4pMRwIL/LjbGQsvx9mXQ3GOIhSllsAl80ckxduZaudkG2xM7kpsInBu4lWzJH4PEzDTvmjDo/cQmCGmEgtWCiG5EKwePnCPla7aHnFitt7NvLJok6auhifQeujYjaO0ctI4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 MN0PR12MB6150.namprd12.prod.outlook.com (2603:10b6:208:3c6::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:26:33 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:26:33 +0000
Message-ID: <c76272b9-49bc-4d0d-b212-8536f7e46cf8@amd.com>
Date: Thu, 10 Dec 2026 13:26:30 -0600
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
X-ClientProxiedBy: CH0PR04CA0073.namprd04.prod.outlook.com
 (2603:10b6:610:74::18) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|MN0PR12MB6150:EE_
X-MS-Office365-Filtering-Correlation-Id: 2f0d1f5e-6a75-4070-10d6-08df56f37f81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1qriDS4sygG/9h7++fMtjqu8lgAqa/hCKox5fGb+PQvVox4TB2cG60gAg5KoJaRZV4bTbelkiaJwYHE72LpqCCydOFOni+tURJ2V1ogsplDxbun2vGk48hlYomZ7hjEiUZE52/ZGj1i0hX9IwVg3RHHLVkQtO+1QpjesITqADGG/Qv+V+WiOlh1btgNQTIAsVLslBJGomizVA9K38Fo5KGU/95cn42RK3/zR6NmoQX21epznU3PPvs9rTsf5GIo5BeJ+RCxYbBqHyVeY/2Mhb5xnC7lsTMsUXLxjtdLy1jKtVIdYKN+Zyh4MXo43YL1R515RN0fG9tiKU/3xiivkcKkFuI6VFMqE65qVFw7S2WKg8v3ETTk2nloEEq4Y51qWxvofpCiwV3q0XcVfeSjxeWUw51297VQBHJiJxWmyBNjWwhkkAaPNwQgt/nPz89qeBZUQfeMzjBXQ7G5sfUinFYEIClBoQQgpJ9rGcoU0IaXgXXL/5FHcPVsWcD+/l9SlYrsDAaUDfutIF1pvTaGtkTwv6oFujvqeJpG3EU4KPcVF5eu91vSDKBrIyZQrZqavBQSOf3povHPucjrWqbTVjG5R6esqQWpkpgtSOm971s8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d2ZTL0dkMXZTNW4xMFRRbGJoSjJyczA1OStjcHRmWFlVTmlWeUFrN25qMFJW?=
 =?utf-8?B?KzdEWDdkM0FscUtGaGNZK1JGci94clR0enRpaWx2Y0wrMG9vbFgwVUY5d0Ju?=
 =?utf-8?B?R2krWExhYkk1Vm15MUlmanhpQTc3U1BubXg4bVNvOUdoRzlabFUwNlc1aHA4?=
 =?utf-8?B?NVJxZlJUckpGb1hkdndZMHh0bXpWQ1ZTQkNVYVNBR1A1c1R0UFY2cmcyUksx?=
 =?utf-8?B?b2czZWhOc0lxUG9iNG1Ld0ZRRTc3c2tCMG1TVVM4Y2dlWDNlTWpNODFDeE1t?=
 =?utf-8?B?bTFuMkU0M3RxYkhVRkJzNTI5S1paMFVRaG1nMlhyeXJzUFh5NXFRZU5WQ1Rm?=
 =?utf-8?B?WVc3Y1B6YWZrMENFSWV4UWg2b0puVG1xZTZWalVJZ1ViQTZidkdsVXdQNHRs?=
 =?utf-8?B?N3p4bGtraUYxQ2lGcVg0M2hZNGIzdEQxSTRYUTV5b2NTcEVsSWpZRlpkNW0x?=
 =?utf-8?B?MzVTemVCZ011V2hETHhjMlY0djRHdVQvcWUxM1R0d09pbnpaWTFYY3MwUVdh?=
 =?utf-8?B?NUlSaVNQUGFUVzdtYzdkVGtVQTNTL1cwQXhTWmUxQmxOeDFRZTdLaWFRQjZz?=
 =?utf-8?B?UEgzRTZrNUtYWFVNMklzNGZqVDBSTlBtajB4ZWdMTU1PZFgveExnMTJDZWZN?=
 =?utf-8?B?Y3NVOERCNm1xT1BNOERXSzFHa1hzRm80YlN1VDA4NlRpMXpqOW85YjJWd3Uv?=
 =?utf-8?B?cFM3ZEVadWJMbnFHbUdHZ1U2K2k3bEZlZ0V5TCt5UHRIM1R3U0g3cTRoNUIx?=
 =?utf-8?B?dWh2c1I1UlZIc0dHeXRWRlhWZStCRHNRanlUTXg2VnFRZzQzcXh4dUM5eVdJ?=
 =?utf-8?B?d0ZCK0JLODMxMUtlR205SytkQkVJV1FCazduK1ptODRwTWd0TW5aQW9PY1NR?=
 =?utf-8?B?WUtLUXA2TUFwTzlSSEhvb2JubEZDVFhESEhCK1VaK1k5QUFVWG8zWlIyTWQr?=
 =?utf-8?B?UWZvK0RMUWQxNktmUTlPbjFXakl5dndVRDBmNGdEeDR6aXF4azZaY1p3NnA1?=
 =?utf-8?B?Yms1bGtsWUpuWjdmbjFwdENNSnNXQkFEd2JkczZNRTNBS1FVWXFONE92aGcx?=
 =?utf-8?B?bE5OT0xDNUpTR2lqbmtiSld1OEFYakpUOHAxeWt2bzhIVSs2aE5RN2FTQWt5?=
 =?utf-8?B?RFc0TUdwQmVkOU9CcTV3ZkZYbVNGT1FKYmlpN2ZUc0ttYVBZMHlCQ1h0YmtD?=
 =?utf-8?B?U1hGQ1R1bmxNMDdRbUoxN1ZJdUlId2FOT2thWllnTU9MekJmZDhMbm1XY1dv?=
 =?utf-8?B?WHlHay9RcDBubEZMRUNqbXh2SVcxbWY4MTZ3bzNJekI0ZUxiLzArYlA5dVpP?=
 =?utf-8?B?bXpqV2FBclhhMEpvdUZsVzZEOEtWUjNQTElqREpESzhJWHhycVFiVDFnT0VF?=
 =?utf-8?B?M0hNbml6YVErRmQ5dEZUTDE1bnlSay9aNDNiWk94MVZPSXFlNFRTOUJ0dXNq?=
 =?utf-8?B?VnIxUFAyRldtR0o3TW1QNTZNelFYMGNMbDlHNU1pRTJnZVFrQktqdkUyQlJO?=
 =?utf-8?B?cER3dTRqbEtlNEFnb0ViWm1xOXp0MnJtYnZzcVRYNVZRTjFUdE8vS2RCQ2g0?=
 =?utf-8?B?SXJ1djBtMGdoMGM1ZklmWmdPdXBJSGlhajVraHd0N2UzbXVLRGhKWEgwaXNT?=
 =?utf-8?B?RUI3ZmhTRlVldHdwd2dTUGZXZTBzOEZNdllYNHllMDNXd3RnNFdrREV6QzNC?=
 =?utf-8?B?RWs1LzJQT2lqbGZpaVkzanRJd2NyUnZNcXBBdFdaMzYrdXVybk84TVBzVUl3?=
 =?utf-8?B?SUtoa2ZOdXd4M3h6RmpvY2xGS05qR3BCRk05dERRWkpWb09kem52b1RKYkRJ?=
 =?utf-8?B?L3RZVnB1OXEzZEZNaE9YQUJLSkI2YzFoREIxUlpPUlRaVzBxWTZuNHo3S0c4?=
 =?utf-8?B?RkRFbFR4UFhvbW8wWjB0NlVzWlBJZDBxRVhodjV6ajRwUHNIUlZXSUo1NUxR?=
 =?utf-8?B?Y3JnK21VMEJ1QittZjN5bVRTWGQxNmIzTHNYaWhCd3FscjNZN21vUmVhU3NO?=
 =?utf-8?B?T2NJaExjZ2ZTSXhaNXhzelVKV3A2L0x6TFd2TjJITlJ0MTJoajFUMFRwMmgv?=
 =?utf-8?B?Q1Y0VUhwejg5QmYxY1NIaWN3dXBSdXYwc2drcDhaTkE2RjRjSGxLbko4UlJm?=
 =?utf-8?B?S1lQVDI5WVhqUER0cUVTalpoaCt0dW9jSVpPWXdGdDZWN1FMZ0RnRnZPcklX?=
 =?utf-8?B?aklMUDJIVkZBb25STGZQMjZZeW9zZHhRbTlrMGpReHNwSURvQ21reE5jcE5j?=
 =?utf-8?B?bGxWaDVnNEZoZTNaTU5DQklaZHM4bVd2OGlFTlA1a0pLMEFrS1JYVzNKendy?=
 =?utf-8?Q?z1bGnW90xy4VqQv8+C?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2f0d1f5e-6a75-4070-10d6-08df56f37f81
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:26:33.0374
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9cR2jtHkdsdV4RE7uJOWLwXBvsxvVFtHoQJlGFI2iNHXbX9Cqm383yCuDVda5JaXCVU3qrAZFeF6q6e+fNd6iQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6150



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

Hi,

This was raised to me separatlely by Krzysztof too.

Can you try this patch instead?

https://lore.kernel.org/linux-iommu/20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com/

Thanks,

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

