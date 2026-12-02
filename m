Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230777;
	b=GMu8gsacDpvzyUo5pcQ9PU3Np9/4CHnk52isM7m346dDqx4jKhhvzBpOveG0VNgrVjjp
	 4aTwdWzMluBka5uBwUBhGWA3lbEdOuW50sUCvT1P4Z9z/lBkHB/h2swCoYNJvItv7CaLz
	 jlmxlnT4IE+qAFNISBo287WZpP6lK1mDEt91GJbZbCeqtGfdGdM5/dKViH60OhtCotrE9
	 h6RLXUBuPHH/qQqXfH5GE47wBm0AMch2jPC5E0hUp0hcYt175VF9gCxcGMN8kEGDjc74m
	 l6fFuIFdGC2iRcWfSZbCyiSnmg1NjmKNhCYR/bQ5j+c/rXQIo9j8SLXgs/jA7nY5FQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230777;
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
	bh=Nx2cKyTMOfHpBSuGra1dG1wpTUUNj0bcKnoryXoQhCA=;
	b=Yue4R1PgN0dzaTW/uvWZpf+Q4fp7ifR+23a/mZcd62kiw766xKnvudoefMIRabhR05oQ
	 Em5NGkBx0x+/lpBVNyBzh/qrntSr5NihqVrbIKSCs+e6Gj/Sc3dyRovAM687vaR6VwJGf
	 wBOO7h+XppJZVgCBhKswnrmFtqcwlYl7spSnMSgVYUe7/c20HVYNsAkarrkV1Di9uqJCd
	 D8CxRq9x/pbAh86OikVwCSESMyo99aqgnxChaR199xr7a6t+pPcM3obsZ+NMwHlHi/9co
	 jQn+HYMJejXq3iuIj+vZwbFCWbywgswoLeP9f9Z0veeq7yHc6DXl9zQsYqQN9zEEi+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Cp8MO5Il;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.64
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012064.outbound.protection.outlook.com [40.93.195.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1515606A327
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 16:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1515606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Cp8MO5Il
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JITqHYp7EAXajN8PRlb52/qmyjKQ7Zer1LqRyC4tD/kf65BWcxAQrFvSMu157YUXM01IrvapUumaPjJE0fqaB42wfR3pd1TcdfIei4NWsmM1UfTo9R6DFamsLTAOSpjjkUPhMEH45h9nDriSAXON3rwMKkFRP5XCieBaDdXBd1jrPa4mQ0x6CnxeWvCIAg2TkKWEoclJI5FTjGYZWHL4fabaEYUWPpb6438fqgmicBVHYR7FtwkvHUHCZu7aBzqah1TqBYV/zfUhp/WVwFEBMSUB2louP4wDztij5OdiWgiBfqFWZPbSxnLXXVFX7jZ6By4xryhy0k36t3lzAX4cXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Nx2cKyTMOfHpBSuGra1dG1wpTUUNj0bcKnoryXoQhCA=;
 b=duhd9xab1DeJvNAW/5RXRdtS9pTDoIE0Mg++K1AItPX6hXbomwHKSpKl/SrbJZo4t7EGlfwEuAcCZnrpsPZY+wXEi2vnEgd7SjJo4MtnoJ404fL9eL5gFgZxFZyAWXm0GpWLFuhCXmVP+5RTd0zXKc5svj30UIs7v0VfHYAgXcXOOjLb3NViGD+J5Gd471i8+K9Z+/nm8dkowTglxg9QHuiJKP3Cqu2p5Pg+Szb5fKGYpg/wvHx+PxgSBQr8knNXumX7iIr1FRk7mbkmzYVVEFf7mkMaEdqFru75NX/9U8j7hVdgO1BZ8KTMvexz/lbLDEXrW4dPeZCRM33CoyFAKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nx2cKyTMOfHpBSuGra1dG1wpTUUNj0bcKnoryXoQhCA=;
 b=Cp8MO5Il8y79cdysVBqBy8nrUVN9hAbGFqjTGs0VlQ5PHnv5EMPYJJ08QyTzXF9HlGIRTkGqWN88cQC2yDi+HmtbHh0tRj6MrycKbrmgchy2UdDyzV/fPthWHZE40QX2Wm3/2Wm0qW5U93s6pUGUpd/BkQlbfn7j7JgGQ7RJ+qkY1+VL4C8krs+WSNBuiGY3B64w3CumFIca2Wi2iMzDBbt7qKBfXz9Gjj2zJBauMTgyaCc86W2Ae0adInuyJe94XyUkfICH8u3v3ekg9z6ynY1OAYx1O1BzBUSX8b0S81zt+pAzY+fJSrNvBIrU+/h0WVIVZz2hq0oKo7Nyhk/bSA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS7PR12MB5957.namprd12.prod.outlook.com
 (2603:10b6:8:7c::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 16:59:27 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:59:27 +0000
Date: Wed, 2 Dec 2026 12:59:26 -0400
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
Message-ID: <20261202165926.GG868208@nvidia.com>
References: <dcc8689e-41bc-4a18-87fc-2fa76e11eab1@kernel.org>
 <20261127172626.GQ114472@nvidia.com>
 <jk8KC4TbYLfUJ3WnOhkB8TdJYegz6BL9hXHNDJ-BDxox8Z7CgeESIHpc_5o0pQXOtc1k7LyPXk0xM2kNM9YcrA==@protonmail.internalid>
 <0b76ccad-877d-41b9-a7a6-02266a7bfd56@oss.qualcomm.com>
 <21a54a2a-9df8-49c7-a7a2-e0cadd075270@kernel.org>
 <20261130195457.GW114472@nvidia.com>
 <e656d896-e59f-4f49-a7a7-91e702d77e88@samsung.com>
 <CGME20261202153849eucas1p1b7e0b36314bf67a03c66d92e1e6cc495@eucas1p1.samsung.com>
 <20261202153839.GD868208@nvidia.com>
 <26a76b1a-18df-4321-9b51-f09db3bd5624@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <26a76b1a-18df-4321-9b51-f09db3bd5624@samsung.com>
X-ClientProxiedBy: YT4PR01CA0066.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:111::17) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS7PR12MB5957:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bf8edfd-e6e1-4891-ae69-08df50959ff4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|18002099003|261009223027099003|22082099003|56012099006|10067099003|261026121527099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	XVpYzEWEgz4ZPR/F8nIDGB4COZR/4rrB107sMXs95dRQB+ZD/2MNE7tmpKchkv1xGkKugiTu504DlxHUyqEdbKSGnafInwGzeZX1XViVfMVERCPP0WTkpGo4Ny5GhEx2fakd1kVsi5mCXSTAtTtFKLjTXRNUnPYc73TPGeL2RN/3KAlEughvQuNvW9TETkOfEAGt+7Cpuq0G8AXcX63sy2eayqSqTh1grxVm8leT7JTY0qY8jKo26XpNhcujDOB1aXhpaFWZeJuYg+T7TWw7y3xK3UwZmc5I4rPpYJ1qvbPBjCG+jdseJ/+72kOLeiEHYlOLQKSM7MymDE95lVV4PV+yi782ydVp36sJitoFEgff/AoeKGoFsCHjPe5Gj1wjG8yBWpCIQ0VlE8qAC/6G8/jO+cQt9udPBDhKhDiqa2uhU/3dKNeMysFZd14pnPpL65+Rr2PQAZGxO7A74C0stGrilRbQIqP+sw9rNz3V9p7qY/WKHEGdJ1vtMBPhRbaI+//Ni8uMqMPaxzX8hvE+BnV/LmHH6mHSm3ytnaTi3vR4lc0n69bmaQq+vxkEvQWIbsrEi25VCGi1eGAuK0gJSRJgXu8mSynjoxeXgUi+ayABSf1ez6eC7Ng8XTTOk73f+jyF+KJcHVLT7onCW5kqcp8VTm1Hm6T140n/1TNNKKQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VXFkK1hnbWtUUVBXcUFtVWQrT2R2TlE3enV2ZithakMrQktNRjcya21PcjJq?=
 =?utf-8?B?L3Y0Q0c1bnlPWThNMXo1YmEzVmw1Y1lRUk0xSDdaNUVFbGxHZDlsVER3Y1h1?=
 =?utf-8?B?bU9LbWZ2bFdnZlZ0WlMvNFg0VnJVTmhqU0lxVkVJTFRGMkJzRzJYSlZBMUx4?=
 =?utf-8?B?RFJtN00xdWp3ams3K25ncGtOMUkvemNmUmczY0NwanRJQzYyMGhYZkFpMkd0?=
 =?utf-8?B?VXpnZXY1Z25ZM0NXeGk1ZG1DaWtlaGZzVDkyMnJzZUROTXRMMjJtQjRKMGZy?=
 =?utf-8?B?c0hYeVRaMXJPR1MzQTZadmQ1d1l1YzYwV1hGMnlPcWVkTDRoK3cvamVJNzcv?=
 =?utf-8?B?ald2ajJzSDN6bDYwc3RTWXRxQVBnTFpGN1ZYTVZobmFQRExyREp3TW5WbTBC?=
 =?utf-8?B?K0Nkb2pwbm5GaHBNemFoVFpYL0h0emxFa2JBV2F2aytGY2ZOQ3pJWnBPeE9l?=
 =?utf-8?B?N3BKS3NkeWhmbDhrSFQ4b1k1a3lrYUZERm5zUHdGNHozRjRhOTJKdnR6aUUz?=
 =?utf-8?B?UXUwSzRRNmtJTHAzWHZSN29TZmtJd29rU0VmcVYyS1dqZllyem9majY4TGJY?=
 =?utf-8?B?S2FDL2wza2lEVnJCdkhlQUhQeEREYlZJY0IwZ2pPMjFsdTR5S2VEMHRBY25T?=
 =?utf-8?B?RUtsWTI4cVVvcGJCYTROMTF6SThEeFBkSktlQnNubkN6UWlOcWxqeGxEWTNH?=
 =?utf-8?B?MlpJMzdVVkdMSE15ZHc3MXM3ajhCdnNVdzlVeVBhTklBNkZsRTh1SmRneXBl?=
 =?utf-8?B?M0Z3eW54WjhMOVU5Y2JUaDhMQWt4SitSZkt0eHFwL3BIMGNSNzlmREpYZ3Uv?=
 =?utf-8?B?ZU5hSHZxbHUzdTBhcnRLd3pPZVNjeXp0b21jYlUxRDhYM3BKTjM2SGl3WG5k?=
 =?utf-8?B?NFBONHdndUVVNy9xeG52UHpTOXhuMENoaFI1SlZvUG5GRmRLNTBuN3V3UllF?=
 =?utf-8?B?czhQOUFPcTZnbzJ1VDdxMnBuYURSMlVhUmVrT29GVmtDRGRubHhnNmtDSkZl?=
 =?utf-8?B?QVNrNFEzZFBQUHpSS01qWWpNNmVvUGdlOHROQUV3QWgyY3J0MVhVUlBxeXZm?=
 =?utf-8?B?SFpMeVJhaHgwUXlIODlSSkVsN2gwVWtOVjYxU2hwNFVZc0RQVklkV005MFNh?=
 =?utf-8?B?SjF0VDV5bzFIZXljZERmNCtnKzRRL3l0STNsUHBtZkFwWHJ6VDl3QVNEa2N1?=
 =?utf-8?B?aEhtcFk3aUptTk1aNTNjT2tvUzBwWFZoejhJNFNrL2Rya25WWkdCNzdNa0lE?=
 =?utf-8?B?VTlWR0I2L1Bod2c2UXJFeVZucjBPdWlCcmJ2dCswbHppY2x0eEhhTTcveHRK?=
 =?utf-8?B?L2RwOENRQnA0ZGN6cEp3Rm5LMUZSM0hDdGs0aWJOTUVxR3FtVFI1L1BIUGZh?=
 =?utf-8?B?eVhGMUtYVE1FVEQ0cFp6cml3T2piNW03WkJxSnBPU0NQMkxPQ1VjNm5XNGNL?=
 =?utf-8?B?Mm5RVjRPbzFlMEJKb05CTlhjc1F0ZUZWR3pvTGYvZ2tJalFCZ1FLdDdIRmdK?=
 =?utf-8?B?ZUVVcTJnZVFxUWdyTWxMcWVLTVhyTTVKRGRWbmFvM1FMNWtkL1lJdlpvbUQr?=
 =?utf-8?B?Z0lnZVMrSUJKRHRFRnRCZEZUR3JFdkFwQXg5Q09RRkdWNkZtay9JenV5YlMr?=
 =?utf-8?B?R1dsbk9GekRBNU5XV3MwdmxNWU44Z3Vucndkckd3Y1RQbzdZa2daNWd1d1g5?=
 =?utf-8?B?VUoyV2tWNTk0WG9leHJscFZTTzJYVWtLRlpsT21oZ1V5SVJqdVUzNllMcnVW?=
 =?utf-8?B?aXJxUk5VRmhEUkVhanU0MTM2R0ZUYUlhbngvOG9SOWVLaXJQeGVpQjhRSnZG?=
 =?utf-8?B?STdFZlJvUHZsWStESWZJa1ZlY090OXQra3FsTGIrTnBoNUJBZHpkK0xvL1lD?=
 =?utf-8?B?QmhWRHlkemdxQU9GcWk5c1VoemxCU3VpZEsrZHR2VzJPOWtyR3JOUG5lbXpo?=
 =?utf-8?B?MXlTZkhTUTlyT09ld2p5WXAyTURhVXhVTHp1RUdNV1Z4eGFoQUNGRHhBUThE?=
 =?utf-8?B?MXJMajVuRDQ5SEtwYTcyMzVMcUh4VnVsdFQ2R05xa1NBVXpBWUwrRTNJa0dn?=
 =?utf-8?B?NmRSYjZLS2pXVU1yc3pNZ2piK3N4ODhPL01VLzl2TEU5TXoyeUcvN1RQc09V?=
 =?utf-8?B?OGt1SzFHR1o2d0QvWGZ4cXA1TnozRjk1bGNuODlhbEk5SERJWHhzaDgvQno3?=
 =?utf-8?B?WGRPcHRTNktReGdJTGwzbHpXS1QyNi9TREVsNXQ5TzV2aVFLU0NDSUtRT1p1?=
 =?utf-8?B?bkJuK2NRc3VZbXlxOFFJWGw3eHJkRlk5UWFDMlVYQVhXUnQwaDk0TGllQ2pC?=
 =?utf-8?B?UHVwVjV5WFl1WkRyZGoxVVVDOFJIZkl1OGlmdzJ0TGp0WEovS24vUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bf8edfd-e6e1-4891-ae69-08df50959ff4
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:59:27.4887
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /wAOYcQGRy0LuIvT2zQZf7dKJzDiOHVRTPEXoFhtlrnOKOlNP7nvz0dOnsy/qCV9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB5957

On Wed, Dec 02, 2026 at 05:47:25PM +0100, Marek Szyprowski wrote:
> > And what is the special meaning anyhow?
> Commit 953439251b59 ("media: venus: Fix iova allocation from restrict region")
> gives very cryptic explanation:
> 
>  +-----------------------------------------------------------+
>  | non-pixel stream addressable range (600 MB - 3.5 GB)      |
>  | 0x25800000 - 0xe0000000                                   |
>  +-----------------------------------------------------------+
>  | pixel stream addressable range (0 - 3.5 GB)               |
>  | 0x00000000 - 0xe0000000                                   |
>  +-----------------------------------------------------------+
> 
> Whatever the 'non-pixel stream' means. BTW, this also shows that the upper 0.5GB
> of IOVA space is also not supported by this device. What if the buffer lands
> there?
> 
> IMHO allowing the drivers to mark some IOVA space as reserved (for whatever reasons)
> would let us cleanly support such weird cases (it would also cover my case of legacy
> Exynos drivers, which have very limited IOVA address space; it must not start
> at 0, so it was not possible to limit it via dma_mask).

Well, is it "reserved"

Or

I need IOVA from this range because I need it to have the special
meaning which matches the DMA the driver is setting up?

I gather this driver is willing to throw away its low 600 MB, but does
it ever want to setup "pixel stream addressible" DMA someday?

More information would help design something appropraite here, I
think.

Jason
