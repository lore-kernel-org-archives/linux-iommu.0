Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796377978;
	b=L55Z46DrUhSVEfwfkjsFb4Bah9xDsGXdeUDs7Gh+6fvbLeNDvAwCXSR1YcZD3eB9W23T
	 o1f9KwKCuGFIMkw2D3W+fPUBa79k2ZDd2ZnT+iWZvXw117gGos3ms1vrsXC6iWsebGSRx
	 NuaiqccLI7tmkiIC3QzpZQRpYTdc4esMqEAfdauqqAiYtxmDxkoX08GZ4IbBFwwCb1p4L
	 aXVVSPoK7N7IxoUQceL6s3wvzFaqoumHjZDrMQ2/GhDSZbkaprFv2MynyjwvxgsAvpbh4
	 +lHn1VVsccOeliPtzuVVhLaBuFK7bEIZiqtLzF/31MhOFSCazZ31VtmqZEY1P66/vqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377978;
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
	bh=y3xWsTOOiO+JZnhjynfpYM3zXOM7eJJ8QRIrjw6d6Jw=;
	b=w33vRirX2bWKCV3v0MPR7kqQFSxlgAhC1UOXtO721gjTSPDbcbpxJxZadSAhranIuce5
	 JkjxjASb0oNzgNEWbpf3+HJXpnS+nimBgusAqWm1yrfnuRaf3jUmSNQPt8W3f9vjfUHwW
	 DUFBwIHI/lyxb0S7rr+dTiVoUMQFqC9NvLcYby4tjN1KxMWxQ7FaYtYQDcy3u65tLuCA1
	 0yXbB6svYncwLcYWt+HEPzEOqTqICca2O4JDM7NDvNuggtNDUZtrsFHoIS+P14kgYAXtg
	 bN3tNk/KrN8FqdIMkGL3WW1m4I040GRSt0s0IeS3pCvgQEeYZ5QkwY711Etev/ywUEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eUuwFV8f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.29
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013029.outbound.protection.outlook.com [40.93.201.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D84606A33D
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 09:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D84606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eUuwFV8f
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yo3UMY3Eib1bwSC+A/S78rAaLB92l1U39AYudmO6uSRemeHkzl1gP6Q9ZpeU7Y5RJcnnhiH64MOrAfRDFY6/+6D8bjMTP/AOthEGC4dHaWCsXn/K5wYct3dSKqor97rOq10yoLEoEL63rDkJ27KQ6Olrny3usqx7BTI206t5bN1gaJQJX1S3y05C5jtPOgasW9ogoRZTqyaFegas6WCBB8WVJjRNRT7TUYz6dTxGsFFsw1JMDCnP+R+Et8qLJEB6Cco16UvxvzVpfpr2IoY4PXmLChP7L3fuX/ZxuMKg2QnpGKp3L81uehq9/ojRnlRI1JkuomgklUjQdRUwXQYAXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y3xWsTOOiO+JZnhjynfpYM3zXOM7eJJ8QRIrjw6d6Jw=;
 b=Cqr67171mCom4jzxG2bNwgG5Td+GfTohO1hjYbDlrOz/bWNxvtFWIzAMgnreEQyRspZhQcR7ux8q1R++4/JT7b+oWnS2WQSEtTv/3Y/zuDhURGPNICIugj47/OHjoVe2VTQPC3ZnoSUIT3EH+uP05pztRlctjd5NMLhymGEL4y5zRIAHCa74hMkCWJXeBDKJwDKgG6p2hcxLaeFQtHieKeJZBomJsXMwOdTt7/CAPStXD1F1T9cypnMpYasg8mDsrIdBkcJtloeUj4ij/YsH/FWLtd3zwE24w/w+zYi6onGSM8LtqGKjLvwoaedPPapUgTkkTb630lRUJfbFyP+qPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=y3xWsTOOiO+JZnhjynfpYM3zXOM7eJJ8QRIrjw6d6Jw=;
 b=eUuwFV8fDhY0yLqExYSaxBs/ABVPaaXQUzF48kaspljT0qgQP5OyltpFY3V4iiSzspF3Zy1sH0XYoPkdKKY9s8sXnMinVu3A92u2skX5xOBemv0Fwa7VifQ/JcfYVJ8FCZZx3LGk4Yg1tAa/SsKMmnaa25uF0VouqYaZsf9nNmQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by SJ5PPF5D591B24D.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::994) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Fri, 4 Dec
 2026 09:52:54 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 09:52:54 +0000
