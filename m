Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797421373;
	b=i+zZ/a1Js/XYEZAle4WFLnjooLwOkyIvEfZPjxWoTE938z6vTEmCWdvTQk96uASE8+oK
	 UE274rpSVIfZDH5SnxU5H8NN5tynwvS5OTTdBr2Zus8IEfyg/S8+kwDo1S3usEOmOSnCN
	 rZNTYLqv37t8REmp/7UBozEg3HFGtQiVGNu+RLiMGAKwdW2m5QtgtdK3ND2IIuvHTAJaX
	 8+8OMTdIUW5YFGTYlwyWSAP24dVkBcQS/wiLACUx1G4VS11Ttm+4oNlVF8tVLjBC1dJ5S
	 i0jGsbYTrVbXG6r1kQxu6z54QlsgJDhtP0YjNpocDf3BEFdntmJMYageyxTApbiT9zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421373;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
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
	bh=8WkTPApEr+uY4q9hsK+7kXrq5AOn1pDtNwjrHga3+uk=;
	b=AYeFq/HZDdpdf9pvLMy4MABhL2KjMjKe4pmRyX5IVbpa/8JafFzPEzEpM6F9A7bgqCdc
	 zGphhTeYFv+5KVH/s3L+T+6WXzlQZgIwLKxAitTuhl2W8QHVpfuqEV5bpkT8EFaHB2Pfp
	 kWudzSkCdF86nHztGAjKqzad1Qz5ccjTxHaJDqxgNvmFHz1P2G6ZQ3vXB9bNAdReg8o7e
	 MgD7d+y3Owz9TEet6W82Vi9qXYft7KmYv+ZiMIZTi9BAz3TbaG9Oa7c6G1kxIBmDT5m6t
	 o21UEFuwrYDPUkFyEtSLZWWa7fd48KmesYbrKEI6s2KKRTjc/Dij4g4UDx+yWuODUGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="NE/B3zJT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.52
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011052.outbound.protection.outlook.com [40.93.194.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D137606A31D;
	Wed, 16 Dec 2026 11:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D137606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=NE/B3zJT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DfHJ+n3g+jpSacSb1clKLHk5FyD+9Y6fpYRJoxdYjwjG2tB5R9w/jh+zA4iWHBiWU26ZsbvY2eE2S39ML+82Z65T1KBMmkqBJbmwIwYnB4fd4md2OuxgG2NJYhxv9JAIcm3rkrCIpXrEOyvPSi/TxL9fYwbc6o2E58U7vdZKKZ7u6B8YSTq+kOleorIiMPhiV6jafWzecjrh5FaSfM8DgXPa5X9ZVaRXobwLI5Ve3Cxgcs0M2UHuxByme4w80hoed9M8R19AB4FpIWU9EuwizHoYOtQZsHFLIMG4wNPX6a6r7H77tEwbKXNN1pJuXPfk/OhMKi4TcuJx/FXOpoXSBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8WkTPApEr+uY4q9hsK+7kXrq5AOn1pDtNwjrHga3+uk=;
 b=t7dv6ICp258wLI7o+7Uaw0og5/VX3wOaMH/xvrYpxI0lOTaACY4t7q9pne1vSQFMAENex3LSrR9KLl7VNl4P5d231xHqBsL0Jt3F9tVILVt932LM9XlgBRp1Gnvaj1C7L42cq+H/ujLIoNaIUzQx4cjrzXCQzsnFu1p1e1GwJ+ADu84R1Z7k4PMOf53VMIixJgt9qOFzIALwF2fHMXqw2CbRvU0X2+NAZ9F4Oejys/I0/L/EPNlo4gPwcHm7uuse1TRuZ6JyiY1DWUJVyKGLMyNnb/uUdJL718qJbV/DFt0onB58OY6/Pc7519TbXUqlYcOniBch8CplGCbZufJIjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8WkTPApEr+uY4q9hsK+7kXrq5AOn1pDtNwjrHga3+uk=;
 b=NE/B3zJT+1AOam2MmWqGeKAPU4+r7ihDcKsQOi0DeghCF+rnr4N45BCEc8iJbYlcum3RkVMmlP5pOnL8Cn2fvqEMMK2SzV4WQFsCXZjKFNjRIgPq2lSIlkbKkMB+M5MlKVcgIh+FizYRVrasI/q7kDFnVZSR+IIhekjtLLBmYPg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by SJ2PR12MB7918.namprd12.prod.outlook.com
 (2603:10b6:a03:4cc::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 11:42:49 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 11:42:49 +0000
Message-ID: <2426e736-bdaa-4658-afa3-cd906521967b@amd.com>
Date: Wed, 16 Dec 2026 22:42:38 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/6] iommu/arm-smmu-v3: Support guest-level Realm VSMMU
 (Part-1)
To: Jason Gunthorpe <jgg@nvidia.com>, "Tian, Kevin" <kevin.tian@intel.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, "joro@8bytes.org" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "rafael@kernel.org" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Marek Szyprowski
 <m.szyprowski@samsung.com>, "aneesh.kumar@kernel.org"
 <aneesh.kumar@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Pranjal Shrivastava <praan@google.com>, Mostafa Saleh <smostafa@google.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
 Sonang Patel <sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
 "shameerali.kolothum.thodi@huawei.com"
 <shameerali.kolothum.thodi@huawei.com>, Vasant Hegde <vasant.hegde@amd.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB48356A15CE58C0459E0EB9158C552@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261209140113.GO139675@nvidia.com>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261209140113.GO139675@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY5P282CA0124.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:209::18) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|SJ2PR12MB7918:EE_
