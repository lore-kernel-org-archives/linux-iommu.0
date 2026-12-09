Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823418;
	b=pdO56DK8vi10Y/E4rS7KuCLz7T7bO0mYe0IQoKjSLy3RCz/Aw1vBsUn85O84vaZMruHf
	 PJvkn/UzFLhIsQPxemy5Y4fZkt7Bbb4TkRr9iWwVXJ2skDn1bPTLgzrDRXWS/gFkozk8P
	 RmfZs3ESyY8UermR2MKRV4VIl+iamirvOTcLINOf4kPEP1UU9x2Fgkz0vax6S7dmNzi6V
	 FpVqpoOQGOY77y8hGkO9rJaeA+gzi5kbHdhZXZzD+JhZzn8BKraVaZYPEUPmJa9lPWlWo
	 skZbxXrkryv9tLVw6xG3uhuCfuXatIE0OS2FLWSs9xo8jf3z5UdJaO4I0KLiUf3EX6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823418;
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
	bh=zjqa5K1RwvD2s+1PzYLaFJe5RNU/mWYU7ujboHoMIt4=;
	b=2VcBhsB3WdZoc0Y+lrI5cSM7BaNaA/5Nja1EF0+wRQmaCGTur35ZPapGuDgPZ7xahIvT
	 Aye8VhyEVDkK1X+wQ6/82DQFohIhpM28VyscY9BWrap5yoLAyvXD/lXp5tkz8HHK6Hpxr
	 9luCK/F0OGTKqvVgaFGkTCpYkyFY3dPzfjlRfydHPJXEI27eEIAzcLITeVmBAXmfKEVE9
	 bfDOQ4ZIFtgLOoogDKtgrFPo6CALmKiObGf38NZmdDxVUjPIPynW4CjKvf78mw2fG/+xs
	 OEEtK86XnVWtOg6fa9BCA31wUAAASmh5mz8PsrQqvJGDXimpWXFKRiMzsXPSkqe3YRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JN0bAtge;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.46
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011046.outbound.protection.outlook.com [40.93.194.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745BC606A68A;
	Wed,  9 Dec 2026 13:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745BC606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JN0bAtge
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U+sQ8V/38VokXa8XGMKolDV/qhyZowAjYYGU+bRUSLZhPnRHCVDGCZdgtowMcRL8k1bRhFCxU9JyddgsrSxyEqtt17MUg7s0FzaiwRx9aSE29GV0/xbXCefqdLnBCYWvXLN+oodYd595qlXemvb/WZ2io2lanFpBtJyRWtbDyihN1Xt8J3o1vDczjMCOa19/ZW2jvWRVOv3YSj8UXSGxs5WI0eRs6KkljNSzDCUnqoc8ziiudt/EpA2UOKGogJYZfFZnKgQIv1Dm5PVSEbNh0kT9t9YhWud6xmrI5sKuTQEXIQ6gvd9qyHL9l9y8vcIcqJXBrjtRU5hfu7FbLK3Z6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zjqa5K1RwvD2s+1PzYLaFJe5RNU/mWYU7ujboHoMIt4=;
 b=u/oD8APAqnYvk0G3FSbEfWVSJdYRYJ8n5vJUWOTUB8ZeiMoneDQKhKUyKyCATtO82bqphsaUD9hPcjCdu7SoPxvk2Otmsa+8lnQRcp2C0o4ImXPcRLpSwbYpE+nV8r5prA3irpExFDQ4BIeBCZnqXrG0gWhE4Q84/u3Ss3k2/ANXZrGn9h2NFAi9Q+o42ia5g2SdAr2l07N7maC/lXglY6Qkgxl3SB0wOcY9BH67SOU1SRn9lkAsAAq+JH0fPgTbQtVGJ2dBfMa2lES9kkyFmMufHcAX445t0gbGYmR5AXe+2OMDydyb4FSwITHz664IFN8uf6hrFuciFvGNac0Ptw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zjqa5K1RwvD2s+1PzYLaFJe5RNU/mWYU7ujboHoMIt4=;
 b=JN0bAtgeSwV7kXg/QL3n4MFI7C/69gYs3W3NQOjXAuqburkfOextD9Qx4SZYK5Rp/FA1yJG/VYwGSqIrmKVrWuk7SQM4B7g2D0dwZkXZEm/LFmRRIjdVNL86Q1Su/89E66LYIKhGpSunMwzv24yOMx4Gx+hYOav6gezi0ky3lNhurEs/gCKqAhUpye9bwgMPbyOgllFjO15SZredbtXplkjvVOfxI6X/Ptaj034GcKypaeBdUmy0V+b5ay8qUDjzrDveiC17qNNHMLJuJLGQtj9kHP/7Sule5PdoV0MFNLJToclQ2KO/stchyMUmgvLpTSe3toi52FqX4zyRlgyGTA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7314.namprd12.prod.outlook.com
 (2603:10b6:930:52::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 13:36:51 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:36:51 +0000
Date: Wed, 9 Dec 2026 09:36:50 -0400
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
Subject: Re: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
Message-ID: <20261209133650.GN139675@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
 <CO1PR11MB4835139D5DF0597DFA68DD628C552@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB4835139D5DF0597DFA68DD628C552@CO1PR11MB4835.namprd11.prod.outlook.com>
X-ClientProxiedBy: YT4P288CA0079.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d0::9) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB7314:EE_
X-MS-Office365-Filtering-Correlation-Id: 4df3ddab-ce90-46c3-359b-08df55f97b45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|18002099003|6133799003|22082099003|261026140227099003|261028144727099003|10067099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	itK+6G8gzrT1DwMOmA/iNkOJHeKptEZC8IC/dlj0u6EcNv7NiuTP8I3Wf36vGQytUvbcYsWkGSWKQMCnGDxafKZ+EB9hEHuyLwK793PGjlDTMOV2nNujulwgXv/rD923AKjbnjbdPg6nYF1lAwMQYTNVQscmYJSSLu+35vV18DPDNgMxB16ZTSeq0Ua3Xt2yc6AcIr5NMdR5gA/vY29HH4WQpvlryf+UPN0v9DCyDuHnMXPddI/HKcPnKaEXCbxDEYNPKCi4oGSkWAx3qXKwaSWuMB7F1EiscoezFF2UfPVgCZs5nSLYuR9LBLenTcQvIzdAeOvXiXpaeulswrbJSUgWY9aD8cpsoblgS62HszZcIRSE0946aZMT/4S/45aVfPggp7De7vt1cTuRR4C2F0MVTltLrUxj0Hbp+umMr9OI6zsxZgz/Wgt79EIrzrsaZRioSm62Ha/I4ix2P5K4zC4P5qSQCfDE2KoiaPN5XuTR2GO/Uu9A6oW81pptwQ5afFF2kJLeb+I27FX6LYZcmfBq8CYgBq3YTLpdQjJ505mofUa2aZ6F0IAaIRhctnXsR1uJJGZqJ7XcqqM4h/MpVqD4z4QalvzWiIFaVVB5PIOiCHY5uf191BHPXXdaglhOvDglLYQg1TiwHGXmYC3M09lgWm3cNPU43xB7Ajt7VZ8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(18002099003)(6133799003)(22082099003)(261026140227099003)(261028144727099003)(10067099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?m7mb2C73Y1+vP9a6QKEVN4kY6L/HeFc2RsEjZbk7EShNM8PhFNwTw1PeU+CZ?=
 =?us-ascii?Q?rUofSWnhh16efMuARxg/1jtswQBGc5r1SIoSTwTannjgkgmaVTzP7F8MR7u3?=
 =?us-ascii?Q?47+Z8j3aFD7+S5m2Tq+IaDwLXa84HB+T7gtbEUUT+ud5WGIa1/xgGR0sFEOU?=
 =?us-ascii?Q?9SCBr5RRjsoj6YviC77zae7Gv8FhW1kCPCF6yWA/EO3ULz7nuVN6XJFQ5xK7?=
 =?us-ascii?Q?hVsn6RnUqFEV7ENrYHYecPBQrcl21CbLc1D4sIPwi9c4zgsFfph1QmbRpUmS?=
 =?us-ascii?Q?yKbGgj3fSV7wP6ZAfh3sep+wp3W5zbayl7pV98SpGd2EY8/T/1pRfZ/7OMEs?=
 =?us-ascii?Q?PeFJ8qcIeN0a5aSR6szQxNCpjkVHcd2wbHTtxz4b/Dfs2jtRfgc7HvUlaUDD?=
 =?us-ascii?Q?HbH0i4X9iO4hUedcIHbZR0yKBgP1Sirhv5NydrWNy0W8ynDgxKbhVSMHedFt?=
 =?us-ascii?Q?FKy9GS3/3M4tfrh5dud7b+2Ix7HwU8VniMws6CU35yDKbwtI3reCPtFootaU?=
 =?us-ascii?Q?XG3kObXkJUbVr/s6ZW81IB16aZbaMib7Kf6z7IsY1bYBOlGmM9UPEiLpj4eA?=
 =?us-ascii?Q?mD2AB325iQlEoZ84EQSbEt67Do68oFKW8wd3H8RKlFftDXgogL0RdBmqQ3Iv?=
 =?us-ascii?Q?XeHL8JbZR686a/Xob2ANXOEsKdjRocGAPy9jqxGwCDLSWiIp8eZDGl6VRWJ7?=
 =?us-ascii?Q?kiArc3mLDwggm6W0mpf/IAXut0Z80m353YgXyKEG8kzYzdcfAaDFQdlmFAn/?=
 =?us-ascii?Q?sIX0VOKHFhBeZxttut6feBjn0NucdtURy10h2QP7ji161tMl0R+wzkSHndal?=
 =?us-ascii?Q?4YHONduuk5DXQ/ItOkH75w71eLlrlIubxeVR7s4oEGWkiHjnF9HM4A9BDDNw?=
 =?us-ascii?Q?frYacjPtLqE0Dh/oPzuq452v7lwjh4yFKjOb3zjBTQP38E+R+sl6mtnwzhLY?=
 =?us-ascii?Q?rM/A8zy6U5gNWurwJj5PtqiRa5KIxp5WmGO+XfnLtU41kvxGIcd6kIQwsr7J?=
 =?us-ascii?Q?cMyWazxJoeyQF/qaDUbNIFVoe8NwsY70GSmmaqje0qFUgGXUCPpDdTH8LMHc?=
 =?us-ascii?Q?N6w5MCzFuDsUBWi/eb5LK7hqCLjotJzbLn4oFSUyye9d9P87IayO1GxLKmuw?=
 =?us-ascii?Q?wF1zZQIw/4sEVDuB1wa8OG9DzISUqgnifDJbXLg626fMhrPqUF69mty/sxm8?=
 =?us-ascii?Q?XWkXRfQMYv3O+HZfJWXZdYL4SPIZcnbvWrLp2RspfoUhJ/X2cH7ZC3qdq4sb?=
 =?us-ascii?Q?ujpPfdWUWrx+1T0ktLZcWiAzn3CKVvmc0arSdKoBjWd0xyl/4jG8INYhqfYa?=
 =?us-ascii?Q?WCL62agmBxzoBEIgJdUSXOetAeSpMqoxjZsETvUIiwVcMFBG8+9Aw9YtSZJq?=
 =?us-ascii?Q?k1UvRZ0RtIAll8mDYmwc/n6PJ7QEZ2FNsZEYO7ea4Cs0Yu8CAKf4sIC8ymu1?=
 =?us-ascii?Q?oET+YVy5drzqLwryxUmU0V57FyxyBG/BMi7EyufONDN45O147+emLi7D5izu?=
 =?us-ascii?Q?xetT08GbEiWlB7oac3dBRyQh2pZaiRtfGT4AmiJgf9HBkBG/n6FZ66TQuqV5?=
 =?us-ascii?Q?DG2CRE8v3nstzASFQwsdyLLI9n+522wKEiolTywa3jLB3k7BP6X5t84XxKP4?=
 =?us-ascii?Q?JZnsQzRGT0sDMys6kxYBI6diyHr3RP5tww9aFtT1RWcBNEuDjKcNMVufOtEl?=
 =?us-ascii?Q?P8yGp290SQDJU+yTPa3xYuQbVHpn7vJkU6HQP/w3kEP2ke0d?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4df3ddab-ce90-46c3-359b-08df55f97b45
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:36:51.4233
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kqPgpE8tzI+f6Y4T3+QfIGjKwNDdJvKnGlqxsaB1GlnU/X8ZX0l49D9xlsIyPOMT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7314

On Wed, Dec 09, 2026 at 06:48:34AM +0000, Tian, Kevin wrote:
> > The MSI of such a device always goes through T=0 and needs no MSI cookie.
> > Check cc_private directly there, since MSI stays on T=0 even after a device
> > moves into T=1.
> 
> would a late-probe scheme simplify this? all changes here leave the device
> in a state where it's probed but iommu driver doesn't take it as probed.
> 
> if a late-probe could work (triggered by T=1 transition), the device will use
> dma-direct in T=0 then viommu in T=1 naturally.

I don't think we want to do late probe, that is sort of like the
defered thing kdump made..

My main issue is that it isn't reversible, like if we get an error and
fall out of run we still want to go back to the original state where
the device is in T=0 mode.

Jason
