Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742735;
	b=FCFx/kRh4aWkku71ot6lVVdxx3lAyPOzHTczc+iSS9/1cCQurN6HCXKpoQ0dXSZZUlTG
	 9negXl9TW4SSbR8JndKunKcCNjxlIs7CjtPpDJ/vzEJLnAppvdLJ32tDM7LQ3F8OSZkS/
	 K4rzwKJorzXKijpSkBVO9vkcWYemCpBX8cQxO9H2mwx3NvD4Pg7lYcRZuJUXDqS59Q0MK
	 ipBB9+1Ima2owsI7+Sk4q0p2zw5P+QStiS+n47Xe8ADXriTtUx5BfSIDisE8bQCC+O1gq
	 81QvfEKMlXXHDvuZa2Cz/7HAqOabVdQtZbK1DWzaNCi4AfwOkrBfMlPgSR2DcrI/+zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742735;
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
	bh=SgLjDxZW1PgAGLv6+zjAwggX6PpXZxIrH/BLU4r4Nu4=;
	b=K6byPbhi5CKUtqoYxRTzuLx1Kxi+MQUCimTIEY3AKrHCPcNqoBsEb4avywAQAjSQMWJK
	 4a0gcN6ioSzXB7inFOjC9vCfdiMbBLHyPMxsvLYjK6Ir8mycjebmosDqNxPr5nQzSJ2M2
	 78B13wYzLcTdf8m++JNkQW/BK175e/kqZ2pOEDW+Pt19unyuscMFwztEfHd2MYkHDmkV/
	 OTam2NlnQv1aKOKbkpNdT6HJlHCCjdsVKsB8qKJwrr2+1SEx9fo4XJVsAzwL1dVm1e0ND
	 9CxkyCJG890tn+BrFpipqX+IkaokDLNzbCseoqWoSB7+hxw+gbmTj3hSIcQkXGxJP7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XKC4ODEM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.57
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013057.outbound.protection.outlook.com [40.107.201.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14927606A33A
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 15:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14927606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XKC4ODEM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TG1uiAW4/i6/ciIkAvAtWrVUWQH7WIAKUtdYmobZmEXXMokqDxQ2m+Le2wvo4IYAkv6/EMj0HhFALG32WWJ+GoGUIfI8WvyYxu3pmD51LppMdhLPGC3+KUiOiZeSIe+Jpca8idW8YXfxLD58UWQyMVPjWJpU5HJgOVj163JBWvoOSo5+WH+KHgiUFqA+Fa5Xt2bWymVlIHNplRvWURnWy9//cgFXElYqwmNkkIN3rwHqB6DIkG1aXIUC2tGiV+I1pB6xcMlcYRMSyo82XnM48xR5ExBZqdkEJ9iyyXyFSO4niBF6LgRc4Jk0qY/LAW3cvNZWAV311DiZ+7IOWCdQ0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SgLjDxZW1PgAGLv6+zjAwggX6PpXZxIrH/BLU4r4Nu4=;
 b=yMpObpQbvL4dtHghuRhJjOp24aLc3jcX8b4cOmHGnIk3NsV7DxjNTse6eGrHNBcXSp7m+OPdR8bDj2h8hGryZuVL+6gnG1ezk9BiDZ0Qbsvm4Yumk0wbssM1MmvqFud+BfsJOSFTdfrbkXwythZybTbTEFsWvdyOCk7m3BtuxtySxrJ3XYT9yzNXSQcEdCn2MBHwM1jhkpFQY8SwKNw78lXNc1B5N0wfV04sRi6puvhP7UDQEpkzmoN7Hw0B98yFcgBYu+K0aAVfX4ukfNkDaoVJN91sQtK4Uhu4Kf91sG09uWaMrMObWNLzK7QCxER7tK9mmz+pC88LwDyYwL8ETA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SgLjDxZW1PgAGLv6+zjAwggX6PpXZxIrH/BLU4r4Nu4=;
 b=XKC4ODEMD+8RACbuDy2A4SIls4H7UTpzjI5RKrlfGz018XQB9JwpUjWVqfdCCqCI40D+mu3DvxS8Dc77Fzm8/RVDWXYT3w8otywQai83chA+/eOZgp4GLu+2NUJVXyt69i+8+6ob1xnNk+7G68tj1iqQhz+q0jKDL1Ab43buXDg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by MW4PR12MB6682.namprd12.prod.outlook.com (2603:10b6:303:1e3::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 15:12:09 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:12:09 +0000
Message-ID: <01c71166-898e-4402-ab95-7e9f02e1ab99@amd.com>
Date: Tue, 8 Dec 2026 20:42:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] iommu/amd: Fix the level-1 table leak and the page
 accounting of GCR3 tables
To: Guixin Liu <kanie@linux.alibaba.com>, Joerg Roedel <joro@8bytes.org>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev
References: <20261208093603.488200-1-kanie@linux.alibaba.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261208093603.488200-1-kanie@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0196.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b2::16) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|MW4PR12MB6682:EE_
X-MS-Office365-Filtering-Correlation-Id: d4c5c4a3-75e1-488a-c548-08df553da0ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|11063799006|22082099003|18002099003|10067099003|56012099006|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	aiNqYKi7OaD0rTb648YwSdmlq/8mzpe0QBg40j/AFF7c4ZN+sem9xiJDp5lwtxN0FxR08iquIhyz0gFaUN2NfXqBgn9yKC+mA6e6LCtjAKkUyzm/jN1JinadqcIbbc16GB/y0JhyWZkS4eYbdl/+9YEcDAOuMuYmu/ye/OpXkMMWwpPI8tKdSniZocsqvp9moImgMk31TD5pW12uPVPJF5FIoDbkc/zxM4A9a7hQht5cRTSrT2+6gpVr9q9XBFUA5SgFwJq6WlvaHMLJO5SDgcIAF4ouVEiGXj7s7bGLFjLWmkyiX+BHJ8ISXMrR71AovMxC2J5ZhGJsKeSiw/L8qUsnfBez2PI6nFp+G1cFHDSgEjuy/Ns3DzWmY2uFx9v3BwU5d7jH4Vj/2N/wJqFwhuGJVV82Qun3/g2dtx8BX/U3QbRaMt22DPhXssmTijW72mDUeQf3MRi4ZJmvz52GV2+c5TqM+sXZVVSN+Hc9gdHh64MEptrVFStflfpqwFgh8XT5yNJWoub71G9K2ry47UpFBWQ9GdTj/EmfupzvKcg3J3+lHvQENTNNpOvQ+xyzhXyZ2yUo/UDtjCs2yDsMl3vIwRiVQR6tj+ao0CeNDr3sbVtmjIYg+hyLGwx6CvqLD5ybZKtLeg7H+bvuYMuUrIy95AGxOfQVBMBv67FyMm8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZC9NRTBtc290YkVwRm5vdTNaL29lTzBaSkVseHkxTVd1YkdOcHRORWRoMkdm?=
 =?utf-8?B?SE9PSE16cHdFRURrWXdGNjE0RDB6ODlTck1mdTJmRlBmRlhxVEtqWk4zemQz?=
 =?utf-8?B?eHd0RjBwWERsNEtJNUhkSC9NUmd0SG5XdXdxeFVEcDVaOGJhcHZ3YzVzTEpp?=
 =?utf-8?B?WUpyT0w0NXFvY3pHYmM1RlcwYXZ1YnJsSzVkWlJHeU1nMFNQZmlRTjh3RUlR?=
 =?utf-8?B?MzMwUCtZMnhaL0V5dW9mUzBkdDYvUlYzaEhtUzlkaFM5Z3FBM1REa1hPd2V4?=
 =?utf-8?B?NUZwVnlOSnVFbTJWUWROQkVxODFTOVZLek0veko3Y3dZRGxVUzByY1NuSCs2?=
 =?utf-8?B?SG5rY0J1UFFzSjlCS2JBT3kzZXdTZEZ3LzFjYm5IY3RnVUNCczBDa2V3dmxJ?=
 =?utf-8?B?d1Erc2dmZ0pYRnNveUhPUkdtVitLQmtubnpzZjgwc0pBbzBEYWtRQ3l4Mldy?=
 =?utf-8?B?cGoxS1NrbVVLTXBNeWhmK2ZlQ1Brc2dUKzFhbXM4RS9TdFMvZTVKRk1MN1c5?=
 =?utf-8?B?V3ByU3dOZFBxdEJ1NFpIMlQyRFJ0ODZvRVVuV0lnQmRlY2c5T2Qya0pheUVI?=
 =?utf-8?B?c05RVnpUM1dHelFtSXd3TW5rTUo5QWN2TjRRV1pOV1pXMVpSVWNGSFkyS080?=
 =?utf-8?B?VHpwTENydmdVS2JyeURRQ1hCcU01QlpFQVJ2Z2NOZGtYZWFCRktqS3h2QTZ3?=
 =?utf-8?B?eFNWRWo4dUZzN0wxdm85NklDRTVETSt6bXlVV3YyaWlGc2NBOG1Bd0VCa3l1?=
 =?utf-8?B?RXN5Q21pcnFuSlBTdllZY3dHR0xkc3NiTVVFSktPQXl5bXFoQW1nbm5DYmpU?=
 =?utf-8?B?MStqakl1OTRwUGo5bjBrTm5EdGVMbGlPZVRoaWhTWkZPNUI0MDE4ajgyc0wy?=
 =?utf-8?B?cTlRbHhQS1NDZE5OYmRDcjYyVnpXUHozNGVERzA1NWozTGRwS29UeEVveGRr?=
 =?utf-8?B?RCsyblpJVnhYYXN4V3FTamhBbWwyWTdoQ0xhbDdNM2wya29tMk1tOXltaldI?=
 =?utf-8?B?T2NyWG1FVzU2SGdCYTZkdGVIRi9aWjBjWnprYjJGMzFLcmU1RUlNUUN1Y0VS?=
 =?utf-8?B?L3JlU0FVMXlEUC9MUlYyT29ncFJ4RFdScXFzTHFiemp5eUVYcjR2NkVYSjZ2?=
 =?utf-8?B?bHdWYlV0UTRhakNpem00dm9TWk1HYkIyeVA2ZXZDOHg5cWFZMjAvV2VqZWJQ?=
 =?utf-8?B?NFNjV0Vyd3RNMDRPRUFOMk9YQ1RudmNZYWJ2aG9YR08rWHBQdGhXVmQzMFZX?=
 =?utf-8?B?aVBya0hxeko3RXluaC8xcWJEbXZiYk5OTnVRNmFRcy9JckJyWG1GdGpMMTJh?=
 =?utf-8?B?THZ6S1YvVmhxT1UrME1tSkhKRENscFBtaU41VW95UWVta2RTMndUdWl6Y1Ba?=
 =?utf-8?B?UllzbTZuZXhMSWdBRFRtRUo4TWFJbnVoUE9TdXcwSWluVi8xOW5yOXFpSUs4?=
 =?utf-8?B?UEtsRDlEV1RjTmlLMkdBczhrWENUUE5xbTJzWlJWYVo2dVVaS0hWdlpWMTBS?=
 =?utf-8?B?WVVhalZ5SEZtRVJ1N2I4SDZNNW95S1RUSEUxRWJjN3o2OW1UcndoblR4MU9R?=
 =?utf-8?B?ZHhZeGsyWHkxTmU2L1RLUXZjWjAxRG9MVko5M2NOUWpoZXRnL2xzQldpNE5D?=
 =?utf-8?B?RHVQWVhLendVSE5nanpybVhCL28zSTZFUUxSQ3p5SUVPQ2dTQlBvRWZyNmNq?=
 =?utf-8?B?RWp1MkZtQnRGRUdhWk1yckVjeExVVzRVNm9hcHRWUUFDQVJBZXl5d3Ayd0NY?=
 =?utf-8?B?eUFORUFXUDZsQU9paW9iZ29ydlRPNlpSQ05KekRyNWtkbit3RUJ3V0dBZ1Ny?=
 =?utf-8?B?NHY5REc0ZTgxTXpWTFlUOGcrQ0lzaFNONm9FSlRkQVhDazZ1RmlRemJlZExL?=
 =?utf-8?B?N3p2SXpGelNNMWxMR1ZnMkV6QWdmK1hReWZBaHB0VDZDZTRLeGZyTzRXQ25s?=
 =?utf-8?B?M2gvS3F5czJEczFVL0lLZUJYbk53YnRTMU1kQk5GbE8ya0ZvUzQ5cUZmWko2?=
 =?utf-8?B?a2pWVlUvT1RrR2pGUXdMVHlCWEt5OXUwS0oxeGZ2Zy8zM1BYeTBmdkFZTDJP?=
 =?utf-8?B?aWxQY1ZHemZlL3Nnbk03SjZwOThkZXdKeFJnb1lGYTZwQ3JueGQ0Ri9EYzRl?=
 =?utf-8?B?ZldXS2tMYTRydm92cWpuQTNXYjFtUlBKa0crbFFwNFJXRVJCdUUwbFdNZU5N?=
 =?utf-8?B?L2tUbysySDBJbGpuZTc2R1FMcjNLcU1aVVFIN00rcU5VVEhsQThuL3lLR0FY?=
 =?utf-8?B?dm9DVWlRU2lyb0NBc0RKajQ4U21DTHh2MEtqdU9nM2pMNnhMUGFaUitmMU9W?=
 =?utf-8?Q?F6dQ+ce1Yqmned77Xt?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4c5c4a3-75e1-488a-c548-08df553da0ef
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:12:09.6558
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0hh4fzQntSb3/Ujy3nksGTPkYhjavEStfRy2DHr8vpY+VRh0VJkzKj46XkkJ5k3j6lTVWC8nHUlg4WAwIHpg8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB6682

Hi Guixin,


On 12/8/2026 3:06 PM, Guixin Liu wrote:
> The GCR3 table of a device that supports more than 2^18 PASIDs has three
> levels, and the lower two are allocated on demand. Tearing such a table
> down goes wrong in two places. The level-1 tables are never freed, so
> each detach leaks 4 KiB for every level-1 table that had been allocated.
> The lower levels are also allocated with get_zeroed_page() and freed with
> iommu_free_pages(), which drops them from nr_iommu_pages although they
> were never added to it.

Thanks for the series. I have already fixed these two issues and queued patches
for next merge window.

-Vasant

