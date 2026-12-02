Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.98
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217870;
	b=z3FOz5QWpMhKT8YT3B9Q2kBYBGlf5zH5+PWGjDcPht9HKPCu1+2Y3YpLO9CndwU4l6yi
	 MnpLW6JiyhDr1nYwH+g6jE0i5bgo6iq55Iscxk04a2hvWOCF00TtdFRNs/E+WhfnxHUoL
	 4xZMrFeaLkQ7yPnR4e4o03tJaAErjqWxEzKa3S7V5SZBCQXg6ioY+7xYoaJV0kqnAThok
	 Mxof8tdzz5zX0D7uk4HzYw9te/aOOlMEJPDTSWMSE/pGkAgfWNN9DVnDQj5WvF1fhhVVp
	 zxHPngh4GLu/80jT1CSTPTOXqYQVUe1yh9HQflJz95jYuKYtQVvI6RhdgVtXblWk/Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217870;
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
	bh=eDwoh5w6XwP2OLua4M7Is7K8yUF1XtrSirMUJn6Egm0=;
	b=KcmxriB2kLWAOdy1DtPos550TnYwzu6beBOE1YsIbkK242TfUmYzbUP1E/AOuIwWyYrW
	 IdNVke7CJWHMh+CvD5le7G7cKrDM6HrKCCyUba+sjGQHJ0OR6F3/I6H7z72NuKyXMPgmi
	 AkQoD/IakveTi0MDIfnKBgQhuBR94MxF7Pv8wEktC+bPw0B/xsftEW4bt0CeV7lwEcygw
	 C64ZUW44H4oCKKdmthYF+GVYhx0uxmbFjworRpPNjZT0ONtkQe/CdLCv7eF0vXZEhHEhR
	 Ol+JoxGKtwyzfIcYgLSHhNXroATwm7PQOYwmX+I0NmDgWKF+PDJxC+vHmOt+rN5CxFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=WiFK1CsF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.98
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11020098.outbound.protection.outlook.com [52.101.228.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A38606A329
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 13:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A38606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=WiFK1CsF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LayBAOSdzgQ5UWPsFcQo+9MKq/SltD0chfWBMjbK/Pxs1zdr52/8YRt5TJVAbFl5Gq1qR5nFUCL67I/HKxAz5Uo+W6xVhuX7ecocIgyhvnKvusOrg3mhbF1QkcGFY/1lxe4AF9WfyVu/LJIjRbd+vTJdO1tb+Ns+wYawiI7TPtrQo0y0Ey4cVLdKLGhmC9Ui8InyE9emoBNAxIR9Zy6uyhjhdSvLqyqxMof0DV0ODzKN/4/yvkSW6r5em/uLWWhjni8jzaJqcrxMHZ8A/UANxVXfNpV6Bk/kmPhAZTUK8YSVN+pKem6M9iteuBltxfHFWMMF+LLBpmsVxdLLSs2u1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eDwoh5w6XwP2OLua4M7Is7K8yUF1XtrSirMUJn6Egm0=;
 b=shpLS8DNaBxDTYluK+mwSBoaNR+56g/aO3gNVJfkw2hFGN3qlhA0lwZU3J8XZo1q8CbFEExtsH7bknJCKlnELellGURD5bthdylDTdqUbY+GwXKCb3Uekr6XWeCMwOkHhg8jujSnzj3+3DqvXaZNsEa7XlfdkDJRTxvK9tq/mB8UHqn7B7K1Xig/DvgLFzhU7uc5HuwpCuLeu4EyQZp1aygucSeNW6oC26uw/DCmPaTN8ZiJ01bJ1dFYfgF6934APKUIoBGVBCOcmnWLLqDgL+G2BtHwy+OUmTGMXrJe4it1gWMTN7/iHYd0Aw8p+xVjlpelpdFQefxy6xnxt0LtKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eDwoh5w6XwP2OLua4M7Is7K8yUF1XtrSirMUJn6Egm0=;
 b=WiFK1CsFnlybrz5HwfjxcJU+QBzbcTQDmnSdOTc3nwBmEiG8PmvIHvpw2oQfUaoFN8/RuRIMYwoUnsT9xa5KrdtGlpnMPDyIREFkwa+J1tg31xI7J9/N5WxXcAWep4A6Q7nQEdCmAYLWYZRtermX+cSsj1W71Z0MpfS/7lkV+kg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by OS9P286MB7936.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:475::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:24:26 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 13:24:26 +0000
Date: Wed, 2 Dec 2026 22:24:25 +0900
From: Koichiro Den <den@valinux.co.jp>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Robin Murphy <robin.murphy@arm.com>
Cc: Will Deacon <will@kernel.org>, 
	Magnus Damm <damm+renesas@opensource.se>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Marek Vasut <marek.vasut@mailbox.org>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	iommu@lists.linux.dev, linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iommu/ipmmu-vmsa: Keep shared micro-TLBs enabled
 while in use
Message-ID: <aw_TgBABUBI3r-GE@z790sl>
References: <20261105024910.1879230-1-den@valinux.co.jp>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261105024910.1879230-1-den@valinux.co.jp>
X-ClientProxiedBy: TYCP286CA0357.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::15) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|OS9P286MB7936:EE_
X-MS-Office365-Filtering-Correlation-Id: b99308fc-f9c4-4e94-e2be-08df50779668
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|7416014|376014|366016|23010399003|1800799024|5023799004|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261022105027099003|261028144727099003|261026135527099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	ThbBktMmXczby7s5qY8JJp8196+bzeiRE/bLGV6LaWjX6QbLk5Db7K0aSCpElwMcjHxudSx17B8KrCHiB4NQolgvJXW4PUsBDHJnkc9q2zxbzwxJjdyYx/4D3/5P0ETnB6YVZVDpB/own66kNgiOkESCRvwzTwkzLGdL2K9Zk+xb8sl+Ep1darfrG++J9uq+BvFPFLv8wu+FUWbfVC9YbhQBJtFOZZ9xg64iactl6IH/KCd1yWjFNw+KJqlwba9IT/pBXk3gALaMb0UCBn3IakP/8yjJIEE2uoMRFQiS2/7Xj1oitZno7zQsSIhEpSIzFBdEm8MMT0IKGFg8fGSk+ihOILsxG/ps9Tndf3kk74UXP7kqig1tFaLXvKBb4dX60iZAGo0clC1VAWH78RDwCrFmLe924nBhafYV/tnFNUtcWlpemGHoVEjy0FM1bhov7CcHYymTqzEZXqJwbrDw6buDzfW+fn3Bwfc3O2NMibi7y5wLNcpiUVZk+jTOox8DO4p56QmvZRzFS2lVq5nqCcn5AUBSnV78YNxrB1y6LUODTqY1VzaO0gd4KKKI1G9MQON2/b/nZu0fN4dwrl3+09/w7wau5g/0iRytoGKf7FjgiwzwyEnXGQw+Aq8GsRS2
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(366016)(23010399003)(1800799024)(5023799004)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026135527099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NpChOLuEiGJYGi9TyHfamnZQK5JKbK8B/MJEdGgQUA2NjpQyjE7AAiVtlLfR?=
 =?us-ascii?Q?8/IaDqAZJKtwsoqyY7XE9bfJjOxEMi64C8H2SDLuNK8PVwZBpujFJSFHrbQy?=
 =?us-ascii?Q?8+rvylsEM4z2JSmp3xKK9kqyRaLJovxef+fRX8rDzYawT8/mY7VPCiW0MyTF?=
 =?us-ascii?Q?M6gpKkqin96o/fmJzhklQkVYqAIWsVNe1MUa6jJWHCQfrZd4t5dwN10umF2i?=
 =?us-ascii?Q?Pcqj4AtZSSuKF+Age96LRSHZTD2r6MkoJYJ+0lROyHTZ3rAFM/F91j+Sohrh?=
 =?us-ascii?Q?WfK17iYCiT1r0YL6pRsO76BTkj73sEywu1wIG2GmvoN0oqcUcjH7/VC/ZBAs?=
 =?us-ascii?Q?esdEO5gTVrm64rpB5BMZ16FlfPN3EyacQbBY9F+FTPGWaxsESKjYCJ9ux212?=
 =?us-ascii?Q?UI02+UwasMKxo04HTTiFd/5mcRj3jQSOq9n3Q/ZQtP8i+Vyf+tU3DahO4ZIr?=
 =?us-ascii?Q?LuYWf/GAts6Fba4gtFICD+dKxoHamoTZrr01RX9NLSEk3a1zZNYj9dISwLyc?=
 =?us-ascii?Q?qmNTkdx0Q3rMsRQLYF6DWWKRoPRbJi2G4czBqmdBG3n7JcnzA9xW+zUpgvqs?=
 =?us-ascii?Q?92kH2TCmFMVDy+Opyo/HET2T7oICZJcL8WK8gTaj77+R5weBiSJlgzyZpkvK?=
 =?us-ascii?Q?FGGlOk/bsLMUNXjbNA4NDFrpPdSWPGuZH2YxLH/03CmUHVcwJ/GdjXYUVf4W?=
 =?us-ascii?Q?b2JKytMpcmo0+clXgglO7s1wjaa25GQDneZreRy/l/ObKkdcPkXDSPCs1n7r?=
 =?us-ascii?Q?3DHg79gPmIo6YlI6gM03Vqg4FmzANlnqxjTkU56Vk28sArmwE1WfaHtahUfv?=
 =?us-ascii?Q?jQkhXefy70058MAscp2qTAvx0jXGUKkOi90D94xmv714QGUYr5bcxRonomqA?=
 =?us-ascii?Q?4lo4vYowtIrqlaJvgZQo1kzsnkHPWvFmd2F6WKAltZu/Lo+LeHG7hd0xFLA7?=
 =?us-ascii?Q?D7PpTStBgAM81eC821jJSpMJV/ERniwtwo1zZ2vOYsI8mTg1DYRGo6D1tZ6a?=
 =?us-ascii?Q?s7C0YuAoe5TBOK0WA2E18e0uwkHm7dy1cQKIfedx/QBYkLnbDv4Yo09RxP/W?=
 =?us-ascii?Q?rsmZZejZLGWaQMiuOor6uvvB37zCIICBT3GKihxhkEl8V5WC9DNXTO4vuucM?=
 =?us-ascii?Q?1c+QtlGzn7Hl1kY8KDqmvnm42suz1vHQi9+a51ijgvX21WFouyMFhDGXUZwT?=
 =?us-ascii?Q?5de/3w+vaXpN6ULaVa+sy20CZNxBV6TsqAD0Ne3YKRKtHPZrATitx5Pec0qF?=
 =?us-ascii?Q?LeOnZKbecIywfOo7VtkTiCQNnBbj/2q2AnXa8FrwmdwThaTQxGDWqfcM6yBs?=
 =?us-ascii?Q?EvmDFOPPuOcbrDu9AsVKM9pQ4eFvLq65XZ1TozErMzmlvU0yyEPkd8j3AzlC?=
 =?us-ascii?Q?ROX69UIShyEaxQw9YEcnWeyBq492FAW2gtZ7j/lFqaIGzh539nglF4Ad9HU8?=
 =?us-ascii?Q?tRf8w2dthIbcxst1depchosRjAHLQGz1u053Q3fq72hJMPgTJSE7K8heM1LI?=
 =?us-ascii?Q?LIi/hal/2hQ/uou29dV+deIkgPAB+6Z6UDUltEO9aifRY8kzxUPl0e2GVkPa?=
 =?us-ascii?Q?1CAazXMIiPkQ/4CXx0DRQnVFh+MXipAi4Ooqf+C1DaH7yMSi2Hi9T4nIIAas?=
 =?us-ascii?Q?Voxaub05O5SJ/1ElxYaAQcnu/1FNAkA/Yir3iqtXuejTLoiiLDKquzV7nnAR?=
 =?us-ascii?Q?Pv663mPecMNKdHXYropic/VFuzCIPkJ9M4FiMVf3+u3tu6zV9BfYT7ahqK8r?=
 =?us-ascii?Q?fO6MDimXaLCOeqdijLrKLuXouPtiowVOnjnq9zYS59lpAFL6cdNY?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: b99308fc-f9c4-4e94-e2be-08df50779668
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:24:26.5901
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EvgFdubDDJlLPmXGE/TaOcCJEP1iEC7Lhqstt9UYcBgHeh7dIC3Djwnnqx4Wyr0COA2mKZ+2Px9YOtzYO1qvVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7936

