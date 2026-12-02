Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205089;
	b=ykkHv9HYlP/mleyGYU3pJu+gUlQFLHNFJIP/KV/D/PdjpE+shZFh5bsowGQFfG+T0cRA
	 2sunUtNggcpCwUECuot0N6kCahOyhyMc/IsHoKco8JbuaGrl/r+FUKK0mkYy0R/ayL6Wb
	 JEPC10FjCq4g5hHKgXE1YDX3qidPeXrXWBhMpR/LmFavtSBag8EH838K0Y3DNzrar1T05
	 l4GzQObMUT/dfS+4wgY/1xaqW+8kbel4X0fBmNJe1CfBMZrI9A+qYRhw351utGV8xlJOs
	 COgUX8JVkJwhOlmp7Dm/u5dALe74Me9E6COJ6Pu89U0sjYiOtDFbSzJrrxOA4DCu8EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205089;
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
	bh=EU1+YXmq7WLYaVW7AqJcaShfnUC36ibEmP3BblgLE5E=;
	b=eg/Io+3tmqb7udqQQFUffKYf9ZyXLaMOqMq5q86QSb8iKAgylSI95MzrzrrvFAGvdU9Q
	 J6+HV0nX8/NuKZuP4AHQ0GQhlL7BlQebaiKGJoiehHvKSybUBXO3nl5XCL3iEgxVJ7AzX
	 juaAHBe5Gt9fIw8VppfKODfLZgF+Hq2hXeS4i6QDzE6PwcBz2dURKgcaPNn9Z1j33XRhj
	 gLqtb6cWwuQ8RtF4TWaQhVC6DbCyp8ft1WfKSzBkZ39e23EIef4OoDR4qCIcqHSO/rlZq
	 wZlFNujwd4jdFOJL0GyRuWJ9JuHaLNwEUJz8BGqDwi9CdwjHAzNXyf3vFpg+uCejUCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IcJVChi5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.24
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012024.outbound.protection.outlook.com [52.101.48.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DD6606A322
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 09:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DD6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IcJVChi5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fHlB45YE+Dv4O37IA+JTQScO7BgslwG4VLwbH7wdx+CvhfnI8XdHRHWZQu9cRDH2qk1zADyO6K+vtQSDfR5TA0GHQNHMIcAcI1A6ZUUMEhhMDiw8EXt6D2CTOG4AvL0OpXVAHdyhKe/hqXvCR34F0fYbB7h/rthRWwTgHB1Gph6L1RGzGDK11vNR86ugbc6DZG/pBaBkZ3w1UwmjMpVvnqqmbth7CFuCK8iOdFuoXyrVYrdRvikSdXi894b+M57XBblyM2iNhxGGsKsVyRKwc5BRM7vBrUsntp2/+4YwzRaVUnpeWAkJmEYfOfKMF5OUEAkMDPAIdBZQ1zbyS2UyLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EU1+YXmq7WLYaVW7AqJcaShfnUC36ibEmP3BblgLE5E=;
 b=uQ0IRNb8rERcL1J/2mwHZbHXdKP5JV2tmmsKLLUXWZmL2/c4tQcMyZnO8rIWt9gIYCXaP1lLbMEgRVppkGvzVLbljJ25Rjt5zsCm9yu38iUnmD67OKs45ed6rpVIWt2A57sTDo/vDsGrNf0weq59EPVukS4N2mrsaoco5svZHYhtNtsIOF5S9cGLxE5ClxDKn7xouxJMNrzMdZqcA1TKtUqzbfcMiE1hQtowuBtbq398G6Sgox6kO1fP7XczwF0h4tAERiVKs8kX1xjhXZXJX2g8/Imb0aaQlyLJX+cmdNOmi2eAADFP2/MjarhAxJNQX+F7DXmSoj+523p2vBkPSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EU1+YXmq7WLYaVW7AqJcaShfnUC36ibEmP3BblgLE5E=;
 b=IcJVChi5yGGB92uNuY9AmS39rRsH3gNV9Tk+qyyR/JkZiE27gcp/3LVJHxaLIMJdjv9dIbIGQ8wl8nxJmcjt/G3zetLMJCkRYBw8elGQiXd3l/+0+qoSkqZ5B2fUlNwS5KuSSlKaqGH05019oRE3uWcJqGFRBs8yMzuSEZE3Vtk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by IA1PR12MB7734.namprd12.prod.outlook.com (2603:10b6:208:422::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:51:26 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%5]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 09:51:26 +0000
Message-ID: <71491afc-3ddc-45c1-b557-e6dd26d40f9e@amd.com>
Date: Wed, 2 Dec 2026 15:21:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/amd: Skip the southbridge IOAPIC PCI class check in
 guests
To: Wei Wang <wei.w.wang@hotmail.com>, joro@8bytes.org,
 suravee.suthikulpanit@amd.com, will@kernel.org, robin.murphy@arm.com,
 artem.anisimov.255@gmail.com
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <JH0PR01MB5779C0E82E9178AFBBDD11D0DC4D2@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <JH0PR01MB5779C0E82E9178AFBBDD11D0DC4D2@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0060.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ac::14) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|IA1PR12MB7734:EE_
X-MS-Office365-Filtering-Correlation-Id: f5fd1d81-4c22-48b6-5e64-08df5059d4ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	OXg5WgYikHmjykRTUVpfHVhZyAAlYJk7lxle4nwZ057Ewg9tR/6HW3mv9buAOMN111ArRVstr/yZ1CumxKENzdDy7kgn2WWMP90LLvR4NQWQwiI8Rg9z0xckoJU6FvzU+hm64MkcoEBr+4hqs/bThPgPzB/N21DfXu2HOnRA7rxzBycDY1sHJBdbhtpRl+RKktCtehmx/cR0y/rW/xGh72fyA0mqyTJa4owfRDSSd9tjoPtfYim5VVAff+Ve4gGG+H+IRO2/cyZ88qyLcP9LuKRece0T2IMe+ahROzsoIjoi0Uzkul6VnmGjcwR2WgHyoLb6aAAQx45hPfjnvn0agcz4F+bH1gugWiudgwCNojt6WS+/WEEPm7krM8Ut0hUrG8n0dFPrQzPj3DQnIp7pRpAE0DrgflDV0fHsr+3yoyXoJyvy0pRxoKyahBqvxWVZJVb6LN9vrElLjGp7e1SWjkWJMpmwoaxtdNRLBYQnDC96pYJQfekMdfT5PsvkQqPosUtg8gN+DH6letynAlEkt7AzoNWInEtCsSgDrwd77NyAxYezHnnnzAQ4I+MYEl9XqbVbFLOGwaMbzUME7lluyoTPoZZ2zQWyx70WRrsZIvQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eUlWOHo0VGhnaFUrU2drdWt1VXc3cTdKL1MwUDZRQUl6dnhnL05UNXEzZlAw?=
 =?utf-8?B?NWdESmxKUWJmWllVNWM0c1hHbVlWYkEyL2M3R3FQNzE4Um1aekFmekRFV3Nn?=
 =?utf-8?B?NXo5MUlBN0F4bHdIamJTWG1YSE54VHZ0dUlGZ1diT1BZWVlZRWNnNVcxcjN0?=
 =?utf-8?B?UlZwcU9wT3B1bGJmZUNWM21GRkhJbUxIOTBNQzJicU0zbDhDekdLcFlpN1RF?=
 =?utf-8?B?Y0tjaVl2dk9seUplbnYyZ1ZLL3VzT0tCYU5XZk1VREY3VkZaL21GNk9VQVdP?=
 =?utf-8?B?LzV6Q0pTZ25rUkN4M3M4cVduczdpNDdoVklzeTRXaEpCZndjVm5MK1A0NWkz?=
 =?utf-8?B?RkRvWDNhRXJ5STRmN2lobFQrZG96VEthNXU2WGpxSTN0d2YyZHphQ1NMdURm?=
 =?utf-8?B?NFFsYytYUEttRFY3bWl2MVA5OWtqbDZDdUdEcHE5ZEpacEw0L3BHaWZPN3hr?=
 =?utf-8?B?a0V3MXo2d1JBMzRORGFLRWdUTVBHcXFQUHJLalh1K3ZoZzVvUGx3NmNoS0RU?=
 =?utf-8?B?MTV4UnBMU0doek1JeFl3dGNQa2hYVXBRbVl2VU9SczRCVWdLOWt3b1U5eUJI?=
 =?utf-8?B?WDJuOFVPSS8vLy84VFRVVTRFUGVmaS9kQmZ6bDg2SnF4TlZEbDM1cXg2MG5R?=
 =?utf-8?B?NXpGWEhKRllhTnpYQ3ltTkIxd2luWlN0T0kyZUtmUVp6TStJQjhXVlF1SFBl?=
 =?utf-8?B?WnE2SldZREpNVWc0ekxRZkZMZEMwV3hzUVhqaEoxQ1RwV2hxL09QbWFvN2NM?=
 =?utf-8?B?djN5azVENXRwQUlRMUtleWtwTVh2Wlk4NWRzV2E2cklEdU92bDJGM0swZjRG?=
 =?utf-8?B?V2xlc01RZnhZMjZPZzgvcHlXazM2S1lLaEJyMytiTUl3QmcwcTVzTTY0ODk5?=
 =?utf-8?B?NmNmSXpOWERZLzFkeEoxUDAzVVJjTENGVUJSci95OENMUWljQUVUaXZnbE5T?=
 =?utf-8?B?T1hSMURUbFBsTk9hRDltbVc3TENPbGk1d2ZSNmFmNVhUSHlWZVV4Y25waUtp?=
 =?utf-8?B?R1VwdCtFTXF0MkU3RXhCb3pXUk9DWW9HeXN3WllOSFhITDVYN1Y4OEVIUXM4?=
 =?utf-8?B?UUpMZytQcGg4L20rbzEwakZOalZUVG4zYkJ0UjhTKzJsSWhmU2pKNXNoTTRz?=
 =?utf-8?B?KzljMytaZ3ZmbmtYNksyQVUzeGJUUDEyZWcxcFF6cG13NVNxV0R3UlF2YTlQ?=
 =?utf-8?B?R3puRmxLTHM1TXJ6TVdXOFd2cXp6Q1lkaWNKZjV0WXJKUEtKcUJTcnBqNi9Q?=
 =?utf-8?B?VC9Dai9ON2NGTlkzU0phcnkyOWZrVmNlVU5XTFp0bFBTcmk3TmFMWlBzUmNk?=
 =?utf-8?B?UmdSbk9zM2creVd1VzhzUzdDVk9xUEhidHJBZjlycGVhNllUdlgyU2JxekJl?=
 =?utf-8?B?NUJsQ3VlS0V3ejZTNVlINndMc1B1OEgzVHhLSXJwRm9aZFZRWGpiVWhzRm0w?=
 =?utf-8?B?M1R3QlNjVEYvNnpBOS9DWXEwa05ZMkVjWmV0NmlOMFoyaVovc2E0cnM3c1Z4?=
 =?utf-8?B?KzE2alNtV2JOUXhqS0NWOHVSLy81TnVnRXpPcmo3SmswUEptWmxIWDJ4NXlC?=
 =?utf-8?B?c2sxWDl3NjZSUmtHci9uOGFzMUx6Q0RJVGwzNDBJdTJocHk1bklDYkxQc3lC?=
 =?utf-8?B?TXBjeUE2L1hSeHJVTHBEb1BDT0ZPYU01cTJ0b0xUaEp3TVE5QVB0d2tJNXFt?=
 =?utf-8?B?R25Nb2NOc3ArWDBuRkx5bHhCV3pCT0tGTFNQNm42R3h5K05kdlZwd1ZUbWxS?=
 =?utf-8?B?RW8yVlZVejc0LzMrSTIydGRNQlkrYjdrSjNKYnRpNEJQY2pnRFBEcVRLZG56?=
 =?utf-8?B?MjZlMkVoaDdEU2preWVYbmUrTDZIUHlyOUhpUVZOemJRYXhheFV4N2k4Ui9O?=
 =?utf-8?B?VUdFTVNQb0lpSVl4WlV5U3pJL29BWVhSb01rdlBuS3NjN0Fpek5taGZ2b2Qw?=
 =?utf-8?B?a0tvamhNY3FkRnUyR242aWVwNTdTbFVObjkreGZYaTFrTTRuR0xCU0ZpL2s5?=
 =?utf-8?B?TkVKeXNvR1ZMZzlmY2krVGNtYTR2UzZaTmd4WGQwb2JtVk1PMFNKcVg3YVhK?=
 =?utf-8?B?NnhoMCs2dmNHWmRpRWpjTGEvVnFlNmVOM0Jxek1MNVdtZm1rR21VUWJqTVhU?=
 =?utf-8?B?NGlBVVdGRDZFMUZjQ1d4RVpWZUVUYy80WmllYW5OdEUzNnFKVFVZTkZXU1dr?=
 =?utf-8?B?VjcxRlN0cXc0TFcxalJ4ZHhHNkRrTU5BT29qczRRUEptQ3hnZkZSK1lOeEhM?=
 =?utf-8?B?d2hDVXowbzMvZVpMV1hqbk1OS1FTTmxPdjNKZ25SMkFqQmVDQmlrZWJSWks4?=
 =?utf-8?B?b21LSkVDZm1tMmxYM1ZwN0pYb3BDUW1SQ3BxRGtwNXczSTFkcTExZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5fd1d81-4c22-48b6-5e64-08df5059d4ce
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 09:51:26.3602
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tLoH+l6qKjC6+8f0svtzhQ7CMpLP235oYIe0aP0DvyvCOAyPIjlfmWXST5N7E+uBhzyyVO7tDYrTlxDPd8IAdw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7734



