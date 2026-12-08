Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796753208;
	b=h5NmAeTXL6AQf/oxP5BLhkMlOXC1j6MQQo9l6DdFP5Xy7/hIAXO7Hh7dMUFkH50mW+d5
	 w0jslevDM058fIdTv/VSqkunwLUgQTQ6vvIrhYJs+EDH8kSkHOMokUa2INYaU2hWWQvZu
	 Td1KgAHBJFO3PFS2cMV0yIC3V04gZb9lt5FddKaBnz4a/T3TvLKZe0RNoQd7qCnhgYv6d
	 q/xlNNSEPL/zfzj257ump1JfxKWXXQTmUFflCFZYWM2zy1C57JS9mxXII33Q+OLCgpUqR
	 dnl3I/07h2AwRADoj7p6eetSD8DU8Orj2AcVkS0kfK/mGDj4yZwFoThS4w1j/mGckMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753208;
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
	bh=rIWlUlNAoZlFbiSkk2hHuL5GZ/P/ERdvo2kNfc+h0Os=;
	b=YTpuOo/9A+dMNHhobuS1IoLhus5/CwnAn8B5MMoiyTr6ZWNofe5Ev1m/SlFbaF7ADY+n
	 EkVC0MC0k2abQ97Jhp7L/tIDxhpGLUqh9xPXBHcxc+cm/6zmbHxCqshHBbPjUubDrXrBF
	 rqIdMvgdQMZ9I7R1vW5L6nvhJolvN1maOgOuz9gCiMXrCwe2KefbhevQ4/vVxiqzc2ZSx
	 kOk8hPtnip5ybFUK7I1cYSALvoYjlqrC3JP5oCzMRCoBzEtKgVM6esBLRVURbY8coktav
	 ZDchCRMjD6C1JCfslrrcNuouSK/wlExAGHPudbb4oFf+xjIssZkdMmq7fBXlC1x8+eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EkR0s3oO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.67
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012067.outbound.protection.outlook.com [40.107.200.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29E4606A330;
	Tue,  8 Dec 2026 18:06:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29E4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EkR0s3oO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SV5689BElloHNoUJShwEkpEKCr3q5JvgMEgGIE/oqg2/JiQNzMrSuUEmGdiU5YoQvGAuZO0O2mvuZtIscJ8oWkZGtxFwFmfglMdmosNvET0eFAYDssOljJIFgaYAWsed7uiMEhgofp9tYMzEG8xx/4JO35NMdoOxvYqrwrPbLukIGsBue3qHMnqLLMA03oeVH2rAFRd+QpFwaxsk9PQiZoGzXpb5EclWXps88gQUdZ0RengtWYSfGZMXBgwS95hIWCoMzAB9KLq3nlpIsXTt+lCoyssTV1LLYb70hetJW6vA9MvhQkkPy0l3Z/trlD7HSD14WWklEUoGlIbKWglZtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rIWlUlNAoZlFbiSkk2hHuL5GZ/P/ERdvo2kNfc+h0Os=;
 b=MpuV9el3cTFMTSp7AV2rS3vGqCSwBVRXqbxvwhsjrs4eleDyBPDAuvwdrTwFxY+jf2EyCSitoGTtkTdQKzs+IRjnfllWldKU5bnsV2MdHQiRpEji+6iu2PlB43pdDxav2rlXlCMNcWNGny06Hse1Suf2yARUW/OOJCvdnkzDXTrY4bU6BBK1WCUipFduQNf79oKPLxr14Y2Y74FTxlAtnMtSFhPjd2Qv6ayEPQIPfJclo+mrthtWBCRgjNr0ZyAoRWxOOIdElFPK94kjM9xRPSGxv5QuRt/hxbA4GNmzYC3Mb2Wku4clJF+uuneyAPCFbFagSQFX3mN1qQNySDuV+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rIWlUlNAoZlFbiSkk2hHuL5GZ/P/ERdvo2kNfc+h0Os=;
 b=EkR0s3oOM3sdMnLiBaNUqBHXvyQWIuVKMJAiGWmTr//IoQ9hMtDiFZrHf085KBzXC+qDwhQBRCjKngY7ZZ6kbegzMHrhXvhtKF8xnMXNc6H1Da3hY2WoHn8+sDCFYaXS5JNSrORZz6i088McHD7ufN1SMny4S3btEPql8N0JNIxUL2aGyjxv2xhfVvTiDdQzanPgM2cZTY8MqylzpYfpV9pmUdN2p463iQzHTEQkcLVYQZIicHA+H2rKfIi/3VcWQ3k8Avya2dOpBov3QUPIJWyEanN9XtbIaTqg2O1xbctp+2ypLSPBWxX9cAQUDXkYTd1kfi0LmHv6rvGrMfoHAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CH8PR12MB9791.namprd12.prod.outlook.com
 (2603:10b6:610:254::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 18:06:41 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 18:06:41 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/6] firmware: arm_rmm: Add VSMMU commands and
 fields
From: Jason Gunthorpe <jgg@nvidia.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: Jason Gunthorpe <jgg@nvidia.com>, joro@8bytes.org, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, aneesh.kumar@kernel.org, 
 Mark Rutland <mark.rutland@arm.com>, Pranjal Shrivastava <praan@google.com>, 
 Mostafa Saleh <smostafa@google.com>, linux-kernel@vger.kernel.org, 
 iommu@lists.linux.dev, driver-core@lists.linux.dev, 
 Sonang Patel <sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>, 
 shameerali.kolothum.thodi@huawei.com
In-Reply-To: <b108c19c8c144eb5e52846f9d4c623f9a53ea85b.1796069375.git.nicolinc@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b108c19c8c144eb5e52846f9d4c623f9a53ea85b.1796069375.git.nicolinc@nvidia.com>
Date: Tue, 08 Dec 2026 14:06:38 -0400
Message-Id: <179675319894.947151.2068731332367634426.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT3PR01CA0104.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:85::29) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CH8PR12MB9791:EE_
X-MS-Office365-Filtering-Correlation-Id: ad2fed04-50a0-47c5-876b-08df555602fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|18002099003|22082099003|3023799007|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	tu2vojfR5TLrWbB9EMvMScEmZeNAUSlToxvbl21RyuH/gElMECFNZBacNhf/2ABsS4n9YxzpLg87+2XBZeebxk4FV46vuGWwymCnklbQz83d5jnmYPCmj2Rmal9GifsBuQ9FECPNC1wjrqEJIqHcYJf92Wu4XIYGKv8tsl5ocHx/Zv0/V9hwLMKqjKAEQefXripyUck6YQYFH5h4+z3ckCZhIrpM1GA5SmFF7DSTPE8tz2MvPEYB6D80Bc+augr6GFuhpIn89tI2Xg67ar0ef/vTSSies8fbndfE6atuRyQE4Zn4hi1vmPNwavBVFZHeUZgOKzPJUSdCUM1HvkAIzOWFr4IbEibSz39g4ciWIJz+3/uBtfM5hebFPNQpq0JiMsGAjl1kTI+ZHcm1d9cevbpfRbMMqo4b/UuzDZm4LonLZy337yAgGoLaQ3K2Kh6yBz+iZzuKHIzLdZZBI39IB2hFKxag5udcM8AxaBbIXCgkFH/c40p94H7QRtFelcGEPEKitu3elfqf5/2NIIws14MqSlgRwEQlLWagHzwh0hIEfK+sOx7fJ28mEIWh+9MsTfkxJIWUebsPhrDRRzAvJ8oGeIw89b7z1ioAWpraz+74Hqpxb8x3QbhmOvNwZbS34+96bMI9K0XXpskWzDJASBoMBc2PnZdoypWHHUdojh8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Z0RpOStmZ0RkOVo3SDNUOFA0Nk1vUXVleHIxL0ZnbXJoSGFJUmtjdVdOdVNp?=
 =?utf-8?B?dmtRR2RhTm4yVTlXKy81TzAyUUI5UkRNb2tOMlEva1pKTm8vL1BYWENvM05w?=
 =?utf-8?B?WTZCSmgrczcvVS9WazNIcVdCTHZiNElLd2phRWo5VWUybkNIQTdFNmtmM1d4?=
 =?utf-8?B?azBKVEpxcGR6amlUMlZWK3FtdHZGaUxGWVFyK096WTNZbHFFMkpPYjB5WThY?=
 =?utf-8?B?MHgxU2wyMFNhZS9FbFNMeDVWeHlsMWU5ZklTVmJTS0pNVlk1cWIzb3lRNjdu?=
 =?utf-8?B?a0NQam9SNlFJWmZNZjJZUWxqM2U2cWh3dHFDNnN6YUVJUmQ3T2xOOEhJREN5?=
 =?utf-8?B?d0tzQmNlYlhGNkRsWGpOWmVxR2FWUnpDcTZ4RHl4OXc0d2VabkJYMXNMY1JV?=
 =?utf-8?B?dFJJK1pLL3llaE9WdVpMU0U5QytRVURLdjhDN2tLNUVGVERTeGpQNktBSXJB?=
 =?utf-8?B?V2tEcWdHUjhzUFErb3VxbVhlMHNXNU1MbXp3V2pELytxSytkY1FndlRHVm5Z?=
 =?utf-8?B?VEpGMTdoakZMSnNnM0JlQjV2WEFDNHlqRjkrM0JOSVFNTEZQemtZU0hVSmM0?=
 =?utf-8?B?TXkzNEx5NU50cmtXc0V5TnFGYy9CdjBqUmxYQ2x2aDlIY21iVWJ6MXlaV1pU?=
 =?utf-8?B?dHhKckZXc2lsVzd0MjkrdnJ1elhZLzUwajZlQjFKMmdJdVZST0l1NXQ2eUkr?=
 =?utf-8?B?SWluVTNGaHUvUjVSRnJkcEhjcjVnQnRXTmpmNGloMTNYN1d3QmxPQmZZT1Er?=
 =?utf-8?B?SnhDOFFqZVNLZGJod0Q5WGdvOXJHTVJpNUhTUnNoWTh3dVRtbU9KOWFWL09R?=
 =?utf-8?B?Wm9pTVhHK1VRK1c2VW1LZGMzeXpnZ3h3VkVEdXlkeFFkeStPUndlQTQrRDQ3?=
 =?utf-8?B?Q0hrS3d5dlJCOGlyRWlaRVVtclZNVThqYjM1QnVBZVBRWFNuSmpuWGhGTjU1?=
 =?utf-8?B?dUd6TnVLMVd1TUMzZEwxZHcwb2t3ZVlOSVhIUTdTcXBnTHN1Q2dUN0VzbkJh?=
 =?utf-8?B?ZU0yd2UwUlhvRTlTaUNDQTljb3B0aTBJblk2VEN2ODJTR0xDcGhnOW9UWWVJ?=
 =?utf-8?B?NnhPSTYxLzdoWXVyMlZnTU9FWURQcWlMNU5RWlFHMkFyaEErcGlLQ2xQejh1?=
 =?utf-8?B?WHhtK0Y4aXphQWFWUk5ZTzl5bTRPR2V1TElEUERvWTRUNlFueUdML1crU3Nl?=
 =?utf-8?B?M2daMk82aVI3bDJsQ3ViM0R0WFZCM3VNT2NFZi85SnpucDdwcW9LR2hWc3NP?=
 =?utf-8?B?NmxqUlA4WkxxLzlKVFRjTmovb1Q1VlNnU1hiRWZhQ3orZ1dJczAwM0hLQlIy?=
 =?utf-8?B?ZXJOaEMweDRNT0N5N1h6c0g4RmpLNXdjSjJnVGo5MytRb2JLcHQ1aW1sRUZF?=
 =?utf-8?B?L2ZMUkpDNzFhRFVnS0xjUnRZUGsxVEFSOWV3S28xbDZTRVNoM1lIOFRXK2d4?=
 =?utf-8?B?QjlmQkZOZzVwMHY0ZTdmZGU0aVMveGVHM25kVW9SNEZZeFJlVUFNN0VMUWZL?=
 =?utf-8?B?b3hHZjN6TFJrT1dieVh3OHlHS0hVNVBuejlDU2tGZUp3cVZzUGdhM3JtS1hF?=
 =?utf-8?B?Z1NyTXB0T3RJd0tJYUFMVEdJUTJIOFJkVUtZaG5FN3BBNW02MWY4N21LeWRZ?=
 =?utf-8?B?QVhrSGxHN3ZLdFBsOVhyaC9vL293V0J0cDUyS3BVZTBLVStKL1h3bkZRY0tS?=
 =?utf-8?B?aW1kUTAvWXVDM2F1SGhILzZzUTB0amhFNy9ha3JHSTFyajJWOElaWU9EVDho?=
 =?utf-8?B?NEhPM0t2NVR3Z0ZQYmpCY2d4eEErZEI3VGJOcmIvNUovTGFIREY3QlVOUHRz?=
 =?utf-8?B?MEFYcG5NdDVPQmVmYU41U2pSQnd1aEN1SHBGYXd4SWRjdDNFNnVydXlUdC9F?=
 =?utf-8?B?STYrUzFjcUtJam44aUxnaEFRWTFFYi9pK0xXQkQ4ZFBYVDhnZU1tZDJmcmlv?=
 =?utf-8?B?SS9zbkdHMEZTbXh5UnlNVjlhTnM2YVAyM1k3czRvUklyT0xrOEVCZUpJYXlq?=
 =?utf-8?B?SGFYSVBta3NHZ1F0a0EvbCswbTR6T2w5a0cwN05sbU1Vazl5bXI3WDZKMTJl?=
 =?utf-8?B?VDNLR0pQS2dpT2xCQkp0OE9oZUo3bHJadnFFN1paOWRSUXo3TTJpcTIySnF4?=
 =?utf-8?B?NlhmZzQweVFWQmRKWk9KTngvUmRYWlZLV3FCNm9EeDloNStHRFhsVklhcVk4?=
 =?utf-8?B?dHVQRlUxbHR4WVZUSzhyUmxHRVhjNXFYUW4wN2NiRGVBM09yWlR5a0FuZHZj?=
 =?utf-8?B?MTNlbkdnMURTS2Jpa05ZYUdnUU5yYnZsVmxDODhRMnBIeDBPUWs1emM1Qmk4?=
 =?utf-8?Q?RapfL1c1Gdlni5mo1S?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad2fed04-50a0-47c5-876b-08df555602fa
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:06:41.6601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iQcavLskwP5UtBo90/8zvEUUlnabjCTpFEHw0O91rLU0gHyileEA/gbN9I//EOMu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9791

