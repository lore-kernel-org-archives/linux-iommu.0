Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316952;
	b=ImMQLmgncbciXhDBUCk/LnMJvZVcYdxdp+9TItLYY47CItXiWkfrYVWCiR+1i3Ux88qa
	 /EXaKcE1t+hmRTH8UZC8hPS+XDf76IePc09i2JD0BhIlmcEqC9Fc2zFxvNuYxbxb17lg9
	 zvhucIQKcfBBccFsGYVpMIU97W0y/X6NibbuW6jJHvN9Efy6Gr4GIrF3xhtoE3DjNbQ/s
	 59hhWBgdDcQLh9b95OJM2e4TQ+ANKG4fhS4f0Bc8pbwzJ+JyzIvYrARzn0qFWliSxwR7U
	 eXQlp8c5UitQHvD43m7NPieC1QWPn1qoYinWQX7/W+NAfzhLgq+giAAb2DPovBgrVng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316952;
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
	bh=H18j8P6AzL4l6izvA1L2JFwRksq29WCyDXPBGO686e0=;
	b=QLXWuLbsndYdHQgOITyURSUfrb8GgiJuR3jlb4HCDKut7vmH2q8xaWee3fze81ZOsDBf
	 ltE1nFEQNljCM2qxm8UOwPu43ZY3onogdYqEZluHP7U8fO5Bt/agy4wxWRSDyEbsXFdKK
	 eImaI6nAmN3jQumbzGI8oLLufgMhfDwTuAtZB2FG4GQkrllMFCj9LSQU5kh1tjOdLG2Pn
	 ccvFgd6xdK8ErDywFLKe8atV9DlSO9rG9Gg/7gcarUJUDsHmiWFIrAjiisKg+OVs17P1a
	 KIpKDy40Xj6W+IfhcIo9H/mqYlvm7VSae0N6CwCB0Nb3ALUBReTLupZ7o4rvx4rruLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nIjaOzoF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.36
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013036.outbound.protection.outlook.com [40.93.196.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECEE606A322
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 16:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ECEE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nIjaOzoF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CT13Fqb7SlcsZi06iKOk8yqdQwY/HgzvCh+Hj43ohOBlpVvwenrGcaxb65IdAc9+PQEe9LShlUKLdstH9OYx1yk9/wmejyaL6TQAPq5e9FCdgoh7kiBI6A4T7bk65XtwXL85FqO5jSRpu0LTGiHHGri3EWs+T0gm+NpI8u7hPEF05vPJQmBDg5VRDoox8x4zojBJaCDAXQJVke7xUnVksILkEF83h+l34omE4Y5juz7jFEaulidmjZGH9hMV84B0hR8J9ZSgtWR90gmdDXtnI5xtkOPNrFNITATNtesUXs2UO/LqWsgSFKvdJY9JUKXwl6lEq1OSUXtQs2F0U+mPcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H18j8P6AzL4l6izvA1L2JFwRksq29WCyDXPBGO686e0=;
 b=ntduANbDOdJ6VxvkE8xvGdUdPCslMMTJ4oxHRrchDUWqxNqrDBIMbwPy1w8Lx4jO1zgsjacIant9hQwA6e1UiwheKgcH3QidNlO6u9KOmZ74IZIbwGQhuLHLAeQZs7owFNQxuz3mQqdxRirRjjZFFGYnASmZ20G7OBlGEWWp8P0u6qJDavG3vhhMyr6qWUx8oqosLQIzQjREki/P7KOkLp4Uuksa6T5bSMYLfiOJwjtDWDiMuCivbBxGPDQguM3w2482u/+Vt7gboTwpsRkaNRI043B+yquqXqsPmA7WrPGBiTOw5DAWBvfwnA0RdXiDS9In/D6Nkql6ZfNb1fCzJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H18j8P6AzL4l6izvA1L2JFwRksq29WCyDXPBGO686e0=;
 b=nIjaOzoFM+vAT5l++PXYdf8wyB7HHAMJnzsJDi4dMrFhCa3zkpVa+EYa40+V0kMWhvQ2gR2TK7sZrCWlmvYRU4Y85Wx9OKGEl9Lm1geLIxgybDlR3hMjRmkywaxNGfLUDxj517yz6YbV2PUnogC44rTfZVMeLOvsK0BCLoXRy9Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by SN7PR12MB6861.namprd12.prod.outlook.com (2603:10b6:806:266::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Thu, 3 Dec 2026
 16:55:43 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 16:55:42 +0000
Message-ID: <0febc9d9-9b72-4d90-a06f-f5760cf0ed13@amd.com>
Date: Thu, 3 Dec 2026 22:25:37 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 RESEND 0/3] iommu/amd: Lock the device table by
 DeviceID
To: iommu@lists.linux.dev, joro@8bytes.org
Cc: will@kernel.org, robin.murphy@arm.com, suravee.suthikulpanit@amd.com
References: <20261127113934.209373-1-vasant.hegde@amd.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261127113934.209373-1-vasant.hegde@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0081.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::13) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|SN7PR12MB6861:EE_
X-MS-Office365-Filtering-Correlation-Id: cf4e87d0-9e8d-4883-e905-08df515e4462
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|10067099003|261026121527099003|261028144727099003|56012099006|261022105027099003|261026140227099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	2nyKfpXBwb/36HGeWCamQHrRa3UO62rM7ojmV5nAYqTpHYDNAETK9t+yBMEnOAHiX5EMkvoJlzEyPWCD4uvrRwXyOdsaeVAHjXfnh3iKDXZsiYWN91FwljY+5/qF2Nq8GQPD8la/gm2J4dUKPBoxf/RRbFlQvO4kfywz9nuTCtGC4QQCbFAFBqZcFfKu3IxfCfmZRKGKPnZiHnsVesChNrNVjBrpWedonL8Y3+VHffFJrZoZK2NXKMwGZdZx9DpHkdmiJN1/GsjihLUVlpgwaI7d/tCeX1XQbVkehlotftkPfuOgS8wiTxHobztC7VjbYSjNb6iF6lWgvH/qIucL2KnAiRTqh6qXxNTxbMGExadwp2kB00sD+msVwMxioI0tIatAvTQKy6+Dc27//YaS6kBM9gVFvuw1qLKh8iLTf9hbJl4+L1HLNPLi6LfUmO/hqy9XrMk9YF+z3rv2rXdzNUfu2BKIhnGYAfA9mKE/MtmWCCwfENX0n/G5/r+agUL0iCtUC3U6J/vgoDXSkw4i0uY0FjHpr3T434c8UriX/BrXgv42bCtyrY41BypDZGMOpf4aOdX+EWWKSUdfBMxlPvT6owLao465mw7BXioukloMw+B5HnWR20roZ+GmM28IR2I4eZm8vj1MupCKE4nQHf0ZoEUmnObk2TOuf3obY2o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(10067099003)(261026121527099003)(261028144727099003)(56012099006)(261022105027099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cU5nWjdqSXBXdy9KUzhod2x3RFVqdWRqVnhhUE5zOWZ4ZlNIT2lyVUR2VWMw?=
 =?utf-8?B?a1NUWEpwNldMVEk0N3h3dUtrTFc1bzd3NG1wMG9CdmxsSG5Qc3BxM3RHc1Bm?=
 =?utf-8?B?RjJIM2p1S2tLdU1vKzlpRGFpWVc4Zm41SG16cEdOK2Z6THRLRUQyTkJ2MTM3?=
 =?utf-8?B?RUxHYlJ6ZGJGQTFyTjRNZTNKV1d2Ujc3T09oM2JGWkVJMWhiRzBaczk5NGJQ?=
 =?utf-8?B?ZkVXV1VwK2gxUm51QVFDMFh1Yi9BY3phK0FaUVAzMGJ3TG02M0Fwc2NpK0JS?=
 =?utf-8?B?cVlIdytOb0xGVzdQMytCNzZIeEVTV3FtajRzeDBtOXcyTEU3ZzZpcytJeXZO?=
 =?utf-8?B?alNTTHFJay9ZUlYwdUtsRjBwQmtiNHhWTkh5bFVGNldLSjFRMzJMenhzUWpm?=
 =?utf-8?B?R2x4NnJwWFh2aWFmc2s0aTdNaGt0YWdlaElKSE9WeFY1cmZkTFZBYUYxenBi?=
 =?utf-8?B?VHcwckVYZldNRk9MQ1BORHNtTk1lWDVtRzQzVnUyV1NqWk9zNWtJZFJaWE1E?=
 =?utf-8?B?MTAwNXJlN1NseGJ0VVVLUldTUXkzQ1A3ZEw1R1RZLzB3NDZJY294cWVMcnF4?=
 =?utf-8?B?QTJab3BJQ1dWSmM4LzB2UDMvM3ljYk0xb1VuRG1kbkFOdUN4clhxTGlnYUwx?=
 =?utf-8?B?N0FJZUFYQVNuNnczZlBGOWlBeTBTaSsxUUFFTVVtT05CdGQ1V2lwQjljaFpv?=
 =?utf-8?B?bWpXQzVUQk5xS3dVS211dXc1OUxzV0F5N0FiMHN0VWdEeDMwRzIrS0xwdThx?=
 =?utf-8?B?YTBtYTI5Q2FCY2R1UUEzOU9CRjJ6a0N3MG1pcFBUb21UMFhzQmw3RzRCZ2Zh?=
 =?utf-8?B?Wk5PQk5kMEwvdDFuVXRjWVMrbzRQNDdhbTd3YVJRMFVlb1RGWUtEOGZWbW5u?=
 =?utf-8?B?SE15NTNuTFp0cmpBdUpyd2c2QWZ2Qnd2S0hLRGtCZDlDYkpNUkZzYkZiVEIy?=
 =?utf-8?B?S1hCY0VHRGswMXQ1VmlUSkRRblR1RkRFWnNkNWt5cHR4STgzc0MvdWpFUzMz?=
 =?utf-8?B?NW45VzQ3S2JHazcyWDBCeVF6OU1TUzE2eUxHRzFRTVQxTE5CNVp2cWM5blVK?=
 =?utf-8?B?VXk4SXQwZ2VyUzlrNEJRYnAxcHdBc3VnWVBnTldjTnRUVHhJRnA3YXYxSkZP?=
 =?utf-8?B?cUhEa2tBeWJHVnJGZWUyc0QzVnlzL3JRbTVtcDJRS0VlZjA4d2daeFV1RGlv?=
 =?utf-8?B?TFZ5WjY4c2sra25sMzFJdTA2ZXFkTEhpN1dWQnB2VEduZUlxajUxYkNzSTZ5?=
 =?utf-8?B?Sk5wR3hpajFnd1NDaEdaaFdlK1NPbERMQkR3MzA4MlMxQnNZOEtHVTRjV3kv?=
 =?utf-8?B?MzZVVUd3aFgvYUgvOFMwSkxkaWNnRSs1K1BKOXp0YUJoM3EveWxqMG9rSng3?=
 =?utf-8?B?cUNnMy82SHk3RXBtODJ4WER1NVpJVnU1eDNXQmVpMmpJOUNSM2xQMXhlbEk3?=
 =?utf-8?B?RlZFakZleFB1RWpxMGdwcTA3M29nVlJZMk94MEpJZjBjRzRiRGY4VUQwYnBp?=
 =?utf-8?B?cnVEWWFMUGMxekJBTGpKUGZEczYvZUMyL053czY4N1graC9ES3hTMjJnK1BT?=
 =?utf-8?B?ak5UQWxlV0Q5STcvSUQ2QzJJb1V6WUN6MUZiNGRZZVB5bTQ4TVUwR3pqMVlE?=
 =?utf-8?B?cys2UWpEQnJMV0YrUTlvVXg1ekdjNmFWRks0UWpVUFEwdDloVDJHRzRPSlh1?=
 =?utf-8?B?QXB0cERSVFYxYWJlSldFTGx5ZzhKS3JaMTlZbnNFN05nczFKM2JwbENoT2JS?=
 =?utf-8?B?U0dCL00xY05OcFhxL3FzeDlyTmV1bk1YbHluaVNBa09LOW1VWktpVUI2c0gx?=
 =?utf-8?B?REU2RG80THVxbWZ2ZGs0U0JxeDJ4RVgvaERqVWdtWGdZSDJHWHNzL24yMkJZ?=
 =?utf-8?B?T25tMTJMaXZSTVVqUFZFMndNVElVMGwwK201djFxdmkvblFEZFhvdVFmSW9q?=
 =?utf-8?B?NTI3RkNLTVgya2tJTWRjWkJTMUoyQWNZa09WUWhJcVBWOVQ0SHczeVZKaVhN?=
 =?utf-8?B?aWFwMjNidEFaTFB3UDhYT2pITHdjaElFaEthKzdaS3Z4SzdlZXYzbXZCdG5O?=
 =?utf-8?B?OTRzaC9OL2FIM1kvSDJxNTM1OFhrRDBud1N0dHRVcXVybkppOVl5YnM4RCtG?=
 =?utf-8?B?c2QyT0UzZlhIUG92MTlMOG5oT3FyU3RJNi91TUlvYUZpaWg4NVZBRFFxR3hH?=
 =?utf-8?B?T1hWdWJSaFJUYjEzMVh6S2FOZXVoU2p0eXp0R2JJNVRrdmhGazZDdWxWVEVH?=
 =?utf-8?B?akU1OGYyUDQ5Z0gyd2NsOEphU0Y0UnpmNHBPWEZucERvM09ock92eEpCaGJM?=
 =?utf-8?B?MlNnem05dWVveERTRTBJZDhLTHB0cU1URXYvazhkbkltNmZCU3ZvUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf4e87d0-9e8d-4883-e905-08df515e4462
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:55:42.7997
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gaSzafBoMlg0vv3jyibNxRra414v2lFAmkR+P6lG7ZjnKZN++g2Qx5KtjZ5DDlsjxLEhIYQPeV5LIZmGCwIu8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6861

On 11/27/2026 5:09 PM, Vasant Hegde wrote:
> The device table is indexed by DeviceID, but the lock that protects a
> write lives in iommu_dev_data. A DTE can therefore be updated with no
> lock when no dev_data exists. set_dte_irq_entry() skips the lock when
> search_dev_data() returns NULL, and clone_alias() allocates a dev_data
> for an alias DeviceID only so that it has a lock to take. That alias
> object is never attached to a domain and never freed.
> 
> Move dte_lock to the PCI segment so every writer takes the same lock.
> Address each slot by DeviceID instead of by a dev_data pointer, and
> drop the alias allocation. A DTE update is not a fast path, so one
> lock per segment is enough.
> 
> Full series including other cleanup is available at:
>   https://github.com/AMDESE/linux-iommu/tree/iommu_code_audit_7.4_v2

Applied.

-Vasant