X-MS-Office365-Filtering-Correlation-Id: df573ced-310a-4ce0-cfc0-08df5b69b5de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261022105027099003|261021121427099003|261022075727099003|261021135927099003|261026140227099003|261026121527099003|22082099003|18002099003|20052099010|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	OItHB8A9Xdz+xLiZknpusfp+UCpFg6VKRkSpy+uvDcui/I+2euaB3QVb9dKibpaRIpf5BwpQT8XZgCayAqQPha8PczI9ePJiLg6BUFic529D2UVSsco64UfglvLIZQCjNPXb3OkVdo8zUgNLN5MiNbEa5TT0tMIMRRHDY0VbD19pbYkdDXenDvg9bZBQenXW9eeqIOH+3KM//aV5NljhsIiSbUmDNpH/4LNU7KgqLh2HXyhSHWnhRTpf4alc7hXibB2q0P9lmSGhtb4E0ZU3jBs0RilXsGjRawkz2O7Q4Gq2OpzGLDf+wjaYLla4xTEQmNy8APH07LaKqSCExywW3Hgo1f+zaASk8gDcS1t9v/LZT5WpfM/uIcKz6wNzwRj6iPEflHWtA1E8cIjCOI2D9Eg2xb8UkKoO6q02qAVOR65WlBtiLS9Zeo3tuHTz11KUX8Qbgo7gqy9OHxVYdw6qYm4niX1g13eDhboeOpQNg8iG7dh6PWEFYonGbcI/uZyfYNYxbNErLipFfbCTcTE23cESCoFdPM9PZ1+EGr1AZHx55r1l49EfjB64s+j3vnXToFMsI5dLBxMBFZnx+TvaP6JM3hbE9baG9EXRUKq8YR6ZmAuJNbRdfolqCME9PN86mLu4qalk5x9kPEsXy5oI8Kb1emOU7ozpU5xIsUnStDM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261022105027099003)(261021121427099003)(261022075727099003)(261021135927099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(20052099010)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WmxpMVg2UjZZa0FERWsvMUp1dENCazlRM3RtNXo1UVpDYzhab2F3ZmlnY2RW?=
 =?utf-8?B?T2ljczlIREFMaUViWVVsajdERzNzRmxjL3BvZjFnb2ZTTXlZcUdOYTlCZkMy?=
 =?utf-8?B?ZVJhSktZOGdFMUpCRVVEQndLRmd6Z0dYWnExaXFRamlJaEZFLzhrb1lIQ3NQ?=
 =?utf-8?B?T2lFRWErdWJQdWZ5VVZHUWw2TytkREpHQ0FZT3l5NzVSSW5kT2ZNYTVkOWZ3?=
 =?utf-8?B?L3hjclV0TTVhM25WL01wTGhzY0s3aURvR2crcWNRN3ZxVE1peXVGZWIwVnhj?=
 =?utf-8?B?RTVPUnlONmdEelpUMWxvQmtxWHlRZU42Y0JFbkRNZUN6cksvY0cvMXJLM2pF?=
 =?utf-8?B?UU9tb2d2ODd3MUZ6cWEzSi93czE2MHFzbG11eFI4QWplOEsyekZ3bWl1K09K?=
 =?utf-8?B?SUZia3hUV251dFFadTVBS1Fmdm4vZXg2bHE0dFZJaEhBb1lMbUplNjU5eCsw?=
 =?utf-8?B?amNIdlFReHZrZ0l6WStyNWNSWU5nUzQ2N0lNbmFSVnpXVjhoRGkxWUIzNUtX?=
 =?utf-8?B?VDU4TTArZ1paMkVSYmYrRnp3Y2F4TjQySm1JZTI0RnU4N2tBSldNUVdxTVlF?=
 =?utf-8?B?Y1V2UTgrRUEraVRlckl3T3JoR1lITkhQTC9qUU9PYkw0SndHNXlzMzJzT2Nn?=
 =?utf-8?B?dTBLSHcwSTgxcE9uN2Zuc1F4c1UzdFZlamM2cENtdWNnZVd6MVJVL0dpNk90?=
 =?utf-8?B?L3hvdi9ZaUxUemZiNjlvVkcrVGZVaFlRNlNFR0JhaDJld2RaMUhwcXFRNlhM?=
 =?utf-8?B?dTBoUnZoa2hwYXFrVlk5WkNHaSt2T25GL1E2QXU4dnUrK1RUcFRQUzFuSkFZ?=
 =?utf-8?B?R1F6UVQ2S2tqM2lpeXhCN2xxZVNpdGY0K2pKTGM2ZnBZY3YxZmp1QTkyOTd5?=
 =?utf-8?B?RUJ3T3EzUlowV005bTZ3MWdVZnBnSkoyZElmZ3ZSKytJY0tSa0RMd2xVWjNq?=
 =?utf-8?B?RnkxV3o0TEhkOUdVTTMxSWplZ3VZZ0s2ZGY1Um1LOXBVUy9jbVVJbXZvdTA2?=
 =?utf-8?B?VnRMV1Q5ZEJrVUsvclVDdkdQZWpuWS9UWGpMcXdJNG9yNVB6UXMxQ3Exemhh?=
 =?utf-8?B?Q09MUklDSmdQQWZwaHBLTXlacnl2UVBQVXZyTmNxVGJYaDdzOGhKM3FqQlZy?=
 =?utf-8?B?OGoyQXp4VUFoMURUVjgvSFowU0dxMk95T003M2EzT0NCTnVoTm91dkd5a1ps?=
 =?utf-8?B?UnE1YWdnT3kyVml1QUdKbUc0RXJGUzd0QndpTTRET1AyeE80RUdYMktGTnlQ?=
 =?utf-8?B?cEcvNHJsTHRMSjBrZStsbitBN2s5L1IwZitTUWN6OWh6dThMRk9XaEhBaW5R?=
 =?utf-8?B?ZC9hQmhzMFljQTN2MWRVcCt0MEtWZVJlNXU1SWZtNmFrNHdsR01WUGVndnk3?=
 =?utf-8?B?R1JwME5hcVZoMWtORHFXQ3B0ZCtTR296UUlxTGEvZ25tNFdVQVNieXNwMjhV?=
 =?utf-8?B?RkJ2TlR2N1FXc2xsc3JUVUo3STNZQXNQTGwybFAvcCtyWm5lcHdqTFF3UHIx?=
 =?utf-8?B?TVdTTEJBV2ZlTUdCdjMwVmFxdk1hZmpPK1VkVi9QSnJTNEJMcE1vQkJXclkw?=
 =?utf-8?B?TXQxM3E2NEZtQTFnQjhWaGlyZS9melhJekdRQmMxRjVuQWg0Wm5OaHlVd1l0?=
 =?utf-8?B?ZkxXV2hRT1hzR1Q2QjZNK0htQ3MxTnp1SndNM0hZZlJiVFc4ZWQ0OGJieTRs?=
 =?utf-8?B?dWJlOEpOckIydlJkQ2p0N3d3MWpLL3JIeHA0NHovVGRtQ2hlei91bWI3Zmg1?=
 =?utf-8?B?d2Z0aE5ZTTZpYXNsWXBFanNwNFhWUTF6b1Q4Q1ppTkxQVStLYkJYVktEMFFC?=
 =?utf-8?B?WlZZV0M0SWFEcGVxQWh4YjJOTFY0dHh3UWdqRURoRG9HZGN3WUdTUTQxZXdy?=
 =?utf-8?B?b0RmTnlHMGtEVUFLOWN6RHc3RW4ycnRpSHFFOVpEbmtXRks4UzByT2JSUjhw?=
 =?utf-8?B?YXRSTzROU0N3cURQTFNMTll6eWZGOTk4ZGdaNUNWeWU2ZDRqd3hLTGtEZzJy?=
 =?utf-8?B?TWxMVGlobVJQVE5jNVFNWDFCTmozSzV4djVwMytBdndNSDcveERGN1RzVDVQ?=
 =?utf-8?B?T0EzL1RBTDZITUFWUHh1YWZGejB1d0ZPeU51bGVFZVFneXdGQkkwQi8zSnFu?=
 =?utf-8?B?QWVwOGVFNFZWTXdidkRWTU1yaFdMNGxvVUVudFAyaVBaUmp5UWU3Mllpanoz?=
 =?utf-8?B?Zkw1SVMzcVVCU0ZTVVdhbUpIRDAyNkNTUjVDM3lFREdnN1crOUtFb3BDN0RP?=
 =?utf-8?B?WmFIY3N5M0ZuVlJBbkczeHJrRm5xUDl1RU5razlFZ0RjSGFBRU5aSzhYb0Q3?=
 =?utf-8?B?Ym9pNkVRa0VsYm5nejZsT2RDUzdRUWN5WHhFRnN2M3B5N3h4YjJYdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df573ced-310a-4ce0-cfc0-08df5b69b5de
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:42:49.3027
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m3WznTx7YgO9jaT3ZJ+mtje9cS+hG0B58CmU8f73GdcI525inKwzD1FylRedrDoFmM7srtKTEabsQ9thL+5bNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7918

