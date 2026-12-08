Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828090;
	b=pVVOLMKOpd2zuv3I3bqlvizITfZyEWcuTsvNjcfyk2vLq9WunuTv/foI5dnIEt1/Tmpc
	 eur35tcOAceFLb6rycy3vwTInLKVwmOr9t0UGw9/OJ/doC74ejKFcs1AEr06/KSGoVHZs
	 KbLuf1Ii0Ecuq0gZxgZIH+qQsDUSvunS6nEgamWxzZjImcxyblnDDoG2v+WzmIlmdeXuC
	 WhF3qz7j9fNtGSxLGCNzQuVGNHXuMjaNlODlv8MT1ugJ/7fLqLfZrHQX6rVERHlkBoutQ
	 e6DuN1BuCcmDOX1Rh3W4NYBrC4oI5htL4djWnzRxROkFyne8wLj5MqBZ8mCnpxKjcrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828090;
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
	bh=evH5acXmRVC//K/sl6axAPQPlBj07Zw2bKxl5vAtTNw=;
	b=HfEUbL2Z+uUZf9WEtl0aWRemjoKcqCEVfCui/rVC8HunG9ejjNrekW7XU45IInfnqOx1
	 uRLisrm5jBtnNpEVN60pSdI3dy4o4ys1tPEcDMIEBO+E0EebKJYlY4JJyrkcykSVZSzfA
	 MIZSCMV9GK3QBhsv+JpeJqb8LLactunR4sh6jzfM1Tkdqgh82B4g4U0hUt6HSPbOTBE1W
	 LoXeSKjYzozjdrGgNLY5a8IPj5TSI1k2ZE09rEXGk1oLEm6vXWu5lxCjaKr8+xF8+UbDq
	 DLd3/0EMybS1LQHdinimkq/Kcho4/3U+oPKy49XH8QjtTN7POKprgEYDR8LFY49Oxuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MLPvObxO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010023.outbound.protection.outlook.com [52.101.56.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EFF606A690
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 14:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35EFF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MLPvObxO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HFF0S+NXH16DvCFen3IQ5ZgrfMebvhKTafEf5wzYTdmVHkQDbo6d/fCELsT0PpxO/EF3dwCP2IiMNTNSddnbpZEJECDsdw/++LvyeRwmsT3mjgatZvyxJKQ3GsXIsfToQZJ4eEwHV/Q+a3Y+FFUalUqWzJBrYPd3oOxPUaUje7DN5tO3UKdkb3PLr7Vu0CgUU+TfZGR04z8Cl0FENkfJfmNGv8mBCSsuu7GsA0w9Cps+jW0zx9PAQB2Fs/TJ2KuxX1y8u9S5xpKnGL323J/1J9mdiq1twfbzxDB7OvPqY+Gek3fOkdqbSyPp3s2kvWEfkWiLz7N1+MK9oEkwYG2EhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=evH5acXmRVC//K/sl6axAPQPlBj07Zw2bKxl5vAtTNw=;
 b=ceN6Im/dNpM++8tzZTj7OLQrGHy0od9cBU45UbCzAY5cl72bSoNGYcKNq8CuCCc4e1tbSsPFaGTofaFATu/k2hhjU+DLexhu4FvMJzN+HMYSaOET/Dn9GsHoZVnTjkwmAt/RZ9ynDJU8+RxRm/GYjfG9Pry2tMawOCofFpvPiqvcx21kQPlR9EHKLCdgjY8HO5WaCpWmVbSJDuJ4R/Tksk8a0rfbuFQ6XT52oke1GFYwKS+7xzIepNj/8u9uSvpYk5hnJeaKZiNSkMUHAmmqD+3Hx5Sin+/dlCdzu+GD+5l1g9KXhEOirOPFCW8jchOwlLZSjwu1Aco2kC/MXi9l4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=evH5acXmRVC//K/sl6axAPQPlBj07Zw2bKxl5vAtTNw=;
 b=MLPvObxOpgF8FUX1/ICV30I/QGZsfdgeYQWQS1LfMBnn0GcNj3Sa65OSBUpjiFbSBQ3yw5iqoBODSH8FNeRrFLJjioF3AqxaTDsyveLFKeA8RC9FFtYy4vLDJMTGvcC8Ie57XxOyjNCrt3oFDhkaxeciYD9ah3ZS48rFN7X9pSKxxKvfhUVxZO2k2RPovyYxJ0M5tMH5coVcN/vD+F0bJiZiwLfVsaBavap3srdI0e1ki//Y0kCS6eH/ciRL4gJWuSi9REvgTp8tLmBg7a7DMY9a2y+VyxWEo0H+E76pxzFFx+tiMo7xUFaOe5DcYQxysNFD6K6IYtM6T0desleVKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7657.namprd12.prod.outlook.com
 (2603:10b6:930:9d::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:53:34 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:53:34 +0000
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 YanXin Li <fadouse@pm.me>
Cc: Robin Murphy <robin.murphy@arm.com>, Nicolin Chen <nicolinc@nvidia.com>, 
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261122-b4-04-iommufd-mmap-uaf-v2-a67fd4229347-v2-1-5c108f208c89@pm.me>
References: <20261122-b4-04-iommufd-mmap-uaf-v2-a67fd4229347-v2-1-5c108f208c89@pm.me>
Subject: Re: [PATCH v2] iommufd: reject mmap() of not-yet-finalized objects
 with iommufd_try_inc_users()
Message-Id: <179673966464.849735.2672822518891324765.b4-ty@b4>
Date: Tue, 08 Dec 2026 10:21:04 -0400
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT3PR01CA0116.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:85::6) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 27dd80c0-bf5b-430f-f20c-08df560431ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|10067099003|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	wvpSLLiO63XvGYhOZ9P8gdCBvHHiYYhG9n3vNs+GJGIMt2FK1AvmTZz1Wwyu/ViEzopJqvRSJ5s9EcpDlgjaN1j4vvBkJfv34PFHOH+SWr2ilqH/vsbyfCMzxeuMdI5vD9hGEb1m3qGryglOmQBW6wxnkWRzIZjqrN65/4s3McRrQwoLSznPEjXwINHvY71mcHFiqZh2kql/oYFhJ2BBO0JMtVwfZ7ADKOr0gZHPunyDZjjiNK50eJrQzh2ZmMRGyU5AU8u+wlMnfIsAI7RTMShD5CeRaO6DPf6QP4+IaXAk1xgVunNCAxzW6shkOa9ZnaIT6OLcKj4MZy98m9CMybBB4qo80UgbUAf7qhSSiUBp4uo8BpNHgL83s+F2GNB6XFZBebG3MXbzteLDPMIc2g2aaKeTRiJDJArp0ZA+iJBHSSlEOcgBJrisem34ZnerjrxVhKbr3ptQIYEbl1nkk+yYz/OGeTHAXpCxyIRhK6u6mpphUObC6od3wncEvUHPTVxBHp9wW/JoTr3qe8Z4mY7nyej86559syNCGOhzTZ0NBxu+WDgKYr2mukSlR7FCd04UWCUBmQfyiQV3Hn0bNvOzMlUu4skcfTbO1z2Fk0G8n96nKaf9zW9W5AtqfG+nXZ0E9kW20reS6qZIfg3YtOYjuZVblOZK2vaBWOpspwc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YlN0dWxkQTJ5L2pjRUhWenVybHVoUEhtR3krY3FvVzFwT3JyVFN2OHdsSlJT?=
 =?utf-8?B?eVBwczZUZnA5YTEzcUFMbXc2MklzRkdmSE9NOHJPd0tWMmsrTWVoditOZklQ?=
 =?utf-8?B?S2YveGd4Zjhpblduc3djZGtoOGx1NnEwTHBzeUoweWJiYXdxVzhQb3kxN0VL?=
 =?utf-8?B?RUdQbjRuNmpyek5OS1kwckVUdDYxZWJkV1JyQ0tuclpWVGVQTU1FcUlVcFFi?=
 =?utf-8?B?bkk4dmIyZmF1UWlTT1JUdUcxQjB2ZUYzMk1pdmtOZXNiNVlBMzB0L2h2QkZy?=
 =?utf-8?B?dm1BMzNsT2RrZFU2U3BCd1Y1dVdFYUVWSjFldm1CYWk0ZWV2bzNPRi9TRHJO?=
 =?utf-8?B?UzF0MXRTY2lCK2FnOE5LSy9oM3VlamZCc1lzUmNZY0dtQVVXb2JZTUducUQx?=
 =?utf-8?B?cGU2Z2pDZlB2alRxOW5QV0pFRzNwN2laV2NOM1dMQXhSbUxYNytVQ1ZZdmZZ?=
 =?utf-8?B?WjJsVGNsZHJzWnN0Qitsd3czcWd5RWx5S29BeHFUZHBBL3lQa2ZoOStQK241?=
 =?utf-8?B?eE44Ym9wc3U2RXQ4Z2pleldjb01Bc01WUHdoekpYS09QQVJBOW5CZDJIcGhH?=
 =?utf-8?B?VWI4TUtwb0s5Zm14VDc4ODhuSk5ObkVMQ3hTK3pmbDJIaXc1OTJLek10OW9x?=
 =?utf-8?B?UjM3VFoyT1JFbWR1T3EzZkRiZzBoekFJZVdFVW5qRGdqNnN2YXN0TmV3NGZa?=
 =?utf-8?B?a2pUR3hTRmg0R0lRcnM5QUxSQzRnTUpKdmMwNzJmcHBLdFJseFc3N1QvWUNG?=
 =?utf-8?B?eDVHWjIzVVprMFIydzc2c0VNYldVY2MrU0ZGUVJ2QlhVbTdQSENhdXNDdDBZ?=
 =?utf-8?B?N1lRMzNOdHpwTlZ3QlJQaWFaOHVzWDk2WUcrVTZCdERScGdtYWFlc08raXBX?=
 =?utf-8?B?UHIvSzdPRlJSQXc1WHZKcFFPazVhNm1Td3RhQkZPK2QxVmduQkdIS3J1d1JW?=
 =?utf-8?B?aVVKc2lGM0NOZUdyVFg5emNoZlhGUjVyVDA5NG4vUjNNSno5VE1nbnBBNmxH?=
 =?utf-8?B?dFRXR3p0azA5eEkyQVdwMmlqR3ZXQyszalVzWnBoSGc3YUxuYnJXa3ZoVG8y?=
 =?utf-8?B?OEsxQXNkQlVIa1hadEZLSEc5VHQrRTR3VmxvTGk0UDlRdHZiandxQXRFdDhB?=
 =?utf-8?B?N0ZEMkgyRGNzM1FCRUNHL3Z0VjRsaG9rK09JZFZsYjk3NzdGd0hLdzJaUkNq?=
 =?utf-8?B?N3NMQlcvMHcvMzFJLy9GUGNQQkVFaVlPVG5UQTFKNTUvL2hBa2E3eGcyRHZz?=
 =?utf-8?B?NGRHa1k2RUdpNHJMMVdVU3FDOTJTb1N2ckRBcFZoR3F2b1RDQ3V2WVN5YWRV?=
 =?utf-8?B?VU5aUS9raGlJNzBib1liOXdPVWNIU1psMW5SdlJkVUFKNCtIUzlsV3hCcFYv?=
 =?utf-8?B?Q25jN3hvQUQwM1FUU0ZYcDlzTk8vVXJxNkMyL1A5SkRtbG9WVEh6bmJJREQ5?=
 =?utf-8?B?Rngwd3JYNjJxdUkycHFNT0NyVUJna2dlOEVpczFoY1YzcVFidGI4bGk1SjJ0?=
 =?utf-8?B?eTg4Y1dHSXl0YWs5UEdnVEVRR2M4T2krbEFsOXpjdHp3RGJKRXJnbnFBSVRk?=
 =?utf-8?B?WHFVTUREUXh0eGxZdGdHb3JNNERvRTBJSC9XQUNRWVUrOUJ3Qi9MWHZ3dEZm?=
 =?utf-8?B?NGR4WlpvYzJjTlhuOHhCR1dleWdJVXp6T2l0bkpzcitkaU40YW1nWFlHTVBF?=
 =?utf-8?B?ejdzeVZhWU5XbEw5OTl3ZFh0OXpJT1pqRWZYOUpGV3Y3UHYwSSt5UUV2UUZY?=
 =?utf-8?B?ZTVKM1FNQVlHTFZlV2Q3NTBJTjZQbE1RZEI1bUd6SHNGbU1NTCtKdk9rSEgv?=
 =?utf-8?B?dmxlRCtpMUtaTXIxUU5sbXJyVnVJa2FGK0pING5Tby9zcDAraHNCQ2dkUnZj?=
 =?utf-8?B?NS9JRDRqYVVUVVZFYVA4ZkpqVjJlc3p6Sk9iOTBrbWtUZFg0bmRRdEpoc1d6?=
 =?utf-8?B?aGdJN0NXMFdxTGxxSDdyenExUEpaTGgvNk1wdHhJVyt6N0IxbDAvUGU0WUZz?=
 =?utf-8?B?cmtqWERmZUZ6SWRsaXdHTGI0RUdLUEdiQ1RtL0pqb3dlb1RoN0R3eTNkQTBl?=
 =?utf-8?B?S0gxTk5FQ1liaTEvdTAreGpHZUhkQlhYSitwSk1EOVR1VnNhNU51NGs3eVF6?=
 =?utf-8?B?UUR5aW50MnRaZDBRdVhpc0QvalI3WWRwdEVJZkxZNnhuOXJFam1Hdll0V3hm?=
 =?utf-8?B?bUdleHF2TWFtYk9tM1FKMDBoQUZUQXNTUEtUNm1MaUpuZVdaTDdib1Ryb3Bj?=
 =?utf-8?B?SG85enNtN3czY3ViRGFJQnVhOERrbkZOYXBsVkRJZENOZ3pCcDZmV2ZVazkx?=
 =?utf-8?Q?QYzjVQ1BpW8GkuFq3t?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27dd80c0-bf5b-430f-f20c-08df560431ff
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:53:32.9662
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K7OFCuvFnN0jvYxRrtc9p3wXdWGCQW2NcWlfs/RvOV3c9Ffjoc0c3bRUpbXKECLf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7657


On Sun, 22 Nov 2026 20:46:37 +0800, YanXin Li wrote:
> iommufd: reject mmap() of not-yet-finalized objects with iommufd_try_inc_users()

Applied, thanks!

[1/1] iommufd: reject mmap() of not-yet-finalized objects with iommufd_try_inc_users()
      https://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git/commit/?id=0119a233c42845c49a3d6a112deded6715c54ae3

Best regards,
-- 
Jason

