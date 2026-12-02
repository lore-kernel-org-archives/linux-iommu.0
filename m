Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234406;
	b=Jc2WHlJS9+zSjZhDPurWNS87o2iEqhxv0r3O6+FryRgRzsiUyGwJxvoxhllsfNNpPN5j
	 naZ3bVrRxZZRU3uPNRgz5XxVx1VP0u1N4aZ0TMLlUug+y8oSjakg8RLYtOK3GIOa5CFTb
	 n31wPjKZ6cpPczuYJnZqA59uC+JnM/db9iiGe7jZ+jhcCbXLX8SMWTVf80avpFHSerWJy
	 eJ4lPIfZsY/qqoFgoVHQJbOCGrMfBU0lkVzRSOfgIbfeTuFJd59cTsm3iuFbxtZ+kD/Do
	 mFwEANeQ2uX3z2cxqylgfq4h528kodzAbsGxRZtHYcBSRYe8RAPAQlvkVRCu26zlAiA==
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
	bh=h009OKLNj5JOZ+Fvl5A9XQ+6/Noli+THxsuLusCwu1s=;
	b=O14oz6v1iv0t8yoCefKI0Z9F0kA+5NVZKa9E/s8pi7TIEt0kcevXY2QGc0+wO/cMCz4e
	 1Fy909Nk/+5nkN923VjtUDP+iyXI2oQf7gqCvQTwG6b09aIKxvd1fyYl4fCxhGaWW/d2e
	 a1MV+cdvUXYLAHnnMo7yPxUcuNDrqsMxP9KLjY3gb4C8gEop3Vw/2uJyiDuzQikjPgLMZ
	 QeMVJM55g/rR+2RzrM+l2bwErSsde5+i3j/xSq9L3mkvC12nyRcBbO1cx5CpWiv5J2y5B
	 2LaWEnkGs25DATiB7WIelFijgG7uivYF3HIJ36gFDNWvLzmnWG/fF7Sx5CCJADIeK6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="dlaYVdY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013029.outbound.protection.outlook.com [40.93.196.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A839B606A685
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 18:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A839B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dlaYVdY/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gnH7uPJjNnhIBfNzDShpgYdkUf/HdSjYbO7v1kiHCnvwzc2da8PKzDlXo12Ps0BKgA3Ukxbq1AAuGGZZyKD8i9292YJpdqrhJCXUaAXhMAJkasgNfuhQOlNQwgmW13rIe25dZQyPR+vADbXBNKzPRAOTq2UoqqHL1SOZVV8EbcyF05wzOWe46ZXG4/afcpGbWyEzt7MFMJFbbqEdtcsGJPt63brLoDGWUIzKy2BTiEIb9p1Ke1QCE36sYO6vdw38yb28Z93KU5jq+wZrnK4bi0WuwNGspvXdBN6xYtWXVBtSn0iFucUbJQTdqFhQ+vCCYrLvhAYeV3QcLVftxqTBKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h009OKLNj5JOZ+Fvl5A9XQ+6/Noli+THxsuLusCwu1s=;
 b=vMI68AHRpsVsOTnUl7pJ5R2PB/CT9wlCeFp6lbLO4eMB/RTeeQ8Kjzdt9pxu3hz+7l5osmJF3h0qsiVU4B8FOd4I4+57s7v5GXGz1EtVltNZ47WYK+ZZ5hWxPN4Qdk4Z1BG/JScaPME0LCIQGtXVfyteNPcXEvm2TEUwDikh6GGQr7wbYWpn6gYhhHmBgUP5SnyR5IzKs+Puf3UgRSL9JU8+lztE1ObvAhRM2GEBj6YB9GBspYuULSRfNKYPdtAWHP7ALA0vKikfWHHk+y8uVgTIcgCikEcKQqdBfu/revI4vqhcXpsdPUeYq92iGIdlMNUM/Dc71mNaOWYb104tEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h009OKLNj5JOZ+Fvl5A9XQ+6/Noli+THxsuLusCwu1s=;
 b=dlaYVdY/AdehS781kWP6MBbtTb7BSWnUGatnP+hrLpyabtSE0W17Q2ugU96Q7dpHbu+VjTqMa6TSK3A9jJTpBjR3DRbwNC55VZKnLaHtn3z67DZ0ZaSD2mDgBfXiG2Q19c0D9k7K5eLzqX1il2aMXoYyOxFkUV0THb4w1mGMTH9gOOL9RzMyZTZiU95MVhfbonLpBZcjPfwcFDuvbfIMLE2UMS8qDP8/zQJRk2anHq8gmzl1WdHt54j4agbKLqml1hfxD4YYVvvJThOIpkktR8/jbmi2MPL3MtSI/TS/8fgVFMC7Pqax4U/SVMTkDW9TS3MJOeciYTEVljfV+xCjUg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by SJ2PR12MB8979.namprd12.prod.outlook.com
 (2603:10b6:a03:548::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 17:59:59 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:59:59 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 1/5] iommu/dma: Prepare MSI physical address lists
