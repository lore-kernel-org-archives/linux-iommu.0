Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=40.107.201.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796930910;
	b=LkFmctifIaeh+sfkXvt9Cd9j7VQ3bFCNNSTQPQDeNW/EahaJOaotlz1uumeWUaUh3l0H
	 Y93FHD7IEkDQ6d0c/NbIkhBsvnpSfWemkW6GIepmP3i3ztUuniUjaZ4zrc5dhQZ9FPfh7
	 fOl4dVdrqI3chwa0Jp8Nz6FqGvNrvVGALqh+j8gei69U2XFDxZ/+UI904plaV9Ke0cIrL
	 M7ph2LndCLhW2ClBGpl0l6wyXn11t+5cq/L9jgD4KfowRMwdZ7RIKR7tjCeYPY8I/7dbH
	 OphJ0lJ1kRLliGdiDgSt0cLmDHjgmsfcof2QJWeRLwYm5E13Uuf4MlMRtf8ukRP8ntw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930910;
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
	bh=TdOpM/fHkoShbPcOwE8bVBQilzDt7qziRRwW5ksBbBU=;
	b=fxRc7VtMN0euJeBjTu9+jrkfM5dY5FP4PgRtwGz1qoD+SF6BWJfRBXm6TtA9o0wtu5zI
	 kotYKOWPWgwJU76Cfxp/dCvmLa/5/gaOq8ZfKhiFCizfwmcr60960L4v2CBuMuRUXgnmd
	 hGPJKupy0mhEiJro/dCMF4vlcXQEypXUDHZYqLNVwngLfiQUX+J6cw8nqHb0TUGlW5x55
	 0GK5uNNE+CGTIhwKxbr13zKbqw7Rwh8x0RCy7q9flVesJmUouAVxkzKBaY/EJzbNjXiSU
	 h8959X9cw38vPzMtiRpMj6wBDLdA6vFgN2N9c9GLS/EZWe0GWC6LQve/+J6YJiBv6Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="UG4/m1wV";
	arc=fail smtp.remote-ip=40.107.201.13
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013013.outbound.protection.outlook.com [40.107.201.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D16B606A327
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 19:28:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D16B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UG4/m1wV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sjwSU1Mej6e8MIyMgkRiZkNQfTCG8FvhdQkLASnUKYZQ1m5BR6iJ9IlpDsE/6SynfjJggT9vIdCEokvaR6veBWwOPeyXGcdLY1ciU6htqtziIlH4fmF2uSrVKDfYJNNuQoKNvXMtmNn8NfFoY5PwWmzewpxAPcnFAz6PAyMMkULlCeklfWeozMnfdZMiDUXzvgQcwN/At1bI27xIgYvVW2Ehaq0wP/6OGb8iyGW4JxHfPUEDySIi7VsX9cxAKqhcVJnHO3v2uw3szU/nlfYQjZzRygAbUfS1vqWQof3Dj85mTvLJcF4sV4tJYaNeupaBD8Zj1zlGk5chPcY+YLHALw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TdOpM/fHkoShbPcOwE8bVBQilzDt7qziRRwW5ksBbBU=;
 b=lI0Ya8C/PfBrfK1mM+SJQn0m2q25RlVxezhAdWurtt0DbfGVRvvGNp8OblMxdAHCRQZ+VzsjXTPTdhR7/pKmABa4UfMKszXod45QcRe2dgb3jbVT9QE9W9SLtBN4KTJnMHzh/Fx/iFIK3JeRIVuxiGnaP6Tgi51HzyLH9wnna18kMGPbJ+DFyROkrUu5VEX/2gro6EfI34htZiHbKVFFl6uowpYYAS/twzz3Rh1xrfoWLVRTyOdjZ2Tx5x65QSp/2B0HiTyai5xMNv6VTK8HlEM6CXTrMq7Pindvla99AcXF+TZe1RzYJHZM/CjFOg/3dtax6vJEB9eiOt6GPs1+6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TdOpM/fHkoShbPcOwE8bVBQilzDt7qziRRwW5ksBbBU=;
 b=UG4/m1wVaaWC92mNzPW0yUMtIoxyF6NVQPydaoc4mZdWuC9syTrvWINbSsPdKaYSL+gdSkY7V2W8+Fg0vjmcTqSzwEEaCyCsrQWX5YJvav+ak1Ph5Hq0ucefEl53A5mPOel4ON+bujhLg/6b7mTuTUSv4Kav8uagWrqN95+lmwo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 MN0PR12MB6150.namprd12.prod.outlook.com (2603:10b6:208:3c6::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 19:28:27 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:28:26 +0000
Message-ID: <e67be908-bf8f-4a01-a9ea-77a03e0dcfda@amd.com>
Date: Thu, 10 Dec 2026 13:28:24 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/amd: Keep PerfOpt off while an iGPU is assigned
Content-Language: en-US
To: Jason Gunthorpe <jgg@ziepe.ca>, Chris Mason <mason@kernel.org>
Cc: Joerg Roedel <joro@8bytes.org>, Vasant Hegde <vasant.hegde@amd.com>,
 iommu@lists.linux.dev, Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 linux-kernel@vger.kernel.org
References: <20261210190452.31717-1-mason@kernel.org>
 <20261210192636.GB2497031@ziepe.ca>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261210192636.GB2497031@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR04CA0068.namprd04.prod.outlook.com
 (2603:10b6:610:74::13) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f8f0c1be-063a-48c2-8064-08df56f3c35d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|22082099003|18002099003|56012099006|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cMGfef25VK0mYkt6uF2EI6Pklt9ScgjuyJfV59+/HMxkvD8vA3u6ay9XQ1XEu/Su2kIBHqTYZBeCwPxIehkw6ZuDuzYAR7dv5EDzAESw/gO4ylbpdXpIDsoDstRD5Ccnn9x3FRj0sQHQbJDXYVbq5W5FDSH1Wy1KwQn8KF6qycQi2n0Asm8qsSrf/kMjhRkYS3CsB5mN6sDNL9oQ8+KYqn0z6Y9zb1XjLSHE0x9sw6lDtSbgPDjNoM/zcTO5FsW1Lx0Eh9z73T5lVyL67FKVQGPb7GWHzW4NivS2HYOaeOh8Fv1FJ1ZBe1hgSYbECDnsV77XixVwOnn/wgUjwS0aFq63ZKkBLZ/rXnhkro1SV9GkPKr0TqCaSK1Ik4WtYQVJbc3QENzHoJcrwKhsc+mj47cjzLpG9o4lNAvmQB4GqclkmhNVw4OaPfCcjma+UVgSQyUyEy6fZH8k5B4AxTxFnjtP25lPMw6z7U9WOCem83Dt4N6pjvk9/eHFyLXsC1/ZFGi+Cpt7mwfdpq1ST3WEFxKwHOp2+s9pPwoqOCckHgiS+o4MNTZwTeavvTiVRMQ06m/KWnnDtNlNd0bPzrhMUvaLJOheNYVBLIXolliew2yhPzAAoH99bg1edioKwWQIxqFaR6GO0bfeHVdECf/rFCNaxhjhX21pEfLZ4PxXmE0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WUk1UHVXd3F4dnY2LzlRbUN1TDcrQ055OHVrNFlTMUFXa3lLd3VtQ0tDSkVz?=
 =?utf-8?B?dTh5RC83cjZPRHpVR0xTVU9PQXg0UEF1NVhMd0Q3YUZDWTJwcGgyb0RZaHNH?=
 =?utf-8?B?T1pPMGV5ZVdxdXlkd3VCempuVGNkNVNQNkF3NTRZYUdab0ViMEc1bkFUV3Fl?=
 =?utf-8?B?WTdxWWt4TVJ5Z01PWVdETmhMajhTckdnSTArbEE5dlQrWURrdzB5S1IvS09a?=
 =?utf-8?B?a091L0V6OWpINzZyQzJWVmZmUUtJSjRHMVQzRU4rdEdmdFJkRTBoenR1KzY5?=
 =?utf-8?B?ZDB0ZmJVNXBweEVYdFlObzh3TnJKbTF5QU4yaHNnNTFwWmdIZEFXOWpIVGlk?=
 =?utf-8?B?WG15Sjk3YXQ0clp0djlmQS9FOXMyeUxhMlJLZUdrbXpOeThsRnFtVVh6WE9F?=
 =?utf-8?B?NUdzbCt0YjZabnJERkVJaTFOdkdRU2xTcjBFVGVGMnBCYnJpdTdWcFV3RVR5?=
 =?utf-8?B?U2NSOHBhby8rd3EyRHV4WEJhRGxSUGNiSTY2eVF3V3I3VytmUmdYVmV0Q2o2?=
 =?utf-8?B?N2sxSWdrQ3BZNGxyMk1UNnJxNjdMZ29FUWJjSENCaFRFa1psR2pmMmwvS1ky?=
 =?utf-8?B?dTZjRmtuTFFkZjRya3ZLS2l5V0c2VkRnZVNIOGg0U2Iwd3hNOVlZTTU4ZXFx?=
 =?utf-8?B?VS9uVWc4N0J5YTZXUTlUaXg5Zis5ZFk3VGpIRlRBSjY0Z2NzOVd5QUJZWFVH?=
 =?utf-8?B?UzRoaVR3VnNUN1RUVXRsTEdUdEh6eWMvRVROOEZVVlVkUDROcXJ1VVpwNGsx?=
 =?utf-8?B?dUJwc2hldVQ5QVR5TElYOUZ1Nm9LbDMrMzZmcVRqSTlTTWRSTlBLTXk3UUdv?=
 =?utf-8?B?bms4VHpOWlF6eXZzc2lJdEhBb0E1aVJxMG9KTThrZmw1Zy9ic0dOcDZaM21I?=
 =?utf-8?B?VVY5S01oVEp2MWhKUG9qVWI4QjZWNWxDV00rNFNpTW5OdHZZdTNFRXhwcE1V?=
 =?utf-8?B?czZUek5YZFVKK3dDM1NwRzNJL3dDenNEN1NNOGdkWHlPRkU1ZUFGRDB4Zmgv?=
 =?utf-8?B?ZkhwUTZWVmdscllPRDB5QTRiSy95VHFGTUVha1VvQ296NldrekhaS25rTHFL?=
 =?utf-8?B?MkVxT2JLK2F1SlYvM0tjNXpjaGxNYk45bGdoSHQ1VDZHUzhsVXhQTDFGNzQ2?=
 =?utf-8?B?Z2pja21BYTlFTjk4NnFmRXkwM3pFdzJsQVlRQ1hLYktyc3ZYa1MySFNhcmw4?=
 =?utf-8?B?dDgxdjJGbU5XRVdOdGNjYmx1L0hSMVRUdUdYMkJUZkk4V25NMGY3VFMycFdx?=
 =?utf-8?B?b253bnRpSndUbWNNdGJob0JwdUFSNXh1eWZMYzVjWm5mTzUybTJsSVBNUFhP?=
 =?utf-8?B?aWdpc2pRTHc1L2pYWEN2UTJrVHQrb2E1WW5NWEp3TDE4dDhBQVE3MWxJQktK?=
 =?utf-8?B?SmhnZHhhejZOUVh3ZTUwOExSV2pYd2E1UGpqdlZmaHo4K2JoQzBkZWNwTndV?=
 =?utf-8?B?dWFjeE9KeFhVWnRMUnMwOHBFYnIwaEpkMk43d2JBVUw5YWJ4ajV5dy9HUkxI?=
 =?utf-8?B?SDdHNUhKOUVMUW5IYklGckJ3RCtNTDh0Mjh5Y2JsYlU0ZFFnckJCQ3BDemJN?=
 =?utf-8?B?OExHZGx1Zi9WVEszbHBTTVp0WGtJbGtDZTREREtRcExXZW5yM2RmajBVWVUx?=
 =?utf-8?B?Y0RmVGdoU0gxZ0lPUmxzRkxqVitNTGk0VWMxenpnd0lnQjVjWGZMaWZVMFVD?=
 =?utf-8?B?M0lVaEtueWxia2x5Yit6Qkp3ZUZ4T0t5Yk9nOXVsQkQrY3RDV2pxSnFNRmxW?=
 =?utf-8?B?RDdKMVVyY2FXY1dmTXdhVDNNNDROZDRySUlpbE5rcVR4VGlpa29WK2JRMjRP?=
 =?utf-8?B?a0UrUTJKSTFnU3h1QWNrSkV3TE80d08veXdPOC9TbGlVNW9uVDVUenpBeFlZ?=
 =?utf-8?B?NVFPdk0xOVM1bWs1RmxIRFc4eHlla0MwemdocDh5dll2K0ViTzRMTDBPbFB5?=
 =?utf-8?B?blBpclhIYXUzang2RHVwYWgyVEcveVA3MDdzaEUzbWQyeGtkRFVJYUpqNnNh?=
 =?utf-8?B?VnRNK1U3Njh0K202d3Vma0d5blliUFR2M2FmQnNESG9HSzNramltdkJJc1Rv?=
 =?utf-8?B?UlI4Tk1ienE1K3FPeFNnL1ZhWkdsUExZdi8rWE9GbTBkaXBMQlhRUktWQzBT?=
 =?utf-8?B?S29hcjAxa1pZS1ZUREV2ZXgrd2FyK3dNbG9ZL2xGYndNMkV1cnVuUXlzNHVu?=
 =?utf-8?B?MW1GYVMyYlk3cE1lb3QrUlZLRmlVR09YUFRWYUE1YzhLOGxIVXY0aWF4Vm5L?=
 =?utf-8?B?OVF0V1pYU05lbW9Ba0pwUGpZQ3dMbU1ST0w1Q0kvcWFLTlEwMVNNQzJBRW5K?=
 =?utf-8?Q?+K/UOu/1RzqoVnpJRo?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f8f0c1be-063a-48c2-8064-08df56f3c35d
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:28:26.7541
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S1zxYgWDfPGR48qdPkI2e/RyHRsXrkx8qtR60Gqwff8RzmcUScGtUH3SQnquAxb14QuuGFfpJEukzuDniLYPxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6150



On 12/10/26 13:26, Jason Gunthorpe wrote:
> 
> AMD guys, if you want this kind of stuff in Linux you need to do a
> better job making it discoverable through some reliable means!
> 
> Jason

Yes; I do have an open thread with designers about this.
