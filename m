Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796364386;
	b=yGsKrbIUJM1skaF15u3MwPwmS6v4ho8eGpH3aVxGOct1LYetqXHsFcHwVqilf3mRfQY+
	 h5FGkIiiuyT1mghkBflG3JNjF1onfWEJ0M2jb/D30DfY7h20q+SUlUvnWF/5xYllDvxIt
	 kfNjiFgj7otID7jwwRYGlc1vwdOoTuuiBsOPacFuzBS7rrTWAJicSApZn6b8D6YJWVbij
	 4VcVxFT+I/+3CKQ7vP2LtCyvnv41EyMis35qTrsH9pKquGrav9XpWZByA++HRym7ica6W
	 T8PygUuu3op3EnxR5dlOceQKZvxC0iOYmwHhxk/5NjfdFUI7j6F/NUJW9HvCHHvHkgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364386;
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
	bh=7AJd1PI7Obr2w1DpLE8NAWhAKdv5IqibpJePjcv3hDA=;
	b=2AGAn3+kpOL/LyqmBzcy/cauANTj6djfHH30Vxuyka7lPko3snoT+7zIrL30DH6YRPpq
	 y2iS6yTwgpXlgLeSO9XYU6/DaIB6eyD0E+zZZAn2QKWozzPbVMuICML/XSOKJ4BOdjI7t
	 S0t+jYcFMwzHjEvH4BQKnQYElneMCGHGLLMcbKRs2Cpmco4dtGc+a55c3DPb/o+DrCUTV
	 4iE8K5hp1VoWlqwOU4hiAfZFWJUOxPiurmZ/VqS5Cp+QDb559rrzy0z4TBqg6VLDHFYVn
	 RVedRPhlRSVioOoBbBBeiTX+mj7z6xFKX/Rkn3nLuzCW1nBL9n1JWIRKAViewrmkQDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FLG0Ol8W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.60
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011060.outbound.protection.outlook.com [52.101.52.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267BA606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 06:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 267BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FLG0Ol8W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BESqDQfWhrlndypRCylC8a81Uu6xnyCYqWvy3U48zHdN9Av215O91P3RPe+p3+aMWMyYSWKxpPBLxoChgaBTpCEXx/Gkp4sDoKVUIw6zY5UqvqL/Ozc+9pkXZrxEz6G4OxtNWx+HZSxbSrIG0hC8lx8apshhT0omXokKtrYfj8WyNbQZK3ODfuIb3kyKyIV4OSJ53Z7YwOeAUZGIoNviRLeAduJ824Sz+K42ybdocrk368m+yUIbS+PTIQ9UxPeQHj9f7n4h6JDeMU/wivmPUiKGxsUEwc+qMCsSl/GVO6hTJsNXRVHp9hAaqjSFdsfnJl+8+k9hGRLXRUkfKeCiPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7AJd1PI7Obr2w1DpLE8NAWhAKdv5IqibpJePjcv3hDA=;
 b=vgkXagUNvi3391pgqlFmhody/lCTOcpk0o6FLkhNIpKPFvNjgkumwAdcUTVJasH9frrRo1hgzeKWc4pTFlA/uFwcBzaPJKcHaKETwEFpb+4cBln5dvB/iqxfiBps1HJvcVob57Bhccj79+qU3vL21Kp4VAup/DX7AHxdBOfi0zoqcZlXPE/3zxiboemW1yuv4jmYP+V8AphWpIo1NR9Kwutr9mC+O9a08hFuxBI/WJmRf/goENV0mJNC7Gf41hAiekUAzZgh23Ss7icEWDfMtLjGY5wqMYuo+kZAM4XqkB+mrTjZQfI8/+9ZdeWMnvG1jDOKBPZWzfg1+T+Ax+HeRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7AJd1PI7Obr2w1DpLE8NAWhAKdv5IqibpJePjcv3hDA=;
 b=FLG0Ol8WKdGQbsGn6M+Ltclz5lxqxItHfU1XN2ybLgJZMiY746ksXCtMXPINsIpL/H5JN5vKdj6Vadgz0fvX8TviJoLDuzqDpMArSxj1vt8yzSbbJhRjPkVsDDM2UXC9w2k3Fsjbn+EbkKZCGgi1Ze8Z+bNiGCIaO4bwCrDMl3k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by IA4PR12MB743615.namprd12.prod.outlook.com (2603:10b6:207:150::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 06:06:23 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 06:06:23 +0000
Message-ID: <a3b95f1f-bbf7-45dd-8c55-1d632dba391a@amd.com>
Date: Fri, 4 Dec 2026 11:36:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] iommu/amd: Fix GCR3 lifetime and PPR completion
To: iommu@lists.linux.dev, joro@8bytes.org
Cc: will@kernel.org, robin.murphy@arm.com, suravee.suthikulpanit@amd.com,
 jgg@nvidia.com
References: <20261127115447.209792-1-vasant.hegde@amd.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261127115447.209792-1-vasant.hegde@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0319.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::18) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|IA4PR12MB743615:EE_
X-MS-Office365-Filtering-Correlation-Id: d67358fc-f365-4e5f-5088-08df51ccb8e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	ZaffMrrBvtHJ+uz4GwfRCNXdkK6anuwwMLC8nPEPSFjH8JroIpxsnBbU9t2J34pOfGcXJ1bRNM3NyyiOP+sVbybHVDz1Z9hpgZnB1yfHhBjV35y1DrIZu/O4nl3E9QXtApoGUKejXcshS9SBspy84V2rpmiWRJkOD7U/Ql9pRcB6+2g8fvmu8S+Cd56VNhSI2QHNZNizAPV2L5k2ZA4Mmlsi/0QxlBIlNHpb8SjJGE9VbuRmYkuUuijHcw3+dN0RJ9h84t3LFYZvLCSd/suJX6vFFVSFB4gv6RyVp3CU9QFZ+CjIYlUYMaQVyF26yrplK3M+7Azn388XQpj2y2XxYyuvPhtS+bQ8o3VJYG6AXOfkBaYDRuDk3igvNlYDlzmgSwC8par8qaANHqujTlaC+pU/jEQ3F/M63JgGUtEGYcl2jKrtBJh44gDhN/glgqeON8mltSeGvhw+5y2uHr1wEm1o5ks+jMMPc04zFG9Bn8dU03C6y3hFA9FokVGY2jk5C7Z5UBnNCEE2IjbhtGDEcbs6/5J/ldE20cI44cjSi8ueD34QSolWieh7U8XB4mvmMhoMUq6I9daPFtiNC6UhC3BBUtKRRZ5iXrXs6Eh4YnFdwk3NswyrCkVYFHpx7r7eFLowTwFJEpUIkLs24g4O8tL3rGZmfEXtUw77rHkqjtE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SDA5Q1VHZzhzbHVmaDVoYWxWZUJ3QUdkV0FuWEJXeDJHb01zaEN4U3JlTldX?=
 =?utf-8?B?aXVaeUpPRzVzOXppcFBmTkxNT0hpbzhUOGhRZk1QSnpTYWR4QWlFR3hoTjNa?=
 =?utf-8?B?YjZFcGxMcldjZFArS1pqRVdUZjlFNEIrNHZNU2lQQkJsVUhnNzNLbDRkdmhX?=
 =?utf-8?B?eG9UL3ozUzFzb3FNUXV1akg5eGVNSk9SSHZyVnJHS1A5MTJVNjhERE5qQTli?=
 =?utf-8?B?Ykk2dzJuQVZnZkl1Vzc2OHpLTktwL2lOQWZsMXA5M2ZFUnNxZ0JUSU13ems1?=
 =?utf-8?B?ZTg4MXlQZFF1WjFJTjdKVmRLU0VQQzN5L3F6OElzOXJvcHRFZGtVR1E5T2Rk?=
 =?utf-8?B?NmxJVFI1N1RYMnBwM215MmZybHNZNTA0emNiQ0duZWQxd2xnZk1xQ2ptL1F1?=
 =?utf-8?B?UnhWcUFmeVdFV3lpSDBjWGxSRFpsd2Y1ZHRwR01WWHNUOEFaVW43VWw1elZj?=
 =?utf-8?B?M05mb2lqb3FhYm9xSG5KQW85OGs2MTNiQXUxSXYwSEIrblc1YnA0UGJmNjU3?=
 =?utf-8?B?ZE9pUmJvQ3EyM3BoZnZzV0ZRSHJia3hTVlRMUTVlMFdWQnZnMnh1ZmZZUnZn?=
 =?utf-8?B?dk54N0UwdXYyS3N6TlpoaHEvU2Y3ZHZ0RzZ2NEE4aHhLKzlad1laVDVGK3cz?=
 =?utf-8?B?WFN3cTcrS043TzE2SG9iamZNd1drL3h3K2N0TFJYdWNqMSt4aG9CdXZuSlhx?=
 =?utf-8?B?L1lSV2NoT29lQVBDVUxWa29hWUJJeWpqSWo0Mnh6eG5RUHNsbFk5MVA3R2FE?=
 =?utf-8?B?bFE1SXY3SFprSTM4SE5mb09SLzlrZzA4TWtCdXcra0w1SWlpVmtyeFFiYTl3?=
 =?utf-8?B?QTNOVWxtdWxGVDdZN2hQajcwa3lsR0VYaW5tbHViTkJ2NmljSEtlNFFDU0xP?=
 =?utf-8?B?VjBZZ09xNWNSL2Q4T2J3UmlIVThucWw0VEVZdTdZRWN4NzI5Vm5GN0piMmxh?=
 =?utf-8?B?eGpaNFVnUkRUazZkcUNkTVhBQ0hPUU5MaG9pcnJjTWhhMnlRaTZJSHJNT0Mw?=
 =?utf-8?B?L3J1Q1dHVFhmak1PMGI4N0Y1aG1DS00vR2pPczJzRTRJUWtpaEtrSjBQTytU?=
 =?utf-8?B?YXVOdEI3MlU4NUdoNlo2NGZvOUU4VXliT0ZkcGdHV0RmUUF5dktMMDFJaWwr?=
 =?utf-8?B?a3lsMEFZdG5DTzE3WXl0YjhxM1VncVBVNjRHaFJhQzVKM2NUcU50cFdGUVNT?=
 =?utf-8?B?SWwwN3p0YXYzVFVpRVpEL2ZLN0tkNzJVRUl4K2pCbU5ZcFg3Um1wN0hzWjVH?=
 =?utf-8?B?WWNYclN2ZXdrVFJ2QjV0ckppdXIwcSswYUNDOGJsVkg2VkNOcXNscWZVeUhx?=
 =?utf-8?B?ZDNWS3A3eXNYWDlZdWZLUG5VK3lVemhKdG1za3lBK2w0cnZ4aFZXeDZudnlD?=
 =?utf-8?B?Q2c5dmZNNVJxcWlIVHlWQzJIVnk3eUo4TGRUSDV3ZGd6enRQZ0NDbEFFNUd6?=
 =?utf-8?B?MVNaVENjUlhaT0Z0ZVVvbk9SVUNMcVdtNlN4WUJSVmpnaUZYSVpFYStKUTNH?=
 =?utf-8?B?K0pULzZ4QVRONmZEdEJ5Smd0SXZ6enJyTkljT2w5L1JUa3hCNVdsWkhsZm5O?=
 =?utf-8?B?UDR3OXByMVpaaG5ad0FkVXB3NjFNdXJZanAvK2dISi96My9KbGtXUzhBRGJ3?=
 =?utf-8?B?RG5ZK3NKVmo4a1FqR3FiSEpJUWxIRktteDE3Y2lieldsL1J4WjUzcXZtSDdE?=
 =?utf-8?B?RDRWMG80enhZbnorU2lYaEoyU29HR3VTaS9aeFZLV2NJSzlBOTBZa1ZNVmdN?=
 =?utf-8?B?T0pYaTNmYXR4aUVaMTZ4Y3BsTDY4N3hjTzQzQlg3cnE4aDR3MjAxSEwzUlR4?=
 =?utf-8?B?K2xaTDBBT1QwK0dFd3A0bnB2V1Y1V0NtYkJZd21ycFErTWM3NE5pMGI1UDBh?=
 =?utf-8?B?QituaHVnQ0JMRk5HSGozTlNrMlp4bEllOXAxMS9raFR2L3VmVkdtUmg3QnFB?=
 =?utf-8?B?RVNtc0Fnc21GU0UrUkM5Mi90eHFZdFhadHpxb1h5clZQTXg4TzhDOVRKeGli?=
 =?utf-8?B?TWNqL1JuOFNIbGpacEIxYkxsaDFBQVh0MGVyTlJWSUdqd1NBVVZHL3E0TUg0?=
 =?utf-8?B?cHdIWEVsdjBpMU15aHk3dW9XeHhkN3MwSzNYcGdPTXppdDR0cEJFUjhSVTFq?=
 =?utf-8?B?RFlGM0ZFeHRIU0Y5UHQ3d2ZCblVxYzN3WllTL2x0Zk80MDFxS2tESE5Uc1Aw?=
 =?utf-8?B?MmlyVWZuTnJWMW5lZmZ2RkJVamxKVE5sZ01MeGt2M3BmOUNxWm5wWUFnZDVN?=
 =?utf-8?B?aUFCUUo4L0Fkc3FqVXMxeERCazF1RlVzSFFENG1oZVY0QW1rMjE0WHBMNzlJ?=
 =?utf-8?B?NTlQVHVuZlByMjkybTJNT09kVVRhZVlzQzQwWSs5RTB3MWhnYkxlQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d67358fc-f365-4e5f-5088-08df51ccb8e0
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 06:06:23.0698
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SS5yG3MTz9tZvhbjKLmp2RbKo8bpvbNg/kfnRikcmw5danAHUlp9TiVeK9bm6Nmrld+pjwHGAaSDXNfLcGT1YQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB743615

