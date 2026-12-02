Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796225926;
	b=xjo6qwFzCiHLu5rjhDGe3jabEFGTVypyc4D1L8MQ2GSbfhBdj0HYysTnzL4GD/W3i5Yt
	 LIQXAhcij/dbSAZB5RtH35Kl5f4LIFCHngUpiV6gDzMr8gp7+mOlKZlP7HwDwRb4Fg4gG
	 YkTbhoq4YkPISvARGvXroA2wN1zJF9ShN0M377EvbC67NXoUJRg4cm5EMGkqtJWhMoxM7
	 Ds3hkbmts3oA2BElDJNEXegVmzk16cTKXe2zkfHn7EvJZ1/svnm9O/eADyMTO7HdV7YF9
	 hNZWMbZwLM+UZbJPbn8B2R2eRZsc/rzN9LIXUnMYfElgl3hRxTxbZzv4l7X7XInTHdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225926;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=E3UcOLxaLt8+2Rkncb4NJ5kY6F/hH1e1siBc5XCsW9Q=;
	b=N3c/lhrSiRG9EQD59a+xrV4mV3jpdu88Fk3f7BiglULjqdjWShTp028KzpOmNsrFBY6/
	 OlJe+PV0XHFcjJEL6KhcCcg0VnPeUBq73nafpuDjtgK7IYZAm3e5E1twc1g9vtO1Dawib
	 m6md+n1/8x3LU/RgyjtAIW0+IlE+jSQKtIFQNFCdL0HMXUNUloSM26GaryPHnull/Dd8V
	 k7krB5exuDX4cWkbES6dZhSIZJ6zToJbduFr1BlFnNyP9WPp2GS84iqWtIYQq85/avWYo
	 HTg12EZssfwrbn46rseY5EGBDTiQrI/pM4nbMSRgQ9f9wsI6E/09PUSxrNBruqXYzoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=InV7urlW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.44
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012044.outbound.protection.outlook.com [40.107.200.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7D2606A333
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 15:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7D2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=InV7urlW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ahD20N7WQZhvWeHnrOoBv5zzisw0Tz7hDmi4YFFI59rupOiyAivADrWJ3ySp5GGerPBV2cjlCLmMfSZ0gkxvfr6Rn0/e0oaLBHfDSDdGRyn9kj4jR1H8ChbqRYbwfp3kYlYiCJxrIWHyZS3C8E5QJoR7eCB7aj0N6sEipdhcDhjYE87PUzE9UVn6WoB3TLwC7QuAF0uNZ6oH2mUK14bApQ9RY0JZfi8vqo+FSnsSVfmuJI0wwmPBnGC2BLtoo1KlH6DUwYZzDt7/NtrwOL/JzaIglk2WR7dd9U90qYs3Lqf5NMft3a5WsNvoTwyHWjJIyNUnAU/IKpFCsBP82Kd9cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E3UcOLxaLt8+2Rkncb4NJ5kY6F/hH1e1siBc5XCsW9Q=;
 b=aLCQ33TNwV7iZemUVh9STofWILpq9dLvR6NUjoCDTKSMbGWD8P6GkBRyCctmw655FYa0R5h3BH3xAgcovXmrLNRv6GmJFXmppTHwBHeIlV6qmZaa5JZ525J0JtyiTIJ4LZ+VVbNVaHCdqvlN7/D5xjj6doH2u6CntiWAPHYe2v5lqhjjX7e8sFuv5HkQF5NAgXSf+al1KMIrDGcQlRKM26AYodMqIavAKls1gbe5pS9J9XmSD4VmIAAU0FW05MZg5PzRG62Ldrd7Nlnq/tKOxUec0FPzjFa+WQxG03sihvLGQgT4jFNWbj+hYYCWFgVAg9z2KvHSZYFL5ANYucdgbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E3UcOLxaLt8+2Rkncb4NJ5kY6F/hH1e1siBc5XCsW9Q=;
 b=InV7urlWp6lD/Bi60vyA4gam3fDOa43Jpj0FPrVsNUY877YFYmc3TyVHQaf8v2RH34NBYOg7JAw7n94Q2UKCfXPqik+kq8L4ZIXvncYUIg/kwAbyallTeQvLM1iJbcpXotk/bMbiI/ZmM3o+DNnnyGNOpGaJ1paAnYg9rLIFdsfHcFbOPYdiOcWF6rxRqCSrxaRkU7LyVjEojKRa6TYtEk0ZbSRYri0s2z/M3BGdxBos6uh+RFRxidN0hVI9mTBJ42YAtkoVKQy9hhSdHGBUeuhtCIOzZQWrslbuiMc3nM4ZHKkGScs8QoehAJPSZgiAlSA2OqNuU4AUdx1oITJFLQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by PH7PR12MB6419.namprd12.prod.outlook.com
 (2603:10b6:510:1fd::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 15:38:41 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 15:38:40 +0000
Date: Wed, 2 Dec 2026 11:38:39 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
	Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	iommu@lists.linux.dev, linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Honglei Huang <honghuan@amd.com>, prakash.gupta@oss.qualcomm.com,
	Alex Williamson <alex@shazbot.org>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] media: venus: use dma_iova_size() to check the
 reserved IOVA size
Message-ID: <20261202153839.GD868208@nvidia.com>
References: <20261127115849.2780625-2-m.szyprowski@samsung.com>
 <nohVXMHveO5nQuD8sOn0QoENkIUC-GQzMCh8HTX6v2eezbtW6OM5gX5JwJ7_MSwfWj3bC4Zmfz1CrxTDKJeFGg==@protonmail.internalid>
 <20261127142912.GK114472@nvidia.com>
 <dcc8689e-41bc-4a18-87fc-2fa76e11eab1@kernel.org>
 <20261127172626.GQ114472@nvidia.com>
 <jk8KC4TbYLfUJ3WnOhkB8TdJYegz6BL9hXHNDJ-BDxox8Z7CgeESIHpc_5o0pQXOtc1k7LyPXk0xM2kNM9YcrA==@protonmail.internalid>
 <0b76ccad-877d-41b9-a7a6-02266a7bfd56@oss.qualcomm.com>
 <21a54a2a-9df8-49c7-a7a2-e0cadd075270@kernel.org>
 <20261130195457.GW114472@nvidia.com>
 <e656d896-e59f-4f49-a7a7-91e702d77e88@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e656d896-e59f-4f49-a7a7-91e702d77e88@samsung.com>
X-ClientProxiedBy: YT4P288CA0030.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d3::12) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|PH7PR12MB6419:EE_
X-MS-Office365-Filtering-Correlation-Id: 38b07157-55c3-42a7-b0d5-08df508a5723
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|10067099003|11063799006|56012099006|261021121427099003|261102123227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	IPIJw2paJbVwT0nW4IaGFzzy1aj0DaqVkgCk294F1jR4qb39zDFYGIrGgAEb/J07+6iYceCkvI0HrIYUYhr1Jg6bzRJCbcr4lpNsdAOykoTrp6oaJamIN1eNYTQd+wnETi2s15+yCOcXj9D4hWHRjk9xBX5S6ctcUBXwBlg4H3t4PtJW+pa/xhMNhCJbDzARkl74AOzi6l2CH2UhXwKW4jloRmOhtEqek/VTeIry/7wTxdLVKXkXGkztAyubD4AVkEUziLdBiyzpNiNBT4CJWXrquwN7Ls6BaBTJEpMscMx2RGDmJWnr67ez0X7fRwSEwkNugaSFloZGgJ/lSJkmg5EbqiitpurlDtScNrhjaE48sI2mUNC4351Oe/Fm30p6T3Ruo4QGU5/1Yg2oAKvfIMulAGRuqI/JStC1LMxVr8H7M6WD9Ka+jdTQ/CBjCf5KOkXZgOimV8s52lPB2FRRs4qONdGc2AHhWoVe9B+ICWj6rZuFDvg470ScIrGKDe59RGtG1bWX32zJJoqsVsV/JdB09TaQF2RJeQCn+dztElJJQdZkwCUFlPVle20Ib5A0sIspalXMkfoAQIGht2Z+49SifJCodR1SJaj0PO+TgB0aXEmf/mVqU3J9RULsonRpHBIMByZNOxBDkyo+x00yYukOZSVE5yC5n6jA3ORjGWA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(10067099003)(11063799006)(56012099006)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eU5EMGFwYkg1aDduak42WnltUitRQzhNb3hYc21sQ05mbzZ1TzM3b0l2b2sw?=
 =?utf-8?B?VUc5bU1QVWVGd0JiQUo3Q0JveVF6ZUNqcEdsSnJ2UVB6V3VCeHpkcWxGZklX?=
 =?utf-8?B?WTZ2YXlkdDZINm1ibEpkMmExOFNiRGdKY3k2ZFFPQjBNN1hyUUtMbHVtd0lH?=
 =?utf-8?B?ZE5MV25EZjlwcDlLRTIwK0RWRUttN21sdTlxWW5uY1NINnRXSkhLbXNyWEIz?=
 =?utf-8?B?UGVkbHNsQ1J6eU50a3NtRXpTNVJyY3BlaUQ3QUpPNy96b1h4QjBZUkh4NmF2?=
 =?utf-8?B?ZDE3cGFzM2I4MlZzZmU5MmkweUh6c1U1OVlJSjl0dTN5TXhLU1FqaHkwekM1?=
 =?utf-8?B?Z3htUVQxRnpBSzNwTnJUVEd0K3dnM1Fkbno5VDhTRFdIUWR6U0xKVkhsVHNr?=
 =?utf-8?B?RnF3blNYWTZrRzQwNit0c0E5ZlJmNGdNWGhZWWZvVURKd29jdWtpN2Q1MXdr?=
 =?utf-8?B?WnlTd0Z1aVZZV21CbWlHeHIxL1pzdWRacC9neFZaNWdHQVcxVEp2THA3VWdJ?=
 =?utf-8?B?bDJDRVZWU2hySG9wNGwrdWh5bU9NSkp6REE1ZnM0VXFmUVlmdU14UHA3TWdl?=
 =?utf-8?B?U25SbjFQRjJkSUk4ejJBNFBUc01ibFVXNjhBZkZ4d3lyV0tsQVQzWDJIaTMr?=
 =?utf-8?B?eHdvZkdHaHlKM0NvWlIvbnJsbVVPZU5vMzlMNEN5Zkw4cDU3OTlWWE1GVE54?=
 =?utf-8?B?WWlQRTJieHhRN1ZMRHVMU3lhMk00VzB1eHVFUkY2WUZuOWI1VzZsNzFVendP?=
 =?utf-8?B?MmFIckFxZkt4SDUxUHBzUWd1bE9GbGNsS0t6eUwwamU0b09aT2VXdm5MdXh2?=
 =?utf-8?B?OW1MMnJrczVKTTBJVFpldllRcWNVbmJSaHFVaTA4czh6ZjFIenI0S1JubXN3?=
 =?utf-8?B?WjBCdzlURlRMR0lOenNLVWNMNjZjTWZTQ09oT2cvUk1XOG9oOVJJQUpaN0xy?=
 =?utf-8?B?bHFSSFd1b2ZZRFF1dmFWdDlVTTJTSllnVllPTWprdEZLYjB0TWpTRmVCNHN1?=
 =?utf-8?B?N1ZvZHRRTVhVNUhkZk1sRExxaEdIUTh5czNFS1FtVlJCZFpBV0VZV0F6U1Ev?=
 =?utf-8?B?Y1JSTFprb2RlYXUyeG9vNUdvdEwzTzl3eTg4MmVWN0pnM0pPTkZsWk9yZjQ1?=
 =?utf-8?B?U1JTcDV6SjBXWDdMelNaZHFIOThydXJ1MFBOVzhYSGFQWDJBZWpoa1ozcVkv?=
 =?utf-8?B?azhzUVMxYkNZN1ZZOElhV0ZrWDVjeXI2SWllZmY4a3dtZndCZmp1a0tMMzNK?=
 =?utf-8?B?cW5YZEFaNDQwTkFKQTU1L0VJeXZwVnJvTDdWZi9KODlQUWxvRGJJMjNpbWl5?=
 =?utf-8?B?L0dnVm1BM05VclhOOFlJbGVFckswSS9Xd1NSdVBLdHhncS9EV3VBZjhCdStM?=
 =?utf-8?B?VEhYa0lFSWhXNEluTVEwbU03QUI3MTZkZVY3SS9oUFltUE42bm4xeXJPcmR3?=
 =?utf-8?B?TWRmdDF4M1VXUVZPQ2Vqc3RSc0tLLzdVdjh1SWkvQWpLcjh3M0lOc1hPU3NX?=
 =?utf-8?B?UEpWT1hRZUpvM3lLaFVzbHBPK2d6UFhneHM1TjNSYUlRYkg5YTJwK1JYUlN2?=
 =?utf-8?B?SFZUVWFPMm5NazJsM3ZCcXdGTVlrSy94WEdvVzdsRjYvaElONXkvK1d1VXN1?=
 =?utf-8?B?TUJ3TzViYVZVZzRrK2hyZEJ3eElTV2lUc3ozKzdncEVVS3ZzQjBiNHZZaWpL?=
 =?utf-8?B?Z3dZM3FpL24zTWlKRzJsaDUxT09MQTZWNlJxTWdjQWR3THlCYUVWMHZIOFZz?=
 =?utf-8?B?R3NDMnQ5MmhQRGNqVU9XZSs5a2dFRVFSa3JLWlYrQmptWGZjSXBTbThXVnVv?=
 =?utf-8?B?ZDUwZmpuWEtlcStuRW9GMWV4ZnhFcC9mVFZUOUJtMHViQXd1cXFMb2JtZENp?=
 =?utf-8?B?NWxHWW9EMllhVEhRTjlJWGVsdG1Pc1k2YXFySG9Bb2NOVUxxZ01yaVlGY1lp?=
 =?utf-8?B?c2lXQVhwQ1J6aVovY2kxbXFRMjluSWpweE1hNG9xN2dqMzlJa3VXcTBoR3pp?=
 =?utf-8?B?TXpnOWpoeHF0eUpqUDBHYlcyWGdYdW4wRHhmanlDNEhLMVc2TWxOWWVvcXpH?=
 =?utf-8?B?NHREZDlTbUxXMXBhdjFIUExMK2k1Mm5oTHRSWStRSHpKNUppTktUbDhGNkpy?=
 =?utf-8?B?dzdmek8wckpCZWRxUnQ0M0hzaHR3MXE5K0NsZ3hPa3JsM2ovdUJKNzJzSUc1?=
 =?utf-8?B?YVFQNk9wL1pHVHJGTEN2N1lVS2J1cE05V2RHdEJrOWJMenpkMnNZT3ZGQWxz?=
 =?utf-8?B?SzMzVVZHekxSaEpobmUvcWYxUlRLcy9vMWFic3dtQTRrVmZWNjhlY0RyT2c0?=
 =?utf-8?Q?3PMEfGrJ9JnQxpjSYL?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38b07157-55c3-42a7-b0d5-08df508a5723
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 15:38:40.8823
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 99SSj2IoN5gh4CM87paYom3CbpHvRS7W5a8MAw2bw5ludj/pk1HETB87sI020rvE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6419

On Wed, Dec 02, 2026 at 04:16:18PM +0100, Marek Szyprowski wrote:

> >>         /*
> >>          * We're using some static addresses that are not accessible by VDE
> >>          * to trap invalid memory accesses.
> >>          */
> >>         shift = iova_shift(&vde->iova);
> >>         iova = reserve_iova(&vde->iova, 0x60000000 >> shift,
> >>                             0x70000000 >> shift);
> > Is this HW or software that is motivating this carve out? I was never
> > clear on that..
> If I got it right, the addresses below 600M have special meaning for the hw,
> so it is the driver role to avoid putting generic buffers there. IMHO it is
> not strictly a HW limitation and I'm not sure if the early mentioned
> device-tree based approach is the right way of solving this.

Is it a special meaning the driver setup and programmed in or a
special meaning hard wired into the HW

And what is the special meaning anyhow?

Answering those questions will be important if asking Robin to add a
reserved allocation to dma-iommu.c

Who builds HW that should work with Linux and gives special meaning to
IOVA anyhow :( :(

Jason