On 10/12/26 01:01, Jason Gunthorpe wrote:
> On Wed, Dec 09, 2026 at 05:47:39AM +0000, Tian, Kevin wrote:
>>> From: Nicolin Chen <nicolinc@nvidia.com>
>>> Sent: Tuesday, December 1, 2026 3:34 PM
>>>
>>> This series prepares Realm guest IOMMU and DMA subsystems for devices
>>> that
>>> are present but not yet inside the Realm trust boundary.
>>>
>>> Inside a confidential guest, we expect that all the iommus are going to be
>>> T=1 aware; there seems to be no interest in supporting IOMMUs that handle
>>> T=0 only. This means they only work on devices that have been put into the
>>> run state and issue T=1 transactions.
>>
>> there are three possibilities: T=1 only, T=0 only, T=1 and T=0
>>
>> "no interest in ... T=0 only". then any interest in handling both T=1/T=0?
> 
> AFAICT nobody has an iommu that can handle both T=1 and T=0 through
> the same translation tables stored in private memory.

I am pretty sure that (Vasant, help) AMD vIOMMU uses a guest table (encrypted) and a host table and these two can handle both T=0 and T=1 at the same time (as there is RMP to assist) so AMD it is not one of "the three arches" from below, or is it? Thanks,


> Maybe a reworded description:
> 
> PCIe defines a translation architecture for confidential VMs that
> creates two independent IOVA spaces called T=1 and T=0. The three
> architectures have choosen to implement this by binding the two IOVA


