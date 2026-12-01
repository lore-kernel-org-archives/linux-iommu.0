Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115036;
	b=AWQmUvglaG0soabz+VGNnorHEN2S9xQenu/TJhMG20yXiM3bSk/qjW4KU6b7B9kfJ1Iq
	 V9FQVo4G5GcIhtG7yOWOKFmLJpkQydXVHOdmCijYsiNFWQsQdCd/7BF8vRXQbvPTEc3kb
	 AQ5wztXa8kmLETXn+wMYDR85kzIt7bVtbFYWxUjRsveetNvGL/Kltl0dcb9Dl85JD3y79
	 f/6wI5Wqaf924OHMkAGvCOkl+mRb7vAkpFubdCa4+/z//7YqeCUERq8Q/gO4XwGIL7cLW
	 1qVtB7gGpveyDo22xfj8aNGRKmOclJvK6kSBwZTECa0zqD23N1F6E+jdtBDk5v9o+pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115036;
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
	bh=VUgd50XvXzoqyfIka9/Z04OP3IGzly4+lw/j1KWGhMc=;
	b=Z6FY5S7gy2vM0hQwnw6JYP1ca3Tu6QuTZBq/7o7/pHW62jhGBjRThKesmwzabk2k36rs
	 hfoTMa2YuPd32THLnM/TIDung00IJA4z18I0ga5Dom2Yb0OHYiKoJdv3tzmiJd53ykYAB
	 /NxFoes5jvH211v9dhXd8titHoMSIPl3Oxt2c02VZ/tKpro2H8h+5SEEH1mhKMsVs3PKq
	 DEAiniteQ7lz3lMEvjIUo0Z/aQWoulvQ8a7VoYeuOQs/Vs4szv+0NJK56fPuo89rjdbc1
	 U6+v+Rmbg6DVqkIYcyakXBNJ1Z3OuhocNPnf5DUVIV1FhIqOcX2a8h/dnm2R+21Uqew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dClZ3YcO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.41
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010041.outbound.protection.outlook.com [52.101.46.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D7B8606A325
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 08:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D7B8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dClZ3YcO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EVUCPHz9/8aM50frrBa/gOIOvNIUVE8QL2ZT9nr+rJ0onKxIl+XOkjGm6Mzr6cMa/VGX0kx0ZnjXfvWyWt/CB42JAoxsgz/k21GX7hFIqNTGg9HB9oaX2YFnOvhAY25ckuLhWw1mok3GrUwS7GqQ8NLYlW8/98xFU/rhnms6HiJQeozuIp/1J/SLYhiT+dpadrJTlMZqzes6j4N7nWCloOeiFTKtVcP6cvh1Kt14HbNiUqPrQ0GNavEShrG964qOoraWhmELuuAVZPDedRmEmJS2GPnJZJDccQx84wVYF6L9cteqe546kS7MAf2Xpqi9lvxUJm6crMd6jx6fRnaD9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VUgd50XvXzoqyfIka9/Z04OP3IGzly4+lw/j1KWGhMc=;
 b=XNjr8cA/nMktJdKf12BJmZI0GH8dRQo5qXE1bNcZNRznNdFq7MAsNTtrob3700v8/vCYHRotwct/7ebjpOqyee2bzQ3KJxoGRyfxm9ocCHKmvoclQr/G/K3g1OUL9eNH3SYOnkqU5tDHNtEostEI/0Auux0kTXxRWnX+cHjykemvolVYp4Y8IKtUVHgXRqUG4QON1TRdVbRizHuZgSIq0b046JsHDv196YtfolnKkPHy7/qRkwxxgNKqOkHqxl+9oRpYoRPA3sqE5WGVcvRuFgv/NH8F7BjdlvZB50Z1Z+WmD/ui9MFMkmgUfoqLzoqak+ZajekKQ9FBS/iGvgVgPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VUgd50XvXzoqyfIka9/Z04OP3IGzly4+lw/j1KWGhMc=;
 b=dClZ3YcOM5P4ouB63Ha/6nT0nVcLPoRq3oWyfBf2Ubn6aBdJt6o0/wZp4P8uqWVEqtdIDgsc0MC95ZfSFA79n2FmIm+arnIOaqrClxcmcm/a4iLIieUUK1kvehu3t/l/t4pPtPdk3cQxRoSOVEIX0QYHDP8D9d2CWOcGM0pXfqQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by DSVPR12MB999285.namprd12.prod.outlook.com (2603:10b6:8:41f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:50:31 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 08:50:31 +0000
Message-ID: <7f3cc0b4-075e-48b4-b36e-012a5423025c@amd.com>
Date: Tue, 1 Dec 2026 14:20:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/3] iommu/amd: Do not convert IVMD exclusion range to
 unity range
To: Sairaj Kodilkar <sarunkod@amd.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, Adrian Huang <ahuang12@lenovo.com>,
 Joerg Roedel <jroedel@suse.de>, Robin Murphy <robin.murphy@arm.com>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Will Deacon <will@kernel.org>, iommu@lists.linux.dev
Cc: Baoquan He <bhe@redhat.com>, Jerry Snitselaar <jsnitsel@redhat.com>
References: <20261127100414.6980-1-sarunkod@amd.com>
 <20261127100414.6980-3-sarunkod@amd.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261127100414.6980-3-sarunkod@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0198.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1aa::11) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|DSVPR12MB999285:EE_
