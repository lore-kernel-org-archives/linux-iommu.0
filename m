Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796825029;
	b=VaAK5OTW0DDiCLNVBL8GEM4qzzG1Ca/28O8Lws4QAoOf3rK2bioLiFgHGy3BuaSFVpBM
	 1eZkQ41zQFutxl5tr2vlMQ7mQICaU1IPkh/pMTd8KwU9Fq7Uq+w4BmMev/skFUSsPeJvp
	 113RzePcKPBaACXg9xDFlk5KYR2kv1kfOpc+wlVhw3LJRE5CQ3NzL4Kp6IzUHiD2jh2TY
	 UhT3o/DrMthHJz3Y8C6evESarD8r+2yMugGxt74s1wcLnrVCvs00bCm0yt07aNwmzz7ll
	 66B42iufNZdq8wjG5ZtLQANn4bLPfbvXQ48mMPyN3iIXRPcif1scIpAMso06KMNuyEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825029;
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
	bh=1ME5FOVIhlYK7UIWMtXoX7TGWC3Z89wwzE/XcdAqTn0=;
	b=SW2iklU4Cd5RaTrnYvfAWi/72kflyDyz488S31oMtJPvWbf4g/BBMsVKC9oAFXqj9ELy
	 51WQXO5UUMlVwvz/eynbxnbKqUbOJokNZLNKZucXtoxV5/x42zZvcFfiuR0zeN+yxwqvK
	 1YpJZ3OhH+ma5zfZgxF+gqjxwVHrImLRcbr7XmuR2gvTOzv1lSAoJJgvCkIfDeDyOWNco
	 pIsLNhPN5RLagcFUwchbOmpQSOnZHhyb3Nc/UXi6XtASVbxKgHEWkcI9I85lIlQWvXsu8
	 uKpVy69PCJ5nxTj/DPfuWq4YQcOROGDLxWg+bD6K9Xkgt6r3rstSe5A/HOCL3FTkd4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gwqOezEe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.21
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012021.outbound.protection.outlook.com [52.101.48.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9014E606A32F;
	Wed,  9 Dec 2026 14:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9014E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gwqOezEe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tRqXaPVOzxiImfvdA/iAx0ZUCCeM1f5R5eDY7nxFRpBirCZz0FSU4VkPPCtK4Y3za8WlRcNFWUMCnURQ25eohdWGDA8Wz6K7LBFTCofPIu61qGov/9PLD1DkJh/fI1wy5Vv4A+3qDaVFRkjrXOb/czaGEkZbGJfUxELdOrkHYUaQAsI+w/7In9KSUj9uBpxQGTW36dlxMWgpXAOiZWV1AIgSL2Nzd1qlrUZIenZb56KLLHioRlPgGYV8KpjoGhIAL7ZRhnsm9PgZDfR1b1Y4Y+rpUZfoaaSPfQDBQPEqTlSYkZKS/oJd1G4+caBsPiHZI6/OMoEDNTtoFoZNSWHgMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1ME5FOVIhlYK7UIWMtXoX7TGWC3Z89wwzE/XcdAqTn0=;
 b=bm/ZzhIVmufnYglolTByEWrPHf9+PpWH6Twlr2mYMIc3aS7G1sAzxdVeyxnF9U/G7WvFbu7V62mGt3N3S+NXowK2mddrDPF1stY/B9CM1lHSCk00Z5Zl/BOXPqGOckJqDu8F+QmSOFlhqHh+Z89eRDtne9EtgFxymaa0yvlZRFeN8alVPu1Pgoi889sLNtbz0YzHWVrLsXYoSIc2GGJqDUHj9RQJpPN8uPCQkNjoq04ajq+VlLHsPorxvIYEqrn0UIqZosg+2sOa/t/ag/rNTKuplGZFJAZiYzJQXGCs2FJDCR4JTeAnQh1kz+fZJefPN5lRaMR8ENA9PRdo0+enzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1ME5FOVIhlYK7UIWMtXoX7TGWC3Z89wwzE/XcdAqTn0=;
 b=gwqOezEeaB6U2l+CgOaZn61RgImeBX4++ClVlyYsUokaWjdu2lsoVG4LjzR0g9hwAKYmgNRpn9YD51SM8crQRCdIBsgqli8Q9t3pvzQ9SgY9M3lddhqCMePimmllnR+RXbZ/7Vux7QdvMSgypDovSFCKpufLwg6aS9uWZh4Z9el9txjmNnhyxu5LwUtQYikHcPmEyihVeQ6uxVvdQ6dgtz840t/ARmgQi02kGcjOcCNBzl1CwR99JbkD2bki1uEX5HnHN//fbHy7r7NWrnD3036IHv18pOS5rbig/QIY++aEZpYQSJKejTb37YMdk0HAfgridhAe3WiFKqRUuOxnBg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS0PR12MB7876.namprd12.prod.outlook.com
 (2603:10b6:8:148::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:03:29 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:03:29 +0000
Date: Wed, 9 Dec 2026 10:03:28 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, "joro@8bytes.org" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"rafael@kernel.org" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	"aneesh.kumar@kernel.org" <aneesh.kumar@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"driver-core@lists.linux.dev" <driver-core@lists.linux.dev>,
	Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	"shameerali.kolothum.thodi@huawei.com" <shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 2/6] dma-mapping: Let a device declare that it reaches
 private memory
Message-ID: <20261209140328.GP139675@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <53daeafc85d0476b3add7cbaf897db1e935b658a.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB483500FCCBAA5A8C6EA103F48C552@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB483500FCCBAA5A8C6EA103F48C552@CO1PR11MB4835.namprd11.prod.outlook.com>
X-ClientProxiedBy: YT4P288CA0069.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d2::24) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS0PR12MB7876:EE_
X-MS-Office365-Filtering-Correlation-Id: 3ca110ba-6b0a-445a-1fa1-08df55fd33ee
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|4143699003|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	z3Iy6f2lUKzZcJRv/txZmm1FXxDZTQ7A+2IExMgzwzIR6rfsXHOqkvdfEoYNa9PaJvsDNfCs7aGjnkP4LqDjezBPzR5MIE6Dru7Tap4SN73yDjUO2PkA0X7SLBRz5oCDUdyGpCs364szLgY8ExNxOTuE03H9hLWtZiHx87VcLe9cdG6ZoYHsTsAy2831xzoz4RtvHDpRw1dAqCqXQ5eH1EkvwYnoxhzsiurnSXz1oINkXiXwJOSnX+lGv+SYiSXU0lfWtBGdh/nfNRsEb4KuA/ipCFUNNk6q8RPvMNEO7jkPl0A950PD6DGgVhBFh9Sba2iKu+ppILy/E4/5Ds9R5emaN6kjFUvBRTG40zXN+WcEykj1meNDp/f50506mBFvkQOg+gla30uzzjAvLsOtm5YylcVxCRymijnTj1XXxrFwFTQOSuFiqJ/XuKBGThK9urdKOEKgYXuO7z9nBJxJ+yBCzPhcCkQso6SG0P5Nfglufw4h1RdzvamFCCt1Jhxa080IW4dprVfRB6lRENZNmRqxJrSPs/wHWbY8uhK0C43HzJ0SvBHdFSsqYgX2u+KYGMndx0BWqD5WFoab3XV5I4YSy/ns+VunMQ4UOGXC1WtMxZZ2tTJZ63t3zYVQXIlxyqzuEVFPE62f2TbP8TF7I6X/AKU+GuOAbFyxH2NjXcQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(4143699003)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?llrT1z8mUWhSv8DP5DhlDu1WvPlcLqvg1dE2UfEED55cQ/OyCFxba/7bP99M?=
 =?us-ascii?Q?dJyqNUsy1c4sDfHea3ldZw8lsZluwWepc3WCrQZu5ky7NevWnF2mGPmgYttL?=
 =?us-ascii?Q?5VMizDeGIMgvKgm4f+C3Wy+vO0o0JmvrlbH72c1w6QpNhYzZ5ik7dRQ0b53z?=
 =?us-ascii?Q?MhWVFVpm+wTiitENJsr+gBxYJWZEqRm/AI2gls3MU616kLhKH184xe1EIHOT?=
 =?us-ascii?Q?3I4wX6PxNFupGXyCzKz0NOgXkO4zKMSzXyRD0DrDWkJtiOIPvzIIWMQsZVjC?=
 =?us-ascii?Q?9s6KuUtJt03pbyg7CDhqRxJsOwv/8tJj/3qKhUiFShp9sV6tb3ef0c4/SUs1?=
 =?us-ascii?Q?zQOkV/0Mi3YYvJ9C/BQyJfwww96FHqTwYHDYxFjwpvTmksYkXPgbRb3yQZiV?=
 =?us-ascii?Q?ZyD1t6ME/qQ2FC08g6/ZpOCdi+65nkXBnHe7U1jfGu/JL9jjYkd42drG9XW5?=
 =?us-ascii?Q?zPQ2psWQ8SAEdYir+xQBq/2MF/XZImsHYQNLsCzExpzcd4z1GuFmbd1aQ1re?=
 =?us-ascii?Q?JZ3XvMp8cZkEajCkkxa+L63HjmGzFiXRLuu8G80ztRZE32ciQJIXkDXyunbY?=
 =?us-ascii?Q?52RCfcjFFo9xIOdlvNjRRBlRXZaDeC/bZXAdvve33pum8FpxZwZFlDDWe6H2?=
 =?us-ascii?Q?f3b8mI+9++LWjW6VfPUZZ1EacCLomDkvKPcX+62A4j10Ntx1BDmZ26Ps/XyS?=
 =?us-ascii?Q?59vDbDvGvy0vFCcQjsJtLKdDlZNgqnzAXmuia2606rDHDK8sckkG08sDWMLy?=
 =?us-ascii?Q?zd47uXCTkEFyC6vPfdMoqwBlqHh3jsxJP9IGAjNDOLwWdCKvgmV+9ofzUmlQ?=
 =?us-ascii?Q?yamYSe8krgZD7snQ9DRzhevUMyH8lCc3hps0I7U038v7zvKN+kCheph8dYpl?=
 =?us-ascii?Q?IDs0wyB5lmFjqEoKjcyOdaGWEDjBWcNo1l2exzwb1z9vkV+ooso/0TgWKvvv?=
 =?us-ascii?Q?4fONGtpJhO5aVg9UEmc/PNgUcMLS23UVhw4ULmzaydxFVFdz3/eEpBU97iGp?=
 =?us-ascii?Q?PoBeHxv9wVOzlERLn4G2BB2u71NRed2ri/ZBr6wmMAZ0I01J5BwsQzvukZDr?=
 =?us-ascii?Q?f4PgGD11f9aWp5zBWtSHzHB15iGLXbz9tdt4c/Yp5Jg7Q3BPZKI0iR14HKCB?=
 =?us-ascii?Q?ofn2ilso0xu4CEMDRJbkOYNIq3aM0u3HWtclbBMHkFHbquw/bIZDBtzgseg+?=
 =?us-ascii?Q?bxEVYI74YwQlaFtYtZCqVSJYDj0IdhHtUfUZsg2rR6KVS4isvCRiyDj/jLe/?=
 =?us-ascii?Q?DqC+5K+e1TFYR8pX2LfbedZmjkyGpZQqlTRErlwU8IxJbCqL5E+ShUB3/J55?=
 =?us-ascii?Q?zjWvDvV8mCJAdE7AEncR+s4ynynDHKBQMC92sKNLtTaALv2dH0zNHRFuSQKU?=
 =?us-ascii?Q?rGpO9gdDsjagmedHc2CAAu3jgLyxH3ozk4PKlqq+/oCpdPZ4FGqZ3OqccDeQ?=
 =?us-ascii?Q?sURUz1U+2DMmBIKAjHKkx5zJKnh/7/65rgSto60Fg8h38VCJqcGxaGt01p8s?=
 =?us-ascii?Q?aCimsw05vNzjC+lG2nIBr8RWQKx0+QvQMy3rrT1i+R6DS613UcGWUYueBOOP?=
 =?us-ascii?Q?tyYTbcL4R2ip0ErLgrQahqQuDv5BpyVJYKH86/6/2wvi6veKhKkzqmGVfkAi?=
 =?us-ascii?Q?rhwTmSBag9UeFgk4q4Er7bwL0rVXLQ+/mPcW1wwiYgj6h6zhPsUI3x7BLm/b?=
 =?us-ascii?Q?60iph6ZXnzeLb5O2E17F8xw6tk6sfywUS94PoICcjGIPgv7T?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ca110ba-6b0a-445a-1fa1-08df55fd33ee
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:03:29.7421
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v+psokt+sLcP12kqFQR1pNPTgMTFBXCzZXRBrM4WPmmMCCGF+cVH+wbiHtgWzFCg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7876

On Wed, Dec 09, 2026 at 06:00:21AM +0000, Tian, Kevin wrote:

> > @@ -604,6 +604,8 @@ struct device_physical_location {
> >   *		ancestor device.
> >   * @DEV_FLAG_OFFLINE_DISABLED: If set, the device is permanently online.
> >   * @DEV_FLAG_OFFLINE: Set after successful invocation of bus
> > type's .offline().
> > + * @DEV_FLAG_DMA_CC_PRIVATE: The device is able to access private
> > (encrypted)
> > + *		memory, no shared memory bouncing is required from the
> > DMA API.
> 
> is having both CC and private redundant? or just using private may cause
> confusion on other usages?

Maybe we can call this DMA_IOVA_CC, DMA_IOVA_CC_FULL, DMA_IOVA_CC_T1
or something like that to use the language I suggested in the cover
letter?

I think CC is helpful to indicate this a CC related feature..

Jason
