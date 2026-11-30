Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068349;
	b=OiXfaLIcgjMjs0dmY6pe0LCjxFB6KV5BYjLtnGD7xSJdQ6J8NNjB0HHEaj7oIGY9M7co
	 OSmB0ZICYnsVea9PFqmXntRis8B5rmfcf8CEeCtdR8bkN1KuKqxjxXcdAGjlk9oN6dja4
	 q8+cqtja4dlrbITkA8T93jsaYWBAxJEDuGq/nFKZlhslnsVD4claEvkPzZ3G7XuYxTROu
	 nhhPF093NsLGuNt1VIF2aYHdYDTHndH+9UZNbFqRMIvXWWd6XaEelWAaHef2NAW/hmZ48
	 rRaM+diJTeeD1W6PimGmlQ2f6cXp+grlna1x2nVUmRmo4IjesWiwZelyu1/PQMUsZTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068349;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=R+RBchVXqdsgIlqbV5zs0yrb5wY3wIk8xqe71/ud7QA=;
	b=U3AkCiWgPG8c0+2W0/hJD52kQIwMbR1epvsrdAP8evRsCNxKSEJeRjhw3vi+tVOZCMYq
	 uCbdPtIhTWwLNolDldQe3RD0rqu4ioX+iYnz3TSJ0I0SOgTRLIvl2Ui6f2MC8Cmigiw7s
	 P0xdYABvN0dqeGSZ89aCf4rS8zBeNb2sWiY13QTLfBw+2HLsg0FpBm9Z2j+7TyucBhZu3
	 uZmweiCsA07XNxpTx+neaIyMld2yLsIM3fJYyZ1DA0ocbO9NY5g8VOLqCZ1BXOIKsRQcP
	 HZ8AfM772r0jDk+JwqikbUGoCHgY+Fz5HFebgxEb//s2afX7BGqs+U5XGnvqwFVAtSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KR8UWeI6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.14
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012014.outbound.protection.outlook.com [52.101.48.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1BF606A334
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 19:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1BF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KR8UWeI6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jg3NJq6sv7gKpegs1wAxniExqTBSpyEIcX7yQiLMQQnCd2yxPd1/8YlzdYU8aJf3YhhhwwEa++jYxI1PViKpSyAA3dAAMI0kdpMv9KO5bP+HDO8M49Fs7F5PDInnpEyODCvCn/uqC74FAlwXvJ6ABNC+sx2jjiwMey4u8391xixRZEN8gyVuNDIMsA6s7AvX7Ewfj5TbAlEK07eOxoKi80sLMnNSTMpKhMsMynrxzK9jQie+sXW29Zjv8u3yn80zaULocD8H4yKx4zZOQWxPQVhRwdTqP8blcsBwcJNhT1lbidps1swOF/gFwW+31zYpw0zJgbGBDsG4bAgA54vqxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R+RBchVXqdsgIlqbV5zs0yrb5wY3wIk8xqe71/ud7QA=;
 b=mDostrSXdizIdrtrd/3hrcrN6+t36kR+1PbQRT2/RSYNyf73I+IuyYYOUok4bGLrRTmNdA8VYq7KFHhD0OoYzCttIsQS2Aity0SRw7LJ6flwevA2k8CYNU81iKqtY/nPLpv18Zj6Kxp/B9luxpY5eiF8abZ6OXcZrmFN41jejwSHuqCo9j/IdhinUHoAkFdwcdtbip1i1iZ4kbEZRQHNn4aHQThQEI2833vPChxBhxAEghkCpCUtMdiwh/OO+29NLCaeSi92gpDb9/FfzbQjuSBTDRdPu60Y/gMSqJfUMNwUg6nmDb5WguCeEjLwmZh7xJTwLn+3cIjb4Og0/6sDfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R+RBchVXqdsgIlqbV5zs0yrb5wY3wIk8xqe71/ud7QA=;
 b=KR8UWeI6zMptP2eqAuthlBIpdtw3ebqvYD2/MAzQovr6VuyQIk/FIvUJkaVR+zRfsdA9JrkI4jlUSUDQD05mCcnYiO1yNG+mG7Arcm7O5H0QzQkHwk34kY+iVRrm1FNpgBQRJ3AJFprGnSONd6bQsU2Fxae8zLNAOEX9FIyI6NWlqK8vIcCZuMWRPkazK49ZINc+ll6pAiboXuCtFQBWl4MdYeP50Y5cctG0+RYZR5j/HIUMlxggRsc61u12KgELRb2EvUS/fjnNG82YNXv8+RcLPUb5aA4kXSYEt2mfKRHTdXkvr+l6oTHzMfEBz8JLaBDa34ChrRQXaNPesvvF/A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS5PR12MB592442.namprd12.prod.outlook.com
 (2603:10b6:8:47d::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 19:52:24 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 19:52:24 +0000
Date: Mon, 30 Nov 2026 15:52:23 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev,
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
	Robin Murphy <robin.murphy@arm.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Leon Romanovsky <leon@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Honglei Huang <honghuan@amd.com>, prakash.gupta@oss.qualcomm.com,
	Alex Williamson <alex@shazbot.org>,
	Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] media: venus: use dma_iova_size() to check the
 reserved IOVA size
Message-ID: <20261130195223.GV114472@nvidia.com>
References: <20261127115849.2780625-1-m.szyprowski@samsung.com>
 <CGME20261127115859eucas1p1ae20b01eec39080daf19dbd71aba10e9@eucas1p1.samsung.com>
 <20261127115849.2780625-2-m.szyprowski@samsung.com>
 <nohVXMHveO5nQuD8sOn0QoENkIUC-GQzMCh8HTX6v2eezbtW6OM5gX5JwJ7_MSwfWj3bC4Zmfz1CrxTDKJeFGg==@protonmail.internalid>
 <20261127142912.GK114472@nvidia.com>
 <dcc8689e-41bc-4a18-87fc-2fa76e11eab1@kernel.org>
 <1MLPCyQ6FzkBIjdEja1y1xlc1P6WofGan08C2FN5E6caYBo9uKTCVFZXVujGWTLFgNm4nIXZGke0kdpRd8Z_BA==@protonmail.internalid>
 <20261127172626.GQ114472@nvidia.com>
 <0d77ebaa-fba4-4047-a43a-18b3c1ae242b@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0d77ebaa-fba4-4047-a43a-18b3c1ae242b@kernel.org>
X-ClientProxiedBy: YT4P288CA0077.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::6) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS5PR12MB592442:EE_
X-MS-Office365-Filtering-Correlation-Id: 8aa9fb55-99d5-4ce5-8ace-08df4f1b7416
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	kfsH6QzD6qjBIgCqHIT9Qa2qltAOa4l/Rasg6bIWbO9wJhfx93B9iHfNaP4Yy7iuBb2eX9EBUEn5p15NsIiHzziRgJXqz4Ss61XJBXaZPjH8HWB4ZxZTcvvVAyetIdsY8mpqS8B/PERiIcBbN+fFyi0Us9LgoYIclVmByIAb6oSZvPXUXLTyNjlKNHkgUWodyoe13m0CZXladuozxFi4IHXWBALLNFI1LmJGkSc1kJuVhUvvJWLwx+bXKT/2dEdpKBRa9CaeeojwlA3mFOvA/L4F/1yTPacyyOjXYfWWtF1Rutp60TCvgY3ATeUjBZzJ5FiUTQRHbG8/OUjnU7qjZWyvqHbIutYHU42+Qb834RVbNWg0jCWoPfc4kAwpDqTkRc+7iuQ5Vf3UsL/E7U+Na/mf3GFEo0mVptfucEQpzUaMqEjT8qGuLzy76+ip+MERrRhbK+Hr+xmbpuAmRXU15VyMvs/GgcNysfjWs/hxy9K3te034MEc9x9P5BxCiJjQcI5xeKyxRTydoyfBZ3uL+u0rFpHG2zjXXNCX7jN4EdPdpZtyI/lNduZX6ZH5t4VSQDJ0CDZbjNG7EGVXnM0WpsV/zQ/sl75xekv3k8iJ+8i79lqkojLJbFgz0mYmib3ZqKeaMO3zpO9QvDnScHiowcyDW66xcTapRlifoAe4s1o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nxi0UxlR6ZSFMr8boqSyf1rK3ZXunTr5xH4hQO/f296j1lXxGb+J+7KUuDRK?=
 =?us-ascii?Q?QgDLv96dVc8LguEmcl50lOniIf6zVtK3DHTKV8OpsLe6VuIt+ymInAauTAV5?=
 =?us-ascii?Q?Cg5OzQflUPvMYu3TcqPMctDFefNFpxmreXxgvBotHsAdbsmtIWYmm3+xdnsX?=
 =?us-ascii?Q?vrUBd1cDX6nc1vMjaR9kf1wW77xKA1JDBnxpMYn4CvLEBZdlmvTcT94x0JWo?=
 =?us-ascii?Q?ai8bMWcRUZo273x1Eq0ZgLRVtP9frgzV/H7wvGr09xZgo2PuNY3Q++1kcXRA?=
 =?us-ascii?Q?eoGPxDFPKTP0YVZMJTJz98vEEIJJcfH3dOK0OK2cZ5lNYyCO238G9r2a2kda?=
 =?us-ascii?Q?+jsvBFTkprIjCrCvHbhyn+pTIW6FIeRfdRdDECbUqbSVM9vYgalTmnMu2vW8?=
 =?us-ascii?Q?kKYB7FMf1MaUNI50TvQIUWoNssZQiybaDajfLzvlCO9XcX+YS8Zm5X0dzmCu?=
 =?us-ascii?Q?vh19tuI0Je2kiFq9+Yk86oWqnMCf2WfuSHSZZAk2VRKD1kXeikBaY23dWnWd?=
 =?us-ascii?Q?/84JYSOsImWLj/UJ4dCrcJgwmzF0Yw5YdoSa88kwXBe6iNv188sFEXlxF6nH?=
 =?us-ascii?Q?f6cg/MmVjIWu9vGwiX+H6cCZpob5KKyWBZQLez/Aa1Soo++6xzsPICKx6N+a?=
 =?us-ascii?Q?T6ojNxReX/XhB0yuhBk1j2VxzL5HDRdopPvOspQbW4ir9ldQgl9Vg/mkqeuh?=
 =?us-ascii?Q?4gKAPysQuApGY8olSrKP/DB/2Sov2YnERuOMdFaYnAn/QxBGyKQyVjUoKODC?=
 =?us-ascii?Q?zn7w0qTQ6aWXnUphmrg7cDz+XA0Di+GM8WxHDmVO8CRI5r9Kb8leHFR9gqJm?=
 =?us-ascii?Q?FIeUTiLYQcsow6C7QkoLmtOQXmUSojTce5O0MEvCVgOTlLxXqPUy/Gom7FFA?=
 =?us-ascii?Q?nS8XGZq1Z36DI1gVTUYmv97Z7+tw9cd9Mdavu2p4IFlkjKTnDX9I51gihR/U?=
 =?us-ascii?Q?OmuFgf4lubK6AKhVl5BYXmI6R48usOK07CMeRPOZ/Iqtjt2fUFD+bXGFd4HY?=
 =?us-ascii?Q?Qvwh2xuPpSpcSXKNzJ199AjD3X/2EZXBr3SiQP1G8Qts5HEiiVmWT8ljXp5m?=
 =?us-ascii?Q?FatwcTwznyMBiwcQ7rFyviuHnAmHFRO+bli6SKUhxeIkcMlH/BJx1H7vRFp0?=
 =?us-ascii?Q?mK+XM/uI2wq/+x+8u3IaGotWZfxlIOIrVDptfeekTynopLCOHQPLq8CXDHVN?=
 =?us-ascii?Q?zv7j9bOrn0vwbmUJgdPwCIdR/Fee2beh3Wz/tNue1PEkRt1qVPRhFgnKi7zd?=
 =?us-ascii?Q?mr4AB1qnAIdEy9UDj4Liq2nOQpeSwJlfKoHW+wSfpiVptwHcc+aTEgqDKpOA?=
 =?us-ascii?Q?OnD184bMxfoFriMacrvdYe6njD05mT8u4YSoGswTFJOM8kOH6JepDl+2dljM?=
 =?us-ascii?Q?HvGegeWuKp3E8sfDud7dDWDC3iK0Lw+GTBQ6jvzgJtMOYyeyGtX8Iocn9rVV?=
 =?us-ascii?Q?5PWJw2APUDrXUUf12QVB5ED/ZCT05ZptpguGhTLOrGDZcYi8y6fEJjrQ01iN?=
 =?us-ascii?Q?UdKcugtW7rYjZX2yuocd52IfYnyc7J4lCPgDBWAEd7ynAM3fDslLeCDmpSZ9?=
 =?us-ascii?Q?ky9XV4Qu1DIddT3KA71/Df1hq60dK0lx00JBrjzqpRebabLDHP8bN0nuPgWG?=
 =?us-ascii?Q?USmZHQ6UGyojoVqFChFcF9xooS9+KFNxUQ49UPzQjx86HLQQWQ1s65eMDTRd?=
 =?us-ascii?Q?43ny4zYH1I3PK1MVpIWKC8YtOgM1CqV1+M9o2nnfMEhA168W?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8aa9fb55-99d5-4ce5-8ace-08df4f1b7416
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:52:24.1336
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WpI/8OviU8dDMY9/4lLJkR/XEuLS7AzGfqA/PszOoVZZ0StsJOZUn5Az1HNus0is
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB592442

On Sat, Nov 28, 2026 at 08:55:20AM +0000, Bryan O'Donoghue wrote:
> On 27/11/2026 17:26, Jason Gunthorpe wrote:
> > > It would be possible to reserve this IOVA range in DT so given what you've
> > > highlighted I think this and the Iris commit should be reverted and the DT
> > > constraint implemented.
> > That was the other thread, obviously using DT to describe a hardware
> > issue is the correct choice. But there was some problem where they
> > also wanted to split the SID space using DT and then the DT mechansim
> > doesn't work because the whole thing becomes too hacky :\
> > 
> > Jason
> 
> Actually I've been looking for some resolution on this.
> 
> https://lore.kernel.org/linux-media/d0e76f09-a360-4c1d-bfab-c5658f2a69e0@kernel.org
> 
> There's been radio silence on the method from the iommu maintainers so I
> haven't merged the DT that would come to depend on it.

I don't know alot about that, it seems OK to me at first blush, but
Robin is the expert there.

Jason