On 12/1/2026 1:23 PM, Wei Wang wrote:
> Linux 7.3 hangs during boot in a VMware ESXi 7.0U3 guest with the virtual
> IOMMU enabled. IVRS reports 00:14.0 as the source ID for the southbridge
> IOAPIC, but reading the PCI class at that address returns 0xffff. The PCI
> class check therefore rejects a valid mapping, causing Linux to disable
> interrupt remapping.
> 
> On bare metal, the PCI class provides a sanity check that the source ID
> corresponds to a southbridge function. In a VM, the VMM typically supplies
> both the IVRS mapping and the source ID used by the emulated IOAPIC. That
> ID need not correspond to a guest-visible PCI function.
> 
> Skip the PCI class check when the CPU advertises a hypervisor. The driver
> still requires a source-ID mapping for each IOAPIC. With the check skipped,
> the guest boots with interrupt remapping enabled.
> 
> Fixes: 16f52863b2ec ("iommu/amd: Dynamically verify Southbridge IOAPIC via PCI config space")
> Reported-by: Artem Anisimov <artem.anisimov.255@gmail.com>
> Closes: https://lore.kernel.org/r/d5646630-9f56-4b29-b0e5-56f5052f9f75@gmail.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei Wang <wei.w.wang@hotmail.com>

Applied. Thanks!

-Vasant

