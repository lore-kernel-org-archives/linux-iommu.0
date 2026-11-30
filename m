Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034512;
	b=FT/JcETnc2notlSQYonZA2ckhdkB+/GfAtxw2m9moGhm7KAlL1jCz4/MxqRiyBWZzPDt
	 CegeQT5ZQRM8+ewW4WnMA9q0v4nkBn7iX+1IaXwhVTbSMsB2mv3aa248YjJc303avFWcb
	 rVqlLr5TClfHtcUoS3S1vsk9UzMibajpXG6Gu7Rtsw7s9VTeSc5GnXfI2Aq9MnBptRTEn
	 P80YCTAMQ3jE1fotnpdrjUGyHBk8Lkz3JJv76tyL7JDY3XMKDlTZ9u4gNrbsWpOPncEbt
	 g3j68b8ivYuUbTcnUc3EfkdhpKckLibsJXclEkGNkk8cDRL7T5c8bDAbBsdWhfbHjTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034512;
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
	bh=vFZPMYlybD+RNTSOW9H0PGa/tGTCi7Y2lcLvrq9sO4k=;
	b=nnVuFoIN1neYZOEuIcQPkBtSXaJEx7Ud2tzU9x3M46H8wfWJhUSEF51KzFTLyUcoWoVf
	 L1g/jQ4FcExeGGRxWVtCiFQw28VMclJJwreCpJdHXqs02eRjY+C9K5VMyJ1fxHVcQYU5F
	 xT2kyj5fHOMV8wI9sIQoK3L7citsGvZZsxVLJ4uddHuKLwbJ/gySCSrhMby6YcwoWxtPr
	 xPyiS0U0OaUR4Gkvk2M7noWBuXXhsjXFlYQxCZiRvaFLpb0jv9GgsmB+oJ/9NkrBJxrHf
	 PIYZGKjBQSv6VZzTrD68r8Q27nRaRxJM4IrSnHIWhS+GvK58MxRqs+oNzzKB1SqyxSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bz6CtfZD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.34
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012034.outbound.protection.outlook.com [40.107.209.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF2E606A320
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 10:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EF2E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bz6CtfZD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qbkwE3njlmWuSSRavjdglvFMALffOEB2HLwAGhbeFjyd8hbN05GG8Xztz0NNF2mXUH4VtaPD747LgfrGQ0q59W3FpWhenaE4D3bTNnFL5T+Y+DmReA+Bq0WVquzlclQ8KXwuK38/L8tAfVnPWvp/LFRKIrT4RJwHBqOeXEDzlw8FQitH/KZxgp0SBc8GoBRaDhfKZzXmPJla9TFzN4ePmi9koGER7s/ldzlyRyLHk+vQU/2BUOO5jJtDtJ/Aie3q9MNrfKc2Iwu3/pH4q074c9P3Wwa83aEYk7YeB9wwPv9kJL21pyTY+8OqI83bb66Pgy/v1Yv6JnkFMTKYfEc/iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vFZPMYlybD+RNTSOW9H0PGa/tGTCi7Y2lcLvrq9sO4k=;
 b=j6WvS8YbjVfwEdfMZdLoDYq+0bDkX6XcpgUdwLj3YqOOyioFtNucgcKWK9DeCf6S1jM4pUSL3iButmZVYXOESqWhgzJNAkmB0OIvN52cEfS5jUZfsEaVkgXP3BZhcW+wqMHuTIbFIZhQ9vJ7JYGjE8WnTe1xgtm8kkCnBZnSVJ/UvWrPOtxs54+qjWKoy3r8/n+qmF7LC++oZIuMxPn7H8ilw9JXa/cak3Yo1QS05aiSl1H/wEMwl4+NIyyLJqb/2I4hLTKgep5NfYEoLuqMH9KN2x9yQFb4pVXdkC9JBta2YhnIRR2MCf/bNBqystCXU5z6HxPw4oA2I0qWIlkijw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vFZPMYlybD+RNTSOW9H0PGa/tGTCi7Y2lcLvrq9sO4k=;
 b=bz6CtfZDC7KSt8RyFMjlj2j4OB0vXrni3d43pEWZvgL+RENy/961+quxLlUiLUTF5LAmt2Dk1GqLpkIXk8s4Ew5GG2OmZ7I2BfUbPLakwPrcKFSCLX9Jj/lKqGsJjMTZ6O6DZGyA+98LdYj2rFzeTw+WVrX1aqEAqnAjq5W7nPk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB6837.namprd12.prod.outlook.com (2603:10b6:806:267::10)
 by PH7PR12MB6489.namprd12.prod.outlook.com (2603:10b6:510:1f7::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:28:26 +0000
Received: from SN7PR12MB6837.namprd12.prod.outlook.com
 ([fe80::42e1:d1c1:d50d:b2d0]) by SN7PR12MB6837.namprd12.prod.outlook.com
 ([fe80::42e1:d1c1:d50d:b2d0%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 10:28:26 +0000
Date: Mon, 30 Nov 2026 10:28:13 +0000
From: Ankit Soni <Ankit.Soni@amd.com>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
	Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, David Matlack <dmatlack@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pranjal Shrivastava <praan@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Nicolin Chen <nicolinc@nvidia.com>, 
	John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 02/18] iommu: Implement IOMMU Live update FLB callbacks
Message-ID: <ivllaz7nee7sswnx5kkdapkuntjdupx7lraiywn4mbz34rlxc3@n5rauzwii7sk>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-3-skhawaja@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123044949.3610702-3-skhawaja@google.com>
X-ClientProxiedBy: MA5P287CA0087.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::16) To SN7PR12MB6837.namprd12.prod.outlook.com
 (2603:10b6:806:267::10)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB6837:EE_|PH7PR12MB6489:EE_
X-MS-Office365-Filtering-Correlation-Id: bdf8dfb3-e901-42f9-4c09-08df4eccaaf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021135927099003|261021123027099003|261021121427099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261102130727099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	wd3ilzn3viOtQT+gwzEBdArotoMQ7biqzv5plXkGL8dj9x3M7XcSx0os+1FDa8QHZOXO2ExYbBpXsRnTBFCzX+Hu75jtfBICWxVnxEv5sNzg00oFfqbiE6OoZlc7Rzm7hBi+ELgoul4XStkKFiVocuiCYj2VP5P3uamBhxmLXyLE34IOr6dv+cPkBj9Lm4BTjUMTVk7oE/8V8FqwutAv8cVkpZQh/qKp/cQECtdF66qHw0SweyX6GgmB2aOT1Y7QH0oHFRdUge0sNguL7G2XQtdsmbKu9j5WOWCNjDKjO8q2NawQR+nVSJl/a9DYWx6XUNowav1AG85LAXRID+IGL6qY2FZNVqUc0kSJ7M1SPQKy8VW1txVmQQsLS2XdOM2FImwIwUYtqkR/0jrwQU51jR5CTFqynjjWteE0qfy0WS3TGHV1nry6waQ1VYIhPjXqKBLiViLXCmeCDVKUxNW2sjnG6GGsXNZ8WNxnICSEcUa2hjHR+LREvs0h2xsWA7JPWfghX2JW/7vnd7tQ+kVX/6FqFMxdxiqX6B5nwfQkCIF/SmqcRHLsMLi/TYB2zbQ+Fgz1bCW+Q4skS1vYyT9xgISLZD/dwJ0Xecy9AiApRD29tANcMmyYgh0p+YK2aGBM/5XDukN3eoK2ehqI1z+fF75ZOibIPXcjFRdWztYcbOg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB6837.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261102130727099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GDOD4RhQIq142wDlVsxIGFOyahvoSvVqYF6robSA7Yx6oi2HcoZCA/movC/i?=
 =?us-ascii?Q?JKHRh+dm0KrVTPRS8P5E+M/AKGT/uDbbZT5h8GdI6Qw2cj+PjPWjMlt06oi+?=
 =?us-ascii?Q?ojPnUwgLtZ38cGHM4TnhAR6w+/UC7K90UC2TN8Bb/xbDRD+7Dcn/shSHfVE6?=
 =?us-ascii?Q?0eo5pS0CbfyWHyKDnE0qM3NoXb67tKRjSJvPCWDtOfZd0lyDFwbBrcacGayf?=
 =?us-ascii?Q?KIFWl4CR91lBphzs44Dv1HBodLd+1AbESViTT4GlVJs9kQEj4VhvS7uL7cpZ?=
 =?us-ascii?Q?FqXWTIs5+fB9uGAcnbKENoAiR7vP1A3YEPNsrmT5MWuvRctolHUIhjwhL8pM?=
 =?us-ascii?Q?/LTaV0/dabC+bmCZN7GLJJdoBZF5/du4IwqZOZ2VMmxdmTskpg6Z7/mO+bM2?=
 =?us-ascii?Q?K/j4QpXc/hmD1D7Emh2dNRyB1+5//XahVOc/hlDzagdqG/xHvcuMIq764/uT?=
 =?us-ascii?Q?ecvoYO9w5rw0sUhWSA99c1F9W2QW+vKYkuEKo+hDgj1eePKk7FzOkov7tWv1?=
 =?us-ascii?Q?lWOz3amiTOLX2ZkbHCDNchbasrCjme2aiRz+mKsbmuR9vD/sp69mLmCQWlrm?=
 =?us-ascii?Q?vQKon4Bacqh+4RRbExhoJQUxR6Kg88ZBWNNlNsbsw+ZDGHPqKC/vOQCdfA3W?=
 =?us-ascii?Q?1Xyv1AqH1IzO7PrUtM79mzH8oGZ4kA+8YVEZXAyl0Mh2Z9F+cQ6CvZV6D7Zs?=
 =?us-ascii?Q?1YER+BvjONbSKC2tAcZa+f2R47OIEyLCqk/lLuuc9WzO0yQTPdsCCAmvZCpc?=
 =?us-ascii?Q?IEiubLAQ2gBYKkNdy7OmCJoXR+O0OVWRwcLIScyq/pi5KE8yQClOMFyY8fKf?=
 =?us-ascii?Q?vHgu8TBFAcnrbd06cvyK2lyoAnCUj8wANFqBv8m74rjSE/gVdSLTsLvY4jJb?=
 =?us-ascii?Q?51oQYrdt8AwnRzsJUAJ31JjETaQTcPZjn6lecA2HU72pUSFdXDUesxSLE8CB?=
 =?us-ascii?Q?JaIR103kVkDzQyYc0Sjd0M3ieftdcoVhZQ+vHMIH8PnQSky2k6SE6Eh7PZp2?=
 =?us-ascii?Q?NrDold/B8AHQZIBIPGO2tqGHi+lAhAcXprUwSTnJKa4qyicd8xc+NvU4N2SW?=
 =?us-ascii?Q?Kj5aBfeoXV5X251AcTdq2jv5YMOeDZhgFdApLh5bN30dEzg3/McoY+zggDTF?=
 =?us-ascii?Q?jbYohiuIyxud1fvuezhBWmyRVFefQS6v1KeVfkU1t9PDYZUxRvVLghjFsOMh?=
 =?us-ascii?Q?dO8EsHM1+gjH3Jfz7xI0yNyc1VQyq8yGahbpKctvmyProSwNEv1R64Y7teu8?=
 =?us-ascii?Q?+/2iIRD/mGk1nzamMWnkMUtkXhooS7TnCq3GmfvhV3M8axueJlzDKBrvz7v7?=
 =?us-ascii?Q?RvKDKsAaCpihjMpjTuramWvHwMXC//wvxnIh0Mk9pclWYciyUS+5hweVwRop?=
 =?us-ascii?Q?xprlekxa4RlTRJEGa8Y8+LuZA0abyjDdOexRwGO0iV56NUjgJkShFXQ+txML?=
 =?us-ascii?Q?3en3ZiidA3u4k44+6zHYqylkC7WymZ2E5i4wF+BSk7O9iLbIfaozallYWZlM?=
 =?us-ascii?Q?8kuyZ+RgPDUdbLlRLT0MM1NTxC/c+HcCr1DPE2OXtN+VKaoptnE8Hch8hFw7?=
 =?us-ascii?Q?iQ+sQ/SkZw6lnxNvaKUTF5ZhsxBZ6XRbUltcx2RHe6UDLOOyIZFSFAm21fGc?=
 =?us-ascii?Q?H10vMO77dLaluYoNz2RIqFghufnhXWNRRnEy24gXDCUoIJNUg9Kfa76Tu7L9?=
 =?us-ascii?Q?ulEf43tWUXi7cJJIAiy+aELRRg84Ra6GPh0hy7TKTRDcQeLEKaoUKxQKQnKF?=
 =?us-ascii?Q?BuMZqYLq5A=3D=3D?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bdf8dfb3-e901-42f9-4c09-08df4eccaaf2
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB6837.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:28:26.1111
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ds+EMMeBvpXK/ix5gaWQVo5Pjj+DKhDkJPHGwsAX5LRI4hnEy69budlIixVgkxL323AjxRb+/KN8nwuLbjE7ww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6489

On Mon, Nov 23, 2026 at 04:49:33AM +0000, Samiullah Khawaja wrote:
> Add liveupdate FLB for IOMMU state preservation. Use KHO preserve memory
> alloc/free helper functions to allocate memory for the IOMMU Live update
> FLB object and the serialization structs for device, domain and iommu.
> 
> During retrieve, walk through the preserved obj array headers and
> restore each folio. Also recreate the FLB obj.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>

Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>

> ---
>  MAINTAINERS                      |   9 ++
>  drivers/iommu/Kconfig            |  12 ++
>  drivers/iommu/Makefile           |   1 +
>  drivers/iommu/liveupdate.c       | 241 +++++++++++++++++++++++++++++++
>  include/linux/iommu-liveupdate.h |  28 ++++
>  include/linux/kho/abi/iommu.h    | 190 ++++++++++++++++++++++++
>  6 files changed, 481 insertions(+)
>  create mode 100644 drivers/iommu/liveupdate.c
>  create mode 100644 include/linux/iommu-liveupdate.h
>  create mode 100644 include/linux/kho/abi/iommu.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c00d3612c9ac..96ac907af0d6 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14139,6 +14139,15 @@ F:	include/linux/iova.h
>  F:	include/linux/of_iommu.h
>  F:	rust/kernel/iommu/
>  
> +IOMMU LIVEUPDATE
> +M:	Samiullah Khawaja <skhawaja@google.com>
> +R:	Pranjal Shrivastava <praan@google.com>
> +L:	iommu@lists.linux.dev
> +S:	Maintained
> +F:	drivers/iommu/liveupdate.c
> +F:	include/linux/iommu-liveupdate.h
> +F:	include/linux/kho/abi/iommu.h
> +
>  IOMMUFD
>  M:	Jason Gunthorpe <jgg@nvidia.com>
>  M:	Kevin Tian <kevin.tian@intel.com>
> diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
> index 85a8d7fdfa30..13d4759c3f4c 100644
> --- a/drivers/iommu/Kconfig
> +++ b/drivers/iommu/Kconfig
> @@ -421,6 +421,18 @@ config IOMMU_DEBUG_PAGEALLOC
>  	  line to activate the runtime checks.
>  
>  	  If unsure, say N.
> +
> +config IOMMU_LIVEUPDATE
> +	bool "IOMMU live update state preservation support"
> +	depends on LIVEUPDATE && IOMMUFD && 64BIT
> +	help
> +	  Enable support for preserving IOMMU state across a kexec live update.
> +
> +	  This allows devices managed by iommufd to maintain their DMA mappings
> +	  during kexec base kernel update.
> +
> +	  If unsure, say N.
> +
>  endif # IOMMU_SUPPORT
>  
>  source "drivers/iommu/generic_pt/Kconfig"
> diff --git a/drivers/iommu/Makefile b/drivers/iommu/Makefile
> index 29a26d2a3af1..248adfabd1bc 100644
> --- a/drivers/iommu/Makefile
> +++ b/drivers/iommu/Makefile
> @@ -17,6 +17,7 @@ obj-$(CONFIG_IOMMU_IO_PGTABLE_LPAE) += io-pgtable-arm.o
>  obj-$(CONFIG_IOMMU_IO_PGTABLE_LPAE_KUNIT_TEST) += io-pgtable-arm-selftests.o
>  obj-$(CONFIG_IOMMU_IO_PGTABLE_DART) += io-pgtable-dart.o
>  obj-$(CONFIG_IOMMU_IOVA) += iova.o
> +obj-$(CONFIG_IOMMU_LIVEUPDATE) += liveupdate.o
>  obj-$(CONFIG_OF_IOMMU)	+= of_iommu.o
>  obj-$(CONFIG_MSM_IOMMU) += msm_iommu.o
>  obj-$(CONFIG_IPMMU_VMSA) += ipmmu-vmsa.o
> diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
> new file mode 100644
> index 000000000000..a1f40e242d93
> --- /dev/null
> +++ b/drivers/iommu/liveupdate.c
> @@ -0,0 +1,241 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (C) 2026, Google LLC
> + * Author: Samiullah Khawaja <skhawaja@google.com>
> + */
> +
> +/**
> + * DOC: IOMMU Live Update
> + *
> + * The IOMMU subsystem participates in the Live Update process to preserve its
> + * IOMMU domains and IOMMU specific state of preserved devices.
> + *
> + * File-Lifecycle-Bound (FLB) Data
> + * ===============================
> + *
> + * Preserved state of IOMMU HW needs to be restored during boot when the IOMMU is
> + * initialized and registered. The preserved IOMMU domains also need to be
> + * restored and associated with the preserved devices early during boot. For
> + * this reason, IOMMU subsystem uses LUO File-Lifecycle-Bound Data to store some
> + * state globally.
> + *
> + * During preservation of IOMMUFD into LUO, some of the state is stored in the
> + * IOMMU FLB so it can be restored during boot. Once the FDs are retrieved from LUO
> + * the restored state can be reassociated with the relevant IOMMUFDs.
> + *
> + * The FLB also contains the state of IOMMU HW that might be shared between
> + * multiple devices, domains and iommufds. This is restored early during boot
> + * and no re-association of this state is needed later.
> + *
> + * As the state is preserved using KHO, the FLB handler callbacks are called by
> + * LUO only when the KHO is enabled. So there is no need to check whether KHO is
> + * enabled in the callback implementation.
> + *
> + */
> +
> +#define pr_fmt(fmt)    "iommu: liveupdate: " fmt
> +
> +#include <linux/errno.h>
> +#include <linux/iommu-liveupdate.h>
> +#include <linux/iommu.h>
> +#include <linux/kexec_handover.h>
> +#include <linux/kho_block.h>
> +#include <linux/liveupdate.h>
> +
> +/**
> + * struct iommu_ser_set - Set of serialized objects of one type
> + * @bs: KHO block set holding the serialized objects
> + * @it: Iterator used to reserve new objects at the end of @bs
> + * @count: Number of reserved objects, including the deleted ones
> + * @head_pa: Field of struct iommu_flb_ser that records the head of @bs
> + */
> +struct iommu_ser_set {
> +	struct kho_block_set bs;
> +	struct kho_block_set_it it;
> +	u64 count;
> +	u64 *head_pa;
> +};
> +
> +struct iommu_flb_obj {
> +	/* Protects the serialized state and the object sets */
> +	struct mutex lock;
> +	struct iommu_flb_ser *ser;
> +
> +	struct iommu_ser_set iommu_set;
> +	struct iommu_ser_set domain_set;
> +	struct iommu_ser_set device_set;
> +};
> +
> +/*
> + * Restore a set of serialized objects from the previous kernel. The objects
> + * are read using the size recorded by the previous kernel in their header.
> + *
> + * Failure to restore preserved IOMMU state is considered fatal. This is
> + * because the IOMMU translations for preserved IOMMUs were kept enabled in the
> + * previous kernel and the preserved devices have their IOMMU domains still
> + * present. Not being able to restore means that the memory mapped into
> + * preserved domains might be already corrupted by the preserved devices.
> + */
> +static void iommu_ser_set_restore(struct iommu_ser_set *set, u64 head_pa)
> +{
> +	size_t entry_size = sizeof(struct iommu_hdr_ser);
> +
> +	if (head_pa) {
> +		struct kho_block_header_ser *block = phys_to_virt(head_pa);
> +		struct iommu_hdr_ser *hdr = (void *)(block + 1);
> +
> +		entry_size = hdr->size;
> +	}
> +
> +	if (entry_size < sizeof(struct iommu_hdr_ser) ||
> +	    entry_size > KHO_BLOCK_SIZE - sizeof(struct kho_block_header_ser))
> +		goto err_fatal;
> +
> +	kho_block_set_init(&set->bs, entry_size);
> +	if (kho_block_set_restore(&set->bs, head_pa))
> +		goto err_fatal;
> +
> +	return;
> +
> +err_fatal:
> +	panic("Failed to restore IOMMU Live Update FLB\n");
> +}
> +
> +static void iommu_liveupdate_flb_free(struct iommu_flb_obj *obj)
> +{
> +	kho_block_set_destroy(&obj->domain_set.bs);
> +	kho_block_set_destroy(&obj->device_set.bs);
> +	kho_block_set_destroy(&obj->iommu_set.bs);
> +
> +	kho_unpreserve_free(obj->ser);
> +	mutex_destroy(&obj->lock);
> +	kfree(obj);
> +}
> +
> +static int iommu_liveupdate_flb_preserve(struct liveupdate_flb_op_args *argp)
> +{
> +	struct iommu_flb_obj *obj;
> +	struct iommu_flb_ser *ser;
> +
> +	/* obj exists only in the current kernel to track preserved state */
> +	obj = kzalloc_obj(*obj, GFP_KERNEL);
> +	if (!obj)
> +		return -ENOMEM;
> +
> +	/* ser is allocated via KHO and will survive the kexec */
> +	ser = kho_alloc_preserve(sizeof(*ser));
> +	if (IS_ERR(ser)) {
> +		kfree(obj);
> +		return PTR_ERR(ser);
> +	}
> +
> +	mutex_init(&obj->lock);
> +	obj->ser = ser;
> +	ser->version = IOMMU_LUO_FLB_VERSION;
> +
> +	kho_block_set_init(&obj->domain_set.bs, sizeof(struct iommu_domain_ser));
> +	obj->domain_set.head_pa = &ser->domain_block_phys;
> +	kho_block_set_init(&obj->device_set.bs, sizeof(struct iommu_device_ser));
> +	obj->device_set.head_pa = &ser->device_block_phys;
> +	kho_block_set_init(&obj->iommu_set.bs, sizeof(struct iommu_hw_ser));
> +	obj->iommu_set.head_pa = &ser->iommu_block_phys;
> +
> +	argp->obj = obj;
> +	argp->data = virt_to_phys(ser);
> +	return 0;
> +}
> +
> +static void iommu_liveupdate_flb_unpreserve(struct liveupdate_flb_op_args *argp)
> +{
> +	iommu_liveupdate_flb_free(argp->obj);
> +}
> +
> +static void iommu_liveupdate_flb_finish(struct liveupdate_flb_op_args *argp)
> +{
> +	struct iommu_flb_obj *obj = argp->obj;
> +
> +	kho_block_set_destroy(&obj->domain_set.bs);
> +	kho_block_set_destroy(&obj->device_set.bs);
> +	kho_block_set_destroy(&obj->iommu_set.bs);
> +
> +	folio_put(virt_to_folio(obj->ser));
> +	mutex_destroy(&obj->lock);
> +	kfree(obj);
> +}
> +
> +static int iommu_liveupdate_flb_retrieve(struct liveupdate_flb_op_args *argp)
> +{
> +	struct iommu_flb_obj *obj;
> +	struct iommu_flb_ser *ser;
> +
> +	obj = kzalloc_obj(*obj, GFP_KERNEL);
> +	if (!obj) {
> +		/*
> +		 * If retrieve fails, the finish path won't be called as
> +		 * can_finish() will fail, preventing the restore.
> +		 */
> +		return -ENOMEM;
> +	}
> +
> +	/* Data must be present and valid from the previous kernel */
> +	if (!kho_restore_folio(argp->data))
> +		panic("Failed to restore IOMMU Live Update FLB\n");
> +
> +	ser = phys_to_virt(argp->data);
> +
> +	/*
> +	 * FLB version mismatch is considered fatal for security reasons for
> +	 * now. Check it before restoring the arrays, as their layout depends
> +	 * on the version.
> +	 */
> +	if (ser->version != IOMMU_LUO_FLB_VERSION)
> +		panic("Incoming IOMMU FLB version (v%llu) is incompatible with this kernel (v%d)\n",
> +		      ser->version, IOMMU_LUO_FLB_VERSION);
> +
> +	mutex_init(&obj->lock);
> +	obj->ser = ser;
> +
> +	iommu_ser_set_restore(&obj->domain_set, ser->domain_block_phys);
> +	iommu_ser_set_restore(&obj->device_set, ser->device_block_phys);
> +	iommu_ser_set_restore(&obj->iommu_set, ser->iommu_block_phys);
> +	argp->obj = obj;
> +	return 0;
> +}
> +
> +static struct liveupdate_flb_ops iommu_flb_ops = {
> +	.preserve = iommu_liveupdate_flb_preserve,
> +	.unpreserve = iommu_liveupdate_flb_unpreserve,
> +	.retrieve = iommu_liveupdate_flb_retrieve,
> +	.finish = iommu_liveupdate_flb_finish,
> +};
> +
> +static struct liveupdate_flb iommu_flb = {
> +	.compatible = IOMMU_LUO_FLB_COMPATIBLE,
> +	.ops = &iommu_flb_ops,
> +};
> +
> +/**
> + * iommu_liveupdate_register_flb() - Register IOMMU Live Update FLB
> + * @handler: Live Update file handler to associate FLB with
> + *
> + * Register a Live Update FLB for IOMMU state preservation with the file
> + * handler.
> + *
> + * Return: 0 on success, or negative error code.
> + */
> +int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler)
> +{
> +	return liveupdate_register_flb(handler, &iommu_flb);
> +}
> +EXPORT_SYMBOL_GPL(iommu_liveupdate_register_flb);
> +
> +/**
> + * iommu_liveupdate_unregister_flb() - Unregister IOMMU Live Update FLB
> + * @handler: Live Update file handler to associate FLB with
> + */
> +void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler)
> +{
> +	liveupdate_unregister_flb(handler, &iommu_flb);
> +}
> +EXPORT_SYMBOL_GPL(iommu_liveupdate_unregister_flb);
> diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
> new file mode 100644
> index 000000000000..4755ab3cd67a
> --- /dev/null
> +++ b/include/linux/iommu-liveupdate.h
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +/*
> + * Copyright (C) 2026, Google LLC
> + * Author: Samiullah Khawaja <skhawaja@google.com>
> + */
> +
> +#ifndef _LINUX_IOMMU_LIVEUPDATE_H
> +#define _LINUX_IOMMU_LIVEUPDATE_H
> +
> +#include <linux/iommu.h>
> +#include <linux/liveupdate.h>
> +#include <linux/kho/abi/iommu.h>
> +
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler);
> +void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler);
> +#else
> +static inline int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler)
> +{
> +	return 0;
> +}
> +
> +static inline void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler)
> +{
> +}
> +#endif
> +#endif /* _LINUX_IOMMU_LIVEUPDATE_H */
> diff --git a/include/linux/kho/abi/iommu.h b/include/linux/kho/abi/iommu.h
> new file mode 100644
> index 000000000000..a36b498941b0
> --- /dev/null
> +++ b/include/linux/kho/abi/iommu.h
> @@ -0,0 +1,190 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +/*
> + * Copyright (C) 2026, Google LLC
> + * Author: Samiullah Khawaja <skhawaja@google.com>
> + */
> +
> +#ifndef _LINUX_KHO_ABI_IOMMU_H
> +#define _LINUX_KHO_ABI_IOMMU_H
> +
> +#include <linux/mutex_types.h>
> +#include <linux/bits.h>
> +#include <linux/compiler.h>
> +#include <linux/kho/abi/block.h>
> +#include <linux/types.h>
> +
> +/**
> + * DOC: IOMMU File-Lifecycle Bound (FLB) Live Update ABI
> + *
> + * This header defines the ABI for preserving IOMMU state across kexec using
> + * Live Update File-Lifecycle Bound (FLB) data.
> + *
> + * This interface is a contract. Any modification to any of the serialization
> + * structs defined here constitutes a breaking change. Such changes require
> + * incrementing the version number in IOMMU_LUO_FLB_VERSION.
> + *
> + * Memory Layout of Serialization Structures:
> + * ==========================================
> + *
> + * Each serialized type (IOMMU, Domain, Device) is stored in a set of KHO
> + * serialization blocks (see include/linux/kho/abi/block.h). Each block starts
> + * with a struct kho_block_header_ser, followed by the serialized objects of
> + * the respective type. Blocks are linked through the next field of the header.
> + *
> + * Top Level (struct iommu_flb_ser):
> + * +---------------------------+
> + * | - iommu_block_phys        |
> + * | - domain_block_phys       |
> + * | - device_block_phys       |
> + * +---------------------------+
> + *
> + * For example see below the representation of the domain blocks.
> + *
> + * +---------------------------+   +---------------------------+
> + * | kho_block_header_ser      |-->| kho_block_header_ser      |--> NULL
> + * | - next                    |   | - next                    |
> + * | - count                   |   | - count                   |
> + * |                           |   |                           |
> + * | [ iommu_domain_ser ]      |   | [ iommu_domain_ser ]      |
> + * | [ iommu_domain_ser ]      |   | [ iommu_domain_ser ]      |
> + * | ...                       |   | ...                       |
> + * +---------------------------+   +---------------------------+
> + *
> + * Each object in a block starts with a common header (iommu_hdr_ser). The
> + * size in the header is the size of each object in the block, so the next
> + * kernel can read the objects even if their size has changed.
> + * For example, the layout of struct iommu_domain_ser is:
> + *
> + *   +-----------------------------+
> + *   | iommu_domain_ser            |
> + *   | +-------------------------+ |
> + *   | | hdr (iommu_hdr_ser)     | |
> + *   | | - ref_count             | |
> + *   | | - deleted / incoming    | |
> + *   | +-------------------------+ |
> + *   | - top_table_phys          | |
> + *   | - top_level               | |
> + *   | - restored_domain         | |
> + *   +-----------------------------+
> + *
> + * This pattern applies identically to iommu_device_ser and iommu_hw_ser.
> + */
> +
> +#define IOMMU_LUO_FLB_COMPATIBLE "iommu-liveupdate"
> +#define IOMMU_LUO_FLB_VERSION 1
> +
> +/**
> + * enum iommu_type_ser - Type of the IOMMU being preserved
> + * @IOMMU_SER_TYPE_INVALID: Invalid type of IOMMU
> + *
> + * IOMMU type is stored in the IOMMU HW state to differentiate between various
> + * IOMMU HWs.
> + */
> +enum iommu_type_ser {
> +	IOMMU_SER_TYPE_INVALID,
> +};
> +
> +#define IOMMU_SER_FLAG_DELETED	BIT(0)
> +#define IOMMU_SER_FLAG_INCOMING	BIT(1)
> +
> +/**
> + * struct iommu_hdr_ser - Common header for all serialized IOMMU objects
> + * @ref_count: Reference count for the object
> + * @flags: Bitmask of IOMMU_SER_FLAG_* flags indicating object state
> + * @size: Size of the serialized object
> + * @features: Bitmask of object specific features used by the preserved state
> + */
> +struct iommu_hdr_ser {
> +	u32 ref_count;
> +	u32 flags;
> +	u32 size;
> +	u32 features;
> +} __packed;
> +
> +/**
> + * struct iommu_domain_ser - Serialized state of an IOMMU domain
> + * @hdr: Common object header
> + * @top_table_phys: Physical address of the top-level page table
> + * @top_level: Level of the top-level page table
> + * @max_vasz_lg2: Maximum number of bits the VA can contain
> + * @sign_extend: FEAT_SIGN_EXTEND is enabled for this domain
> + * @padding: Padding
> + * @restored_domain: Pointer to the restored domain (valid only after restore)
> + */
> +struct iommu_domain_ser {
> +	struct iommu_hdr_ser hdr;
> +	u64 top_table_phys;
> +	u64 top_level;
> +	u32 max_vasz_lg2;
> +	u8 sign_extend;
> +	u8 padding[3];
> +	struct iommu_domain *restored_domain;
> +} __packed;
> +
> +/**
> + * struct iommu_attachment_ser - Serialized attachment between device and domain.
> + * @attachment_id: ID of the attachment between device and domain.
> + * @domain_phys: Physical address of the domain
> + * @pasid: PASID of the attachment
> + * @padding: Padding
> + */
> +struct iommu_attachment_ser {
> +	u64 attachment_id;
> +	u64 domain_phys;
> +	u32 pasid;
> +	u32 padding;
> +} __packed;
> +
> +/**
> + * struct iommu_device_ser - Serialized state of a device
> + * @hdr: Common object header
> + * @devid: Device ID
> + * @pci_domain_nr: PCI domain number
> + * @dma_owner_token: Token to identify the DMA owner of this device
> + * @iommu_phys: Physical address of the serialized IOMMU the device is behind
> + * @attachment: Attachment of the device to its domain
> + * @reserved: Reserved for future common fields.
> + */
> +struct iommu_device_ser {
> +	struct iommu_hdr_ser hdr;
> +	u32 devid;
> +	u32 pci_domain_nr;
> +	u64 dma_owner_token;
> +	u64 iommu_phys;
> +	struct iommu_attachment_ser attachment;
> +	u64 reserved[2];
> +} __packed;
> +
> +/**
> + * struct iommu_hw_ser - Serialized state of an IOMMU instance
> + * @hdr: Common object header
> + * @token: Unique token to identify the IOMMU instance
> + * @type: IOMMU type serialized state belongs to
> + * @reserved: Reserved for future common fields.
> + */
> +struct iommu_hw_ser {
> +	struct iommu_hdr_ser hdr;
> +	u64 token;
> +	u64 type;
> +	u64 reserved[2];
> +} __packed;
> +
> +/**
> + * struct iommu_flb_ser - Top-level serialization structure
> + * @version: Version of the serialized data, IOMMU_LUO_FLB_VERSION
> + * @iommu_block_phys: Physical address of the first KHO block of IOMMU HWs, or
> + *                    0 if none
> + * @domain_block_phys: Physical address of the first KHO block of domains, or
> + *                     0 if none
> + * @device_block_phys: Physical address of the first KHO block of devices, or 0
> + *                     if none
> + */
> +struct iommu_flb_ser {
> +	u64 version;
> +	u64 iommu_block_phys;
> +	u64 domain_block_phys;
> +	u64 device_block_phys;
> +} __packed;
> +
> +#endif /* _LINUX_KHO_ABI_IOMMU_H */
> -- 
> 2.56.1.809.ga0b61035b5-goog
> 
