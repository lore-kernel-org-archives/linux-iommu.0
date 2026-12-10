Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796934445;
	b=FHRcMTYL31lKtldVEcjWp1dEuXCR5g0yUwFh+2mvnIKt0GRjnDfFfm+gCvKwP8zzenxu
	 zbBTB98/aoxOTonTnMaG62By4Lp4OUpFKAC51naXkxHiSvRomBTBcSBJ5o8Y+U5dJRKqP
	 YLWk1+/1OoTPNXZFXAFZ4hhwTQaI2VwA+M677CG5dhGENsGSP9i9d9MO8TVNH6p6hxSHa
	 gRF12zK4ZyZsifxLJgsO8AYCUHnmhfoQ+FbWYbzxWSKD74BV0I3/1Nofx90tM0YXQUPNm
	 AvbgG5kAgcei+RKxOX1vOpdRNN0eLVTIP3bL8qQipw3QoDaMdqp6Kf1WgLB4fQ8xK4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934445;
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
	bh=boSnbJ/iryK82UGuzWEqdarrpRm4bnWs5dlC30a2Z/E=;
	b=l0dIO4HZJUqQaitEg3RC6sjYPhQJMtBdBb3ICoJirSO+sTUj+Hw0+6rD0XC1dbseQJ3G
	 oldbsKMI4UPn3ehXlyX820Fg/Vf0h9l8rUkFiR/pLmmlrG0DAqeo/CuJpmdVYppW1I+nS
	 tC9iSb0VVMqDQSNBdOeCYXwIB8P0ATioBRpnBUpJOkwZ80Df33UsE+V5AnighoYU5DFGc
	 /bPPCo/6Kxp2g4F287CPkyIn7l9zq6s4EtvOUcCG0RYcWPATVK9LIqD8K9IUYVtU1OD5d
	 aNsZjLercwxpeUxMkl2rv34JZWIWa3EA7oBA/kUPixFzsEOreTOYd6mJNyCXftSecoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=r3jk0w7z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.4
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010004.outbound.protection.outlook.com [52.101.46.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BD9606A325
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 20:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BD9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=r3jk0w7z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NHiaOBFAtRBQDQqrNYhtIaoYBpvgXG5vnBO3es4f/SXHjkgajppEt2/RLW//GlfiGb6G1n6uX37Lku1cZEroym5C5OIzUfoZ8YfGKxV3LHk5l2jLUUG2DQdkwx7nsvQqUG6O3IuZRw8PL8OGFnljbSQxg5t9Gn0AZGwYBWlflRwYoTzt+E/Ni71X3+QPdka0Rhch5vmNUWD3H1dURKqIbv0hR766HGdLRQyIPkH52qnjOfEFlCN0WaZE7ka97QvcIyumm1oFQRaC8vGAfp92aCUNujApeO1FdQeUPm9gsxPsuqBPkcYARsPvwtNnQ7QkxcGTVIBWFZPnCkl/R+co7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=boSnbJ/iryK82UGuzWEqdarrpRm4bnWs5dlC30a2Z/E=;
 b=tr7Xb9oDc96haLicmJ7M7sdXjV7oC8arLjTooRhyuUiP4nawRhE4AuG9VH/X4Z17j7stbM5p6pLcqfaLVq82dwrX2TCcUHUH0J76a81QIGB03pB31KuyXSASyORtQbcIzCwsLLjpyTSJ9ILjpTG0OnwsQ91HAzJimxXf+E3Ncu/5U9Bdwnl6+sIwtwhTChwor+MBqrBFMeJggjUR6VmAtifKeVSim9z0/uw851EQ95UCVeu9Egk74xebj5QoSkPIvxWVlJbytbfskbxsOb7L1yFIoztPVAsABO3+qwwvxDy5Kqk1K9lSFQMnVIVxXFTVM3ADF35FSyb5e+UNkIdzjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=boSnbJ/iryK82UGuzWEqdarrpRm4bnWs5dlC30a2Z/E=;
 b=r3jk0w7zbGIXQAPCDiX65aNcO9CSdE0eM1lgqM9aqZ7HWzi2wMi9xZHmMOSBzewA5izixSKvj29mmQhiwpHm+hhfSItSXWDqHbPPnnKBKrhXWbsK55b443ktSGV9B1FHzcMmifHZ22A85IzS1wN01MKoVUmQKuBqSIqjUYWHIzM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 DS7PR12MB9476.namprd12.prod.outlook.com (2603:10b6:8:250::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Thu, 10 Dec 2026 20:27:20 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:27:17 +0000
Message-ID: <67e325c1-6df4-406f-95ec-a522d990e807@amd.com>
Date: Thu, 10 Dec 2026 14:27:15 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/amd: Keep PerfOpt off while an iGPU is assigned
Content-Language: en-US
To: Chris Mason <mason@kernel.org>
Cc: Joerg Roedel <joro@8bytes.org>, Vasant Hegde <vasant.hegde@amd.com>,
 iommu@lists.linux.dev, Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, linux-kernel@vger.kernel.org
References: <20261210190452.31717-1-mason@kernel.org>
 <63e39c22-8bdf-4923-8dac-0bb6833456b9@amd.com>
 <1796933048.1.46616.0@kernel.org>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <1796933048.1.46616.0@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR03CA0028.namprd03.prod.outlook.com
 (2603:10b6:610:59::38) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|DS7PR12MB9476:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d8e137e-bb5e-4cf6-97e9-08df56fbfbdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|4143699003|11063799006|6133799003|18002099003|22082099003|261102123227099003|56012099006|261026121527099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	VwskapAQ1o8p+Cc99FgxS6Uqg9PPzD7y+Z9rxcEsUxw0DFrQo9Rpk80FtDQh4VJ0C31PdTHQwJNEIQXcGHMh6DUwodS91iWqrYi/EuQkJoV8gFIcHOyENkvvni/S3eWucW3TIyvWzZDlCqVu8X+Mikfa5tVxE+BMPfhkY680Pu4WGZSZFNN1xvDHcpFwsN/lk1DoiR2IVPi29RV2shfGvdevn5LmzGSUoI3zkg16kcRhulcBNYFOFKJu4CfkuPILKJaDUquMuvz0yvwJRq+KTh8Z8G7mxouxpoTzQnaPmBJh0ucAMVF/NV7gCOzuO8VbxNvjN0rSKqLcqPBGpJv/2j0LsT/WVua/IvHJRPINnUi79SfhYJVGL4MUgigs90ct9AZoyWEiTgDDViBnv9xDt3oNxRb07z/KZpzzZGU9FEg90xFfFd9AIQD59jFdIRBaPlewvkef5u8KIpaK3TPfubKynm7ANV/7pKObT1VsKSZoLa0QYrBwDCls6F3hDHzTv6ToP8JoFeQ5eNVWVrmUDng7ibaM3IrfHiOM7gFfnN/eJXJ1gF0S0LHq5whgDBlLbaY6VjnWQF59L1UPG9vR5gbVlC6v+p3yt23bpapUhNpGRTXOLUc70WAuUSy9gHIRUBwsZhDjHhzEeu/pkYqoxF46gabZ3zxXENbIqcFdMBs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R0FrM2ZOY2dFN0ZrL0liZGsrZGpyc3NzMlFuMHo4RjNBMG9DSkthczB4aFJC?=
 =?utf-8?B?dDIxbmYzWnJKbjY2TW5TdDZHNEFtbEFCWGpkeXhCUGpTRTg2emhsSDU3VVlx?=
 =?utf-8?B?L2pCQnJUdHFqMFQzRVFMSkxBVkVzbUpBSjduMi9uZzhGTXhGb3cyOTJkRjFo?=
 =?utf-8?B?dmNnbUg3Q1BoMmRRU1ZTSW1hQm4xaldiMHVhZ2Nwc0FFaDN2VTIySER1cS9E?=
 =?utf-8?B?SUlmelArZnVvSjVRaUp0dFJTaTUyK01nUTRoN1Z1VW1LMzlCbnhwODhIelBp?=
 =?utf-8?B?aFhsTmFRSDRKYlNjTFF6ZVh1Q1EyK0UwZXYyVGswcWNIdzZZSC82UXduV1JV?=
 =?utf-8?B?RDc5dVFYUVlzc09BMWFnOVNDaXJzaytIWkgrRkxiQS9kanhObm1MTEwyZ3A1?=
 =?utf-8?B?SnhwYVh4eGxINC85UklndHBlQUkwckNablBRWUtBeEdXRTJpZ09MeEpUQ1Vw?=
 =?utf-8?B?OVJxVmVZSWFEZ1IvTUR4WHFDbmVrN0djNEU5RFB0MDJiNEY5RFBtU2JZaXJm?=
 =?utf-8?B?QXFraVRNMm5nY05NL3o5WFhseUtVbW1vSGFmbVY1eHJXbzdCN1hjRHJtOXNr?=
 =?utf-8?B?c1hQek9WYWpwQWsrQkZaeU5kU3ErRXZHU2xLQjVhVFByQ2FzL1c2RWI1b2ZC?=
 =?utf-8?B?L3VYNVowVk5IM2xVN3hNYUNsVEdFZUt1ejdUdXNEeGR3Zy9yWHVxSGJBL21h?=
 =?utf-8?B?b0tQNUwrTFRCbkNYT1VNUFJMMzJYOG9hMEVBODZiRFZKTndsY0tCTUNQeXJQ?=
 =?utf-8?B?TVcrVk9wQkRZT1g4V01mQ1BOSEVlbVRVTGNmSjAvT3RnN2RxK25HMVdkZEVH?=
 =?utf-8?B?cEVmdGVpK041M2IxNHJXL2laY0dPUFp0UklnN2ZCMitJaEw2bVBDTVN5cEFh?=
 =?utf-8?B?RnRoSUp5dkZDamFhNC9rUFJFenNRTHU3ekxUd1hLQjBXZGdlUXV6SG4yUUYr?=
 =?utf-8?B?Z2I5T3R3T1YzZkRhdTJQckdoNXlhSDIrYVZsNDFxK3FIRXFwbUxDTFlJZjJG?=
 =?utf-8?B?QjQxR1BlQi9hY3lDN3k5ZmJqSWtEQ3AxK2Z3T2dYSFVSS1RSeHU0QllPNjVx?=
 =?utf-8?B?VlQ0SEExQTZKRXNQVlNVaHRFeHBOamF5ekRaK2xkYVFvNmVMVG95bDBrUCts?=
 =?utf-8?B?dkxHRzVLZ25hQ09UQjZCTDhRd0JKNHJZNVZoU0Ezc2d4OG1RaE1VYUNRckdH?=
 =?utf-8?B?dW0vclNnK3JvRW9vb2poSVZjUVhrZUdEUVFoZ2NuRWdLK1I5dkdwVWNGZ1ky?=
 =?utf-8?B?ekJCb2ZOTFgrM09pYjh4azZKdnplaDZYNnpPcEY4QjY3Zk9wVjgza2FDRHZR?=
 =?utf-8?B?cDlUaE1GMWdYRytORHptdVNSSVFIb0pyczExaTNvRThxVGVpZVIvMThuZkZD?=
 =?utf-8?B?VEV1NGNqUDAwbTdsMFBIemF5UWtDdTQ2aUl2eXJlZjk2NnI0UFhSWVg4aWty?=
 =?utf-8?B?MGw5UGFQdTdZVlFXWWo1Ukg3bWJxbmF6NFR1aXFZQWFrSk1Ncis5ZGhuN1BR?=
 =?utf-8?B?OGxSbG1iSUVQL2lvWWRuVmFieTVlUDAxNjRBYWZDa1JQMEZQTVlqbnpjR1gv?=
 =?utf-8?B?Qkx0MXp4NnhDbnhDVGdtdkJqbEpQUEtGZDVnM3AvdWlnTi9yVi9GVWtTNmRh?=
 =?utf-8?B?M0NjNE1uTXNUTUR2U3k5OWdNeURvT3pDeWtFb2RZUDN4eDRLVTVNWE9FWHBv?=
 =?utf-8?B?Q3dMM1BYK2lCdmY3NjdXdnNTTnhFYUpNdkxXN3NSeEdZSnFqaFhrcGZzWDNX?=
 =?utf-8?B?eTNYWTJMdXhKWjlCazNXZ0NMcjh6OGd0MGRkWlYrTnlkWmdNLy9wTStmQjU4?=
 =?utf-8?B?cVFUc0h0am9kMGNyRktPUm1iYS9Takk2bkozbE40NFR1VzBYcGRKME5jUnFQ?=
 =?utf-8?B?ODhxS1JTU3BqYzJ0MmJDTms0aFB0Nzhyc2ZhaFdEWEVQeDQ2TDQrL1BzT2ZK?=
 =?utf-8?B?YVJCR0xNQmd5bVlqTFlRNUlDM1ZqVk92UFZKZ0kxN0R6WUE2OTkraFJLM2Rs?=
 =?utf-8?B?RzhVU1hyRFA5NFlWK2RlNGFsY0cyWnV0M1JMcTRTbG1zTG9rRTg4MTVLc0VI?=
 =?utf-8?B?N05GcW12VHZKZDEwYmd4NXEyc2FhM2E5SUR0aTRXSTVhakxJVjUyN1BQd1d2?=
 =?utf-8?B?UmUvVldzZ0VIZC9OOTRqQ3NHbG9hQXFtYkczRXlCRWcyK0N6b0JOVFNxNTh4?=
 =?utf-8?B?ajZEWjdKV1JjOHl6azFqUTYvaG03OEQwcnNYVEVUcHliUWNsRSt4K0tXVGhv?=
 =?utf-8?B?WVZQejVRbDZXN0J4TGlNVG9kVm5ESG9vSGNMMGd0a0RMa2JVMVVvcEhGdkx6?=
 =?utf-8?Q?d6+yUma8oshHEhXPx5?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d8e137e-bb5e-4cf6-97e9-08df56fbfbdd
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:27:17.5614
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: is30GwU76OSHOWWf7x2TrrNVi9OAZGZo+kf2/yG3oKJzgDlOreVpuhbx0daTa6KVu7BpWt2t3kvYdBCNzrkTMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB9476



On 12/10/26 14:25, Chris Mason wrote:
> On Thu, Dec 10, 2026, at 2:43 PM, Mario Limonciello wrote:
>>> +static bool is_apu_gpu(struct pci_dev *pdev)
>>> +{
>>> +	switch (pdev->device) {
>>> +	case 0x3000 ... 0x743f:
>>> +	case 0x9400 ... 0x95ff:
>>
>> Where did this range come from?  Even if it's true today (I'm not sure),
>> I would worry it might not be true in the future.
> 
> It's from the PCI ID tables in radeon and amdgpu, but your ROM BAR
> check is better.
> 
> The bots couldn't find a real card without a ROM BAR, but the
> FirePro S7150 does have virtual functions (1002:692f), and a VF has no
> ROM BAR?  It looks like this would cover them in your patch:
> 
> -	if (gpu_has_rom_bar(pdev))
> +	if (pdev->is_virtfn || gpu_has_rom_bar(pdev))
>   		return false;
> 
> That's untested, but hopefully it makes sense.
> 
> -chris

That's perfect.  Would you mind just sending it as a follow up to my patch?
