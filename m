Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234406;
	b=AtndVy3c+boW1b4739PVrH1DHkf159UJCXYHK0zMcUwy+BotFzTKqRUBxf8KyKYnUNwq
	 HNjhqpRxNYSe3PJgnliL+MZVxGuaemOvILJMyIt5qAgLmCc6hrSXkWVGAHgZdTdhjKeCS
	 ndj2i2Vqdj228qVwzIKms838MOZJVMdEnmyl3JvPtar+X7BnfOPmRKHdRbnHTLP//eQNZ
	 /53u96Rs7AEk+Z2DLW7ORrc6L4LJd9sn0Qj/H0y7iuPcEU6+VzTOozb/tfzrhKZ7PIleC
	 b2momovRy//inflx9w4EsTRQ62YLIszSr1QNvAFVsNAurAXi0K50CdDBn+d0bkie5Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234406;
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
	bh=TM5LD9FkDrC2QpjsKqmgWGCmuPflX2f5pokLVW6xTs8=;
	b=0RzfcW3/mOYCgtkLkHJiFjaRcH+Gz+pvVuoRzD1QN6GK7bCBq1uJEuNxCb8c6C03sQep
	 vO4POpCzKUealhGTs7kp3OgpfeSRb5wou+SD5YGiiP/928NHvmVTz2fJ4OIBfAUpz5ryB
	 aRcS+35UeyUjEW13D7jqXddpTsdNuuFzEl+s5MeCEd/rq3P0m3aTn+lRsxDeOYg7CDuT2
	 Zg4tvoM0ALPkQf6Rlfl3CH7978lO1aKeHBq4HFvY8nqgh+v0c+GG5F2iXKZ9+jwa1TwYk
	 1gPR1G4aPnpEy7EoVFAU+Q/ZBp1LhKeZ7Y9Wpyr/Ztva5Y3pK5MsAYNdCMTc9q58wYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=id8hIaBn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013029.outbound.protection.outlook.com [40.93.196.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D1F606A33F
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 18:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D1F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=id8hIaBn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eu1B3E50R0vkBP3M4KOc7XedN1hPMOrKm8jfbyI0rYYTACQ79FLxaY/gBnEEPg1aLkIIRJO03Sb8bok/zPBflDJtEp7XLerjTxgM431YC5XdZzOb0Cjbk3LkFWSZTZDNbRNWxChn4q8F4mp8dMsWXLLZFchD0VUmUZ46P8A0MQ3VKKdAhiR/bKTPLgsVgMGmgLln4F+uBKwlqKglACD43vVpuhm7Cq5nagj1C2kgnPyGE1Rc+s8u5B4Nax4Xpz+O0nZN6x03pmOw3bM1huK7JIZNESGMhyw2ijHDTOXpIHwTbcZaLloq5jBIRl45Zj7E8PmFtlyGGKyqHPlW3z4xGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TM5LD9FkDrC2QpjsKqmgWGCmuPflX2f5pokLVW6xTs8=;
 b=EDgFbAKXdaQNAml2KgC1OIJ+l5uM4cdClN4OuQ47GKy5RWSIV/j1wB321yRESBP28DPrSrHvmQEq+WdYsCo8SUFnsTMKGbaH7M2huxXitTDpidub2L4yHRKBhlTWQuvwP7boZSDKs9mRmaAeRwdatDXMNcnAk/K/bHZGqY+uuTB+zsOa+Y6zVbNSOy7DYwftfFPQXArfdNs5mtlSikliOwkrCxvupYT9J3rAXQvopaVx2GqdTbB2ArIxevrkyaMjTGPgu4vFsFcKJ2WfNbbCFD7lKqU1jkY3wJDP+FVQBlCRjwqwbXMSUHtZQkkmdYbiSvEMJfyqyce+2pVorm+/jQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TM5LD9FkDrC2QpjsKqmgWGCmuPflX2f5pokLVW6xTs8=;
 b=id8hIaBnk9sH8sIM2axCJE6hX8KLEEqwgS83fRzpXHIq5JiA4P5kg3VHopwHKr1k5jsXRC1OgaxuDd2zDVF71xb3KO8MhrKtFkIe78qU0VpLHtkhsHEOUxDYSXovs56ZOiWH/SRq55VdxgszbTzSLaMBR618bsrRU+iSlqUFsEV9dupvkGTWT02oBn1NHnaPFaoGjNimNBk5B5XX8SwfuuqbY06yFLUL5qEUvc7ku5SabjRWFWr+p8YcZVn66bAXGgN5C5mdt3EGE9NHn4ESyuCobkHK+8I1lCNeTJHhiGgKo3+w2Pd08WysiqV0yumqTAJRA4a6DPDb3TfBVlv2DQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SJ2PR12MB8979.namprd12.prod.outlook.com
 (2603:10b6:a03:548::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 18:00:00 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:00:00 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 2/5] iommu/dma: Introduce
 iommu_dma_prepare_msi_list()
From: Jason Gunthorpe <jgg@nvidia.com>
To: Andrew Jones <andrew.jones@linux.dev>
Cc: linux-riscv@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca, 
 jgg@nvidia.com, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
 pjw@kernel.org, palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org, 
 kevin.tian@intel.com, fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
In-Reply-To: <20261022154603.1374754-3-andrew.jones@linux.dev>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <20261022154603.1374754-3-andrew.jones@linux.dev>
Date: Wed, 02 Dec 2026 13:59:56 -0400
Message-Id: <179623439658.978469.16075300507119439938.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4PR01CA0176.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:110::6) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|SJ2PR12MB8979:EE_
X-MS-Office365-Filtering-Correlation-Id: fab6d95e-1932-43f5-0039-08df509e153f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|18002099003|22082099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	cVBEw1o9himDCouGIzVOOC27SnKS70cwHcD0vSYj3mFVGBz17snlnfgjdj1B2FWlA+MY5o3EXdBBrJRoX8gI8hGksCBb1FjC6I719EyElMlSEC3fsVyAR5tnaZ9GYUxIRVSmKZVsg670xpjXR/GH0bOqCOjAS8JFvFtlQpyqJ6qcnGbyhaj9uSjuGIYHperI++qroJ7ImFyWFOvEjJvc4Gucoj1QObjGc/0kIB8OZHBCmMsKS0BkXREOMkAu0Lq8XQCgjG2OeKzucqu6WYUCy9126WZjOUmTUy1U73wdWZdX9A+SZr5+Qi9TR1o3ikBveKRYeV+m3qqjB2HtwzHufcF2f8cV4MVnWBMAsVplag7sEBCmhrrWt00z2+9CD9G1NFXVUOUkj1vRbrhsEQlbWjbhcnoLrmEj8dK2/4QsnZzLFzi+1HMQ8B8Xvn8v+OSsBsDSO2u4mt0GKsY2roDO296Zj2gV9RajytQzIww816Gzr8tQP+icj/CvLTuzwM6jAu/1SI9xo3AyMlH+8hpq5+eW3Yew2YtlDoIfJOEVmsFYWp6CW8jNqJ3oVB6kgInWkZpMl4ScasIcEzgj+n0iM8X3jyIJYzg4p2akDxJwSAPpZ0yN87kpy2hfAaHh77I6YZQiZ/5v8CqKAwqd45n8vtG62HB3vMfvQXx82RjnNHI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?KzU3RjhVeTNBYXZscUtWTitPUFFkUk1Lak5POEtXd0hwU0Y4ejVRREhidXZy?=
 =?utf-8?B?VkFOaTczbnlrdEJzN1BmU3pRN1gvakdhaE5mOXJHZ01iYmRKL0NrSnNKKzgv?=
 =?utf-8?B?a3hzRnpXdFQxbkNseWVHd1JPanJZQlpnTmpGSFQvZlNOdWtXUGp0RzBiMmhi?=
 =?utf-8?B?N21wVEZJdi9sNTJqclZGeE5DUUNZUFp5V2tXLzRFOTBKSmpNNzhLcFhNSTZT?=
 =?utf-8?B?QjNzd2pYc3hCRU15akNLV2dNeEhZRlB5NFk5NFJRaDloOUlRcUdoOXVNdUR3?=
 =?utf-8?B?cEpPR3N2V0hObmIyOGlBb0dWc2pRWU1ndURld29QRXc1QkhYRlE4YnRIZHFC?=
 =?utf-8?B?MUF5Z3NCUlFoY1VHekJKV2w1TTJqSVFudUVyMGQ2cFJoL25ZbEpSZytTZ3hx?=
 =?utf-8?B?OEwvVW50WUswV1RpSWdzK2gyMVhsK0NtWGR0VTdLREMwOVY2MmlRTjMyc1Zv?=
 =?utf-8?B?ZXkwTnEyclRkajhxL3Joc3NWdm5CenludlB6MGNRcDcxWXQ4S0xRYk5KUkZq?=
 =?utf-8?B?ZlQ5a1hOMlpEaHc4NEhwdC9HbFVwLy8yTG5zUUVva0NqaEwrK3J5TFd4c3BX?=
 =?utf-8?B?UG5nMmMrTHJDdnRraHZTVm4reWNIZjhmUzRCR29Ud3d6Ujh6UzRldktXd0tP?=
 =?utf-8?B?b2I2bStsRzkrZm9FaVBXaWlucXBSNHBWNXlBL2VyeVAxcjU3bHFvOWtrc0lZ?=
 =?utf-8?B?U1FBUFA1L21SMEVCL0sxaEpJanU2WGVkRWtIOVczei9lSlF4bkdGSSs1eHMx?=
 =?utf-8?B?T0Q5RnV5aDdWZTRaUkVHT3NVVjA2MFJIZHd5L0wrUDBOWmVHSUFoRStxVDcv?=
 =?utf-8?B?MlIzek5VTmg1aE1MaDJJb0g2Tmp2dThNclpOdHJVV1lzSHZFR1dtMmZ3RFgx?=
 =?utf-8?B?VllSc3VGUFk2TEMyTlhyOEtZSFFBK3hPdzlHcFNJcXZnZ0FpbHYvaE10WS92?=
 =?utf-8?B?QXFxUjVjdU9iNGQ1OWIzNHlCbnRWWTBWUjE0VEhYNklHVElRNEo4clZMbThm?=
 =?utf-8?B?ZkpqUm1yMlJuUHczd1JveWpUUHl2NkkxWmwvU2t6T1JuRDNrZERBK3Q0bTky?=
 =?utf-8?B?YnpkQUJwcWcxTDdodDFIVzRSdzhJM2YvT05KSm5sdjYzWjRtc0FUWjRuZW9R?=
 =?utf-8?B?dEdYVjVoUWRrNlpwS2tGSk8vZGhKNXIxRERnWjhxczZ0NzZjQkJhemtqS0hJ?=
 =?utf-8?B?MjJtZndYY3k0Z2ZRNTFnSVJ0dCtITitEMHAxUHNxNnlNNFVrMXczZzk2RnFQ?=
 =?utf-8?B?MFVGV0V0aGZaOGd0VlRjWldBc0xjZG9WUEh4ME83Y2FkQkltNmFBeE5SRysw?=
 =?utf-8?B?QzJDS0hXY212TUwrSllBVVQwUjJtTjE4cTV2aml1TzU0V24wdjgrR1EzVXYx?=
 =?utf-8?B?dHladWVQV2hRUFdnWFlpcXpWLzY5eWoySW5jNTVGeUYyUmZRSjZJM1RIU0R6?=
 =?utf-8?B?RXZZTlR3SFBHNU5WdkRJTlFNdWljUmpsbnpmZ2JsamlxTGl1QmFUR25ZSW13?=
 =?utf-8?B?YkU5ZjVCblBnaUZZbFJHbTNEVmhRc2hwclEycU5RTVdSUGs2MGU4YlQ4T0Jx?=
 =?utf-8?B?QVYyWG5Wa1pCSitFbkJDbzBjLzVlUXQ0OWEvRjVrd2RQaHRmeTVBd1RmQmR1?=
 =?utf-8?B?aXB1bm9KNEJvakFURFlCKzFCd21ialFQdGZLT09iNmo5QTkxRUpqMEJCWE5G?=
 =?utf-8?B?dWdwR05haUlyVUVhMjRJS3p2TUV5VXJwK2Z0dEhSUERIQk1Ib1hjNGl3eFZ0?=
 =?utf-8?B?UGwzMVBlRUVGL3lnazRsdFZyRnE4V1VOWUxYUkEra1JpcEk2SXdWbGpJS2wx?=
 =?utf-8?B?Sm5naGhoY2NESTZLYTNIK0puOTRaUHZBR1VwZFQyb1E3ckxQY0crWjh3SXRP?=
 =?utf-8?B?TVEybXowRzNGbFdIa04zME8vV3VDTVVMeXc2TnZBNGlpRDZ5WlprK001My9h?=
 =?utf-8?B?Y2VpNmZnRm9FSGNMcHpWRjRBcXFjQ1dXUW1jK3RXWFBnNStGS2hweXpxc3ZW?=
 =?utf-8?B?QXE2SkNBaE9wVFF2Q0UvUnJYWVN1cjAzdHo5VFUzWVdxd0QrV3pIaGgrN1ZV?=
 =?utf-8?B?M0NVdWVtSnRKUlZYNms0dy9DZWQ2N25tQzFROW5DQm9UMDN5eUwwOVFSOW9M?=
 =?utf-8?B?dm54NXhuMEpha2c4MFhNVllTNFhkMTlScUM2T3ZZRlN3c0V5NFpualcxRDha?=
 =?utf-8?B?Sjc3QTlzWDE5ZXVIYXFjZGxPL0ZrZ2dYZ2xnVm5NNTBLbDB1MlVmaVd4WnBa?=
 =?utf-8?B?eHkxWGVIbkFITm44VEtRaGFPSU1ZYU5QbHBESWN0N0F6MjdMR0dpWVBlOCta?=
 =?utf-8?Q?oahIqgzjJ1pj6cisYE?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fab6d95e-1932-43f5-0039-08df509e153f
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:00:00.2476
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WCuPOroi4dMbSYtBr5VRwsr7qiYGORUsb2b+VJeu7IWknEHAqTQpgYHvThng+UoL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8979

On Thu, 22 Oct 2026 17:46:00 +0200, Andrew Jones <andrew.jones@linux.dev> wrote:
> IMSIC needs an interface to prepare all MSI targets before an IRQ
> affinity change can select one in atomic context.

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

-- 
Jason
