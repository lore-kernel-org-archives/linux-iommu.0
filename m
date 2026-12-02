Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234405;
	b=axVcrSfAWrareyoGLGT+FcTYa7z1VWUN2sC4Wc6c56ZpBBd9v+MiiUGU4KMkz49UU7FU
	 AV3mUuzEuaMCpmgSUQeokj4Trn/ydVHOLNibF4CiIqryFin+fLHrW5Atjvju4ZtM729zo
	 naCc/wQXaGCOOsFgFoTQeT+b1phj3tWt/RQWDtLL4vc5V81dD5GsCtW+pvOwOFy7FIFYj
	 h+U73rMtUNthtrVi3Etsi/K93A+HF/EHhcvQqho/JFhBzeBZch1nVG3KtGdS99ygqpl+E
	 ZdbVB2LFgADZ3gJ15jyooc5tg5CCrPG/73ZGdQlhJzOKrprqCIHQ2sDEECW3SCT+gSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234405;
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
	bh=DjsqMzQQD2XUcwJr0crJrmi6QdMQmIZOnt2mMq96oMU=;
	b=5ndx6nBo2rO5bg+Zi9TLHx8ZuYq1XL0Q8YIkTtgjUQ1avOSb/s07uUomlLXAv8hw2LhJ
	 S5HB8DDJWKjUFWEEXANpq97e8JRwQx8SBY2KuxTo2uWs1WzojO+l0cs5ZBDa6GOUQ37gl
	 sjluLsZx61NPE+MPrYjgI+6E2zurNmMIJUHC3cPxD2HGB4Fe2okOQxFL99kJgRiukO7Ic
	 6vL7VTv7cdEjQ3BS/IPflA2Kmlv5lENMBX7kUQXgpJE+QJb3+KAnut2opr9GxO9kOGAHt
	 ALmCvtNnMA6uEVVB7Sr2yfOtdqdACEgnWGCT0bgTOlzexFa6FKPmOMDin7BZEhBVvbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q3dYnnaO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013029.outbound.protection.outlook.com [40.93.196.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4DA606A322
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 18:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q3dYnnaO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xQ0vdYLLyNNIUTCoCxlT6ZHPz/dlbEpVlrIUId/PiWn36qXlE1SszvIlmzYfNjfFDOGGH7mDfrgzhmfaKY+C+17xffGpuHo22dwF6fd+K36EUz3JM7bWDCsjtgZ5P5IB/UloxCi62NlXvHVTEzmbKrujGVSZno5uStTAXFzCoe4Qx6KBKG8NWcSS3sG1tr5n6WBbwC/ieHjoEbdOHsx+DM6mhiG8Hn1fvXkgylO/oPL6ykgMNqE2FvzYZRyWepBW1SPbtCS7ebwy2mfd4CZVOteYQUIE3BkIYYVq9v0Jp2SU1moS49E6+5L50GYO3DZHOJ0UqRfqVTzFOuVGiV1doA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DjsqMzQQD2XUcwJr0crJrmi6QdMQmIZOnt2mMq96oMU=;
 b=OMLKc5aKm4L2actXDZC7u79fDQ9mROsuPxmuS1ydxvXvV9HvKHUYGhRXYruAaP6KDeg1V5x0hyXK7IQDAiQHkxhLxpY5DwuEdXDjxb1Pe5bRwzy78Vvivw81ffs74ca2C2P1z1olL/luSpe3PZBkchlCkDqALQFukDBMFawp5iGQH08WZJ65ZIKN6rtW4+XkwPz0QYv7b7GgJv79Z/j8wgyDN6ySK+ML8jTrRAJhSvnNbsiSV4VGUdVS6V4ERJY8jmxegjwzMWgK7aPTXioGJ3A2p/o11gsgIz8+1cxX8fJumvvwKSNe8HqC1jPWpWBMt9sSCJUQl0GS55h/7ehSeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DjsqMzQQD2XUcwJr0crJrmi6QdMQmIZOnt2mMq96oMU=;
 b=q3dYnnaOSHGNIUr7XBxyA942a9tPua3/fFnQ5dRBtZcIEH3iAjIUOO5Jm5jhs5ubHdMlcgATJ/PY/uXzwE+RiZJfR0NA70XqIGEMNmXctIHbi4oQ7mI9tZWRjq7k/IpL22jbPObDDAAom9FaWs+gtxqaVzoqy9U13K9gZSVwXaqlTyfKTySXup2LffpZEhDw+g/tIRIruLHSiRb3BKah0PVh35RMwC6hS04Jw03NZkdy5lQa/Q7n9PIocYrRhTwIJXGOXo0y/fFYA01sVgC3ZmWvrgXoppwNWwdptl1epW/yN4ApNyvgKG9H4wdeYolYNOuhj2pqyTF4jBuuxzaYwA==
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
Subject: Re: [PATCH v7 5/5] iommu/dma: Enable IOMMU_DMA for 64-bit RISC-V
From: Jason Gunthorpe <jgg@nvidia.com>
To: Andrew Jones <andrew.jones@linux.dev>
Cc: linux-riscv@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca, 
 jgg@nvidia.com, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
 pjw@kernel.org, palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org, 
 kevin.tian@intel.com, fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
In-Reply-To: <20261022154603.1374754-6-andrew.jones@linux.dev>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <20261022154603.1374754-6-andrew.jones@linux.dev>
Date: Wed, 02 Dec 2026 13:59:56 -0400
Message-Id: <179623439658.978469.7732336750473670817.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4PR01CA0439.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10d::12) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 2fc1a572-0e27-4e9f-4019-08df509e147a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|18002099003|22082099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	JKE+Gu+DUK/dMMWskRJA37gYp7jo1cLmwqAMMRfFGrQlYdOQAsj5j1vqxHDpiQ5zCfl/TJk+zU1YJ2cFjQBKh0BIBBpE/YBzlTMaf7fCWU/8Gekz29BUBCPh6tsGNztLTX574ptz33bbeOcJFTUPm+fK2dRdGl/Wv+gYtTASoN8HgsZEGdzy65QmRINl8dvNh3OZtjfnYj0GbIrJq5kot3PW1CiekSS7IrElBn49D6OEYJq86+4s9zJbDZQjzfMXE5jYvlji5qUPMwhmGC92g4kJzugrW00FM7y0cvvB6sMusRv6qSMbi+iUgPlwXj9E7rZPNvcjrsJ5kiLziB8ytKnqdhOeDN4QRRaeGGc9E+QL8ZtNn5fjaPVXhYzyuAxZ/uxSm9Ppfmv4mXUKbpJKfzv33XxCYfgu67EVXb53Qcc+3efg1iOmo0Ol9otoQK3c+eWG7WwoleuK5XHOGAN8Gb4ePMXUeZ/IMOnUwpOvl7QxfgQZC/xmkeAATbslaPEXj1+f961BQTi8D/kdYK5TO/FmHO3ntoMWELLCDqCQ7tAWr6DWbBZriFHKmSMSUG1sE8Avb6wX25Gczw2e+klup3uKUJQn706GE9UxOnUCvDxVcF4ocwlll8ddL9iorsO80xTAYjUQLH+Pgolw9gIL9m7ot14PdboigowYQYFpXrU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N0Vra1FOWUg3U0ZQa2dsRHVCaDAvOHdtNjduVWlZUnRudVZtL0Z6aC9lVkIz?=
 =?utf-8?B?Q1kzdHRIMVgrcSs1REV0L3ZLNDdLcXhRcmF0VHc4TS9YWm4rMnpvQk9wQTJ3?=
 =?utf-8?B?Nk42cnhhMy9ZKzAwSStRaVlOdW1FUXljYzhLMHFlb2crcFUyK3ZaK3RLSnA3?=
 =?utf-8?B?VWVHdC9XT2dBQjVWZDJzUEdBWmJpQ2xqbkRFWHRISTJua2FvaEs2OHBoOUh2?=
 =?utf-8?B?d0hqTkoyMkRITE10Rlg2OU5lNTM2YWxvSGJKYU53MTdKOXN2eitITEhIZW80?=
 =?utf-8?B?N2JNL3V1a0FmRmFoRFJUdWltMkNvc3dlOEZ0VUQ1SXVOS1k4YkkwUDd5Y0dO?=
 =?utf-8?B?ZnJWakV2MEtWdnQvSFp0SEQwSTREL1k1NmczY2NFOFA0VmxYTVBnUE9QZ0o2?=
 =?utf-8?B?ZnJKS0k4T0pBbVM0cWY2L3RmcS9qVERkUFU5ODV2NzZ3UUhWL2psbEVCWWdq?=
 =?utf-8?B?TVIzV2R6eGU0V2J5WmhVWEtuLzl0bjdJQ3Z2OUhCeHJKdDBTdDN5QUxzbDA5?=
 =?utf-8?B?SnlhU1RGcnlDeTJlSVNXQkUrVjVoZEZWcGloakFkZWVEbk1IL2tLdlBXYlp5?=
 =?utf-8?B?d2FoL2FoM3lGQzIvK2FjRjlzbFQxWlhjNE54cFFqVXBjUUpra0p1dE9IY1Nq?=
 =?utf-8?B?SDdmaW1Xa2xSM1BramVDb0o1MUJuUFBNa2ZGdGZqU1J1UXRKZEV3V1E3YXR2?=
 =?utf-8?B?VDVQcHNqWXViRlhBL2FNYkltcE9UdnVZV2t3aVFYZERaL2kzdTUvYmdKY1Fi?=
 =?utf-8?B?Q2lKeXdjY2hqdGJrU202WHZia3hGS2FMSTFuTy9YclhpMlA1NURjb3MyVkgr?=
 =?utf-8?B?b2RrSmRhMlNKNng3UFJFeXNkdXZtQlJVWEs3a3J1c2I5dVV1d2gyQ3lUU2c0?=
 =?utf-8?B?ZFZ2ZmZ0VE1KUUxKZ3QrOEhxeTNRalVmbnB5cWVDdFNGUUVFZG4wQjE3Nytq?=
 =?utf-8?B?amFYeTVKTWFlUmY4SURzSTBJanBWODhsMUZKMk5MTDdKMm1TeHZSOTVCQU04?=
 =?utf-8?B?akx3QzZJdG93QnBPZEYwV2VERmcxUXZsNFhpVzFGcHJuT1orcWRnMWxvdnVw?=
 =?utf-8?B?dTRmVVo0ZUlCa3VwNGtqTzhNUy9lSWZxOE1OK255RXM2TWRGZlpuQ3lBNGE3?=
 =?utf-8?B?Um00UXJzZi8yMFZEWmZYdjUvKyt6SVBqdldjUW1jVjgwMU80SlQzcThhZGpL?=
 =?utf-8?B?WXg1RTVERVl0N3BkWVlkS0p0aGM0MXhJTXpGQmdXRzVvdGNoT0ZwdUdUcWdr?=
 =?utf-8?B?ejFPNjk3YThZUitvalJuM0tmNEtNcGFkVzNxYlBBc3M3Uk1jVzRSU1RIaHhJ?=
 =?utf-8?B?bjNjK2tjT1Rzd242ZzBUL284RUQxTGtyOCtodFM5YytnekI2a3doZnlTa1BJ?=
 =?utf-8?B?VXNSaisrbExuanYyWFB5dHdDSmRXNTliNFdTY2Vxdkc3ckxicDcyeElEbUJG?=
 =?utf-8?B?MzV1bTlFTkwrQ0ZLZ3R3RlhKRlpYSDA5TVB4bnYyZmVOQktBZlVLQjZLTHdE?=
 =?utf-8?B?T0x4c0h6Z3V2ekVEekl6dUtoTGpKQUhvWHBwL3BEZUlXQTNCNW5CNU9JUDVy?=
 =?utf-8?B?TGVaZGFHR3phNzQzd2REOTlDN09JaVpXejNFR21LUFdYTW1IbEdUR1IrTHA0?=
 =?utf-8?B?NVI5bXZia1NUZUZZUk5MQmh5NTBZakIzRG1LUkYybEZpbGxET2xEeFcwSjgz?=
 =?utf-8?B?d203WE5KM25LbGtqNTVTNjUrTkcwQjNpTlZFYWpaME9MRHY1UExpTUN2ZE5y?=
 =?utf-8?B?cHlUTUJSTkpWSjlQT2poWlhLa3hQaGd2aCtLWHZWN3FhS05oblh1SWUrM2Vm?=
 =?utf-8?B?cnpMT1JOZTNZTllTdElDcnBGa1QxM3YxYlQ3NHdVS2JqL3VuR0w2NW9JYWNn?=
 =?utf-8?B?d0F3b0IxNXFnM0RwdWp1SXZzYzB6emJtREFXRTBrT3NGTWNacUdnUzhZNlpZ?=
 =?utf-8?B?c3ZHdGdWdkx2SFN6elF1TWpCcVVnV1dDUzZsdDFoZk9yQVFYQUdSL0ZoVFlT?=
 =?utf-8?B?dzJYUnlueXcvWU9MbFZiZXoxVTdLZnJQMVdMRnBnQS9Hd1JKT3ZQM2FWN0RN?=
 =?utf-8?B?cHh1VU9tbDhvNTZrdEk1cjJTRmpTTUZYanoyRG9kbEptTjFtZURVNGJKVXBm?=
 =?utf-8?B?SEtsOVN5eTNEdG1qb3kyOEdlZkdSL3I1cmowSkEycUNNZ2ZKM0gzTE9tNVdZ?=
 =?utf-8?B?Nmg0QWNmWDgwOER4UTZtV3oxNzNtVFdCckptQWI5VVBDNTR1dzlObkh5dnlN?=
 =?utf-8?B?T24vQ0FnUytObGl4b29Uc0dyTHgxcmxkb2hKR1NWOHpEZVJEeXR3QkNJTHRH?=
 =?utf-8?Q?juMZc/sXvCpRNy8duD?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fc1a572-0e27-4e9f-4019-08df509e147a
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:59:58.9711
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8ttRziinYzeKQgqrzzNVQLk4KTRIFSLf2OloNeqnmnFggJuw9Fw3XtOTu7NRchXX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8979

> Enable IOMMU_DMA for 64-bit RISC-V now that the RISC-V
> IOMMU driver supports MSI remapping.
> 
> Signed-off-by: Tomasz Jeznach <tjeznach@rivosinc.com>
> Signed-off-by: Andrew Jones <andrew.jones@oss.qualcomm.com>
> Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
> Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
> Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
> ---
>  drivers/iommu/Kconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
> index 6e07bd69467a3d..1c9f2ad10f3618 100644
> --- a/drivers/iommu/Kconfig
> +++ b/drivers/iommu/Kconfig
> @@ -151,7 +151,7 @@ config OF_IOMMU
>  
>  # IOMMU-agnostic DMA-mapping layer
>  config IOMMU_DMA
> -	def_bool ARM64 || X86 || S390
> +	def_bool ARM64 || X86 || S390 || (RISCV && 64BIT)

Why not 32 bit too? Explain in the commit message

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

-- 
Jason
