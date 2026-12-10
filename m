Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931635;
	b=AOEvucy27/+l0sZHtomwwMX3lgarf+wtcE4HWxLmbufqM4sKGkItcg9YDpNHI+zb44WX
	 DUn/kGoUPSG7h3j/8YlJlFKxNHNQ3ujWrmnRdiFjZonE6lT6wPvcNyRSWlNGNaQ5rFIYF
	 wedm+1TupuE/+7iSGxlyabAqXIe5U/c2Q6PWwx+wErOCpLjpz6DZdwFUSpkODOaTcHUmq
	 G4nJztobDPLb4T4idXbkUKWizls6BSbdqViuSm8dm2u9ppQw3LqRlixeUjCBaoBPmwhjX
	 Q3CPG0ZCpF+VmKzZ6V7+BkmXQ2lMi55jkZt6hs8X1W9CAaLFF0t9mcXwDjstj5Ic/WA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931635;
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
	bh=iCeBFJdzXT7yMflkPvGZeQkqOlALkq0Qu+lenns+1Ng=;
	b=PMkmw8/LjCFNWNdNA+bdzbklEcumfpvY+786IlHuEBWzQczZWFCDG2o6vgXPS8DeQbok
	 kcPNTyJXeVAQhFtYPpVe5frm/9PZr5tInL5U8tRvuJX3zuWHOa2IKQqtazE/IYaT/ZQoy
	 V3+i+0mlFAS1SlTmq+PD+jnSKxhWYbK+P1anMDnbjtH0+9uyHgaQTh74ak4+u5+NkKgzU
	 fXIexCIvwkzlkYwCV46BhIaCTa3rE9YedHQwzmQz7TYJCW/7lu1xJrTK7dYgOQ1Nrx7AB
	 CLhrc2ABxr4JhE/G8ptksdMRKAcqNkoSGyYJwOwBLg5/HenLSXyFONEwSR0umd92ydA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RZPAIJoM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.49
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012049.outbound.protection.outlook.com [52.101.53.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DEE606A33B
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 19:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DEE606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RZPAIJoM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=glQ+ovOSMl+GWUpqzpQnGhwAznhAG628/pwmec83Jja0ODCdgxtwQ+MNwvmpMW//ShHoFMpeO7Aur23ukfvOQ6zAx+mGPozYqUdg6kTKww17DxrFq6QlwxrxbljhNngWKSznydlvmvLD3F62Rbcg3n4+xdwnPKXAxwPMZqBorKv2CybMkll+J8qYkhqFEVaS6Z7aqE039uKyetYcQPD8W2FZw94jb9dGVAvp1fUzrpYg1e18pK8OOT9KpeWokyV8yU6OpiF9D1eJuWrth5qG3qz4eOgF2FTjH8Yq+ffqEIiSWz8P8LbsUd2Enh+v5aWOAioRYCHTIowhat0qR3k02Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iCeBFJdzXT7yMflkPvGZeQkqOlALkq0Qu+lenns+1Ng=;
 b=CP/kyToQ5Y811qU4FMqShpvbkO/WqXfEIu4PLedDO6kDxlLXPzMIstVVoC8s8K6M5rSwEOOMOV6rTIJJA+iJ3QrQLHIv4sIDvVA09FBtF8RPdaQ4dW6BgJHxaLwvmEvA/mRRB2h+BPj+a0Lx7tdsqjJwEbyVOpT+w5bbuudUxDzZUxmCCf1Jkl+1DBwPnkVNzIal2HpC3M1sZac47CnJZE+xhH3mS8/2t4PJjp8X3OeRyhTRwDyGk3U4bWyN4SELtHh7F7qlzEhmKlgJ/pR1uYtSAaFfzz5Rq+Epd2sDmmCeZP7ZCVi5dgv/uCBVMg+UiamgPBSbvyQ3t0GdcJexSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iCeBFJdzXT7yMflkPvGZeQkqOlALkq0Qu+lenns+1Ng=;
 b=RZPAIJoMtvBIA4Z1fLp+g98Ne/njQGuVuzKferYCSOurn9PDBtpb0dnCJvDXn5ZTYKwm97XyGKrmMRoi41sGsdMCYReeJdMxS+axiEpTASlbP5nwX148o03D1tmACgds5dkYkGqCBjtZ1lIqHGnFka/ZW/OnyQ35yFrRe7Comj4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 DM6PR12MB4466.namprd12.prod.outlook.com (2603:10b6:5:2ae::10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Thu, 10 Dec 2026 19:40:31 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 19:40:30 +0000
Message-ID: <787102f7-8f84-45e5-97e7-df31e90e970d@amd.com>
Date: Thu, 10 Dec 2026 13:40:27 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/amd: Keep PerfOpt off while an iGPU is assigned
Content-Language: en-US
To: Chris Mason <mason@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Vasant Hegde <vasant.hegde@amd.com>, iommu@lists.linux.dev
Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 linux-kernel@vger.kernel.org
References: <20261210190452.31717-1-mason@kernel.org>
 <c76272b9-49bc-4d0d-b212-8536f7e46cf8@amd.com>
 <53c0ba9e-0299-40a5-9e33-87255ab16cc1@app.fastmail.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <53c0ba9e-0299-40a5-9e33-87255ab16cc1@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH2PR20CA0010.namprd20.prod.outlook.com
 (2603:10b6:610:58::20) To DM4PR12MB5867.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|DM6PR12MB4466:EE_
X-MS-Office365-Filtering-Correlation-Id: c7aca018-0fe5-4b90-43e0-08df56f572a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|18002099003|261022105027099003|261102123227099003|10067099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261009223027099003|5023799004|56012099006|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	SB69kkOTy62+okSRmXo7az0UIKl83pDmkJviGdeCcS/oqk54kZ9HjvqlZBWt2a8a4ncXJVznNkTC4giP3h3v0ZwelnTD5CzyMni+qFyEvP1mY87QXfll9QFhTWuo5hMY4LsdusSeth3yWPwBL1yyuEr8d0iE0c0e7uWnlJfFbOABFhOt3wPttLe6w1J7ctBPdJyALkR3bJt+f9JgJOY6aLcSYPmaUZFSP0uzdVt4lD5WPuVaP5mbaUktq2AI4VnfUh4htdzQsduI0aw6k0yUKLKWWeoUCm9FLfTgC7/vRQjv0AKzODEWPrh+krr3uezQnV1RHqFsk339jxQ6oh9O29ejYXCrWaz1feM0IExCYKQ4A4gIf/AIQAVzzXIP4kV7UTbsQFPPMQ/xG87O4xwCWwry92J+Z8k+xsxVATGhWgwrzUmEbi9fgUORiOWXxWkq7WC6090j/hVeTH5laMGqGww03DeYj9xq2mjP4zhw+DDLT01hHRPECToxfRja89hNCQLD+ZIX/1WUZlOp4QAGcAGcUk/l/fhd5n1mOkz7nHyK0uuDktKfsZKsBlE5e/58eTHUCd/rLlxCtFhIHrQSp6gK06Lrrs7nKkPderJwChdyBUHIypjJ/j3ulw3FjHvH
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(10067099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261009223027099003)(5023799004)(56012099006)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M082VFdINjY3Qk10cHJpdkhYZ1l2c3JiZk5ycjB0allDQ2lwQ0pRNWU1QlUw?=
 =?utf-8?B?cHdWcGhreVh6VEd3QW45V3NZOVhqMHc2RkI5UUtYLzhicmtxL0dIZ2RuNzRC?=
 =?utf-8?B?UENSaW0yOTNCTWdvVG9nTzYrZjhabkM2c09jQ3NEMkpjUnJMbytUSS9JcUcr?=
 =?utf-8?B?U2hmc1l6MjY3clBwVnJ4ZjU1UXNKY0FmY1R4MFRuU1pSVGsvNlN0c0pTWVV4?=
 =?utf-8?B?MTFMTURrRUxybm5FM1VValZ2YTJOQ2VrbHp0MFM3Zm9LMjZuSDZmZUpVZGxT?=
 =?utf-8?B?TU8vSURrLzErbFAxWDN5M1dwVi9RczhialVnYjFBMUJHblU0dFl2TG5WeVE4?=
 =?utf-8?B?Qy9MY1dqQnBYekVURXFXY3dBWmdtYldzQUdzUWhSdmVINWRQMElvd1dNQU14?=
 =?utf-8?B?ejFqWXFPRzdOaTdPdEtycU4wRll3NGRGa0tQSFU0eHpyTWh1RlE5b1hrZkEr?=
 =?utf-8?B?cU5WVXlTalluVmJGbXAraFdWdlFSS3hMV0NsanB5Y2lqQlRMVVNRSDcxKzFa?=
 =?utf-8?B?citqcGpSTjJxSmc2S3ZGcmJaYXFLOUZFS2FwWHpzSjIveUtTUzR1eTNMR0Zh?=
 =?utf-8?B?ZGxjTXJpRFl3MzAyK3VaSWg2R0ZNb3BjTnRGNVJpM3FydWt3VmRSNjRlYXZO?=
 =?utf-8?B?WUlHOWdFWm1Dak9MZjdPK284UW9oOVM4MjFVWmZsajBvbFZLeDh5VjZuZm5a?=
 =?utf-8?B?c3h5WmhwZkpmWFJIcG91M2UvTUZTUUViajhqb0FhNUhCRE5uV04vYXMrencw?=
 =?utf-8?B?dFJnWU9GdUpSK1NWU01pVHhXZEVZcmtRZG50TFNBMDVvTlRUL2MzZmlGVzg4?=
 =?utf-8?B?S3ZkeXdvYXRnYnlhNnhja2tCNEJsZ0RvK2lGalAyOEQ5ZjhjL1YrWHFVYmlR?=
 =?utf-8?B?eGI4ckhIK2ZEVjZVOXpsWUplMnl1ZHI3MmtWSHAxWFcrVFowOWUvTHBNV3BL?=
 =?utf-8?B?SUozS01vOC9hVmtNeDlMd09vSk5lOXgwNituYm5pWXNVRE1vMHFxbHdQTTBZ?=
 =?utf-8?B?aVRpVGZkTWo1Rjd6Y2RCc25McTdwWHpzRTE4U29PUnI3YURpZysxOW5PTWIr?=
 =?utf-8?B?eFdLb3dVQ1dkeVhITEg4SElqY2tPZFNKZS92Z3BkdXcxT3p5SzVwOGJKaHdi?=
 =?utf-8?B?OUhNYjZURzhVWGpOZlhIeVB2Wkd3by9RUFFXdlMvSFBmQThONnBXSVRKTkxp?=
 =?utf-8?B?RmkwQW8rVGhPUjhjemRKMjFaRnZhbkU2bkJNQVdwbDFYQjUxa1h0dzdndG9a?=
 =?utf-8?B?akl4RjdpNXZGRW96dVZ5YkVMbjFuYys5QWJEUWpqdTgyRlpaS1JxMmFBUHlC?=
 =?utf-8?B?ZWNMMVZBNGFaaWdYWHdEeitiRXFmY01sUUZVVzhEMTJ3YkdWSHRLb05NTjQw?=
 =?utf-8?B?M0FPM2pJQlpMaVpxTUphMkJlMm9kZHhaK21KSEZ1SUtlZ3NKb0REeWpDMzJ6?=
 =?utf-8?B?UW9jaEsxZERmbDFDcXpoMi9TQXMyUzIrN2FNQ09ta0w5Ym42ektueTlhZXI1?=
 =?utf-8?B?eUJiNWpxQmdFMWlMdk54ZGZpb0FmbFlrN2JkTHJseFF4YmpWM0lQRzA2MmNz?=
 =?utf-8?B?Zi9ZdmFXSkU2UWFvdENpYi81MmFHdXFqQVIxVDVaWUwrczNTQlNmNjZqdjRm?=
 =?utf-8?B?eHY1SkJ6dk1Ec0F4a3FJaFdWOU1oOUdpWUpTSDdzUUlKL0RFZnNMQXh0NlZD?=
 =?utf-8?B?ZUNXSzlzRE1qSWh1ZzlBWmtyY2dMQ1hQeE9aZFJMNHQyVVBhWnVYdGsxdDZp?=
 =?utf-8?B?TDZMUFkyUWh3SU4yL0I2dEl2OXdQNVhiS1g1VU5IN2lnMTd4RUZybnVxRnVT?=
 =?utf-8?B?MjVUMWllMkJHSDNvQzV0eDRJRHlVTktUU1BSUmlkMlhBR2R3OEVhTnVjWVNy?=
 =?utf-8?B?TzBRTytPbkV6QXhoRGdRNVZqWGpwaGdraG9Pamh3alE1eUE5Y0lWWlRjUE84?=
 =?utf-8?B?dzZjanZvVW9id2srTWtpSEF4NHRHSWEwbTJOUWhNZm9uMDMrbXFMSVdWckdQ?=
 =?utf-8?B?UzZhTzF4TXBWakowN0x0RjA2K1d6RmdUTmdPcUhpQ3NOdS9TM2FaMUorK0RU?=
 =?utf-8?B?NkFwZGdMTjgrM2U5R1JhVHRqenZqSmdKdDI5SDBiYy9YQ3JnN0pWb2NVM3Av?=
 =?utf-8?B?NVExUUk1cjJ6ekM1NTZldm05UkhyNDBWblVveVNJVDVieFBlejhTeGhhdVlZ?=
 =?utf-8?B?UEhnWVFMZG90RjMrM2x6M3pzTzh2dlpBdU10emRZVUJ4VnhHd0FxSXFiVmxE?=
 =?utf-8?B?ekFBMkl3Z3ZuUXlXaVc2U2t4UTAwKzRsZFErazExZGEyWW1RbnJFc1JaZmo0?=
 =?utf-8?Q?Mxc2o5dMrNV8nJN7Qc?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7aca018-0fe5-4b90-43e0-08df56f572a1
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 19:40:30.6593
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8A1XMogJ4hRBqDhMZjMUxuUy2JeCZa3SHhTGaG6SXTeqY+SkCrJnI/mWRQOsY0eP6qmsYdbmFpIm8UaKY0AI0w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4466



On 12/10/26 13:37, Chris Mason wrote:
> On Thu, Dec 10, 2026, at 2:26 PM, Mario Limonciello wrote:
>> On 12/10/26 13:21, Chris Mason wrote:
>>> The driver turns off translation for a guest's integrated GPU when an
>>> older discrete AMD GPU is returned to the host.
>>>
>>> set_device_perfopt() assumes that only the integrated GPU toggles
>>> PerfOpt, a per-IOMMU bit that lets this GPU bypass translation. But the
>>> driver misidentifies older discrete GPUs as integrated, so they toggle
>>> it too:
>>>
>>>       integrated GPU is assigned to a guest
>>>         blocked_domain_attach_device()    /* PerfOpt off */
>>>       discrete GPU is returned to the host
>>>         amd_iommu_identity_attach()       /* PerfOpt on again */
>>>
>>> The fix used here is to keep PerfOpt off unless every GPU that might be
>>> integrated is in the identity domain. The discrete GPUs that radeon and
>>> amdgpu list are recognized by device ID, and no longer turn PerfOpt on
>>> or off.
>>>
>>> Fixes: b32ecac779bb ("iommu/amd: Enable PerfOpt automatically for integrated GPUs")
>>> Signed-off-by: Chris Mason <mason@kernel.org>
>>> ---
>>> This is an AI generated fix for a regression in v7.4-rc2.  It was only
>>> tested in QEMU with an emulated PerfOpt bit, not on real hardware.
>>>
>>> Mario's "iommu/amd: Don't force identity mode for dGPUs with a ROM BAR"
>>> also avoids the bug for cards that have a ROM BAR, but it looks like it
>>> misses cards without one, and virtual functions.  The two patches don't
>>> conflict.
>>>
>>
>> Hi,
>>
>> This was raised to me separatlely by Krzysztof too.
>>
>> Can you try this patch instead?
>>
>> https://lore.kernel.org/linux-iommu/20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com/
>>
>> Thanks,
>>
>>> https://lore.kernel.org/all/20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com/
> 
> Claude mentioned your patch in the notes above.  It's concerned:
> 
> "avoids the bug for cards that have a ROM BAR,  but it looks like it misses
> cards without one, and virtual functions."
> 
> I don't have the hardware to test, but happy to drop my version.
> 
> -chris

Someone else tell me - are those real hardwares or hallucinations?

Old AMD GPUs with virtual functions or old GPUs without a ROM bar?