On 11/27/2026 5:24 PM, Vasant Hegde wrote:
> This series fixes a number of issues in the SVA/PRI path. It does not
> address all of them: a follow-up series will move PASID/PRI enablement to
> the probe/release path and fix the remaining PRI issues.
> 
> Summary of changes:
> -------------------
> SVA teardown and page-request completion have several ordering bugs.
> The GCR3 table can be freed while PASIDs are still attached, and a
> PPR response can complete the wrong request or run after its attach
> handle is gone.
> 
> - amd_iommu_complete_ppr() takes the GN bit from the request.
>   Page-table mode does not cover passthrough, which also uses PASID.
> 
> - The GCR3 table stays allocated while PASIDs are attached, so the
>   blocked-domain attach during PCI reset does not free the root out
>   from under a later clear. A PASID-capable device allocates the
>   table at probe and frees it at release. A non-PASID v2 domain
>   still allocates it on attach and frees it on detach. The mm
>   release notifier only disables GCR3 entries and leaves the PASID
>   attachment for the core to remove. After reset, a blocking old
>   domain is programmed again as a fresh SVA attach. A failed
>   tracking allocation returns -ENOMEM.
> 
> - An aborted multi-page group is completed only on its last page.
>   Overflow discards partial groups whose last page never reached
>   the log. Detach drains the PPR log before the SVA attach handle
>   is freed, and before a device is removed from the IOPF queue.
>   The DTE is cleared first so the IOMMU stops logging new requests,
>   and PCI capabilities are disabled after those requests have been
>   answered.
> 

Applied.

-Vasant