Message-ID: <ee7cf754-4da7-4a76-8206-97bd83ada3d5@amd.com>
Date: Fri, 4 Dec 2026 15:22:47 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/amd: Explicitly disable GAPPI
To: "Naveen N Rao (AMD)" <naveen@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Cc: iommu@lists.linux.dev, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Sairaj Kodilkar <sarunkod@amd.com>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini
 <pbonzini@redhat.com>, kvm@vger.kernel.org
References: <20261202125522.1993642-1-naveen@kernel.org>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261202125522.1993642-1-naveen@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA1PR01CA0169.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:d::21) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|SJ5PPF5D591B24D:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e73b496-7649-421e-96da-08df51ec5db2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|11063799006|6133799003|18002099003|22082099003|261021121427099003|261028144727099003|10067099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	+QoBeOU8S0Je3BHNfbwVddSkNJgcu25f8V5UeRppewAI1Z2/Ead6irZjN53Hix4jaSkw5RmkJoWqHw3J5+ZyqF2T0xlWuNwv8IU7jQjcmpK8zX64D+WUPpDvGHURKeicQatPXKWT2Mfj0EY4rqC2plKdArMq1pbOQ9TLW7/fxrsR+YC3q9SuHuZdaXw5jipmftiDn23Dkyirm83K7nwrVkuI763zZ4pdY4+2wTm6WCtimvG/EeHivm+LUfi5QRDkeDaTgwLYlQUf7wTSvGURiTRgRPRkFOjDospnYJqwL0BXDA5ZFAEJkS7ZRTYAbXP6gNYMWi+/e7I9QhCjVG2kZslB9zC50HSBAuG/iB7K7u1XhwF74mN6Lcwxyj7ZB/7fsw+MmTIbU+c6/5rSoiBiV/yp+aZlXkg2+dZnpoeMuuq9ok59pdKjeeLtZtsbtnVZCiHIH7T0Vd3xg8JijxAhw8XV8fRXZRq0gSdQ85AkoA2SmMmoB1WUY4PSDgc45sngTpo2QCPzZJZxk3mVdldQSDzAwJpaCeUBypEtUynA3/CbfXeK/Omr5nIqEjbHx5SPTunTzhHDPt+aGaXqOGUGyLo8yGcAvHkqp/RjzN3GWTyexBvKjwClM+u1ggIbGLIdAEz9vNay42UWiFi0rzoAz4vFK4y7tlWKFM/4b/9sIpo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(11063799006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SkFWOWdVaDl0ZHZFNmlqQlJRWlUyc3Z4YkUxUXcxOWlVOFgzVkJoTGlVekZW?=
 =?utf-8?B?UWpjU0tFaFBwcE5RN1hlOTc2WUFnNEdBWWVCM25kRTFnMC9WS1o5S1o0YjRH?=
 =?utf-8?B?R29HRUJhN2JvSVFKcUNieW93NG9OQXR0T095dUtndDNaRDU3OWFtNW1mU0R4?=
 =?utf-8?B?VkxCTHkzZFgxR0U5OEJjRSs3Yy83dG1JZk0vNXZ3UG5MWGltamZwM0Z4U3BJ?=
 =?utf-8?B?aHpUOEdGNWkrNGw0Q1k2bjhtYWRzZFprd01XYWxWY2dxK1duVDVjNkJwbFJN?=
 =?utf-8?B?RDk2U0ZGTG15QlQzYjBmODBrUlVoZXcrdW9oRWJ1UHB2RzkySUQvWjl6Y0t1?=
 =?utf-8?B?LzNOTHo3cFhacWNCRml4NFFvdXRjUDVjdnZIRGNzMnI2LzNQblFYb2FYbDMr?=
 =?utf-8?B?U3VOVXNHYU9hTC9DU3JSWnROakJMTEI5dFMvUWpiYU4xVkozNWdFSWNHREh4?=
 =?utf-8?B?alVnbEVkc0pmSWJ4aVBLSFBhamhrbm4wS1Q3ZjVxeGtHdXM4cFNJaWllVFpN?=
 =?utf-8?B?SGlBeWdxSGo5OTFZZFZVYnE0SVdkcGpwRjZmSkFBNXY2bDlCYzVvdkpLdXlh?=
 =?utf-8?B?SEdZMitoUGtwQkJLWThJQnVsaVR0UStRcEJBY3ZhNEVuR3lTV0tzd3JNWlZH?=
 =?utf-8?B?RnY2WFFUdGREZGRrdVBKdGh1L1FjNFZZMWhhWHZaa1RXSUdpbnptSlNrRXpS?=
 =?utf-8?B?Y0lrbW5Jb2pTSFRray93Y2dOZ1Z4em1uYjNIWEEySFIyblRodkpqWUdLS29F?=
 =?utf-8?B?UUlVRU40dmR6TnlzZ2I1QnlsdmNvdGN3Umxyc3FRc3h0MFRxUVRETFlPOUtZ?=
 =?utf-8?B?K2ZGSkl3VzY4a00xNFJhV2ZkRXNuYWpxS2FlZjZkVFFoZHVMVXFaVjNiRHhE?=
 =?utf-8?B?VlpPTngydktKQ0pkejVhZ1IzZDJkZThkaWUrNk5NUVhZSUI1T3dLM1ZEdndL?=
 =?utf-8?B?N25PemNsOExyR2RBSkZIblVsaXEyb0g3VHVqRCtGaUR5UmZ1ZHEybzRmMld3?=
 =?utf-8?B?UU9MUE81UnRIZ0txTzJRaWxXM1hha3NPT0xSaUkwWEpQU25rcSsvU3pKa253?=
 =?utf-8?B?L055eWRSREZOQ2ltZ0QyRU9rNHF4UnhsNC85Q0JibFRiT1djUDlNZFhETG1s?=
 =?utf-8?B?bHVuYnI2WElxVnpmQ3F2dmhCcGRIVjFyNW00aWZTL1grb0tkV0xoazZSS1Fp?=
 =?utf-8?B?QWQ2K1dKTGxhWVViRUJHUDlNcWVmLy9hMDJqRzYzRXhoNTFEaVorOFFKcGho?=
 =?utf-8?B?UlNnVHVsbzhKdjhBQ3JjOFVNc3l4aWx1dHJtSy93ejZ6b1hBSzFkTlVRVlVP?=
 =?utf-8?B?WmNiZ2t4cWxqbm56L0VaTnJ2MVh1eUtmaW03RkpQSW15bEl6TW1udFcwcXE1?=
 =?utf-8?B?ZDlHRnM2U0xJZ0pjSG9KVk11a3FqNWFpUFVSaGEvM09Hd05mNTh0NDJ6TkY5?=
 =?utf-8?B?MnI1Ly9RazJGaGNGbVdCMk1JdlUvL2ZBWlVqQzVBR3hpRlZ2MktxSlRzaHBi?=
 =?utf-8?B?ZXJrS2hFY0R1WFRJemYxSzlQcUtCWTlTaG9USVlKNjNEbTR2NlM0VkMzODd5?=
 =?utf-8?B?L1AyaUZzUUo5VjlaUDVqTUR4Qi9tS1pFbGp1eE9jb1VCQkp6M1UydTJ5MmRB?=
 =?utf-8?B?SlR5WjFpOEZIdEVFWktZdHIvUHR4N25UcWd2NGNXWTc1WGpMcy9tZG1CYzlh?=
 =?utf-8?B?OC9hR0lGWGlLMlpTY1p2cElEUWZwU2xlQWJ4SjgvT1gvQ2pkUmp3TklyMll2?=
 =?utf-8?B?ZDU5c2tqbE44TmtoTTRpdTNRUFM0eE5iSWxPRXJUUURuSytXbTk1TzFBR2dh?=
 =?utf-8?B?aUd4QU9yd203Z0pMWG43TWhZQzQyYTQxUnQ5UnE5V0cxeVU5VE5SdnZSWWRt?=
 =?utf-8?B?b3RNa2ZPMGR2QTFvcHlSRjRyM1FQdGJtWkVjL1hON01mNWVFaU1DSVNjcWlK?=
 =?utf-8?B?b3liLytoSnBMK3BIOEhLTmJzZHJKMDJOUlVKditGNFJiSVFzZ2dFRk1mVGRN?=
 =?utf-8?B?NTQyajUySHNJS2tqVlN6MFhYOWxnVjJ6YW5ySHo0b2xZeTYvR0dPQmFlMzNk?=
 =?utf-8?B?V1l6ek5RaW55TGZQU1VJdUtBSVFtdGVCd3lrRXF3dWplVmF5K2w5aHA2alUy?=
 =?utf-8?B?K3NFcUR0Qm9RQjl2SEpPbk82SHdzRUFLdEhHZnEwd2JjL2VPVTlxMWpsdTEv?=
 =?utf-8?B?OHZwaGNCd1JoaUt4MFliUFhZdzdjSDZ4MmtnWDA2RExIcUFpdlJmbDU3bnZl?=
 =?utf-8?B?QzEzelBQSklsb1hMdndJdjZjSlZ2NU5yT28rSHE4aDkwTjBES3VsYmk5Ymgr?=
 =?utf-8?B?WEp1YW5HRjZMY2kweEJVbkNXUFBpN1NhSTZka2ZxR3FCRHR1Z3ZLQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e73b496-7649-421e-96da-08df51ec5db2
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:52:53.9613
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AFBWVYd6J5P4uioEUuAMvAOmU81Lv9wXq6uH6qD9pan0iyHx41M8M4g0oUMllnaCvjwmtzbh8APLEkZUph09bA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF5D591B24D



On 12/2/2026 6:25 PM, Naveen N Rao (AMD) wrote:
> Since commit b03500f03ea0 ("KVM: SVM: Generate GA log IRQs only if the
> associated vCPUs is blocking"), running a VM with AVIC enabled and a
> passed-through (VFIO) device can result in unexpected host interrupts
> with kernel log messages such as:
>   No irq handler for 99.39
> 
> Or worse, the host hangs, or panics with:
>   Kernel panic - not syncing: Unexpected external interrupt 0x80
> 
> AMD IOMMU supports GAPPI mode (Guest APIC Physical Processor Interrupt)
> wherein device interrupts for vCPUs that are not running can result in
> host interrupts. More specifically, if IRTE[IsRun]=0 and
> IRTE[GALogIntr]=0, and if GAPPI mode is enabled, IOMMU sends a host
> interrupt to IRTE[destination] with vector number derived from the low
> byte of IRTE[GATag] (which KVM populates with the vCPU index).
> 
> Prior to the above commit, KVM never cleared IRTE[GALogIntr] and so 
> device interrupts for non-running vCPUs always resulted in a GALog 
> entry, with an optional GALog interrupt to the host. Since the above 
> commit, KVM clears IRTE[GALogIntr] if the vCPU is scheduled out without 
> blocking, which can trigger GAPPI interrupts if GAPPI mode is enabled.
> 
> GAPPI mode is controlled by GAPPIEn in the IOMMU Control register with a
> reset value of 0 and Linux never sets it. So, GAPPI mode is not enabled
> by default. However, enabling SEV-SNP in the BIOS sets GAPPIEn to 1
> resulting in GAPPI mode being enabled on boot.
> 
> Fix this by disabling GAPPI mode in iommu_disable(). Disabling GAPPI
> mode in kdump path is left for the series that enables GAPPI, since
> GAPPI is never otherwise left enabled by Linux kernel today.

I believe right way is to clear the control register during boot and enable the
individual features. That way OS knows/controls what it enabled. But this needs
larger rework and more testing.

Hence for now I have applied this fix. Thanks!

-Vasant