> spaces to unique IOMMU instances, and thus they end up with two
> translations. Further the two unique instances are unable to walk each
> others page tables because the T=0 instance can never read private
> memory and for security we don't put the T=1 instance's data on shared
> memory.
> 
> Due to this vIOMMU presented to a confidential VM controls either the
> T=1 or T=0 IOVA space, not both. Controlling both would require two
> vIOMMU instances per device in the guest, and two copies of all the
> translation tables.
> 
> Linux does not support two IOMMU instances per struct device, and we
> see no use case for a device to concurrently use both IOVA
> spaces. Thus Linux expects the VMM to optionally supply a T=0 vIOMMU
> for non-TDISP devices and a T=1 vIOMMU for TDISP devices. Never both.
> 
> This design flows out into the DMA API, a struct device is either
> operating in the T=0 IOVA space or the T=1 IOVA space, never
> both. (ignoring MSI) Changing DMA API IOVA spaces requires rebinding
> the driver.
> 
> When a vIOMMU is presented it is used when the DMA API is using the
> T=x space that it translated for, and it is bypassed when the DMA API
> uses the other one.
> 
> Like all cases when the IOMMU is absent Linux assumes the translation
> under a bypassed T=x state is IDENTITY.
> 
> Provide a way to probe a vIOMMU, understand what its T=x translation
> is, and then handle cases where the DMA API is not using that same
> translation space.
> 
> [Nicolin it would be nice to generalize the code along these lines and
> make it so a VIOMMU that is T=0 works correctly if the DMA API is in
> T=1. This series only handles the reverse..]
> 
>>> While T=0, the device remains outside the Realm trust boundary. Its DMA is
>>> translated by the host or hypervisor:
>>
>> DMA is always translated by pIOMMU. Just about which page table to use...
> 
> Logically there are two pIOMMUs. Like Intel has two scalable context
> tables, and the secure/host is selected by the T bit. For all intents
> and purposes that is behaving like two physical IOMMUs
> 
>>>
>>>      [device: T=0] ===> [hypervisor] ===> [memory]
>>
>> so a DMA doesn't go to hypervisor
> 
> It does, it goes to the hypervisor controlled 'scalable context entry'
>>
>>>          |
>>>          +-- (guest association) --> [confidential IOMMU: blocking DMA]
>>>
>>>           Legend: ===> DMA path; --> guest topology and control
>>
>> what is 'guest association'?
> 
> The TDX module controlled 'secure scalable context entry'
> 
>>> After reaching T=1, the device is inside the Realm trust boundary. Its DMA
>>> may use the guest VSMMU after RMM binds the device to its virtual stream:
>>>
>>>      [device] ===> [VSMMU: S1] ===> [RMM/PSMMU: S2 + DPT] ===> [memory]
>>
>> what is DPT?
> 
> ARM's word for the mechanism that protects translated memory
> operations, since there is no IOVA. (securing ATS)
> 
>>> Then implement SMMUv3 support:
>>>   - Let a CPU-integrated IOMMU declare that its DMA can reach private
>>>     memory, so coherent allocations and streaming mappings avoid the
>>> SWIOTLB
>>>     shared pool
>>
>> why highlighting "CPU-integrated"?
> 
> It is a distinction from a PCIe device that has to discover and change
> its T=x mode. Here we know the SMMU is in T=1 mode already because we
> asked the RMM.
> 
> "CPU integrated devies" means devices that don't go through any
> IOMMU. The IOMMU itself, the interrupt controller (someday), and DMA
> done by the RMM/TDX/etc would be examples.
> 
> Jason

-- 
Alexey

