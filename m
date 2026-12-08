Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828093;
	b=eogHzUl4si0Mrbs/RBqdapL4pG3Z0NqIxD4a+WIu2Wlea6htw3a3JEkHa2BffgAN6gob
	 Ca11lkBYxNtFU9A2cmjkwhgmbc3qPxmFyt2xdi9uqGLqLJmZKo1E3M4157hJd7uxBIe6a
	 2vJfbhtVy826hdnluxJNKoYwHP33W3ch/P0c1jLH9qfxcc8Ld8ZSUI/oncGwxDAhRv3/Z
	 IkB78feIxXMKHjR1bn5v3VFLf8CDZnqu+MclscZSVILed2mJmYbhBNA4jvokfVpTX7CC2
	 5o2im3N7O6YqAojYSB9kXmDYApF2RUBBIyKJsTvnaxriDSp8kGJp4SKFzxnQgC0BONA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828093;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=UBwRQwhc5/DXLpZ0UQU9MEqNYILbetSpp7BzBWMVycU=;
	b=EcA9hyg81XsD5ooy81czCrlvmVEX4ZixNA7a7nkkoAvl3XpTg255HyD/ym+J0WDJdiNs
	 et6Juif/1z8M/Te2jXoDgWPUmUIe7eDT8IWpdE/goMj60puYa/XTgdTLtZLbULeNP4++W
	 L7eyGTydqRvZZRk4+W84D9QsdCkJyUblZU4MQNHvt3tqiXfUKnMznnyizlYwYW2TR8/t6
	 frS5BUR/6d29Sx4QlVD6/xTpIndaz2z1xIdCa7fPvyMPhoeC8PJKEgCuT1dzOdI13rwUp
	 Y9vmYfJkcevLdD32eq5tLM0UGmpsqx7S3jaqRiPKa/4j0fD+JMzGqXwQ4q7TxeECS4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ur1bO1Oi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010023.outbound.protection.outlook.com [52.101.56.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A83C606AB89
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 14:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A83C606AB89
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Ur1bO1Oi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tuLciNcktMw8HQNLw0haVegjwHYLnuUQNijwlJwYu95/rzWx6u6BcG0kubQy+c6lr5M5LMz5od7pdVAR5W3G6dGOxJXTGGVmsOLFI0GMZXRhZmxbi9XpH51G6qAu9JWiwrvosC2/2iMMWwu5Oe2orASPd1XKzix5cFpbW25eFPNAj5hu6Iihdm95azdH6b/fNN1jPZsnbRhc2vuEcKFZ5UKGZFoKfHcS6WKdXEMhsAlMnR/gfYcAmEKVXgIejm9QU0204RPwumbOXwyJEIFuiGjXTk7ECZrfDCj7GgLveFkuRQhs8gEFx9M9aSdG5SktswDbIXZZos+3hbhBCQqltw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UBwRQwhc5/DXLpZ0UQU9MEqNYILbetSpp7BzBWMVycU=;
 b=RfFkHUo9E8E3Y6EkwNvGSTg3DdCjT+Vp6I//jhbow1+GGIBsiwlHj4ysHtVs3YDV8S5/orG14gxOVWnl/PTbnywSDWig84ZyhWFMD0BXhfNFpUhQm1vmYpWe1zizO28nUBI/Qg1f6LAYrKf2jnQx23fNpf63Dcb4gCKAimvguW5H8NToW8Y0womMZ9YFjK3XCNZ0cJHgDp2LMUiIqLtzfagWkhhDS/D7F9eb8quxjWtmC/eMPNspi4JhbWCa1YpR53fVeOlKkgy9C/PslVg/8GRAfmdiJVN/8Bg0/WmyO5Z/8r8yvpG1dlynUtCfeD3NJBGx5JmpozgbqeEfbM+KSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UBwRQwhc5/DXLpZ0UQU9MEqNYILbetSpp7BzBWMVycU=;
 b=Ur1bO1OipSVBxPAtyAzIansRaDT8iV8LbkuvbI4keY1panFujTxLPOE9xV4EDSqh4tOM6bKQC06pCXpPHYHEiQs3otzzy/wDaL1VKNikvPjVaGkpifuc1h7He2UpMIESUPn2JCZrI57JQDqoJ2P/Okmq5dZNsH+oxiCnDyHkTqvzLVkrr97UXgOUswRpEcmgFpYbIc88TMDU36+qiqMqsBtc/ZQUm4LUY+MAioLf4fi/gj+R9N1PVQuM/xmdXEVy3qRtUnOi5MM6mw5lOpQDIGBj3tFBPXm7XajB4IlXcE7tIsgkuA3TL0anbCDDLFqTi4CvzjHHZYW8hADIE5/7ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7657.namprd12.prod.outlook.com
 (2603:10b6:930:9d::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:53:31 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:53:31 +0000
From: Jason Gunthorpe <jgg@nvidia.com>
To: jgg@ziepe.ca, Qihang <q.h.hack.winter@gmail.com>
Cc: kevin.tian@intel.com, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261121034118.74460-1-q.h.hack.winter@gmail.com>
References: <20261121034118.74460-1-q.h.hack.winter@gmail.com>
Subject: Re: [PATCH] iommufd: Keep group state in the attach handle
Message-Id: <179673986046.849735.10032821982929375878.b4-ty@b4>
Date: Tue, 08 Dec 2026 10:24:20 -0400
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4P288CA0060.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d2::20) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB7657:EE_
X-MS-Office365-Filtering-Correlation-Id: dd8cce2c-aede-4554-2c9f-08df56043146
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|10067099003|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	GRJC+ZcWLBxLzAn8gFsQZPBKiBCoeqCr+ksT228Pmd2kdPXCxeoTlumD846szq6YQ/hx00nvTO7GZ/j75N761dmmEZvI8W6UujhQ4j6+RSTsgommCgGugoYBFNFXl8AQsLReyf5CoA/Kx2MpziXtphel3pC1325Ah1qfy2JizpTWZPtwQxP4hfQ7gNjJgnHi1Jhm+lXLKy85YEX8l24NaLJKrm9Hqql/bJSeQwzwNxgnxQZbDiUrqFj+x9YJA7Tc6XKCHWfIlE7tgRNfLWcbJyRqGB2exQE2/PA/G/+/A1X6MLYpMEaAUHOngNRQN/IpUiP7mXbyKfeRBKFAmVQxKNsGbAA87r5NjPBRbYCbnMwwHTKmrq8ZhhJYH2uyKz9LAoN6l9T+ir2tbb7PMaaerLB4g58L+78edbTIWs6NJTmxfgtL6p0M7bTSJr3NcvVyUFzIzCAS0JMYMbF8T77Vw6I1tJy3iH7gs6sxPzdrdJMlZCiYhR8a2yXBpr8tWUrpYHE8DeDgf2FNHppCd1Oph2MRFlf7sDhXo5ahD5na4IR8kbUF8gEmwT+P8/l707oinBwwhUkLcfioM1nIWKw8NHF6C8rZGGChY9MBXXti9QmyWdP1WDpzP9fVIPogfe3oNtqQo8XMW/uaI1+o69r+73jGoCgvOyL2VJbGDuypFg4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q3drbUpvK0ZzMjQ0ZHBxWkVCMDRhWEtIODBVTHFyeGdMd2N2RzdvbHhQRS82?=
 =?utf-8?B?WTZuc0Y0ZS9oVHN6Vlh4YU9pTFRMNnR6SXhwWmNoY0NRZ1NXOUMwdzcxMUVD?=
 =?utf-8?B?eWJ1NFN1UUhBbER4WWxhTmVXYko1dlBnVm9heHVoTEVWY2pEZVpVaExYZUQw?=
 =?utf-8?B?ZTlZRlVPeUxaYyt4L2FyY25hVE9Jb3BvZDdWUDd5cUN4a2xiUlBkSXRhVHUr?=
 =?utf-8?B?a1YwZVlGUS84R2FnNE9idEdoUnR2MGI4Q3oxTVYxNUVaQXFBUVRoK20yTDk2?=
 =?utf-8?B?dXdqV2JNYXArSjRJUlpUQ05MMThBMUNPekI5MDRSbEF1UkVMM0J4OU5XTnFS?=
 =?utf-8?B?SlJSRlN5S2VhYm5KamhxVjBia2NNTEtTVDFzeUtzbGozUGdxRm5CYTlnK0V6?=
 =?utf-8?B?WkJicDFoY054K0lyMDNNc1lFUFRnRDBYTXM1MGhGRHBWbHNsWUs1Rk5KU21q?=
 =?utf-8?B?SzdSNUJlSGtXdGRmRGN6eXFuUFhzSkN2TnZld2ZxKzNXWUI0bDdkYVhUQjkr?=
 =?utf-8?B?N0g3dGxhb0FxdzlBSkVKT0VhSURqUjdMelhpOVhlVWd0aXB3L3dSSzJJZXZU?=
 =?utf-8?B?VVVNaEJYeVRNMlVoVDF0K2RKTlpmMnVCbU5iVUwrUEFIWndwYWVmK1dPVmpV?=
 =?utf-8?B?aS9wTm5OQUFyYmV4bHRZQmN5TTlWekVCWTdKWVJOcjM0ckhjanlTeU84TDJG?=
 =?utf-8?B?VGt3QXI5d0lmNDMzTXFMRFI3ZUgxVmhlZEZ5d0dla1VwN1VrcE4yWk9VNFVV?=
 =?utf-8?B?Q3BSSHdKQTBnNVFzL05kRytRMzFTdVlJRHZ5Rk5sNDY3a0JiVW9Ob3hDanF3?=
 =?utf-8?B?dmxLMmFKSk9HZXo4dFVkUE1lVEdkOE9SS1kySGVIbmJoUlBCdEovcGJPYm1Y?=
 =?utf-8?B?Y0Fnc0MxQmtHbHNOcUZDeWpMU1Zjd1NBVFg1bFFaVkk5VFRJbTBhWS9BbWhs?=
 =?utf-8?B?ejE2bkFVWEhKZXdaVkduWktXTTBBZFZNNU5VUkpOTFZKbWxSbjNIK0ptR1gr?=
 =?utf-8?B?K1d3UFZCcnRDbGxDUmMweE1EWTFSSzE5RDhxaEFMWkZTQ0tZZXNCS1pXRVl0?=
 =?utf-8?B?Y05RRVVlelhucHZOUkY5NmxJYzYvU2MzWWVodzN3eE41U1RudnJCV0hXK0Zy?=
 =?utf-8?B?UzNrMGNMcUh5SE9SbVJ2d1JlbGRRKzU4S0grTDNBckJzaWg2aDhFb3lQMGVq?=
 =?utf-8?B?MnVpaUtrbjduOVhIaUJIaldLVzcxVk9VZ2krd1hDR2JvSndnMUtqRzg5dUY2?=
 =?utf-8?B?eTh5K3B2YzFjOHpVUnRYK2pxNXgyQ0xrRWpnMURrRVcvWTR4TmJmbGFJWGxK?=
 =?utf-8?B?cVY3cGJQVVNjYktSWkpkaWZXd2JFSWRQUm1Vc0hsSktndWpmMU81NTNnanlK?=
 =?utf-8?B?aWJGd3JOdytkM2NkMTZDSXhpS1lDelV0eXZyK3N4SlFCcHd2TzBDZDZCbUE5?=
 =?utf-8?B?MHNvenRPZTdUYm95YWVZb1Vxcy9vd2xWb3lYSU1RWFowSjdzMFh0cDVaN2JJ?=
 =?utf-8?B?VWJ5UnR3VkN1eVBzWHJpUGdkNWhNUzhoMzk0QmMyOGZtRHBBQmJBT1pBRjBC?=
 =?utf-8?B?NzVRNGJGMUtnMkdUTU1JZFdudDV6U0dhN0U3d3R0aVpUTTk2ZlBuMU9RYjhm?=
 =?utf-8?B?UVl2aHZ0aGhyLzhWeUUrTERicFNrOE54UmdSUk94VnNqcDRUeEs1VjBrRzYx?=
 =?utf-8?B?U3NUaDhOenUydllMNFlORnBTYzVkNG9uRUtEcnEvKy9xZCs2bUVQNGpBSWMx?=
 =?utf-8?B?a0I2ZU9YRnRzMmlWeFFMOVJXazNQYURLTDRrdDNIVXhNakVJaEVvYkNVWC9q?=
 =?utf-8?B?VnF4bXI5eTMzN0E0MEZkMytFWFcrUVI4ejlyNDZ1TDFPYlZTeTlQRG85ODZw?=
 =?utf-8?B?bWhWSmRzSHJhVVlSa3FHM0I2anMwTXZpUTNKWFY5Sms3bEd4Q01QL0F6b0Q1?=
 =?utf-8?B?dndOSUV5U1Z0RDFYaHZ6OE5aUy9RNEl2NE1DclM4Wmh6SVpIMFlQMkxvSUE3?=
 =?utf-8?B?dmhKdGNvL0xxQmt5T1RLNXEyRHltOWpGaWZHTGpac3djaVc1a3JPYXJsZHhk?=
 =?utf-8?B?ZTRVVkhPQVo4WC9hdXZWMHFZZjRsdFBlaTdDZ3lLb0x2d1RSdjU1aFZoRUlJ?=
 =?utf-8?B?amdOQmpvK3RPRGRERHFJajFYQWFnbVV4VGoyVWlnUnltNjBZVGtBNURWc3JL?=
 =?utf-8?B?ZFBycFM3WGdYbm9BU3hqQ1BhaitCTThmdytwVHFkUjRsN1BxMlc5ZzRGaFVh?=
 =?utf-8?B?dGY4YXhOVmYrZ2FmZmpKa0owZXJ5N3A3RGxGanU2eStBRXpJMm4wOUUvRWZ5?=
 =?utf-8?Q?urO5KUyE/bIVo+qsst?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dd8cce2c-aede-4554-2c9f-08df56043146
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:53:31.7714
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xBjYVb0SJH5mZBpA6LidsJSwnthwxq3CVqFQ4DTR6QKmqP5aWJgDIdAecz102C6L
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7657


On Sat, 21 Nov 2026 11:41:18 +0800, Qihang wrote:
> iommufd: Keep group state in the attach handle

Applied, thanks!

[1/1] iommufd: Keep group state in the attach handle
      https://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git/commit/?id=b345b39fa5d3e0a5ca518cd3439e2d452d518790

Best regards,
-- 
Jason