X-MS-Office365-Filtering-Correlation-Id: e04422fe-8782-48ae-60fe-08df4f8827cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|22082099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|4143699003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	zYmqBaV/Es2WXg9TtIsQ/lEybwxPxIcC2eLpnHoVNspVoMgCvg/SicYB029XYWYXJmoqwze+LXwKeP/k4ZH9pghg7dROgangw89guV7FAsKEcckOPPTvQbjcDNDBhgtl4+ZICqAztH4XRsqoP3ZjJsDh5NFX+fU+f/pWC/9D9ubTzD8m0At2Dh4g4sLJYq2o9ap5rY91H+svUh7xaEKkU/ubEz+Kf1IXhVtsa4Rc+vItn7HpxH0PNmireLfpFIFUOsrjfai+4msVqpT84cZc3vIDGnBLjwwljn1j+PxUikLp8RZZoqBfoBPlWSX7ptU4SN8HxKR4Ut+JJpxcvMoGJMApdGhu2D6h7xO6vy1MTiVMA7+ayxUmsmLuN16pUn92xoKjktRqn8h3Z4fZRGqQkCMO8nMy0xvMkEkJaPpTLfVZenBOeFQ4Gf8KFGa3LZuP/JBtbCJw7AfrGMT4UeI0okuRr8S50pyZaXNQGIpGfMuNvLjuXHHenCiM5GOd/xeGrHidpRtsJFvT4zn/Xqf1sPX4/lxYbcEChJW4K9Y8WxQ/gDpWqt9QByytUf4J7uMQh4rBMtrO8oSS+h0iwIT4uNreq76lGrLjyYARcHNoZiBCKJtd3XNUEudI3OtO9VWEbfq5dnM/UTA8002xkAwphckxiTaHeab7kW/rGhtQlsM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TUIxRnpFM29WZ2J4QUwxMUM1YlBPR0kzZXBxSlFkYnZIdXpWVitOTm5PMTBu?=
 =?utf-8?B?Z2VRMVlBbS9QaUpoRmlxR3hOTVI3UkcrcWxJUnJSb1Z4cUoxVzZTdGlDVW9V?=
 =?utf-8?B?bzVkSHI3NmVLVEovMlNxeHJLR01HYTJ5M2pWMVRLRWRXbDZBWEhoQTZxMEpr?=
 =?utf-8?B?c1Bpa0VzcXhhaUtvbFlGZTc1cFNhT3hKckVBSy9iNS81QXlpeHd6RUg5NXUz?=
 =?utf-8?B?V3FvYUZmZVVPQWJCQkhJTFRMU2gvTmtBT1B6WDFtMDl2MUJNSkxJKytLcVZ3?=
 =?utf-8?B?Y2J1bzJkbStvUS9zVG5CZVBEM3dwZy9sajdNcyt3TTYyQVlTcWhyL1dxZEVP?=
 =?utf-8?B?b1d3Q3RaMHlJQ2hLZlcrOVlGbnhJZU5QWWVoT3J2NGYvNERneHFuQ3V6bGho?=
 =?utf-8?B?YVFZV3B1b0x4TE5Gd0VRVVMzVXpMZzRZM29lU2hDU2I5Q0srZVV4WWR6T1lu?=
 =?utf-8?B?ZkR3dFVKV3Z4eWtiWUNRdkhuZkdKWGJuWE5DaUhoRVFuRTl5b1NRcGlwUXRP?=
 =?utf-8?B?bjRkRDVscU94QituWjAzdDViNzh0Rzg5MGJGaFBpTG1HQnBxQVNyazRwcDR0?=
 =?utf-8?B?MFViQmtzRXpQVFdCRXo2elRQRHBpME9vTUVrZ3JGZzBONFVnVHAzL05rZGJQ?=
 =?utf-8?B?b2E4bHZOQ09kR25QNDNMY1ZzamlKd0RIMXhYS0t3V1pDTWp4Njh4NS9VaSsv?=
 =?utf-8?B?VmhqTUltTmEvRzVhYjB0NUpVYTJTYjlZY1pjdTloSW5VUU9VZGxaMjJDWm5m?=
 =?utf-8?B?ZzliOVpsU3ZYVGRSSXJRN2Y2RG1JZFNvUG1nRlB3R1M4bnFIN0g2eGdrMGFy?=
 =?utf-8?B?UmlYVHRYU2tkQ3pqa1oweU5hbzNZY2ZJd1d4NGV1WXN4T1FuSFYvMjJFMjJ6?=
 =?utf-8?B?Yk1IQ0lxTEJQcTlUKzNLQ0VSM0VjbURHV3RDTE9mUkpJMTlZcFlPblZNUGxO?=
 =?utf-8?B?b1U1QnRQNEw4QWI1bEhuL2F3S1NWVEpVQkNBV2N2eFpvZDR2NTEvdWI0OFNp?=
 =?utf-8?B?M2NBWDRYZTIyVkwwby9FNjZNcTlFWW5Xd1hHYUNNbyttaWRJeGszcjRKMG00?=
 =?utf-8?B?VkRWWkt5T3Y1Y2NoOS9UWDFobkNXSTZkK0VLYkJkK3ZUR0NPVmxESVFuemI3?=
 =?utf-8?B?NVRtd0orQmxQNXdkclVYbEx0TnhERUVoY05GeTI0enJzNHJxWW8rTlp1b0NH?=
 =?utf-8?B?WW9HeGlSU1lQV1lwVUs4L3JDWTFYbHBGaHJBK1pDZHZ6OEhpU1kzQ1NlNjc0?=
 =?utf-8?B?Zy9JaERrb3hpa1k1T05RVGxtb08rdXMwMVArWndUME9mRzBkZGJXbG1WZmxv?=
 =?utf-8?B?ODYvcUZVaUkwaHZ3bHhSZ3RPS3pxQldyN3ZTSlVXcGhNVU4rTXdBRU0rc1Rq?=
 =?utf-8?B?UStBTEhnK3ZvOXRwTlpmd2JQYjNBUkZlRmtYTlhpcnNuOFczdUY4Z1lCYnVQ?=
 =?utf-8?B?dEY4T1lmUXRZR0ozYnBNM0JJaDdKdSt1THN5YnZkbGRhbGlNNStOaWNrVlNz?=
 =?utf-8?B?QWtHNzV3aEVnY2tJRGZ0TXE2U2pGM21qLzR0RkVwd0JrdEg4UzFrenpqbU1V?=
 =?utf-8?B?SHRpcGdPYlFpNHRVcGNqQ0U3RllhSmFlVTBSVTIzaFNYUXVUZVJnSlhyTEJZ?=
 =?utf-8?B?ODYzeFRXZDd5L1lUMXFBaXNsaUdWSCtDY01BWHp3QVNNSjEyOVFlb2FnVUVO?=
 =?utf-8?B?bXIwai9EZjFoOEtTalh0MzdUcUxVMGJHL21sOGtZZ0Y0SVM2NktoL0pQZzhs?=
 =?utf-8?B?V1NvcURSR3FlWWlsbU5WZlNxVXhTaU1zazdMM1FDK0xpeHltM1A4S1hiOTJ3?=
 =?utf-8?B?STJuZE05dTZKdnVJZ3g0b1M5N1ZvMXR2cytnNy93MWZEaDJDRzNRL0R2RXcy?=
 =?utf-8?B?U1IzL2VJMUtvK0ZnMDg5cGt1TTkvQk5wMU5IMVJZRkhhQ0daZmxNM21DdWht?=
 =?utf-8?B?NU83VGpSaGN4c3haaStCa0g5ZUlWSnNNcTE1eThEVnI0bWpIUlpzeEQ0T0hp?=
 =?utf-8?B?cVU4dFpLWnpuVS9yM3dWa3ZQLzlFb0lEb2txSlRDOVc2OHlvZDJLS2k2NVJX?=
 =?utf-8?B?QmpJOVhUZXlRdFJYV1lJcGZURlFhaXBZdTMvd1pKZ1Y2Z3NpZlI0UHpCV1Fa?=
 =?utf-8?B?UEZ4dDNUTnhZeWlIbElLKzVLbHZ2MThyMlVZZGY4azNud3psNVgvM050ZkxL?=
 =?utf-8?B?ajNtakUzRi9GUTliNU9KVTRneXpFbU5pbndDV3hvWGlrM1EwY3JhRVFRbHpG?=
 =?utf-8?B?K0lRaEdLSk9vM1lWR0FIMkZjN0V1dDdoS3YrMG1kbVdqMlBqWEI3NmZGZDZR?=
 =?utf-8?B?RjFQRmROcXJVc0FEVVpRYmRWekJUbEIzd3B4eGxwcDlRbEx6dlNmQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e04422fe-8782-48ae-60fe-08df4f8827cd
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:50:31.3266
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Co1l/xDLfvDaHMVycUPr9kAOUscWkdH407pJ0JvVM2aBHBF6OK35uVR1SFkB4et8V8CZwNO0fbq5Wcgcu6FlPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999285

