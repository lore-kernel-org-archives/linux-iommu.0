Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232709;
	b=v4hUCjaG1n5mq0wjrlEL9LMfgXlldqy9ZwsSiJKXWbIVCerKrYlOZTs7Yd250lMLmjYI
	 i81AsNjGuqGeLNN9hYcFHT1tMDTTWSHPu4LQifUA6skMSxl60BKoAngpBf/oq/+WykUtT
	 bURe+NFFfkeIKuke//FKmbpO25p5u8u6ron3nSwUHvxRqA1l2DXP6PQGhGy4oEA6TrNG1
	 yo59xjYfqgGznR3oEPQ2ZGvfMhmCrV+JGw4CrPQcXH7lqLqm8cNi3vEJc7RoLjRArFSLB
	 eSTYF/NPgKcWw4OmOcvBe0fNbvIaF+mC4VVv2iompiHpE2/ttGaUbJh3z3xwIOrA3pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232709;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=9BZ6UjF9WZo2SmAwut3aKzfFUZTJhiTj6LMy6wjU03o=;
	b=IFXSusY8SEjo2Rq7IW7JYhcPsQ4qB27Pr3lHTblZAxyHul9RartSjOwlYV2tNuADZTRa
	 9h7LOJKxv8+b4j9cYEk+nFoU4Ux/zo/qUXdsp0b30xHcJFVXHYVQpxOAavCPH71EDCADn
	 E64UhYPhC/80AAfE6XuTFUMkntzOirFscOVJPb8SVWiuk3mEHOYXIifk3ErGoWly3FsxW
	 Pv5i7XRIJT1nPp3eBeFlwehwTuCxL/iJAE2eyjIuybrNNcVBoKKQYSoqL70Alz1uCpQLh
	 dcInyCnMVXtXBbi6C7G/T8ojvsfdhdemg17yRA9TIQPoOPe9DQtsOGpM5ulskwsfICg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CNmY+8XG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012031.outbound.protection.outlook.com [40.107.209.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A422606A332
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 17:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A422606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CNmY+8XG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LFeEaatkROMZCzpZDWD1BUV8Hp7jZL4QTlHTdnTXWesimeYIxXwXsUEi6pGCaRUhB0Ragsbwjiavu2xMgCnbWT9QYOXc7eoFvAseejV/11VgZjJGJgPFHXLnUpSSAMUbZWHjX64ZorQjH1C8TWvlnYCAt3j4MLUFl7w193YeUND2v7cSS0v5iqQIAOTk5/POeP51Ffb8MTRPVsxxxtSx5WSgQ1gqQsAit/Bdij52PTgOFhlcSs3Kuxn1q0POq+RT3mUucFGOeR/q6j6p8OW+qvcE2xzm6GG198M6H0CxEg45FjHIiZmskuhMeGVPuI1K2w2Id445E6+A5CZq52XMMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9BZ6UjF9WZo2SmAwut3aKzfFUZTJhiTj6LMy6wjU03o=;
 b=yyShzsyFGysdpHQvLpYwLGwdjPc39b9aiBc7Hk6XczU+PMTr25gl9pISTbcu9ZZq5cDni/RZ9Msf81mfPn8U1WZUG4dXzS+mdldWdtOXMEU0wXTp4lL3IuUkUU4pmI/vXKraM+miiKzIHvriCLB0vtniqCj48aZnKBpV+JUAe1bf8JUObNb/K9tIWEp4q7iCi9dN4RQPT9CxfraXDvoMiBosXwQve/epcf6JROPaUQFrWLpRT8Z3n5AfSzSL1GkzahTMl0nVXHSEHEnYgLyYtkVEYZTecMELnKnZz1r55wqBjU/GF473/Ydh6D/I+EqpncnVs5/TdgjFGsKw+NtrLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9BZ6UjF9WZo2SmAwut3aKzfFUZTJhiTj6LMy6wjU03o=;
 b=CNmY+8XGMpw51Thv5krND+s4YM0wsq4KN0FXN5i0AVz+rZ+G6Cdnn0XjAChDNyD3GqKXJW17HJFd8ct6Na5xg4L/5Xj1Hqjjn+75Sfo973kGXzsFt9w6O5khL6fOviPNgSXWgdbIIDcj8L2p2SIivEJckQx2OTACZoYkaztPogC/+iRMTJv2tA4IPK0/FadPHqhDPY6rDfPI+A+feVP6uqd/I9xQlAHAMWm9RSllHG7iamq01xtYLm5M6RMD1Zj9gv0RMAuggjbBfUtNm1YurJRULL45gI496DIFGB4YgvXB2mJLl7ItO+ie4I2FgDWEG6Ie15+DEG8XtqF3jCYIeQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV1PR12MB392019.namprd12.prod.outlook.com
 (2603:10b6:408:514::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:31:45 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:31:45 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v13 01/12] iommu: Pass in NULL old_domain when
 attaching a deferred device
From: Jason Gunthorpe <jgg@nvidia.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: will@kernel.org, jgg@nvidia.com, robin.murphy@arm.com, joro@8bytes.org, 
 praan@google.com, kevin.tian@intel.com, smostafa@google.com, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, jamien@nvidia.com, kas@kernel.org, 
 Cristian Prundeanu <cpru@amazon.com>, Breno Leitao <leitao@kernel.org>, 
 xueshuai@linux.alibaba.com, john.garry@arm.com
In-Reply-To: <d38f0479995fe866a56bfcedb55368816622f9fa.1794942324.git.nicolinc@nvidia.com>
References: <cover.1794942324.git.nicolinc@nvidia.com>
 <d38f0479995fe866a56bfcedb55368816622f9fa.1794942324.git.nicolinc@nvidia.com>
Date: Wed, 02 Dec 2026 13:31:41 -0400
Message-Id: <179623270141.978469.3052142459099127389.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4PR01CA0264.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10f::25) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV1PR12MB392019:EE_
X-MS-Office365-Filtering-Correlation-Id: e119e97e-e811-468e-ed76-08df509a2295
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	/mwd32Q5/oeRjeYq+wUrGqTFAU0TnUSUxDPERHmJpWElX1WMsdiRehEp/uJRu6yT7uZp2auMoxB27GnvJ+c2i2eFOBwKq0kJ0JRc4cHxjldzIwwU3ReNxW8Ac/U05s1ITnvEhLIm2UqL4GiI67V1pfqsAN7rvlM6jZzNveU6Xxmpdg4pBSYtK6sHocVYeoLCcCzBQ+G2sURrd3h8ddcwuY0JLc4uA9HgR7rb+mfSOtOh6Q0iutCz4GP+uqvnC4wAIF30jXFsj34eceXqv+Z4fP1U0/iKsXU3zUREmshH4OZxtt2nll4NjmxiaR0CBt81g1GBXO74hNwsIOYULQhEzkuNHBJzHQk6Y7It5XuGqexz7u/LcmoM5CWmkZMLKeqVek7i5L5PvkP4uKyN5cikDiyEdVGiLAyB0/TeAu1gx73gULjbWfL9BtANvEu9W9O+LxpAfqP1+xBZc/nUEBml1v6N0Z+zNbCrjDg1uaU9r4Vf8aq2pbw+h2S8FJ1lXPCRIULprl5uDqCiCrQvzMFx5h3fhNwvJySFf/sMnN5HsZQyY38qkL6nj/r/iiavwQwrEzrrAoOjGbS3fDqKao7/5VU9HS6mZr3BHY343oCOu5iqfWeejA0rrTq9uoupzQxHtIrQ8bblCdyPHOuyVNW0u9nmQDYDe3Iv01/YtSVikd8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RkU3Yi8reXNPK0RyZkRjZ0ZpL2Q1MzdLWVpqc3FXZ1p1UWVoZXRZUVF0MXhZ?=
 =?utf-8?B?MmFFa3o0bHZRVU5aWUl2cS85ZWNnbDREMWhkdFJLVHB6SlpGWm4vVDR0c0dQ?=
 =?utf-8?B?NXBRV3RQb3N0SmVVS3plQkdUMWZDWDFkTVZrVVUrdnpFcUpRT21abEY2dE5T?=
 =?utf-8?B?TkE2S1Jad3VqenphOUFMaFNmTmhHM1QwQ1ZQQWpGR3lMQTROS2pVejhENFdJ?=
 =?utf-8?B?ajNkaEl0ZTk5a0RnWjJIRzAyNWFZTXNDNUlYNmNGVHNFTkZZZzJRVWhQbU5t?=
 =?utf-8?B?elZOWnBVOGZxL2EyYkI2cWpXK1dHUkN3VlIxV0pxZXBicEFqTEJ2THFGYmlQ?=
 =?utf-8?B?dEVPR21zcFRwQkQ4ZzNqcWMyY2hMUklNeFlvODhkT3hKSGd1VUNnVHdDckVC?=
 =?utf-8?B?T2p6TDdBK2MwNGIvbWhUcCtTYnBpM2ZGajZTOVRnSU91UmdCMnY1QjVYR0s4?=
 =?utf-8?B?cVNadjNUQzN0NmpUUG8yc1dYZkZjb0wyMDhITW5TK0JIclB2a2xPTlFEeXBm?=
 =?utf-8?B?ZjVocC9ZQ0s0UDZvK3ZIUFRMYlRTdTArU2RCYmc2bjlSL2hHQkQ5MFMxenY4?=
 =?utf-8?B?UG9YQURCV2RuckwrR0p4RldPbTRWRUdCWHMybTRtUGtBRll1bU1sZENza202?=
 =?utf-8?B?Q3NKdVJTWVlCc2tBYkFSQXk4Q3ZxS3NEOTNJWExYVld5OUdDbVVNZ1NLN0tx?=
 =?utf-8?B?ZjBtS0ZqK0JxWXFKK3JwTyswaHhFWFg2L1FjMG5VUy9qWEhWcUNXVm9GaGt5?=
 =?utf-8?B?VUxPK0x1S3ovTWYrK1hrZE82em14VDFEYnpsSVFnZ081TG1FeURYSFQ1S052?=
 =?utf-8?B?SFVBOFAxSnR3M3ZNcmVBb0xjWW5aaklNK0dtSGJKWGZWbnB5QXpsTU15aGlk?=
 =?utf-8?B?aEt6UEZEMzFkY0xnZVp5c2RHNHEwWW82Yy9wbUpGWE1wcW1DUDMvWGdWaXlo?=
 =?utf-8?B?a2FTMVZ6a2ZQSXphQURYUmlxdE1zdG9oMzU4WS85Zlh1QTdVbVRMblhVK3Bo?=
 =?utf-8?B?WkxKY2FUUlRaTmIxSDBwbGpDZXBOOTNxZFBXZXRQdXZRSXhBdWg5bmpwcFQw?=
 =?utf-8?B?cGxYeEMvYVdDWGlpZkpzYnBKQjN5bk1iazk1VXVJTzR2STRqVG0wNHNxdFNZ?=
 =?utf-8?B?bjM2WElZK1BsNVpiTU5HZXZxbFUxUGNWazBreUhXSngzenppY3VKaXBvU1Vx?=
 =?utf-8?B?RTV3SHc0aGUveDhnNmZxUEkxK2xvY3UvUUtHNWFIR2UwaEg2S1VMaGgrSEJj?=
 =?utf-8?B?cmQ3ZUlFOWxXek13SHhQY2RzS3drOFZCT2pSc1FsUnlTS3RISHY0OS9vKzBy?=
 =?utf-8?B?RUp6cGlHWHdtT0hkM28zQVpLWTd2cVhtUUpnU2JTNUlNcHZLdlptbE1BZTdl?=
 =?utf-8?B?VUVRbmd1eno0TDQ2cVM0aWxzQnhJOTJ1VWplNmUxVGFVZkVXQzlQQnNrNnNQ?=
 =?utf-8?B?bHFLRFdxZW9vL1A1ZzRQTitzR0duSXhmVW1DaXRWbHYxYm02USs3Y3lTdTVG?=
 =?utf-8?B?SnFrakphaVdDMG13ZFFkNTZzU0p5eHNidVRxRHZSSDVkRk12VjRwMEVxRVZ3?=
 =?utf-8?B?bFVxR1ZKbFpkR0pRRldyMzhZSW56bk5WZTRsaWNZRzkxaUdGNXRhcXR6SlNX?=
 =?utf-8?B?UnU5ZU1Qd0l5Uy9JcklHY3dQY21sUmhaRG9NaVE2NTNaRGtnOTA2U1B4V01E?=
 =?utf-8?B?UURMTWtNMXpMM2RDZzNibVpiZlpqZDBFZ2Q5VDhTbk4rcVhObXBDenFvWFdH?=
 =?utf-8?B?TEdHTjRrNFdCb0NVMnBXb0JGbW8yVHUwWUhxcE1kN1dRQWI4cjFKY0xmK2FS?=
 =?utf-8?B?VTk4Wml4cUhROFNaem1lU2F2dUR4d3JLbkRsS0xjWlJZMzNSdGd2d25keEhN?=
 =?utf-8?B?S2dSaHViMjlsQWdLN21MajBvbzZnc0RVK0xHejEvbnovMVpJQVZQZEM0L1hl?=
 =?utf-8?B?UXlGUGJRWXRsMm1tZ2hhUlJDUVhSK2hmdEhLUGtoQzZjWWpudUhXeTYrWTJ6?=
 =?utf-8?B?OVVGN2YwV1hzUEdncHBkZER6bUpuQ05iUkJicm40QlRLT2dTWjl4Q0U1WWt4?=
 =?utf-8?B?WkFiYmZkOVkxZytUSzgxUzROVFJIRitjSEdXT0pSMnVPbnVJZHM1MHB4alhL?=
 =?utf-8?B?clRPVkhYTXNTRFc5TmtwNTRrVVdBbWNwa0ZnMHd0eXAxNTI2QUxjenY3Wkdj?=
 =?utf-8?B?QVhDbHdiR01vM0pkdVVnQkZDOXRaV2dSbUswSVBrMGhsTWI1MUVUQkJaVWRH?=
 =?utf-8?B?RlUzbWtIV0djTVc4cEF3bFJTQm4wTmk5VlZMM25PdzRqSWVFd3VKdVhyTGN2?=
 =?utf-8?Q?tc3MZGJMliaR5o7Dcq?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e119e97e-e811-468e-ed76-08df509a2295
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:31:44.6258
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hGcPwooUmnW8S357kxHZ5oGDJFm+i551I4lZzIz34znrYPavFFkjoPhUQus+AHOv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB392019

