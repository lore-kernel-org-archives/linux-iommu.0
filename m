Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828093;
	b=dEKRHFiCJnjRrD8nVD+D4vWPjIpSWp64Wi6g4Isfj3FsTyrnHra38eGsWObyL9e+2phb
	 Gh3mot+W2I4/566naddSoGH+nbknuA7vJoKZ6XKgP/kKm/TyUa+izVgs0GcjutyPGrjnP
	 tEgZ5q2waqxrk39XZdXdZ693PC8CZxFwhZADuPh6xnEULgNosGSstM+WKO1/AKdd3XONF
	 8gd5LYaoZp6NnhzmFoE74JMsLoo4JRzwhJevzq12FzsKG3jJOg4wKDHiZ5/wM9yMjbKWW
	 8lwB6tfPAjws0ToqCDfQ/y3DvKHwy1yZodEhGbtefM4RpcZ2qJPVKXvDUHBDMJ08F4g==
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
	bh=bKHH03+w34v8ibRF0GgxXeNNRdP1xPwYoZYHL6u9i1M=;
	b=t6yhGbhajt5erx8+oc6Iwys0JnUZk8zUI/YreGFv8qZm9eFwLOWk6YLSPMHfLwRPMNXN
	 4qReoiOj+2FLDeToNgotLK/2jJe4grZTBuAXM5cJudqbEe/7fS44nXZ3pgw4ynf4mQyFs
	 1YvzNXyl6ZJNfNQFq/luVtlezoSWuz7XLGVh5zjno3oFfKnfp6awLBF6iROkKw/g5KMWY
	 fqb08Zyeao8cInrWah6gaqhXVLs/yhO+Enh1g2Wt3hWZJHsWuVIRWhjQ5sFA8JOK3Ti2D
	 r1oZZ5Pz7R4EqIXvh5t5LEoi5U2SIlCk/ukB7nui5486+Rwn8cAPQ7/k+Pq8ec+E0Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qmLIEhaY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010023.outbound.protection.outlook.com [52.101.56.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E750606A6B5
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 14:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E750606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qmLIEhaY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AI4NDrYDigTRAvdWJDzH0kv1P4OTt0xb1e491bGqsps7hvCfElBaHg/uYG97S2ZQ88jjiXyLudu7F1hGhPFto1Um7SqiSe1fIE7UD7Lz5Bl2YbYAavq0R7rfum3cqbdMw7jf+2BnFeAq+Jef/Jfc91q2QiCpc57+octasM/cz18XoqUagdzEyXtkXNqy0Mjv24oRm7lhRMnpOHERD7X+vMPWNY71hpZCLEwUlOfW3dtTQ+IA506V6p8u1/aJrtNYNjAz7a+lmk+GIowSf43f6LawFh8zuWsK2NbcjiUsK60VnLuH3bDd7ZvfVeL/Vq5ByZ38zFKGpT61rT1J4gtXCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bKHH03+w34v8ibRF0GgxXeNNRdP1xPwYoZYHL6u9i1M=;
 b=JagaX4qKoIXgLlzp40/7PqTRrHEy/AjHneLkcBXRKdtLEbOXDn/wf3hWLvwo9FqCMriFtHbDjm+vgWQivZH/MJjq3d3aHAOqNOdD1yT5tptddAUF1yS+ilJ4WFufSb5cc/B4tkvytj7rqiHe1DHM6WtXILLhlU1BH0ub42OM38n+GnXNb1nYLpS+2A1jq3XKcyJyhmWgxAyu9qs9Srl/17ILfFzmPDSJ7luS5Bzg8wnnjWhjjA1izwxVvLQU6Z6suvLDPS2gyibCuiOeU5FYYGb/wWO5912ILNkfVfcHDBl6EwH/ESiluTikkBagWfuVwVQQA4lOgnqzzrfPRFKUnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bKHH03+w34v8ibRF0GgxXeNNRdP1xPwYoZYHL6u9i1M=;
 b=qmLIEhaYzQsc4DD+/PEcVeJNvQzrGUskeQzFqa4Jmsqfud9hBnkiCLDV1anHwjdbD2ZIulJ51pnCBYs57hCD31BVfJ0ysLxRu58p1YdjSYLKvTuT079vS6XuVKrCC9EbH4oBW6Ge0eAeA0eEXHRNQNM+h2+utPBvOzCWYNtce/L8/0GHW/5syS3Gtc/9jzVeoKaCDm1jSNv02pjLzTrBJJxyRQ/OH8kEbA2NAedmexVtPYaTB1eU2g9Y/Sh8g0UIOFJ1uWHsF/sK9Th8qAZptxaJhoVBsasPLUjAaeJjq4JSAVoCGA7gkz4z3WFg4fLbFfGDe60U9mxgwJGYq5CJnQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7657.namprd12.prod.outlook.com
 (2603:10b6:930:9d::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:53:36 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:53:36 +0000
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, 
 James Widner <jameswidner2@gmail.com>
Cc: Samiullah Khawaja <skhawaja@google.com>, Joerg Roedel <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 iommu@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261202131400.2295591-1-jameswidner2@gmail.com>
References: <20261202131400.2295591-1-jameswidner2@gmail.com>
Subject: Re: [PATCH] iommufd: avoid unsigned wrap at the top of the address
 space
Message-Id: <179674228896.849735.4241314261756915967.b4-ty@b4>
Date: Tue, 08 Dec 2026 11:04:48 -0400
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4P288CA0013.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d4::18) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1611c9ce-3151-4b30-be86-08df560433e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|260925021311599003|10067099003|260925022911599003|260925021911599003|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	haH4GMNARInvLBfshKqHYTI33TiXFmXrIh1Iw/aErHMh1tN8gH3UMrJWRD4n+wXBAba7SaDAgjCevHPYm+8YJnRBxMPfmQht4OdjdxwME6cRcJnwDTO+cGmE5jQw7HXSpLk/cdpafbkSxoTXrK4hRHIP+U+9lXABzXdKeGvg44L+8YlwbEYrDkSERncQ6PBz5mA0/WPhpUl3fZ9/wngDk1lPvwRQLEhg5cE78TOkOHsvy4lj5H5ZCEAxz6qtF7sjcN8BtgM9r0wj9pHMq9IN6l4Sz7QL8gZqHV7eesIQyyuerGDiJJlFwwiu61K3073CoVLWH7DVVpjNqJvbGtcP1NtTs5TVdms7GUXW+ldvyf+o5kVV7WO6q5qznonUPpJVTMUju6DbJ/0nmHbFLRpUGmRiNRtsyZ689w4VazhVJhTwunPoTUhC+IF/Yex1L4jYTBd0SgSQFzn/yt75g0znZJf2fOLB97YoFQjS/wV7aGgaNLCeZsk2n5fPyAfma9W1/jnbOlnoUdpzIlEnWkOIGM+9m27lETyDe+ylOhDT3LPcRkVb+SBAnXvq53ewrqnlyZLQoK2MLz0Bm0FswePA02T/z4h4InIN5/PH6BMfiFHGpZtvuOWrjvZRTZwcC9ok2O6Q2jUO4jU7twDPerI13t8PSUGRWEFUP/wV+X+CkEA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(260925021311599003)(10067099003)(260925022911599003)(260925021911599003)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RmFwVS9TUGVMVG5XNEV4WmlZY0I3ZjVXOFZlbUswUjZ5UkhXZjlacnczN1hD?=
 =?utf-8?B?UE56MEE4RzVDMGlyNU00ZTRuTjM1L3dPbjBmQlpBSUN0REt2Y3ZBQjlWMEhx?=
 =?utf-8?B?bzBQQlJyeHF5bU5iMWJNS0V3MVVteGI1eCswNGI3Z242R3Vib0xRT0JXeWI5?=
 =?utf-8?B?dXZML1IwVEovWVZMR0VzUkM1bWU3VHJQOGNKTWRlbS95a1dlTnhMeUwweGtF?=
 =?utf-8?B?WGFJc1k5K3pQUTZ0TUdYUngvUjg4amRNc25yT3g5eS9mMzdvVlBRMEhXYy85?=
 =?utf-8?B?UUxOK3R2R05BeUxDcWhXaCswYXBwRVBDNlhMSE1BaC95MUhVdXNDUlRIRE5k?=
 =?utf-8?B?cm1HOTNmNDFreE1LaFhnYmVaWk5QNkZiOXBMQkpLcmFBZmJvNmR0dzFIcGNy?=
 =?utf-8?B?NG9NRFdoYXRXWUN5aDFZbllUclNZeVdKckJEREJqSUtMVldqQkZzOVo2M21G?=
 =?utf-8?B?MkplTnk5Nmt1bE5UYjZpbXBFRXZnbE8yc2FXVGJid0tCVnQrbmp6dzlFT3dy?=
 =?utf-8?B?UHBvVnU4UXJZVGgzelpoZC85eE9vV2lidTZ3ZGpCMmVZYmZUK1NsNnZXTGdk?=
 =?utf-8?B?azhGZC9hZXl2RDgyeXZPOWtqbG5EK3gzY2hCTkw5Y21hcDdUNVhQL05vV29Y?=
 =?utf-8?B?cHl1T1RaeWZyaHlXZmNadC9LY1AxUFI0S1lXRGttK3Z1ZjhrWmFCaTRUb1ZL?=
 =?utf-8?B?MHRiWHFLUnJoZVJuWm54TUxmUmZVb3N5WlBwU0pCT3V2Tm1uaWsxOWNvYWRk?=
 =?utf-8?B?NHp6QklIdlRVUnZRRGVWdHp4b0U1R3l1Ymxhb1RaVUxmN1dQSWVVcWNsVFAx?=
 =?utf-8?B?Z2ltQnJLL25wTFROaFhkK0FIa241WG1qREl4blF4Q0szSzNDd3ErNEcyM3R5?=
 =?utf-8?B?eDQvdmVGZi9QTXhkR29GUC9wMHRNdWlycEVyRmE5c21MSkJ6MlhDek5CbTd2?=
 =?utf-8?B?ZnRLc1k3TnpGK2liWTZVN0w4bnRCaGxma056RmJwRVVKSGx3eXpLaXUxckQ3?=
 =?utf-8?B?Vit2ZXlOSURUalI1eksrYm5QdkJRVXdDTzBIc3F0UmdiS0gvRmU1Z3NxZEhT?=
 =?utf-8?B?a0RDVitycHdlSHFaMEVwc2pPc0ViVE4xOW5Nc053WGZJd0FINnl4endMSHFa?=
 =?utf-8?B?ZXA4S3lIVUNlZHY2QlRCeVFiOG5IU3dBdkwyY01yWmhIclljWllVYzI0Tnhj?=
 =?utf-8?B?TVNRZzRubytQTWdzK2lwZkJ5MU9lUFVwcVhyRmE2ek9zR2RTZDB1MGVqZkwv?=
 =?utf-8?B?Yi9DZnhLeEUyMGpBU1NDTm1DTElSSWZtWWdDTE8zVVNRdDlyRmszSVFzWGVz?=
 =?utf-8?B?M1IwSTZScWtvMnh1b2o3bm1CY3hHV1BHTGs4bE0rcEtXa21hVTVIeU81S3Nu?=
 =?utf-8?B?b2wrdG0xVzhSRm0vWm9iYkxaNWFIOXVPN0lqaVkrc3l0MzFDbmt4NTkreEVX?=
 =?utf-8?B?NVNYdHNuc0JWZTZINmVvRXlPd21qOGg2cDcxZEN3MS9LM1c5V2h0YjVvQThS?=
 =?utf-8?B?OHI1NFBITFJOK29lQ0JoUHB5U3FPeXNRV3ZRVE5TdFVTVkJORmIwaTh3U2Zv?=
 =?utf-8?B?d0FsMXVySXVsb1E5ekREOExPVlVxNlpJdGpOZGtVeUdTWDR0UlBFWitMQzRi?=
 =?utf-8?B?MU5uWTlUemlNTUlHd0d5eU1KUldOL09Rc3ZjcmxoTFMvOFFLbmxlc2tmZEds?=
 =?utf-8?B?NDduSkgzVlBPb3Bib2RRUUU1WDE5Z2lzSzFwcWFUbk5qWFJmZWdOY1BWZE5F?=
 =?utf-8?B?MkZMSlJ3dW52UFRCSC9DM0wyRlBuRGg2NUZxYnpYeTJSaDVXQWdIaE1tK1FQ?=
 =?utf-8?B?OVlaai9KT01yT3o4SGU3aktWU29HSHVqUEtMQjE3aTBPQm95MkRuS2l4M1k1?=
 =?utf-8?B?RUtxNGRTd2w3SWtUV0pkM2dnUTRiSWxYRGt3ak1RbVV6akE3NUl2Qy9ORVdR?=
 =?utf-8?B?T0p2bzYzZUNHaHh6a3RKM2VPUUJBVUl2UXlVVzRMVWt3N1BNS0ljYmpmeDhB?=
 =?utf-8?B?bkdzaCticjJaZk43RXlveTZTcjhQTUplTHdmMkplM2VBVE44aDhiN0lHUkdr?=
 =?utf-8?B?K3BPNWxzL0FEakU0bmxCcG9QUXJXbnRzcml3TUhQdDZhcndPcjV6TnREU3p0?=
 =?utf-8?B?a0kwRXZYZUFZVVhlYncxd1FUaGNnUFA4U0VXWWR4VExSa2cyelJhaTBoVjU2?=
 =?utf-8?B?NGMyTzVxQXZrQXhocmp6dFJVaUNBOXFkUVl5d2d1cEtReHVESTV1YzhYcDYy?=
 =?utf-8?B?K1d1TmhwZ3F4WGxwOGhLcUJMV1lWUnd3NzFpQ1JKZWZHWXNMcWlScC9maHc2?=
 =?utf-8?Q?INa8jkKVMQcUPOSAdL?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1611c9ce-3151-4b30-be86-08df560433e5
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:53:36.1397
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jmzeTsobD7mimgsyeyQHXuuDw3wrX9a40Eavi6oxqsarusipvG3yjGKqgocsW+nb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7657


On Wed, 02 Dec 2026 13:14:00 +0000, James Widner wrote:
> iommufd: avoid unsigned wrap at the top of the address space

Applied, thanks!

[1/1] iommufd: avoid unsigned wrap at the top of the address space
      https://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git/commit/?id=d09d87c8660944816a42c5769a9da2ef800b45b8

Best regards,
-- 
Jason

