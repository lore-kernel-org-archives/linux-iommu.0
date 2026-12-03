Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317089;
	b=d2MLXbhlfosG1ydc7n2mCjknob9unAnBynADd5L5VTAzf4u260avfL9Y4mG5HI4yXzuB
	 auLCCBdYfmvcNlOs+62TLUSbrvo8XF4ROuZBHr2NPmPOE4TVVks0EXUawRhGM5wLtD8wf
	 bl0gC0YgKPlO2mUMkAZvjuZTKWC97Q12Q+kAv2/1mKgBn5Oyk08ce0Slopay1Yr2GhqSy
	 97jLRXRUtPwRfgkQt1pUe27X35LEK621ttDurC1TOWsZu7iW6lZS8zRZwmjwLglmZo+wA
	 WBBG/x04Nw4mmsS7w6VY5dP2zvFni6kddyF92iX2BfEhWEJN3BPCQsLsbA3kduIppOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317089;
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
	bh=Inexg8p2T9/QHDdNlhrdjcuAEXcKQeYpwLWe0tzR3/M=;
	b=f8Hpq4wsi9ILlNSisyt/OmwxaxzFW9LeUiL58ShMlHHaY8ifUhBOJ71Oy38VVaa2q5y+
	 7xs+65mVtg0Dj45cSna23mTwBmAEt/SShZGi8aaFaIAvXmOy4fmZiXfbjKJywv9BXEdz6
	 FqAb+qs/eLuQHHsBZUwMk69O/EoybWYqirImlPfGS2TR/WcCcS3CFIvmxIHVyGdk0+j5G
	 jHlCxNOKi1gAy4F4oQRlTi/8PpqJKykQSqwKJL7dZRNICmF2mVrPxly4jWmYtH/tOlQrw
	 1NegrR3k0jfZNfSqWhkpdCzJhGHguCj+6jriyt3QiqB7PtMlEYCEQuLQSmJEndoZGDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="ny7M/Uuo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.57
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012057.outbound.protection.outlook.com [40.107.200.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0C0606A322
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 16:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ny7M/Uuo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dRFGzMNDhLxAli6bxESprbvpmSpZNIcw12UAV1aZMP82WQcEdm5Y9xFz5pG7nZWEHRLK0ppFPJMeC658H1v77ttEeiyjgu0LI6fi5BmFFhahs2m/7xsWZkSQeMmNsAt1r4Zm9UM/iyLxPYR7dP0ilCyBcSucwGLi4NVM6GxjFM/6mQmw1Xr0kV+Bs5nfG6hfveFI86ubGA4UJurW2t2mRnQmO1jXSqeILDjneL+Fw20y2OdbCWiDapjtarGxAmu0Y7y6DZj16OX9J66cbJVsPVjk5SayiNxgLCdxfm++hCW9PeIL/nfKE8+bQa+sPVr8jTFfy4d0J8qaJ4JNy7HcKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Inexg8p2T9/QHDdNlhrdjcuAEXcKQeYpwLWe0tzR3/M=;
 b=tXgD9SHJAiDWLfdW+8h5xvW2ncEtR7eFFgfQ6F2J8TSWRSeQDqkTQJUfA+r02fZ4tS647fI4t9QzTTavJYOWvBWhsvmYeBjcsv2YorgYbBOljCjTmTnbEFnjjjd5Ii6J2KiBcnzlVAYPZeN1sTJy2D2vS1SG3wfFG3jwCdRmwjEWJAI+Ib/WMLpVPZ7bSddfIm4NiRQiQcGQkj3k/EyC3M8K7ajIgV6NfruK1K9oqWCPu8XPGIyILi8eN3iSdKgRtBvvUdxVLK5eQt41z/yRn7MLJ8tyNBnZw2T7wBR3QBy679eoTkPHQ5VJ47Eni+wLBr7didZhhCXN/MuKy8tfiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Inexg8p2T9/QHDdNlhrdjcuAEXcKQeYpwLWe0tzR3/M=;
 b=ny7M/UuoRZnPaoZHBybGaGWY5whkt8KyJLON9VA2lXCLTFfNFnnHTDpMueI4Gby1fCIkJVJdAiBWTHA50ZrGXQjBeHkGVxJtASAHIKyZ46CKCVOVmLvMecK0/8HMOwMXROkYDbjPiclmrfXKfbo+s9HGLVclq16OZWRa2EGnRcU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by CH1PPF6D0742E7B.namprd12.prod.outlook.com (2603:10b6:61f:fc00::613) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Thu, 3 Dec
 2026 16:58:06 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 16:58:05 +0000
Message-ID: <74af2748-e871-4b7d-8ab9-714494539c84@amd.com>
Date: Thu, 3 Dec 2026 22:28:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] iommu/amd: Various fixes to interrupt handler code
 path