Hi All,


On 11/27/2026 3:34 PM, Sairaj Kodilkar wrote:
> From: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
> 
> Original problem was there could be multiple IVMD exclusion entries
> conflicting over a single exclusion range supported in older Linux
> kernel. The fix was first introduced in commit 387caf0b759a ("iommu/amd:
> Treat per-device exclusion ranges as r/w unity-mapped regions") and in
> commit 0bbe4ced53e3 ("iommu/amd: Fix the overwritten field in IVMD header")
> , where IVMD exclusions are converted to separate unity_map_entry objects
> in pci_seg->unity_map so amd_iommu_get_resv_regions() treated every such
> entry as IOMMU_RESV_DIRECT with R/W.
> 
> The driver no longer programs the exclusion base/limit registers and
> relies on the kernel to keep the IOVA ranges named by exclusion IVMDs
> unmapped. Stop forcing exclusion entries to RW-unity. Store the raw
> IVMD flags in struct unity_map_entry instead of a pre-shifted
> protection value, and derive the reserved region from those flags.
> Exclusion entries are now reported as IOMMU_RESV_RESERVED with no
> read/write permission.
> 
> Reject unity entries that grant neither IR nor IW with a FW_BUG
> message, and entries with unknown flag bits. Warn about invalid flag
> combinations.
> 
> Fixes: 0bbe4ced53e3 ("iommu/amd: Fix the overwritten field in IVMD header")
> Cc: Baoquan He <bhe@redhat.com>
> Cc: Adrian Huang <ahuang12@lenovo.com>
> Cc: Jerry Snitselaar <jsnitsel@redhat.com>
> Signed-off-by: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
> Signed-off-by: Sairaj Kodilkar <sarunkod@amd.com>
> Reviewed-by: Adrian Huang <ahuang12@lenovo.com>
> ---
>  drivers/iommu/amd/amd_iommu_types.h | 12 ++++++----
>  drivers/iommu/amd/init.c            | 36 ++++++++++++++++-------------
>  drivers/iommu/amd/iommu.c           | 24 +++++++++++++++++--
>  3 files changed, 49 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/iommu/amd/amd_iommu_types.h b/drivers/iommu/amd/amd_iommu_types.h
> index d1602144c160..0f4c3c65188c 100644
> --- a/drivers/iommu/amd/amd_iommu_types.h
> +++ b/drivers/iommu/amd/amd_iommu_types.h
> @@ -371,9 +371,11 @@
>  /* DTE[128:179] | DTE[184:191] */
>  #define DTE_DATA2_INTR_MASK	~GENMASK_ULL(55, 52)
>  
> -#define IOMMU_PROT_MASK 0x03
> -#define IOMMU_PROT_IR 0x01
> -#define IOMMU_PROT_IW 0x02
> +#define IVMD_FLAG_UNITY_MAP	BIT(0)
> +#define IVMD_FLAG_IR		BIT(1)
> +#define IVMD_FLAG_IW		BIT(2)
> +#define IVMD_FLAG_EXCL_RANGE	BIT(3)
> +#define IVMD_FLAG_MASK		GENMASK_U32(3, 0)
>  
>  /* IOMMU capabilities */
>  #define IOMMU_CAP_IOTLB   24
> @@ -890,8 +892,8 @@ struct unity_map_entry {
>  	/* end address to unity map (including) */
>  	u64 address_end;
>  
> -	/* required protection */
> -	int prot;
> +	/* IVMD flags for the entry */
> +	u8 flags;
>  };
>  
>  /*
> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
> index f8cf37a471f8..6d92fb5c81a7 100644
> --- a/drivers/iommu/amd/init.c
> +++ b/drivers/iommu/amd/init.c
> @@ -70,11 +70,6 @@
>  #define IVHD_FLAG_RESPASSPW_EN_MASK     0x04
>  #define IVHD_FLAG_ISOC_EN_MASK          0x08
>  
> -#define IVMD_FLAG_EXCL_RANGE            0x08
> -#define IVMD_FLAG_IW                    0x04
> -#define IVMD_FLAG_IR                    0x02
> -#define IVMD_FLAG_UNITY_MAP             0x01
> -
>  #define ACPI_DEVFLAG_INITPASS           0x01
>  #define ACPI_DEVFLAG_EXTINT             0x02
>  #define ACPI_DEVFLAG_NMI                0x04
> @@ -2742,6 +2737,25 @@ static int __init init_unity_map_range(struct ivmd_header *m,
>  	struct amd_iommu_pci_seg *pci_seg;
>  	char *s;
>  
> +	if (m->flags & ~IVMD_FLAG_MASK) {
> +		pr_err(FW_BUG "IVMD type %#x devid %#x range %#llx+%#llx: Unknown flags\n",
> +		       m->type, m->devid, m->range_start, m->range_length);
> +		return -EINVAL;

We should print the actual flags here.

> +	}
> +
> +	if ((m->flags & IVMD_FLAG_UNITY_MAP) &&
> +	    !(m->flags & (IVMD_FLAG_IR | IVMD_FLAG_IW))) {
> +		pr_err(FW_BUG "IVMD type %#x devid %#x range %#llx+%#llx: Unity set without IR/IW, ignoring\n",
> +		       m->type, m->devid, m->range_start, m->range_length);
> +		return -EINVAL;
> +	}
> +
> +	if ((m->flags & IVMD_FLAG_EXCL_RANGE) &&
> +	    (m->flags & (IVMD_FLAG_UNITY_MAP | IVMD_FLAG_IR | IVMD_FLAG_IW))) {
> +		pr_err(FW_BUG "IVMD type %#x devid %#x range %#llx+%#llx: Invalid IVMD flag combination %#x\n",
> +		       m->type, m->devid, m->range_start, m->range_length, m->flags);
> +	}

May be I was not clear last time. Spec doesn't stop adding other flags, but it
says all other flags are ignored. So above error message is not valid. Please drop.


> +
>  	pci_seg = get_pci_segment(m->pci_seg, ivrs_base);
>  	if (pci_seg == NULL)
>  		return -ENOMEM;
> @@ -2771,17 +2785,7 @@ static int __init init_unity_map_range(struct ivmd_header *m,
>  	}
>  	e->address_start = PAGE_ALIGN(m->range_start);
>  	e->address_end = e->address_start + PAGE_ALIGN(m->range_length);
> -	e->prot = m->flags >> 1;
> -
> -	/*
> -	 * Treat per-device exclusion ranges as r/w unity-mapped regions
> -	 * since some buggy BIOSes might lead to the overwritten exclusion
> -	 * range (exclusion_start and exclusion_length members). This
> -	 * happens when there are multiple exclusion ranges (IVMD entries)
> -	 * defined in ACPI table.
> -	 */
> -	if (m->flags & IVMD_FLAG_EXCL_RANGE)
> -		e->prot = (IVMD_FLAG_IW | IVMD_FLAG_IR) >> 1;
> +	e->flags = m->flags;
>  
>  	DUMP_printk("%s devid_start: %04x:%02x:%02x.%x devid_end: "
>  		    "%04x:%02x:%02x.%x range_start: %016llx range_end: %016llx"
> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
> index 41ee4ad1dcf8..a417bfce0c89 100644
> --- a/drivers/iommu/amd/iommu.c
> +++ b/drivers/iommu/amd/iommu.c
> @@ -3153,10 +3153,30 @@ static void amd_iommu_get_resv_regions(struct device *dev,
>  
>  		type   = IOMMU_RESV_DIRECT;
>  		length = entry->address_end - entry->address_start;
> -		if (entry->prot & IOMMU_PROT_IR)
> +		if (entry->flags & IVMD_FLAG_IR)
>  			prot |= IOMMU_READ;
> -		if (entry->prot & IOMMU_PROT_IW)
> +		if (entry->flags & IVMD_FLAG_IW)
>  			prot |= IOMMU_WRITE;
> +		if (entry->flags & IVMD_FLAG_EXCL_RANGE) {
> +			/*
> +			 * Each IOMMU has only one exclusion base/limit
> +			 * register pair (MMIO 0x0020/0x0028). Older kernels
> +			 * programmed that pair with the exclusion range,
> +			 * which assumed at most one range per IOMMU. Some
> +			 * buggy BIOSes list several exclusion IVMD entries for
> +			 * the same IOMMU. Writing them all to the single
> +			 * register overwrites the earlier ranges, so they
> +			 * were lost.
> +			 *
> +			 * Reporting each range as a reserved region removes
> +			 * the one-range limit. The IOMMU core keeps these
> +			 * IOVAs out of allocation and never maps them, so any
> +			 * number of exclusion ranges is supported without
> +			 * touching the register.
> +			 */
> +			type = IOMMU_RESV_RESERVED;
> +			prot = 0;

Last time, I didn't realize that this flag causes us to skip populating the page
table.

Below comment is generated using AI:

The spec describes the exclusion range register (MMIO 0020h) like this:
"Device accesses that target addresses in the exclusion range are
neither translated nor access checked". So an exclusion IVMD asks for
untranslated access to that range, which in a paging domain means a
read/write identity mapping. That is what 387caf0b759a ("iommu/amd:
Treat per-device exclusion ranges as r/w unity-mapped regions") emulated.

IOMMU_RESV_RESERVED does the opposite. The range is left out of the
IOVA allocator and never mapped, so a device in a DMA domain that
accesses it now gets an IO_PAGE_FAULT. 387caf0b759a fixed exactly that
for the Broadcom RAID controllers, whose disks were not detected.

The spec does define a "never map" IVMD, but it uses different flags.
The text above Table 111 says: "If IR = 0b and IW = 0b in the IVMD flags
field, then the memory range is not to be mapped into the peripheral
device address space". It is not ExclusionRange.

So the comment's claim that any number of exclusion ranges "is
supported" does not seem right. The ranges are no longer clobbered, but
the access they ask for is now blocked instead of granted.

--

May be we should use IOMMU_RESV_DIRECT_RELAXABLE so that we can handle handle
both buggy BIOS (See commit 387caf0b759a) and ability to passthrough device.

Is that fine? Anyone sees issue with this?

-Vasant

