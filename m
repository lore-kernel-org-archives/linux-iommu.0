Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796234404;
	b=pb923dTx7FDHVWEbAFDrPd8UkL5o8nqU8FUA25Q2jfo4uSrUIWOV36Jd9VZuCxxl5Xg2
	 WSPKWWyEqNLO+4F9n9fZu6zx/cEO4kERhdDsjNSaOl9s1NTjB1CWdambzJIS60oASA1Jv
	 1qU986NAStj8FhTvPfXiiDdAxBYPZEhuNi/O57vPd2LNZEFEPJWeMds/ZTh5z46Mxhaqv
	 IwFnVrqbVsdyZQ7p3Ke06vDmSszC5c+kd1Do8Sq3jEskWl6N0c5BBv8I5Mrko0hXqied4
	 /Sy0Eh911syHMxxhTA91MzvYsLD7g/ZwDQXm6kfSzS4n0Q/DXyv19RxkRR7AjhAOmnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234404;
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
	bh=to7xtgZUmzEKxU3qfqK13umQPjsNTxmCNzst5MmKx9c=;
	b=K4K4Kz8hNBjNB3gNHN74tkG0s2IcculBMoEyyA4GwQT5ffZx939Z2gkO3RXKHWyk1XKH
	 S17zeZ6T9qDqlmDYPw6CPwzKz42CCE4ryrLWMPmjXxNDbsK+BqB/+KBetzO7a4Ff9ZH0p
	 +7x9e0fm1UGnHOc1T1hq3lSagcwf5WFnV/r3lHNkbS2jz4htv9r8Dowu0MqkuZxWvpzpM
	 FhQNT+2nWCxfs7CUyHOwRdN2Wv5ICqY5JBrwfeFUmUdD5hcBgHAjcVXy2bTfRXUZwkT6C
	 pAJrgljBimaX9QotBsU0WbWDDr7ma4eeY8c+3ciaiedzcohAU+q8r2lrkGbF7OS9E1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NNyj57cT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.29
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013029.outbound.protection.outlook.com [40.93.196.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0C9606A32D
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 18:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NNyj57cT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BQvFoTDjRaXWSoIRzW/drzFXDo3VbjRzZ3n6n7l7YzNYWqtop7Inve8lBIr4GGtBt7Y9pbWk1PRhpRJJNNtZijAO8SID2UP+VD+b8pr8sW2mKXDXVUc+1CQBMH/vAWmYnHN/lBs34f19wAmLp0E6zs9npcMyqDRdLdXJC3GsLhcQm2sHyeBy3PznAWEg8WbqASzRdssol83btfSAMHKJZW8E0EusvWcPsyJRRZg/qsQXQMXidTyA9uY/9nSSNaJ3vwUY3wEB61F3IcfQz/LjeEmsQHoQhDAfpWqqiZSh/bAqejTkSBj4edSCibJs5ZEhRPauCVZ5MtlPlL4x1sArPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=to7xtgZUmzEKxU3qfqK13umQPjsNTxmCNzst5MmKx9c=;
 b=FyM6SxgYhTQNRlvdF6UtrdGhjxPjjA0Nkh7+CezrbqRmi9mMSuOeEg+WXlQazjLZzlEZOs+Wnis/WGR0wrV8lEyoodupaFOahNhY+XkN9SQqv8bueQlemLFmLk8FcB6Adu3Kp+C7byaf12cs0ZFfcjUniUgWwOUfjFw7itIfsnqB/hASIdjvDTRYd5hYHGXPdDLJWqmq0p56vZgz0Htsm0krX0iZssHpUuiablfJt6FjVdDjhQiU7ep0o5opkpZCc7N+O95gIlBDqydfE0TChuXC77znPhOxQMAVGThWsjpTIVKZapynujZnlaSpNVZ29fR6GywCAdRwON0d50o0ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=to7xtgZUmzEKxU3qfqK13umQPjsNTxmCNzst5MmKx9c=;
 b=NNyj57cT2HBwD4ca42T9oHtXBQszOs2Zxj+O6bZzjjcxxZv4vC6jt7Q5db4KLtKInXpp1uQn8ovcEyvjn5qUqsctRAsdf6xp3cxGeVAowGQez5uNyfKfuafy3UomxcHL+k3hJrD9lLLxTff/iugO72t6PlDQPZxTjN8vLwPS0b7CAhhzH7FpVfJtEtHr1S9myC1/tHCEJrHhnFoVWgTKHVtvZ2RgJQP5oJZNVMmU7sBjink6vnNdVqp4wgi/nYNHu1fjhJ1bm5h0qSpk3wntpbMLTqdPxQgrMZ10iHGw8fQXD2NfIaDCi37Awxb2g5tilbEH0oZxFlq7jnGazOdFIw==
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
Subject: Re: [PATCH v7 4/5] irqchip/riscv-imsic: Support IOMMU MSI address
 lists
From: Jason Gunthorpe <jgg@nvidia.com>
To: Andrew Jones <andrew.jones@linux.dev>
Cc: linux-riscv@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, tomasz.jeznach@linux.dev, jgg@ziepe.ca, 
 jgg@nvidia.com, joro@8bytes.org, will@kernel.org, robin.murphy@arm.com, 
 pjw@kernel.org, palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org, 
 kevin.tian@intel.com, fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
In-Reply-To: <20261022154603.1374754-5-andrew.jones@linux.dev>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <20261022154603.1374754-5-andrew.jones@linux.dev>
Date: Wed, 02 Dec 2026 13:59:56 -0400
Message-Id: <179623439658.978469.14988985241223620357.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4PR01CA0395.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:108::27) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 152e854c-db6e-4442-7ab2-08df509e1479
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	ugBsvxi2LU3qPj0yJfAUPr5PUMCB2xLxj0zywGeFy/jMhOPB6DPNeXHK/EUNbOu/0ed6R9gHerPpfjroIb/0s5cZs2iO1p77MkcLSImpwPh344kwHmn5gYaexKVRZ1XmD16D2tpYyV3e/BgteEBvQZbluHhtwYw7j/XXuwKP4MHwxbM3WCz3t0GqpwRO43T4Xg9FrxkXcGNm+Cdl/vVi+kUGLbf51zJKsusRmtTl6IluwfWj9+ssAfGKDTQDJw3uXHeFjzulosHnxhssH3PLuKMJvGIJZqgebg//iXfqgbMdy+raPfKcMcWQicc6XYQSglrj8jopIPD30gKXLaluVk4k6HYhj41aK+2uJmHxB3hTwB8NiVl8xJwKG8jv2mFMuLndW2pzqmSyDOoWtsWhWUuNv55yhOQ4fQkiDUb82BtjRd1VNlOm6tRqYmhB8N+HzlFIDY0feusBbWFeJIBZpksAjSUbYddxD8Cyt3ZJ0DE0n/N+Jb745a8Vgq8GuUt4Pd9ol5zXPBwZPk0/fiSstp8uYmCpbjE3At3ZKDpurCUx3SMnjvKWhPvx5CQKoy8nzuERp6Pua0BpXKJsX24jMfYGKqqog7iukxVci/Un34ymJKWTAmE5FZbcQnd0yrq0Qs411bLEcvL2f2f0oP0C+FEPsXz8GKpY8C20mkZ1AYM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VXhZeldlQVhQZzVnQmRJaFJNNitmMkhqZG1FcllSaE9ndmRyQ2lFUkRJR2c2?=
 =?utf-8?B?ZU1mK0g1cmVOSTdvSlVhZXROOVU0RlVqa29XMU5EYWZVc29mZC9kelB4K2Yx?=
 =?utf-8?B?R0hPWWdUejVUOXlVTFN3d01ZR1A0YUlXZWc5czhsOW5MMmlKN1ExdzIwaGhp?=
 =?utf-8?B?bjQ5NyszaHkyZldwMmw1bDJpUHk4bGRhYzhUWGxNS2NZdFkzZkIwaGRaNVI1?=
 =?utf-8?B?dWxqcXFjTS83aE41dXBhT0ZBSzZic1U1UlJkWXAwZlVGM2UwZUNseUhJbUVz?=
 =?utf-8?B?Rlg1dmNTYU1DSm5OczlJRGJkYmFJckdZb21OSm1nN3lOdkwvdUNQQzRXT3Jq?=
 =?utf-8?B?VUgxR1BlNUJBNDRRRSt5b1ZVNjdiamhGUFFlYm12ODFjU094QlBUZnlSaWZu?=
 =?utf-8?B?WEZZc0J6cHExTGExaWkvTXVWYlVuUHlOeGJPYTRSclZXd3IvaVNTZ1hleE1R?=
 =?utf-8?B?OEhaSEJ5SENJcXRJcHl4SnNNK0VwdXVSQUQwY1I0bi9lZGpPSVVNR25IMFpY?=
 =?utf-8?B?S1ZCYjE2dEZtekdMcisvUDNjTEFxZE9FYkpMTldNVnQwV21ETlg3SlpCVEUx?=
 =?utf-8?B?b1V3YlhVSjlJRmxQaDVsTmVUMlBZU1RnVHJqOHhoM0Yxa0Y5N0h5UHhTRmJo?=
 =?utf-8?B?c3dtRzFUelNuVlFkRUJJZTI5MlcxOWlQYVkyOFAyUnhBRU00YXFzU1A1ZlJP?=
 =?utf-8?B?cHJCcDN6SHBDSk5sSXJubjV3Y1cxaTNvYXBXNVZzOTFIOUxzbkJzWWxadlhL?=
 =?utf-8?B?czFEdlJYUkRBMFJSSEo1R2tYc2xnRGZaRDlnU2Q0MEEybG9VZzFNdGVHcWt1?=
 =?utf-8?B?VmtXZTl5SkJTRG1KMWJhUTE3ZTFiZzdQTzBTamhMcDd2TCtzZzlUcUoyMlN4?=
 =?utf-8?B?UVNxQ3U5MHlLdHVWYzJWVmx4MUpBT01KTWN2Y09wSS9GUVkvNWthUnc4Z0hW?=
 =?utf-8?B?UVp1eGh1dWRaOFR0UVBIR1RsdXZxWWNvS1BjRlJBZTBmY0pPeDkvMHFqYzAy?=
 =?utf-8?B?aEd3Z2E3aHQ1THhweWo3dmkya1pQaTc4ZjAzL2ppamh5ZmVlRlpBc3dPR2Ro?=
 =?utf-8?B?VkM3d0x5NGplalJCdDI5UWtTSVBVNllEbTdHZU13S1lUWSsrcStyUzI5aHYw?=
 =?utf-8?B?MWtWYnBURnVncVhDMG9vanhCTVp6M21TcU9iYkk5bVVkTng5SEhUZ2lIV2Zj?=
 =?utf-8?B?NmplS1k1ci9DS2hhNENCcEJEZmVnbkhONzBLeWtQakgyTFFjTkVKVUZQRTdW?=
 =?utf-8?B?eEYvbStGbEFrZjdCZkJIMDJwc0E2UmNsMHJGNUpkN1lZcm1TOTZoRG10Z01L?=
 =?utf-8?B?NVhsMkIxT3VQV3ZqRXVrdUhjL1NtQXowSTNPNjdSaVlSbmNIY3NKNGVQZy9p?=
 =?utf-8?B?NmdQUDE1eXhMbkRKaEYxR0JjOW9rZXU4OG9SQUg1S0kydmlQVGVxTDFQN0o4?=
 =?utf-8?B?Q0pOdmVqOWxYV0g4d0drR1MyajJrbGhjTkIrdXlMYUl5OWd5U092U1FCdEpx?=
 =?utf-8?B?eVJsblNsQWZ4b2hlenZia1NnV1B4M1llWTd5MEhSN2FQZUYxVjVnNlpTNzNp?=
 =?utf-8?B?b1RVVnVPUWxyRzVnc3ZtckhadFF2dDd4VmVCNGxHdE5uY3Y2VnFnYTNPR1pT?=
 =?utf-8?B?cGpwalRtblI2UTE5UUhGL2pKZW5CL1Bvd0daYmdPQ0h4R1d4ZUlJbmlvN2Yz?=
 =?utf-8?B?eGVpbmttNko3N0pOdDBUTXpwUitrd0N2M2ZRckJSaHNaK2s2VXZtYlRzTVhR?=
 =?utf-8?B?VkxoN1lveDdxQlBDdUZzd21Bc0ZSOGJqdEltdk1sQTlPbDg1amdxTTlsUjNp?=
 =?utf-8?B?MkFEcnRyN2NhSmNtVFhsLzRMMmxJY0RTeEJyRjcycFdqcDh2dDdta09kbGQx?=
 =?utf-8?B?VUFHYTJTNEdSZGRaVHh3OHgzQ1QrMzdnSGdTUG5hZ3RLOEVuMkpvM201ZDlR?=
 =?utf-8?B?Y1JJSGRTZUJqTFc4NURvdEdsWHlyTHFwYis1RHpoYlFUOTdpUTg3eTh4N1lt?=
 =?utf-8?B?MTZLMXJMMjQzTkNaTVpzTUFzNWJyTSs3SnczNkFLeDZpcVJZcDV6Qk10UFdn?=
 =?utf-8?B?UVBaVEFRaWg2cXhNUnpkd0ZrS2VPTzQ3TXhYRXJCemUvNDI0MFpRWXZycVh6?=
 =?utf-8?B?TTlZYVA5cVJ4TG5QbzFmaG1JMExQdjNSUi8vN3VBaituczMwOXZNR3cwOU1o?=
 =?utf-8?B?b2lmQk9kN3NtOTIyM0MrMURlQjNHWUhmZWpIYnc1eE92TkdZNGZaVTFTTEtp?=
 =?utf-8?B?b3Z5d29LaWVaRHA1L05Pc2lZVkRnR0N4VTV4dTU5WDYvRS9ZcEgvTitYbmMw?=
 =?utf-8?Q?E14BJsc6kl4zw4eaAm?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 152e854c-db6e-4442-7ab2-08df509e1479
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:59:58.9327
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bt8G3toSBzmFJ+CqAYS0vxrrGV5hmAhZQMkdzV2x+tJ2ltmRFZnHhpAlx++ALyCX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8979

