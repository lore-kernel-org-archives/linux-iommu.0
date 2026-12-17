Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518661;
	b=M68b78Y2SCuPCBz7kn1+o0neFIJbMhFAm27W23zkwGBYh26CYby7pHq3hcLWl0wZHvQn
	 AFJa1dY83xbl2oXoCbtTqpmN5uloRFUoulcWo5hfSK3o06d6eGqjMLdDkXmSTrcQhdX24
	 isYsRXj9QgHM90XEN6YcEFY+D0IPPKSVdoJgcD71coZ7GLVGwSIjZ6vFz0faE8dl40Gjk
	 lNJ2lx77qUfluNYzZJ955txMFbAGWkRDVOGJZJYlS1mglfnUkqXdq0jc3RKg9lhS1e5zW
	 xkdXD21REyc4XkeOzH2ba4X6WkShEq6jFL0xkWUEpTROgt0r/Q4fRDjX8R8xr1jIydA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518661;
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
	bh=033NRpaztm5+2qOoMSmK1c6fjJQrAtB9wSRLJCkRnfI=;
	b=MYxaVvfqGdE5z0JBQP4dtftXx6S61p5uMwnHMWF8+DpAgYK54An2hP0jpIBmsVQIwXDX
	 LVt25Ei6tfv968IazYSRr5BWLGN0BmnojEbexjsCV1t7w1ToCK1KzYD7zbkpDVjl2mibe
	 g218S0RGyf0j17c3Y3GXO3gdbbmrU4mANoEgN6X2k0wJV/LNb9D/tRmGPnjIeOnK6Lle7
	 2c1yS/OQd6ixp/JpN6qwGBVc7/aJPdAXCNYhb9h8F+j0o+GkhY41d3rsyO7LzRSMvMyO0
	 eGJwtMQo3ymbfzjPbdA285EVei01ENtKxcvN8HXx7syNziKbMuYcXyAZZitCRDflKbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ihB5s6iL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.30
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012030.outbound.protection.outlook.com [52.101.53.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD7C606A32E
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 14:44:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD7C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ihB5s6iL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k4Hi0T7xWcr2rIXmUsw9nEF19cOHeSxMHWZ5SeZOlb/QthyGJ6KFJmzdE/MBJ1svqxhrQGWIuJeYs2Wz+ZUeJw3gxR9PrDfCtCZxjH13RynicCGhkujsRoA/EXVg/v+c6hiCtNdyNZrUCkyM18cngdYJSVwM+9JQRzRpYjat2qDqlRbpPpmshxW9xyC12E1L5Aj5rHX3NJEi/jH7ayfycOPw6365OaKOyl4Fk2RRMAQ0xR0XZxaQg5Hoyg70hYGPaLa2sb0WxGLqa/39JFkuxpmJ9DziAfUvql7pnsovg4bjae5k+eUm9hsR7OKVBjM3IPCt2+HEpp5lh9bsM6cRkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=033NRpaztm5+2qOoMSmK1c6fjJQrAtB9wSRLJCkRnfI=;
 b=xSTPPTcfc6v3I8lNFYvg8ukrLOQJGdtomCPJiP86qMu1drt4Po9dbtpiZjCPa/4VbVk2jzJEVNMeItQoEleJ8qOJJeKPfTWY8UefqSDNECtN9MM86SuEMcy8wBL+r76YXFDNR0A1jiWkt9pHSZh6Q3xzOzSpmLonc7c6QVHavyYNLt5A/Su/E5gOCATDXppmHWkjBuvlow+g/0ZqlX54qfdZgiaTHO2kYsWFl0HuVGmltZqRNSV6dwCtT6tmFSvr5TPsZfYvYvsAVRh7xXxZEOsqTObHGl//Ncr0IBAW1L8E+GlmIDrSK24zD4pLR0lTJ55YsRiM4mdOBwGiSEDhDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=033NRpaztm5+2qOoMSmK1c6fjJQrAtB9wSRLJCkRnfI=;
 b=ihB5s6iLJmhd2aDy4AXO40AyMwJ2xocgXNv+UuS6ZP34/uJQQvDE1b+T1lP8Dd4JWnjRTDu33ss3DB7EoRV+FxAojAcP55f1cLuqRddetssk3lMKAqopuppXG0uyYgkTiy++GBcUglyP6eiZuZamgeYTsOvkMqoEwkXutUQrngg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by SN7PR12MB8058.namprd12.prod.outlook.com (2603:10b6:806:348::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 14:44:14 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 14:44:13 +0000
Message-ID: <b9244e37-3f0b-4dad-ad65-63fb4911d6e6@amd.com>
Date: Thu, 17 Dec 2026 20:14:06 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/amd: Wait for the log to halt before restarting it
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>, joro@8bytes.org,
 suravee.suthikulpanit@amd.com, will@kernel.org, robin.murphy@arm.com
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261215131618.3120610-1-guanghuifeng@linux.alibaba.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261215131618.3120610-1-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0263.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::11) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|SN7PR12MB8058:EE_
X-MS-Office365-Filtering-Correlation-Id: bb8c3bcf-677d-4e52-d2f9-08df5c4c3726
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|261022105027099003|10067099003|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261021123027099003|261009223027099003|261026140227099003|261022075727099003|261022113327099003|6133799003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	VWiIAYNdSEmuC/tJ/XEf3aG+vmlkvdjrTOIYlrNv/UarjdaHbjAiN8NQEID2CmltOqsLG7gCX4vc4H4ZXykPPBabMAagIxtCZAhEo41QQcoyHqpqvHTIAoGkvTCo8KiQWE/G7fbztaddIBKKtViIEbJ0BhpFPTM5/ZJ8QZ8BiqVax0X1NT1zoNjwhEjePdorIsZ+reYuHoz2AYreOIrr3oG+3JrSFdR+lR6odIyErE7V14hOFD7gZ3iXEasfstcpuAhb2E8OdR5yi/5AV9ugCnYprfrTHZYfl3VYjnWjhSol9VU8Yh1tMr51eVQpKqrQCA2t6sX4ynUlN70VimvY4AcOaiSGDfffjdDIEJSU1TGkT52BiFjJfDNxlSSIJhzkBP9qI+oRa71CNdfNfWdgUiZXPBhB09LojEphq4EE4dn6jTbniCOyPNpmbCVATP+6GI6EzbzK0KOr9FmIXaWchdIjLylRZ7HbzpERpMjfluIBLr25fNdPAXdfDE3urWN7NrogDycjRvBz2Sva/+tkTpzMe6TpYs4MPCRabNm/Hb5I9ZHUwAdhqa2D60MYnsSnFVHMWd/z0c0lLiWxTdaKLIkbczSH3bwhUx/D2gQLju9F9Hfy/6hrPrhgDwVP6P2pNe3GeHQfBP/QEdQsPooIP5xqR4GrFUK10Tu56jW0QVA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(261022105027099003)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009223027099003)(261026140227099003)(261022075727099003)(261022113327099003)(6133799003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R2h0ZjlSL3VLM0RyQUtacC85S1BxbmFYMGFuMHplNEM2V01tNmxlS2YxQ0lo?=
 =?utf-8?B?VmNvblRTbjRISVVRVDRBR3dsdzdCTXhabjFObFF3QjJGVi9uZHVQY1p5M0xM?=
 =?utf-8?B?bUxNbWkwdmdJMWYxQUpuTlpzNWI1ZURkQkJ4SDNxNnhRaExXSWF0eXZET0E3?=
 =?utf-8?B?WE9aSWpUeTNoWjVvaHdCWStkK1dUT1BsRXY4ZXlhanMzU1QrRWcvNnFIV2Vi?=
 =?utf-8?B?WTRmekxyaHlVVWtpdmNBL05CT0V1enIzeGllNzdYd0xiU2padWVvZFJzT2lq?=
 =?utf-8?B?b0VOVld2c1ptRDhBR2I0V240UFJuM0ZNREdEd1FJb0RCTzN5ejMwVEc3RTdm?=
 =?utf-8?B?OFAxNjV2MmI5Q0VsdUlnZGUwNEhlNXVkNGV0N2haYlhUdGpIQWFRQVpOZktQ?=
 =?utf-8?B?OW55bU8zeCtwT1N3UWlIb3VGTElmdDY4eGRFSmJGYUYwbzBZUldQZ1dWd1VB?=
 =?utf-8?B?UkRFaWl4RFVrVjJaWGE1RUlWdW55WXczMWgzMDdyYWh3TEpZUVFpSXZMWnd2?=
 =?utf-8?B?SlN1UGNKMzIyOVlQZXpURkN5R3hYWHpMb2dQR1lrYjRoRStzQVliSERWTVU0?=
 =?utf-8?B?ZUwyZm1qeEtlRkYzTWc1Y3hDNkdhZ3NQMndFMFpjdFNXNlZUVUx2VlRBOTh2?=
 =?utf-8?B?TWRTMFlueWtlSmc4ZzNWYTg0SjBqd1VnM2NGRmNDZGlyRWVpN1ExMUN5ekhF?=
 =?utf-8?B?MExPcWZmUG5hNk1YaGRxRS9lVy92Q05Oa1J2MFJxR25sZ2lvYmVESnZvZE5D?=
 =?utf-8?B?QndZbWh1d0d4M0hSaFYvbWs5b2cxSHNrVHhCRldkQ3o1UW9YYkdmVWNmSGwy?=
 =?utf-8?B?MTJKMjRlNlB1L243T2laY0RuMU5rQ2FpNC9IK3lqL3dpYUtQSXVRblhYWWtq?=
 =?utf-8?B?K1dod3pobXAyeE15cHd1QmRhVU5tbitSbmorTEkrSWVoQ2xRSHJ0a3plc0xk?=
 =?utf-8?B?QjNqVlBjUjhQSGFPZU85VUF1aWp1c0tDaWZhWVc3d083L0p6MWpsZURsdDFm?=
 =?utf-8?B?WGR4S0lCOENQeXViWUZ5WVYzZ3FsZ055VXoyT1VMelBrb290ZmZOOFd0Zmp5?=
 =?utf-8?B?eCtNM1QxZGxsbnh2U1p4THhCL0Z4ZC9oZ1o3TnpMWDIrcjEzS3J6dkErNitp?=
 =?utf-8?B?Wm01ejdVMXpZZHJKNytHRzA2NzNaWWFhZXJOcFFDeFNBYkxYUzA1TkZUUkYz?=
 =?utf-8?B?amMzd3JlRmh3N0RsZmZaWnRLdi9rbk9WTEtuUTVyMkdrNEZjcUFnaEw1YUZa?=
 =?utf-8?B?MlN2bTVpcnB1SEJpVXJZMXdMbnFHTFd4d09RNlJWU2RndHVZK3FLY0tUYy93?=
 =?utf-8?B?aklDWUpTSWU3ZGNncUJnZkJZSjB4MlJuU1FYSFNleWhYemFyeEx0U05MdWJC?=
 =?utf-8?B?cXlwOGhKWHdnTTl3VEZyYTVTR2VTMmgrWnVKck95VXU3aWZuVzVhWXJEZ0hv?=
 =?utf-8?B?cFZBUWE2Tm5kWERXVFhjSlU3T2lyZitKY3FvS25DRnZxMHl3bVNrMEQ5NXNY?=
 =?utf-8?B?UjRBNisvc2dPTllYVCtMblJ2eTdmRHhHbDViQWQ5b2ZoenFLeGJDdEFQNm5F?=
 =?utf-8?B?OENNaGNIMWZGMGN5UG9aUHQxVDZRdHBxS08rZS84ODBGMXhYT0NtRFoxMktk?=
 =?utf-8?B?aGZ5NDdnb2MvT0VlRm9PazA3ZmxZa2I0aGxxZEhqSzNsTDk1Nk1SZ1hlb0Nr?=
 =?utf-8?B?NVg2NXY5dllOMi9aYzlHdzJ3aTlRNkJva1N2NGczVENOcVV2ZHZGVFNteTZK?=
 =?utf-8?B?a21DYXdlVkpSeTEra1RNM0QvVWpmQmYvRHVQc0pWR3ZleGdZSnpxK3dSS0Qv?=
 =?utf-8?B?TlhWK3ZQUWFMbThUYkxaVE1iQUpwQWg4Q3U0ZzBKQm5XN0x2WFRYeVlESWZu?=
 =?utf-8?B?VFFsczVOS3M1anl0dWJuKzA2NzQ0T2IvemozZTlGQ1FsN0dVWlFnTjQwODYz?=
 =?utf-8?B?Uy9YQTEzN0R0U0k4bUY3a1Y4R244bjl1WGs1MDlvRitjbmxWSU9rMml3WWli?=
 =?utf-8?B?K2ZTUm5VQmJmMTh5ck5YRnhrTTg4OXV0SkwycC9rVGQrRTNESmZIK0hYUEhB?=
 =?utf-8?B?ZHNLakdXT3RMSks5aUxSWmFMUXczcGhwSVpDd1pFNm5RdFhyaGswV3dnZFZ3?=
 =?utf-8?B?b3pnL0FneVBVOThyUDZsclY3Q2hWd1pueldOQy9IMWFZanZSSzZaUll2aEFD?=
 =?utf-8?B?SldDbC9XRDV4blFzNGhGOUtyOW1LVEsrRWJQb2hPSENjTXhtZ0dCNy9uK1Vn?=
 =?utf-8?B?VW9VU3c5UGEzZlpTZG9nMjBxdnBrU1YzMGpYN2ZaNVBUYm5XVTRHWk1STnh1?=
 =?utf-8?B?akRtclpYM3RDbmxTdmFCQmY0TXJkRHBDMmxuRVVFUWNSOXlUOFVKUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb8c3bcf-677d-4e52-d2f9-08df5c4c3726
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:44:12.7452
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 69akGmUihDJmotx3L6HuANcw1rEOewdWp7I4iW8Lj+kChLa6hWBWDvooTnM1OCnOQxBpb56CprGzXg4qDYhQvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8058

Hi Guanghui,

On 12/15/2026 6:46 PM, Guanghui Feng wrote:
> amd_iommu_restart_log() samples the status register once and returns
> early if the Run bit is still set, even though the hardware may only
> be completing in-flight entries.  By then amd_iommu_handle_irq() has
> already cleared the observed overflow bit, and GALOverflow raises no
> interrupt of its own, so nothing re-enters the handler: the log stays
> halted silently.  For the GA log this loses all wakeup notifications
> for non-running vCPUs on that IOMMU.

Did you hit any issues with restart procedure -OR- found this enhancement via
code audit/AI assessments?

Looking into state transition diagram like "Event Log State Diagram" Hw will
clear EventLogRun bit along with setting overflow bit. Also ideally interrupt
handler (amd_iommu_handle_irq()) will spend time to read/process the buffer
before reaching restart procedure.

> 
> The restart procedures in the IOMMU spec (48882 Rev 3.10), sections
> 2.5.1 (Event), 2.6.2 (PPR) and 2.7.4 (GA), all require waiting for the
> Run bit to clear before the log registers can be modified safely;
> changing the log base or length while Run is set leaves the IOMMU
> behaviour undefined.

That's why current code returns early. So this is unrelated to change.

> 
> Replace the single read with readl_poll_timeout_atomic() busy-waiting
> for the Run bit to clear (10us poll interval, MMIO_STATUS_TIMEOUT = 2s),

2s is too much wait time. I think 100ms is more than sufficient.


> matching the existing Run-bit polling idiom used when enabling the GA
> log and when disabling it for kdump, and safe in atomic contexts.  On
> timeout, warn once and log a rate-limited error, then return without
> touching the log registers.  The helper is shared by the Event, GA and
> PPR overflow handlers, so this covers all three logs.
> 
> Fixes: 386ae59bd7db ("iommu/amd: Generalize log overflow handling")
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
> ---
>  drivers/iommu/amd/init.c | 19 +++++++++++++++++--
>  1 file changed, 17 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
> index 58f63298493b..967f40805e4e 100644
> --- a/drivers/iommu/amd/init.c
> +++ b/drivers/iommu/amd/init.c
> @@ -791,10 +791,25 @@ void amd_iommu_restart_log(struct amd_iommu *iommu, const char *evt_type,
>  			   u32 status_run_mask, u32 status_overflow_mask)
>  {
>  	u32 status;
> +	int ret;
>  
> -	status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
> -	if (status & status_run_mask)
> +	/*
> +	 * The restart procedures (IOMMU spec sections 2.5.1, 2.6.2 and
> +	 * 2.7.4) require the Run bit to be clear before the log registers

Please avoid quoting exact section numbers etc in comment as these may change in
future version of specs.

-Vasant

> +	 * can be modified safely; changing the log base or length while
> +	 * Run is set leaves the IOMMU behaviour undefined.  A single read
> +	 * may still see Run set while the hardware completes in-flight
> +	 * entries.
> +	 */
> +	/* Here MMIO_STATUS_TIMEOUT is a timeout in us (2s), not an iteration count. */
> +	ret = readl_poll_timeout_atomic(iommu->mmio_base + MMIO_STATUS_OFFSET, status,
> +					!(status & status_run_mask), 10, MMIO_STATUS_TIMEOUT);
> +	if (ret) {
> +		WARN_ON_ONCE(1);
> +		pr_err_ratelimited("IOMMU (ivhd%d) %s log failed to halt\n",
> +				   iommu->index, evt_type);
>  		return;
> +	}
>  
>  	pr_info_ratelimited("IOMMU %s log restarting\n", evt_type);
>  
> 
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a