On Thu, Nov 05, 2026 at 11:49:08AM +0900, Koichiro Den wrote:
> Hi,
> 
> Removing one PCI function can disable the micro-TLB still used by other
> functions, causing their DMA to bypass the IOMMU. This series leaves
> shared micro-TLBs unchanged on device release and cleans them up when
> their domain's context is destroyed.
> 
> v2 was retested in the same manner as v1 (with the Linux PCI endpoint
> framework exposing two functions to an R-Car S4 Spider host, by removing
> an unused function that shares a micro-TLB with the remaining function.)

Hi Joerg, Robin,

If it looks fine, could you please queue this on renesas/ipmmu for 7.5-rc1?

Best regards,
Koichiro Den

> 
> Best regards,
> Koichiro Den
> ---
> v1->v2 changes:
>   - Move micro-TLB cleanup from device release to context destruction,
>     drop per-device reference counting. (Robin)
>   - Drop v1 patch 2, as it is no longer needed.
> 
> v1: https://lore.kernel.org/r/20261104162251.1749998-1-den@valinux.co.jp/
> 
> 
> Koichiro Den (2):
>   iommu/ipmmu-vmsa: Propagate errors from iommu_fwspec_add_ids()
>   iommu/ipmmu-vmsa: Keep shared micro-TLBs enabled while in use
> 
>  drivers/iommu/ipmmu-vmsa.c | 42 ++++++++++++++++----------------------
>  1 file changed, 18 insertions(+), 24 deletions(-)
> 
> 
> base-commit: 528280c12a26c9da2449c42c5ab4a5c4fe6dbb9c
> -- 
> 2.54.0
> 