> [ ... 50 lines skipped ... ]
> @@ -69,8 +70,10 @@ static void imsic_irq_ack(struct irq_data *d)
>  	irq_move_irq(d);
>  }
>  
> -static void imsic_irq_compose_vector_msg(struct imsic_vector *vec, struct msi_msg *msg)
> +static void imsic_irq_compose_vector_msg(struct irq_data *d, struct imsic_vector *vec,
> +					 struct msi_msg *msg)
>  {
> +	struct msi_desc *desc = irq_data_get_msi_desc(d);
>  	phys_addr_t msi_addr;
>  
>  	if (WARN_ON(!vec))
> @@ -79,6 +82,12 @@ static void imsic_irq_compose_vector_msg(struct imsic_vector *vec, struct msi_ms
>  	if (WARN_ON(!imsic_cpu_page_phys(vec->cpu, 0, &msi_addr)))
>  		return;
>  
> +	/* A zero shift means no IOMMU MSI mapping is needed. */
> +	if (desc->iommu_msi_shift) {
> +		msi_addr = (desc->iommu_msi_iova << desc->iommu_msi_shift) +
> +			   vec->cpu * IMSIC_MMIO_PAGE_SZ;
> +	}
> +
>  	msg->address_hi = upper_32_bits(msi_addr);
>  	msg->address_lo = lower_32_bits(msi_addr);
>  	msg->data = vec->local_id;

This function now basically duplicates msi_msg_set_addr()?

I think you should add an arg to msi_msg_set_addr to specify the iova
offset and then call it like expected:

static void imsic_irq_compose_vector_msg(struct irq_data *d, struct imsic_vector *vec,
					 struct msi_msg *msg)
{
	phys_addr_t msi_addr;

	if (WARN_ON(!vec))
		return;

	if (WARN_ON(!imsic_cpu_page_phys(vec->cpu, 0, &msi_addr)))
		return;

	msi_msg_set_addr_iova_offset(irq_data_get_msi_desc(d), msg, msi_addr,
				     (u64)vec->cpu * IMSIC_MMIO_PAGE_SZ);
	msg->data = vec->local_id;
}

This looks reasonable otherwise

Jason

-- 
Jason
