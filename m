Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797895330;
	b=JQtE6dPqt9ag3J51oFgxBTABjxrwNPrO3aLMy1u2AqrQEKKJKGuQ4qrKLFzwEcr0z9zK
	 +EP7DQVJ0tszm/1UQza9jmgSEjLgD+hKrC6JED4997b+PzuL9fipWs/kFZ/uaGAoL3uz+
	 3JSR377EA1X6LGokuvaxdh4n3zafkzodKJWwd2y1N4gCBPiLRjRZsj2ohVoaGKbMs0AYE
	 pyXxfgCNpkaagDd/xNzCKe7f8DhWOwjv2VA0tV4ft/LPo+7Cx1Ljgoi/bKKbnVsBB+L+t
	 PwU7X3U61ahdCViVIc/vEXow7neABCqg6KBI1zv+9zJQLuB9FkjtshqcArGCLUkWAxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895330;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ajMAmIXBor+QrCyOve3hUMO2eQ0dJqaQqJnBmh7nAAw=;
	b=YHkiY3cPNpl3mktqx577XxafJc5NNgT+AfCTnovjGvJ5Iv3zBUQ588f0fBib6FXehnD1
	 JsIEbn+Sev6chi6FXTFscMj3XeHdKfcKoi8J76d2QU0JI1lduOf1p/SD4fk2JuM0cYEWX
	 v7GfHkCou/imU+u5Z/r2I3ekY7e35DGki6sKNafg7V4ZVAylsC6KX40pq4WDcxGNSm2aI
	 LOUR20nMGNq1+zFmFwGes3Eppm6uvsLTurRA7Csc5B9I8/8LxnPMcxWy+yrxY3M7AVeYH
	 UX7sYdVJ4CwPmdGh5ueobmDe+7i7An/VYPkdHo6VFA/r5acdJqQ5q+LsfvMAgVESZeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NELXUIR9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.53
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013053.outbound.protection.outlook.com [40.93.201.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A559606A333;
	Mon, 21 Dec 2026 23:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A559606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NELXUIR9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ByJ2Mx03hXRmf2jtCTXV4iYcZeYVa+SpZEedH/8eBo5FAPAQW79T1oij5TWTFcFUNv0enheD7CbgZUAFsv3hffDF2HpGsyT+98Vdc2z3yTfXXuSstJZKUMvdYInfDYi1RiVS18lnYVjhwXNAN8vJ2Lk9oBA17+d6p9xekFrjLYnHRSLV4uXRpNVjIWklxOPiFsZGT4BAjYJM0nH5f0BLaQV+ZwE3evWTxUIKvdr9ycT1sSjotsNrhxst/Mo4XExUAU/sjNb70IdVR+pzds3YVTvdF2mBr1shiN6geLpX9aevqnunyyNkasnBzZz7T/lUWWhvBs/4nbgmpOSjG9k67A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ajMAmIXBor+QrCyOve3hUMO2eQ0dJqaQqJnBmh7nAAw=;
 b=wJTx9AK5KMZfAyJsRifRRhWrEyoQJ5ydOLHWLdJXFwAgHYITou9CsYtHOw7k9hoZHHhjWE9j10n7P0lOEfh03HGs0tuOSymcPTCf32gV2FMBNMnQyTxbo4uN7mgz3iivRVcm+Bi79NAWQUYN0iWhHIH6BtAJIzJIqFeesibg2BkAqwoyLjVwzj8UO1i0wQVpYkQbR9UyI1CgbS7oy444P3hfY7uaKcwZ5QUCpaF1lKS+wv0Y4PJnAC/530nXDLkCIIPpFurgdL4Lfg0WCL+I89i9Faub8q2/BIWsD4rr3xb03qAlcrOxDxaNcPxsNXNx9MhyuTJSsxnq+REsGYXGIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ajMAmIXBor+QrCyOve3hUMO2eQ0dJqaQqJnBmh7nAAw=;
 b=NELXUIR9t1TGBh6NOjGVwrZ3GyFvAmvQlvI3zJuDwUXrj1Tx11a0E+65Rdl0XtYhMuITYxwEWY8zd+Gd5otoq1Z9Rrn1g7rH9ujcsQ3/U1jrhvq8akuP7brENYx18NflEFjOwzECvZkdPMLYSbigHFCwn2lSOjcOILbPywYqAH4G8SjdGiXxa71ZAdscAwvpHEtbPwocah0rmPThRF+QFIkHZ6kkeDdKoFTWMXnbUpFDuYnQFkPtSNBfFl1rdXhThXEnBBD81LJyUxDLNduwkWHv4/ULx/RRL/hJektOZ20F7oA2mgWIlDz9uVsrYVlZoZCLkdVhnn5Z8a3CMX2UZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA1PR12MB7759.namprd12.prod.outlook.com
 (2603:10b6:208:420::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 23:22:05 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:22:05 +0000
Date: Mon, 21 Dec 2026 19:22:04 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Mostafa Saleh <smostafa@google.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	aneesh.kumar@kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	driver-core@lists.linux.dev, Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <20261221232204.GC357007@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayLIW_pfXCMyldTX@google.com>
X-ClientProxiedBy: YT4P288CA0062.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d2::17) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA1PR12MB7759:EE_
X-MS-Office365-Filtering-Correlation-Id: c3e44e4b-48ec-43cd-4cdf-08df5fb939cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|11062099010|10067099003|261026121527099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|7136999003|4143699003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	pXu+AZ8giENuhLUo75SLSgl2LOqA26CS6cs1MwqOI2ZlqStx3cL5rO9Qo1bqaFKnW4v1IH0VPFdDBPB/5Ymc9XmrPkQfkRIwnOGMhiRkXbqYv6c5xWHNWsdkR36J/lfv8MywtbFkNrccmzpcvVLKwwa85zevAp/kU2dW+vr9XOc21HRe+iTnEqDzSYrzh1wDQCnTee6VKq5k8OaZQtLJ0NMxlFxjTHq/1Z1cRw3ZUB0846ab8dsu6u+kahvV2TjIVpbkOnaRiHBEUfRfImkVai56n/N/3zyQYNvliePm/bBQjF//6XJMmNtmMPeg6sNUjwSKEMgrblHK9N+UBG1ZuVCy1YYMWJblXE2ZUIiSBBOOt3pofKTj2Acuop4aqwzns5g0C/OAAW+ZyWxOHqxOVGVHuPd5SAFU9GCg5FwhIfh7A9Sl1QPV0I+PDaKBhAvqmJDOkc8cEBf37vasJaEDf8/ce+EzPX4CCj76zWRXWVdzRJUjyNT/UhHEzlMBTFvV5FEan124AJ4VX3oUOD8CWqw+LfCeGeWqtciL55C1/cTOZviypUxucioYWz7tApZgrxzqycyjWzADEGpG70ErQ7fSHN0OOY0/s2YJZ1U5yChUJ3wkT/T1XZw7AnEzh2m5UMjnTDiXIxF3t07N+ypnl6VoZLZh+Jtn6tYq+nVbvHI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(11062099010)(10067099003)(261026121527099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(7136999003)(4143699003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5F6hn1+zjddTilHdrhOelp0lzOCQTjKpiUOFzcwLx15zsbOM3juC6yxY3Alk?=
 =?us-ascii?Q?FoAnMaSySwEixIoRLNL+FeP6lhPhwrafGY7uLXBfx8b9JDUGvqExADM4/SkB?=
 =?us-ascii?Q?XgwKs0aklAPgMV2+QeHK/MS7I5Week1PdhW/eQqsm6VK7xiUVTjbinsjbpyx?=
 =?us-ascii?Q?V3wymo97drUBE7KUXs2+tkvdSisMPdpJ7uD/WdaoTs1cp7hzr5qfHGj9oRIE?=
 =?us-ascii?Q?130TT6NSm7RpqlVA+U2h7MxcbZd7C7KWxIsLSEeMg+QLHOufKNYSvcJ0h85q?=
 =?us-ascii?Q?O1MFITVt8ppLxa50AAhWZXj8am11V0oksNzxYLEESfvhOoD3AnKhh8Pmq9D0?=
 =?us-ascii?Q?6F+c/NseAe96a9CWbLARBuAYaaOm2AEKrHqYl1RqDfVONMFcmB+Ag0teBCgp?=
 =?us-ascii?Q?0qdc8UIku8gYSPuyZSFr/EX+mWAC5uV21DewoFqzZhEcbksBZXnGiyxoboR2?=
 =?us-ascii?Q?vE/vuzre7bhufHaYJ3MIww9+AY7uuO28Pe3lRORrE79/m9/oR/iQmzFtxVyt?=
 =?us-ascii?Q?jGtckOJp+quopDh9Z8QcpI7yTy1w8bQkfBJ2Zf4yOR3jiIf2PexB/b2g62RA?=
 =?us-ascii?Q?5M0X0KIAVkUjR+EKTKvDfHHOk2xNPRYmUMxraGCmZpVvLmqdxZnL+XWIp5zS?=
 =?us-ascii?Q?023FgE8pl/58AOfvf7Ddr7sAMmxvdHyciYP7haCdEfQfOExx0Vjz3tB/UR83?=
 =?us-ascii?Q?AQLVhxmZ1IpciMh6Equ+z7leuw9fef7yPAt/kGWDFD1Kqj8dvX8RacUUitsS?=
 =?us-ascii?Q?SVwb6/6UudkCJH9RZJ5Ff2x5uFmwtlJQVynv/mODPTeC2Ll+ofybgp2ZwHFv?=
 =?us-ascii?Q?9Aj22uFfGrh6Tlgi+AKAqKL03BHzqI498BitKPXbXGh+rydql+Fq1owJOnnC?=
 =?us-ascii?Q?cawUr0Gs8t2TQF1sJhd4FOD/ERp7YqrkjER9bx8tNeWqb0u0e3MzQgOGRNHs?=
 =?us-ascii?Q?iFfQgdORH9aRDlaN+FfjcwDCQMy8d03UiMVgM0+Hi5pgLdy1pAw81IVZT4UA?=
 =?us-ascii?Q?oVbX47/sR9Juiv3WcorMU0Gtoj+eePbKNn8Y8st3d1cEY+bMtbtV1ccIJrm/?=
 =?us-ascii?Q?kApQ7OG4VAtyH9suqkKqzvPXf5KFH4cKAV7wSgtUXr/wGFox+6PW7K7w1Kbs?=
 =?us-ascii?Q?clQeCDad64s+438fkablsJj/oZj/sB+CxgSxu2LihXdtcHCoNZ6mTme5rqr/?=
 =?us-ascii?Q?gUnP1g2CAutaOfLIPdKwxCApkC5Rs7Z+1S4UIIRfbred5HtdZgtll2E7BgQC?=
 =?us-ascii?Q?3OlkmLEyYRachessySskk9XN4/sfIcl+OrGCArV/ZPf78z6f6b6JkbecOydM?=
 =?us-ascii?Q?S8GI3CjwKcFaKlHMc/t3mAAFMJVvlS26I4yIPtWBSOhP5IOkJCiiN8kExt7K?=
 =?us-ascii?Q?t2glv6gCjlpIex0aMYioboAdI2abQySvdqWdv4BczodMlsKy8j5176jcAVCt?=
 =?us-ascii?Q?kqPi5I6XG5s+S4XrGdwO1BCItk4Yxp2ExPvQiUZRr9VPDQsTCeWumsW6vcjS?=
 =?us-ascii?Q?mu7uAjE8RgAnB3/WyWipbLkNhIuc/WmYfwKBdAWweL28MEDUFYMbemocZHRH?=
 =?us-ascii?Q?ORha+7EdnJLJefr9WCfB6y/7isz4uccjYYwMjGmpgPpCObRHEcCyHbVR7Wjn?=
 =?us-ascii?Q?dKyQDGij9WOQ4ds1zuB1UWKlya7Ltp9/dBK94zPxKW7GnzDOoBpw/34/GPoL?=
 =?us-ascii?Q?AXuAbRv9ZdT39FVRls8Nq2oMdILZGfK+NGaqSZUoeVsEyN9W?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c3e44e4b-48ec-43cd-4cdf-08df5fb939cc
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:22:05.4352
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9rZZ6nxXXCmcDeBN+U9AwXayDBBNzBTDI5/PC5m+YePiYoW045eu47GfA5Pb1C6j
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7759

On Wed, Dec 16, 2026 at 05:20:27PM +0000, Mostafa Saleh wrote:
> > @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
> >  	struct platform_device *pdev;
> >  	struct device_node *np;
> >  
> > +	/*
> > +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> > +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> > +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> > +	 * standard SMMU for now.
> > +	 */
> > +	if (is_realm_world())
> > +		return;
> > +
> 
> This seems like the wrong place to have such checks. Shouldn't the RMM
> or the guest bootloader enforce that and not the driver code (i.e
> there is no handle for it and this function will return anyway in the
> next line?)

I think it was correct in the following thread: no, this specific
check is guarding the kernel for forward compatability to when the RMM
can support CMDQV and is booted on a VM that properly and rightly
describes CMDQV in FW tables. This kernel must ignore that instruction
because it doesn't know how to secure it.

ACPI works weirdly in a CC VM.

The ACPI itself it not directly trustable, but we measure it and
report it to verification for inspection. This is a measure then use
model.

However, it is unreasonable for the verification to check everything.
So there is this other process where the guest kernel reads something
from ACPI then it does a trusted call, eg to RMM, and gets back the
same information then compares the two are identical.

This reduces the amount of harmful stuff the verification has to worry
about.

Checking the ACPI and then following it as normal is seen to be an
easier fit into the existing kernel. Some key points get hooked and
confirm the ACPI is good before we start using it, but we don't change
most of the usage really.

In this case to use CMDQV the kernel has to do a callback to RMM to
validate the CMDQV parameters from ACPI are legitimate. That callback
is missing in this kernel because it hasn't been defined in a spec
yet, hence the above.

This is the only place in the code we can put such checks. Nobody
wants the bootloader parsing and checking ACPI, that doesn't even
compose correctly with DRTM. RMM absolutely doesn't touch ACPI in any
way.

The only places are the measured trusted kernel code, or an external
verifier. Things that are easy to do in the kernel and can be done
automatically should be done there and not done in the verifier.

Jason
