Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021295;
	b=iO99l13dwhz5fyWvaQKwLQ2o6NIytmG1KVKS3ovP8f+rXmDwXVBxUkvqAqRLb4pl/YpK
	 qvgXtLuxntnh8MdvAKGYI9dBIqhRkN3J4g5s+oPYTgRdc2AuOPkobf8P1IevkIgnJs7IQ
	 t62MgQZmbvlIealzivcTkVAR6R2Tc9h4AxDE9n4yt/u2y4Hp7xhYSqjipdpS80hzwSE8X
	 BDsHQwXFNvzlbMUBJGCHyMX+ogHORfYZ0QmpUUtHkxTSQCxUl+PyYjO15P1ehMsDYS/lW
	 91ASgY1HaaKOj//MwLHb+ze2XfEkH0o4PYiC+ZNpcKU/g14RufSn3rf72ed75+RpO2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021295;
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
	bh=fiRlWpeQFP1Pd8A+75GQSM4jupYJoAVRGeZJNIWc7is=;
	b=sECup1/GNK/OhA/rTsoEjhQ3yYwtOCxmoQd/d0rxJot4cRu25s+72ftkPfBj9HncloIW
	 1tx2LQk91q9p4Q0SRNPS3kYEbLN/lAFdgwv6tYTz7n7oXAiV83dpMCl6l4Lq34oAXCc3E
	 tqqzr/65XC7m4dEL92NcPvvPoX/JKdlYJywzq5so+YjPvw/UaCk73Hk8uU+jzi6HRKjg1
	 Ntl/VEwjj2QXffRgs/P2E486bGJ4rI4nEKP2qGudXRgX5z8qg5er2w8pgC1Iha69Bmtbx
	 P/ku3Rua40NyaNZlQk9hskbj50Js+vo2NtCF/o/ZMHbDmD3+9tjdSapP2BOPcmloc9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mAfMYrg9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.14
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010014.outbound.protection.outlook.com [52.101.56.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E85606A680;
	Fri, 11 Dec 2026 20:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04E85606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mAfMYrg9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dES3VEu66fjef47ZgjDBOFdHV8OKq8S/ns8ihO0Li9yUc6Ry+Ha5sFO9E8fZXX9N4sCPl75QlXQg6Pranibi1YbkgpV8FzN8sBVqJQFL13hoJBuQCW0vgOgVvybaZIalrvFET+AmEwMtR1csdEj03toC8Qn426auwJUQoWQXUAV5qxLlYnKtBgUIxKF+nA1JFnI3UvpMUA0fthDwjtooIhKjtaQWzeJd9GddtKnLdoeD+oWippyT1qO6yC9XVa1DvtH8FpWzakCYAD8+JKZcYEVFoVxZv8OXKstLlwhVhrl8juI/5fxXdnxeTzOO2FKXYKtqNVMDyiKsK0prIe2RQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fiRlWpeQFP1Pd8A+75GQSM4jupYJoAVRGeZJNIWc7is=;
 b=iqzEHMmE0YENYi+zhEOY6Ah15bJfYrHxuhRH9r/0lM5EJg3xw3ne8jnYVLlGtBMZMZdKOhxkzmoO6XXo/GtQfpxdbn7VCViXilx4MzWpEd2/iH1uViEvNuseXHGl2LZr0zE4fNs6g8tmdllr/GpfTuDEiXGf+YrIYVm1RCLsMlmf13KfLD0BWxdFEO2tOLIZ6xd6pPOvpa/kCEk1XuhfNXjSUnGMrPbvHe+EjLCaAhZx2MwpE13/Y+WYFzwihk07J3L/HFgcTCQxQtGN9rC1ZbKHmzQKVNwvCuU6MHSlgCKVppk0VcKClz6rjmsmXzqMQcD/KSGK/XtaQiNSv6PLng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fiRlWpeQFP1Pd8A+75GQSM4jupYJoAVRGeZJNIWc7is=;
 b=mAfMYrg9fUVfcb69DpVOZjZGZe2PcjYY9njsSkXU2weoSXiKWLeHiYuThKIO8EEIdjj5BRJ9V3t/4n54dMSaYXVs1tWL2LD7ICQW0D8CcB21l5FnwCLGu1eFB1/jhFR9vUk87VgNp+cPaAAdlg9ML2iwdg0GbhW0zXMkVZoZbiMqofIov+0U7nxTe/vpxVRaZQHop7j1tr9EiFNOG3NkNuyrTnrP+IZnd8YT/yO6MUqkcRq+LVfObv15mSpf4jV5TcS5ZLv4By8tLBhSy9czIy093ju1el2SLX8wyez425vcyOXKg16ynoEPiO5kYcAMJOFckVI5pQgB5OHQ58X4kw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS6PR12MB176549.namprd12.prod.outlook.com
 (2603:10b6:8:468::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 20:34:49 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.015; Fri, 11 Dec 2026
 20:34:49 +0000
Date: Fri, 11 Dec 2026 16:34:48 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	aneesh.kumar@kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>, linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev, driver-core@lists.linux.dev,
	Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
Message-ID: <20261211203448.GA3108195@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
 <179675319894.947151.6138163221081549696.b4-review@b4>
 <13fb5b58-1945-4c4d-9b68-0dd6d048405e@arm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <13fb5b58-1945-4c4d-9b68-0dd6d048405e@arm.com>
X-ClientProxiedBy: YT4PR01CA0184.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:110::21) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS6PR12MB176549:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b111d2c-7857-4879-f6ed-08df57c6338d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|261022105027099003|261028144727099003|261021123027099003|261021135927099003|261022075727099003|261026121527099003|261026140227099003|10067099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	M0olAwdxzUJbB4KcujURL+7GTYvctPiDSfmhGOuNVlxUmstV2QZZDmX475JToRl2buoNKE3q3DEkouAmXaiOZ+SoDYCqpvL1qthPT77vKMOF4ADik+MY1kY2epRTOmfiqFGhwnq3C1bE9SujtJ85fJ8ZaUpOTuwt4jOAx8PEQQ6UfcM7bVHBWg1OmD55Q1DPXn96Y60H8Vexi6GWnJooKPaazgmI3+p2apuCFWp60kBLVdNXu8WB7CTdvlUifHQvLjp/Cew/b7hB9gw7a4hCj5+pvPJiuH7zPwN5YglsYacI1bl9gy8U2y11SMpYCBDebzLgCt/bHFQcFxXLxJ2XJMdxL2kR9vDMIbGUEflFuFJIi2KFiNvJ0WY2sS4oLulXesDJ05HHS/wmRK3z8/kbsgOqiZrHFvR4Z9q4yRFvD/nEnHB0P6V2cNjxlE89nHXer7F5A6frElhpLlnIrzoF+xnmLb0k+/VpbaoYTsvRWmy30hnCTG3YhgwDLlXTeOq4J0NhbuTMDOCxkWsHwKYoJbjBMgeB9r12+rGYpQ9rPt9bJoRdZI3YO7zupdTEK1LmjiFAVCdCyF2dhX+weu+D0YBSDDBNmmUAieIYGU/YJY5QHR86bH8Z6XRt0inVq1fpvlG7+YXXljW9LdslAUVeQ+CDrCR22m/k/gJ8mxuHQA0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021135927099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?16mQl2gVXMef03KHfDTxncH5Fge+qG9kJXmHg3Q1Ca4zYhuR3D8M+d573XbH?=
 =?us-ascii?Q?WexZ+5glzVmh6J/VUX1RZ2VPGTG17lvlOfm8x0ZF0DumkZJW30SfxUcuRXM7?=
 =?us-ascii?Q?UMSMnSWjuhA1FpTcCIGnM8hDOmSj/ke4g+aY/2nP6NdFXnhgKI8xiMd4YtYq?=
 =?us-ascii?Q?4lGe4XRbDWChIiHvDqPLtyPX0H4m54bXBjW0HbQE+GWhyGLHnYH6gRuMru4H?=
 =?us-ascii?Q?o++WXnsr8Pz/KlBT4+JJLZWN1hYoUeyw+9bVJzloVr6IN3ncw4BaUv8lsswx?=
 =?us-ascii?Q?nTQHi2W+lNo4mK49S04xXXpG9GWhPErZxxDfgjaY3LfegfzjCBoSoC9ohMij?=
 =?us-ascii?Q?h0f2PLU0kX54Z7oFwrK6AeiLrftIU9S96OTMz1wbEuTDGZ06VFZlXerj6IM2?=
 =?us-ascii?Q?z+SiP4bbuqqVfk2KER8tuVqyN00cBE9ggFMQnLqdC/x6+Z529tnz4Fga/5cf?=
 =?us-ascii?Q?mSHhIwOVeJ03m21j5h/PrKJ7Guw9RWZAMElbXGLYRve87smDhnkfScGbJn8+?=
 =?us-ascii?Q?B6BjyEuo2uPu7QOMQzzMWx1hp95Bqkupg+haJfciFOHzSkpVFCCD6TDFKOFv?=
 =?us-ascii?Q?G0kUgFlQ6eoMfZS+x0wqGhqK0sN1ROsDJHn0DIAmfD+NCoWM4+bTLRAp0s7n?=
 =?us-ascii?Q?Vk/um58tAUIlSorR8FuM8Tr0McW/N8iIHYw0TK8F+i43c5bkSc6gY7Yshflv?=
 =?us-ascii?Q?2htozAOwmKwBl4GSlpCj1Po8T1/4+vzRZdvjJks0MyZ838ug0DSR8Wx08Alh?=
 =?us-ascii?Q?TC8y5yQKktovPUAO9LYNFVpI4oRgJ+VuEPjANWrkvJymdB0imCDuoqdP5FpY?=
 =?us-ascii?Q?upP5GgCkkNGZVAaGJSuQYFLQRFwECxXlRSHyydhjJvP4JZxDLBq/q0NIYHQA?=
 =?us-ascii?Q?YYVhGeSvF5YHk4EnuGa4DuKebmeAXrzmINd7vcgpQuErXtbeW2Iy3x8ZDhB4?=
 =?us-ascii?Q?p5a9XScNyJfpS9U40P+8Ysi8PypsXeaNglbukvkmiLWeG7bhpojivKmHV/cY?=
 =?us-ascii?Q?+nagrSIjBS5vAMNDgdKuSodm9PQqh6eHmAYPo62Wb5d//9NR04Ci9fSAmvMY?=
 =?us-ascii?Q?8mS/tb6+7n+7d5nSuiTOpi11VK9j6oEB6q5cvm4lLzwGaEoD9LmAZC6vhO7D?=
 =?us-ascii?Q?g0EEZhHiJqYBg7EUyN2hZyxJDmCYtEcQKUsGbnIjo36Se3ibe9cI++Z+qJpu?=
 =?us-ascii?Q?4qoXdTQqGydEATGE9YPwofA0ECXrDuGbUs/S4hPXM58UfBaoBNOhS1KNXf+P?=
 =?us-ascii?Q?xeI0bOmDfLRO3GTXsqq1t1Qdf2Dj2K5u8ypgF6LFLNmnnIRXTuGnFBcm3VVW?=
 =?us-ascii?Q?fevr4rGFgojKo9BuLCXdv5G2xmlwCnNkRe8M5Swy6C3lhM+NNMLq0gKnCil8?=
 =?us-ascii?Q?8qE7MCZef7jjwqfniJp0i4E8nZPIa9ARBoVXk0h86XouN2pXYFlxL/PcBLxu?=
 =?us-ascii?Q?EbsQ3Lo5REVJtuXvrJnoKbGjAdMG2hlZUYiho3bvekoqI2qpYijyhP8QcV3j?=
 =?us-ascii?Q?sdPGO+Z6xmfOVTDM9vUzfXoH14snQV0AGOkMV+M2NW/VdHiwVzLbccd1mP0I?=
 =?us-ascii?Q?6+9SuPnrayKYGWyzBB5Y+RpFsazWlA6fgTQryImoKdGeHJU8TSrzqA4sr3fs?=
 =?us-ascii?Q?QMegk68Y48i+Nn0rL3YkyhPC7mqW29svM0NeZQqOVfZeBSRWu2wZ/QRONQ9g?=
 =?us-ascii?Q?prWaFwlcc3eHIg375I1+tP/TQ/GSYL7xaQU8yIDVJ4oEejeH?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b111d2c-7857-4879-f6ed-08df57c6338d
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:34:49.0941
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TgW4UwUpisKSWd/ikMQ54PHxiXPoLcD/vGqRFQNDO/3nsbU8TBMwc9VKmCYsk8ad
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB176549

On Fri, Dec 11, 2026 at 08:00:16PM +0000, Robin Murphy wrote:
> On 08/12/2026 6:06 pm, Jason Gunthorpe wrote:
> > > [ ... 14 lines skipped ... ]
> > > Linux's model requires a device to either use T=0 or T=1. Aside from MSI,
> > > it cannot use T=0 for normal DMA once moved into T=1 mode, since the device
> > > will have IOVA's that are not valid in T=0.
> > > 
> > > A strict IOMMU_RESV_DIRECT region sets require_direct for the device. One
> > > such region is the MSI doorbell RMR that the VMM creates for an accelerated
> > > vSMMU. The core then refuses the blocking domain for that device, and the
> > > IOMMU fails to register. At release, the core also moves such a device to
> > > an identity domain. Skip both for a device behind a bypassed vIOMMU. This
> > > vIOMMU is not in the DMA path of the device, so it needs no 1:1 mappings.
> > > Keep require_direct as reported by firmware, for a future paging domain.
> > 
> > This argument gets a bit lost.
> > 
> > We need to decide what RMR even means for a CC device. IMHO RMR is
> > supposed to mean a translation that is continuously in effect from
> > boot and into the OS. The only translations that could possibly meet
> > that have to be T=0, so implicitly a RMR must be describing a T=0 DMA
> > as well.
> > 
> > It has to be this way because the T=1 translation MUST be blocked
> > during the period of LOCKED -> RUN, so it is nonsense to ask for a RMR
> > on the T=1 space.
> > 
> > Thus if RMR only applies to T=0 traffic, by our definition, then we
> > should ignore it in the vIOMMU driver that handles only T=1 traffic.
> 
> At least in Arm CCA terms, I would go as far as loudly rejecting any RMRs
> associated with a Realm SMMU at all as a firmware bug. 

I would love that, unfortunately we still rely on RMR to setup the MSI
mappings for the guest due to the unresolved issues over there..

Ah, but maybe we just shouldn't do that anymore?? If there is no T=0
vIOMMU then we don't need the RMR!

Nicolin what do you think about that from a qemu side?

Though I heard rumors we might see T=1 MSI down the road, so we'd have
to really fix the MSI troubles before we get there.

Jason