> When a driver defers the default domain attachment of a device, the IOMMU
> core skips the attachment in __iommu_device_set_domain() but still sets the
> group->domain to the group->default_domain. Since the driver has not seen
> this attachment, iommu_deferred_attach() later finalizes it by passing in a
> NULL old_domain.
> 
> However, two other paths pass in the group->domain as the old_domain for a
> deferred device:
>  - __iommu_device_set_domain(), when attaching a non-default domain
>  - pci_dev_reset_iommu_prepare(), when attaching the group->blocking_domain
> 
> A driver uses the given old_domain to clean up the device's state in that
> domain. However, a deferred device has no state in the group->domain, since
> the driver has never attached the device to it. So, the driver would end up
> cleaning up a state that does not exist.
> 
> In practice, the first path is unlikely, since it requires the device to be
> attached to a non-default domain before its first DMA mapping. The second
> path is reachable when an ATS supported device gets reset before its first
> DMA mapping.
> 
> Pass in a NULL old_domain on both paths for a deferred device.
> 
> Note that pci_dev_reset_iommu_done() can keep using the group->domain for
> recovering the device, because pci_dev_reset_iommu_prepare() has unset the
> attach_deferred flag.
> 
> This will be needed for the SMMUv3 driver to support the kdump mode, where
> it relies on the given old_domain to unreference the invalidation entries
> of a master.
> 
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> ---
>  drivers/iommu/iommu.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)

This makes alot of sense, I would have mentioned that the initial
attach already passes NULL, ie:

	if (group->domain) {
		ret = __iommu_device_set_domain(group, dev, group->domain, NULL,
						0);
		if (ret)

So there is no risk that a driver will have a problem with it.

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

-- 
Jason