From: Jason Gunthorpe <jgg@nvidia.com>
To: Andrew Jones <andrew.jones@linux.dev>
Cc: linux-riscv@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca, 
 jgg@nvidia.com, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
 pjw@kernel.org, palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org, 
 kevin.tian@intel.com, fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
In-Reply-To: <20261022154603.1374754-2-andrew.jones@linux.dev>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <20261022154603.1374754-2-andrew.jones@linux.dev>
Date: Wed, 02 Dec 2026 13:59:56 -0400
Message-Id: <179623439657.978469.10375401058776785060.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4PR01CA0447.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10d::11) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 914093d0-b518-4a61-4ccd-08df509e147f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|18002099003|22082099003|56012099006|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	p8ytJBEZP0A3ufeW1tmneY0qepQrVNP2rX6FMFjusK96e54MmbEinLOJpvRSYwD8VSQ7hF4DmuD1mQvI4qhwW9nxHMRHIcx0K8yflcC3KSmovnB9vmUJ6W9lW4wyZiY54o9y/gm+sQ5tIpcD9DEXP/LwyIkHg58e13m53H/wCpPJY6xryeiUSzu9Iazm4BGo0EyFb+IJdqM/qIAPw0afgBUPIGmC1vX5c7FWccWn7gE+GhqbNKfkqTECk+kxhjCWCeFplYSkWyCjM1PPbfZ95bridBkK0tGECSadEA0Y26cZnbLE04eAyqCYJG1vVwgz+HbVHdC19bBp/OsTXvFfkt0LbSPgDohS7K4shCFgSdnz6XLRg67iLsTymEOyFf2fQ/N5tV05D0+FYSt1iyLuNBOEC67IzVRUloy78+OPUEj0UI2vO0EYhU0icAYXl4+/MNofFer5p+908GJwy506b+CEhZj/Q4Hq94Nm4/6WXIjk8tOw/UVr87oQehoSfRllPWJ0M3sj4KiR3YA3R8Y3HVxMOdbfeqpPF3P10KNkopHhq9hgOOzZyNM5xyD5koXxyUTMB722K6E9mpGiiqsZcPk86BhpVDmxd/W7H3SExR2rKLRo39VHPkU5BoazVcFs1HksTCnvbOeLPQj9WtjtgyNijlw4jY2g6KYM964CmeY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R29HZFBsdlJkSEF3WUpTUUxCaHVjQis5UndybFFjSHFIZUNFdFd4a0xJd0h6?=
 =?utf-8?B?S054dzdKalB3ZFU0UlA0ZjNHQ3ZLS3ZYTzIwVzVYcXNIVk5mcEVtOUhpWkFk?=
 =?utf-8?B?MG4wMmFNRlN1Z3ZHeVhSUmlNNTBaR1M5VU5nSC8rV2VXS0pzUzk1Z3BvcjE4?=
 =?utf-8?B?cGhUNjRsWXlUTktGYW5ESWNmN05tQlg4OS9XbVJ1cHh6S1dqQ2hwbW9HREd3?=
 =?utf-8?B?K1lldlM3MVBVU1RjK05mUWM0bTBvVjlsYkkxMlRqeFVQL0hjdlNNb1dvaXJZ?=
 =?utf-8?B?VUowRFBrM05TYUQ1SGxUSTlVM2ZPaW1rdnQwbEcycGdwUzVYY0pnd1JKaHI5?=
 =?utf-8?B?eUY3dG9rLzNYWDZtOHU4Umhlcmx5blBha3Y4clI4N0FCSTNIc3BaNXpMMFIy?=
 =?utf-8?B?Z3B0V1FRbXJ2WVFsaGh3MW9YZnRmREhGZ2VpaXpqMHpYR2VmOCt2VlNSMVZi?=
 =?utf-8?B?WEZ5a3d3MHFRaEZMelkrUVk2RTJOZGhEMmV1Zi9FOHBCNHcyUjFDL0gwQXVw?=
 =?utf-8?B?YkxFWjlxVjQ0WlBXZENaeEl1dTBtT0ltaFl2OFpoQjNJOXlWa1JkeU1MeHZu?=
 =?utf-8?B?czltcWp5QzhBa25IM2MxM2trMTV0ZEMxV1c0SjBVbjdxZm1MdkZyWTNjeFFm?=
 =?utf-8?B?Qko4a3lOS3RVZDhoUzhkZCtZQ2E3Qi9DNWQ5N0VmYUF0bEIvclJuZnRENjlH?=
 =?utf-8?B?RWQ4MFRIQjVXMWZTMmludXFUTXREaUhmWUpZQVNxUjUyeHlxWllFSjNVa3or?=
 =?utf-8?B?OFI3SWwyczBFVHVoNzU3Z1JIa3JML2xJWjhZUnRqZ0JiUC9meVdobnlFbjZI?=
 =?utf-8?B?enpBdkU5Y2YyZ1ZOWDVVd1h4eVYzb3pBWCtvSVJ6aUtFM3E5L3FVa0NsWXRt?=
 =?utf-8?B?dDREU3dESDBUbG1CMXIybU5DTkE1dGpST3ZTQm93SmxDY00yb2RwbWh6L202?=
 =?utf-8?B?d0xuY0YxQm1TT05mclFzcVB5YW1FajMyTGlpQy9JVGtGbnJscmxJTWk3Ulow?=
 =?utf-8?B?MFUxNWx6aEtHTTJIalBQM2JRenJRayt5aXBGR0pwUXpqZ2NvWG9KT1RRUFFt?=
 =?utf-8?B?cHlDWVg4ZzZWMkJZNE1yYkI4aEtSekNEbXpzQWZ5VEdTQ0xNOSt0K2ROK1RH?=
 =?utf-8?B?MEdIdlM1aktoTkR3K1k4WHMvKzdEZUhudFZ5eXNFU3h2bkxmYzUyeDVrc0Rp?=
 =?utf-8?B?OE4xMGcwUUFzeVNoRzdCdm9vbkFSRVRFdisvU2Jzek1HQmgvQVUxVFhHODFC?=
 =?utf-8?B?aWEwcFo2UFRVVVBFTENJZkJtYmVFNjNnb3hYQWovTkpQZ1FrbjdpR1lkM0J3?=
 =?utf-8?B?WCtlalUxVnVBazN2YlhOcDkwbDJEaXk2ZHkxYjZiNlhYOEpUSFBQR1NzNDZM?=
 =?utf-8?B?K1NwbXZYK2RuOU56ZlhoRGhNd3B6M0JsTlh1c2N3ZndlWTV4Q1Y5V0dHcEdN?=
 =?utf-8?B?NnZCcTM3RWhNeUhReWYweFg4N2U4djJkUlc5RzRXMXZkWS9SSy8vaVB3M2l3?=
 =?utf-8?B?QVAxQjQrMkNIV3hOV0J0OWlicnFSVGF1ZlhubnJOdFpzWlVMYVZrQUo0am4r?=
 =?utf-8?B?MGlmSXdhditkTUJrcTBYZy9TR1JFTk1EV1BVeDNYcmJlaWtWZ3Q5QkluK0la?=
 =?utf-8?B?R1R4R0lqWnJKK2Vvc0VIdy9lSTFvWU15Ylk2L24yQmRSemtQSUx2SUkzclhP?=
 =?utf-8?B?Z3diVnQ4KzUvbDU5MkhOTkJsMzF3VDgvZFpKa2xTOEVxbDV3MmdhK2I2ZUFz?=
 =?utf-8?B?MVVjTnhMOXpXYmNFV2E5T0xhYmNoSzJwZ1lESzA4QmJnRTA4YTJiVVpTM1Uv?=
 =?utf-8?B?RG5McitDaU5lNFZ6bGl5c21ib3I0a3RlYk9rK3ZONzFZdlNWKzFoVUJDTzE0?=
 =?utf-8?B?SVUzbjZWVGV2ZjJweXFYRGlwMmYxY1NtdEhUMlNPYUg4cnlxbmhJTW1HVTV6?=
 =?utf-8?B?VzZFdjltK3VMV0g3MnFPWVE2S1FNcnVwenFrSXVwZVNZNzZJVStaU1Arakwr?=
 =?utf-8?B?cXZkNERwWGFaYUx2bUkxbVpyeTF5Z1BDd3VUdWtJcWVMY2MyejFyRTR1NFJE?=
 =?utf-8?B?ZXdSUk5POWxBT1lzTy9UUW80MjFwMTZ1YTE3YVZUSDFuSUE0NkVFeHY0eU1O?=
 =?utf-8?B?ZEFKTDRhdkdjbzJNVFZTTFpvaldVblpOdUZEYzdiZEJRR3dOSTFQdHdVK05u?=
 =?utf-8?B?M3pLazUxTlZnZnowRE9TQ25CdUVzOWFoYytIZmErYzY4RDV6TTdrWitBVnBX?=
 =?utf-8?B?K256WGtNZCtTTDdYQmEyM21RNDB1Rlp1RVg3K3l1enQ5UWxUWEc0cEU4ZTc4?=
 =?utf-8?Q?AlsBwvV2fQOmAtJAR7?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 914093d0-b518-4a61-4ccd-08df509e147f
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:59:58.9820
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6ILcR1BeFMa/MHR5rlbIpoKfQkoDuD68n7uMbaTCtQvRlyFp6jEfWlwaKX0amVL7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8979

On Thu, 22 Oct 2026 17:45:59 +0200, Andrew Jones <andrew.jones@linux.dev> wrote:
> IMSIC affinity changes need every possible target mapped. Introduce
> iommu_dma_sw_msi_list() to cache one contiguous IOVA range base for
> a list of targets.

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

-- 
Jason