> [ ... 78 lines skipped ... ]
> +/*
> + * Activate an architectural device.
> + *
> + * arg1 == Base IPA of the architectural device
> + * arg2 == Architectural device type
> + * ret0 == Status / error
> + */
> +#define SMC_RSI_ARCH_DEV_ACTIVATE		SMC_RSI_FID(0x19B)

 sashiko.dev <sashiko@sashiko.dev>:

 [Severity: High]
 Should SMC_RSI_VSMMU_GET_INFO and SMC_RSI_ARCH_DEV_ACTIVATE use function
 IDs 0x1B4 and 0x1B5 instead of 0x19A and 0x19B?

 In DEN0137 2.0-bet3, 0x19A through 0x1B3 were assigned to RDEV/VDEV,
 plane, S2AP, memory cookie, and the retired RSI_VSMMU_ACTIVATE commands,
 putting RSI_VSMMU_GET_INFO at 0xC40001B4 and RSI_ARCH_DEV_ACTIVATE at
 0xC40001B5.  Because 0xC400019A and 0xC400019B are reserved in 2.0-bet3,
 a compliant RMM rejects rsi_vsmmu_get_info() and rsi_arch_dev_activate()
 with SMCCC_RET_NOT_SUPPORTED.

I don't know what sashiko is smoking here, my PDF for bet3 says:

   fid  X0  63:0  UInt64   FID, value 0xC400019B

The code is right

-- 
Jason