To: iommu@lists.linux.dev, joro@8bytes.org
Cc: will@kernel.org, robin.murphy@arm.com, suravee.suthikulpanit@amd.com
References: <20261127113424.209190-1-vasant.hegde@amd.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261127113424.209190-1-vasant.hegde@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0275.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f2::13) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|CH1PPF6D0742E7B:EE_
X-MS-Office365-Filtering-Correlation-Id: ba55946b-3709-4644-65aa-08df515e99b3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261009221227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	R223G+pEThU4fhKUcngY3CD4H0RQ8ToSh+PKQyyvWwG86KQ6wtuQdmqvQ2n/AWI37CaM5drjfwUnIEyPUMe4ILsepwRE0vS5Hf0mnMrynqakK9yZpcsA0vSeDQ6gN17RApDRWJgTy4MfB6TNrqwJi94W31v7UhyZM+QZeir67J+83BcSjywo1XbYABc45jqKSVZIiPfx8IH7r3N49OhruxYcEDnXlvhe4zK152pmKvT9Lfeqy1NU+o3OdJ61rsE4jXTIhSAZg/DHPLLbbLxwZQE7cPsVki/Pf8agW/NqC6GIsjuTHQNUf7JQ0OsQwUdv8UTlXJx3rGlcTT1iIoKRs8lfcmxUZiDjTIfClO7NC1gddDDRmn77ODESfuOWfEvTZYATZ6F1LZOcfFoTI3txYrhlye04ScCFlhZvTdgTWprP24ncSouTmJZohMN1Krw9tLsVKZoQpYoSg0lZ6BfQ6Ql9IC8D36U8ktbyNaAv7UHlQY6IuCpAI1avBsvCZijec5zxYYv7mEpeG1eOlSsU5XqJteuf83+IMBFnfXSQEeEUYGlAkAxf7N0QsJYXm/WkH6ddsSvbOgTKz2gs3RNR2SdH3esHp8OqejQXXlG+gKmBfhAuNn+fvbRrwi0nf1j/
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?akpvOXdoczUxSE5iNDVjNUlyaWpHbnpsTVZQUEd6d1V6TmQrT1QxZ1ZuQ3lo?=
 =?utf-8?B?YjQvT1dkREEzdlhtSXc3VzA3cDRWL3YwaHdBNkQzcTlpdWpMNjd0NlNKem56?=
 =?utf-8?B?Z0xpdFBtREtFMHZSV2dweWhIWkgzR3J3TXBoZTFmN25hOFA3UWVteTJidzlR?=
 =?utf-8?B?UGRnRlR6YmVtRndJOVJHWlRFMklkVUlrZ1lQKzR6d0xodDVMQStVYW94ZkNO?=
 =?utf-8?B?a0hMZ1liYk9hY0tsTEpSbTVJU0hHbmR4cHM2c0FOUTNUVjhJV1REKzdSQUUr?=
 =?utf-8?B?a25lR0EwR3VkYkwramhOeFVRYklUdm1UNUZ1bWJzTTh3cExHajFsWnNOR3F5?=
 =?utf-8?B?ZmU3dTNIa0htZE5qZ25hWFR5dDJEQWxmcURSQU94N29jMVJWaytuNzVXdGdH?=
 =?utf-8?B?T2R2QWFaRUlJZEwxQWtQTU92dVFRRVFlblorQkVSR29LazUyZnBsSERLSW01?=
 =?utf-8?B?TGlaR1ZmKzVoelM4ZDZBc1BBRnZtK1ErZHlVL05aeWZJWmhWcjNMVUhYY0Iw?=
 =?utf-8?B?TzM3enM3TlZWdkhJUjEwVU5Ld1V5dGxVd1l3eWFwSzBqVWF5QkpMZ09ZNXcr?=
 =?utf-8?B?ZzhhTWZNWnBsZHZhdklKcUllSWlIUlhyT3E0VUFkT3A0dUErSXczaE0wYTdz?=
 =?utf-8?B?OG5ITkR5QzFlMGE5SktOVkYyYS9qaWdqQUVLVTErNkRKRk1PNFlZeVFoTmkz?=
 =?utf-8?B?M0RMMTh4OGNrbjB0TnBqOFJ1Zis1bjY2RjR5WWR6cjdHV3B4eVBlYVhlVGdY?=
 =?utf-8?B?NUJJdjZVaUNlT3FpdHVOeitNRUl2cERJOFh2TUhwbDJKQTdpOXk4MHd4WUV6?=
 =?utf-8?B?aVU0ZEpHY1V2d2U3LzMrYTR4QXhCdjlUNEpRQjBrbEZqTlQwTjdkb1Ixcm5t?=
 =?utf-8?B?bXZ2b01MRUR2c3ZKSmlsS0JOWXprTlVlclU4elIwYXYrNjAzWjNIWVJIQzlM?=
 =?utf-8?B?d01qU1JrcUpmWWExVjJKZ0ExNGJlMnpwby90Q1I0cHdLc25JNS9kMUtIT3d1?=
 =?utf-8?B?c0FTb3diS3M5bEdMVUZjeFN4TEJKa25xMmxOQXRTWWZ2N2gwTkZPdnBuVG50?=
 =?utf-8?B?cmZmbHJwQ29wb1J5NXV1Sk90WFVubFRweVBiLzZmUjRBa3V0WmFUaGpuTXBn?=
 =?utf-8?B?cXhFeTc1Wk5XcUJqYUFvQXlybUFHd2R5UVNQMjRWa1RTV2xZL3E4SEVZUDJO?=
 =?utf-8?B?L3d5enIzamxtK2JDaDNXeXpObzVMcnozTkFPU1l2VUxCM1UvTWh3WHoyeGFj?=
 =?utf-8?B?OThtUzFxREljRVI1ekErRDgzdWJrWTl6S1RWM0ZJT05zMjZwTEhEVWNkdndn?=
 =?utf-8?B?M0V6M0R5MEdIZ0VrNWVZbzR2V0dpQURZS0lxL0RzbXBBVklHTTk5citGUlNB?=
 =?utf-8?B?ckRwbE56cjZiL09Ddnp3Mk42b1FrQy9LSDhKcWlscUpTaTRRWC9vaVVjOFBY?=
 =?utf-8?B?UFdCM252ZDdoZDcrN1dHMGcwM2xteU9rRjlQcEpjM2tLSlo3Z2tUaWg2UXhK?=
 =?utf-8?B?ZHVMQWdxZFBEQ1ZkcmVpckU1MGFieHZYUTdCd3laek9BMmhsR0pCR2lMdTZD?=
 =?utf-8?B?YkE5ZGlwOHAwTTE1Uk50L2Jkd3F3Vk1SbUg3U09tTGUyUis5MVBxWE84Wk81?=
 =?utf-8?B?RlVMQkY3cVovQ1ZrdXFzOUxKWnc0VmdraGQ5L09PK05sdmtxRWVoQldsQVdl?=
 =?utf-8?B?bmF4dWFsM2xub0JXZWFYQ2FmQ2JSdko1eVNWTkFSbi9jL2xXZFdCRmxXblUz?=
 =?utf-8?B?MWg4b3UrbGd2TFhWTXpWRWg3OThnd2NnVUdHb2hZVFgvSm5XU3Q1OHppem05?=
 =?utf-8?B?Zi9WanVEcVlvMXh0cHpoVjBKT2V5ODg4eFpnNmdnaGdxTHlCK2JRM3VuWXNU?=
 =?utf-8?B?R0txOEtCanU0UUtnQytLWDZWZlpodG0vSDNqa3g0RmtPL1hFZmZaWkp4UE8v?=
 =?utf-8?B?aEZlejBuL21qWW1VK0dFTDV0VmxnZURQKzF2TGVXSFhFNHBmdWJNTmdGbXJX?=
 =?utf-8?B?Nkk2VjMzbWJSQnZzNGowcUhyNERsMkxuNVhtM1NyOTJUbEZnM1EzMjY3TXVT?=
 =?utf-8?B?cUNmZHZmbnNIT3Z4VzloZFZZOXNsNlhXNkZFKy9xYWNOZFAxclVydW5XK3JK?=
 =?utf-8?B?TCt1amRjYWlTckRQRmFxMGVJNVJHaTNWUGRLS3FSYklyZkJqOStWU3FMN25C?=
 =?utf-8?B?TEZPVktlaFdYenpDVWk5T3d0TmtQYnRwenlZaFpiRXdOSlJ6VXBQSjMvdlJW?=
 =?utf-8?B?YStpZXp0NEZza1ZESkRMOG1oMmkyM3g5N3MweGdrd1JUU0xNZy9qbE9oNEQ0?=
 =?utf-8?B?Yy8vS0RmWGVjaG5aQmhQSFJwdHNZU0xPUjkxeVJtcWZleXA3WFJwZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba55946b-3709-4644-65aa-08df515e99b3
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:58:05.9174
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XJDP+P9BGAoAVytfciA6M+5s5ZJVXa5gO7adC7abBx/UDDDsRAO4TRn5oQHw6C95wq0KIqPYIIUKwUfDNDJCVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PPF6D0742E7B

On 11/27/2026 5:04 PM, Vasant Hegde wrote:
> Two of the handlers race their teardown. amd_iommu_report_page_fault()
> reads dev_data->domain with no lock, while detach_device() clears and
> frees that domain under dev_data->mutex. The GA log notifier is loaded
> twice outside an RCU read-side section, so synchronize_rcu() on
> unregister does not cover the call.
> 
> The I/O page-fault case also returns before the event slot is zeroed,
> so the entry is decoded again. Print the raw event before decoding it,
> so fields the decoder does not know about stay visible.
> 
> Full series including other cleanup is available at :
>   https://github.com/AMDESE/linux-iommu/tree/iommu_code_audit_7.4_v2
> 
> This series is made with the help of AI (Cursor).
> 
> Changes since v1:
>   - Droped "iommu/amd: Call the GA log notifier inside an RCU read section"
>     as we have similar patch from Li.
>   - Rebased on top of v7.4-rc3.
> 
> V1: https://lore.kernel.org/linux-iommu/20261105041603.399016-1-vasant.hegde@amd.com/

Applied.

-Vasant

