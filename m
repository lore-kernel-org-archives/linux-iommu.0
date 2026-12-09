Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823351;
	b=z6rzwr6q8HGA/W6rzUVPcEd7sjRPbJpqp4HzNimNmA+iG68Cw9Mcvf5i/JMY6dozLw8C
	 8KAhiJ2yAw6CHRmUhgSkjLbD4JhAwrdOE2svFQzWZCvbBCW7SwObmkL+m2IBvewxHx37h
	 5zJAnAcGG8nVcgDWVsaDBWSqRYvB2ddryt/Q47DA9L21Y1f1lE50M+DZ9YRuiqEtqSIu4
	 P+sPAJ7D0fRyGLJLUujwSHCneLqZ7EyUauBvhGJ/Cj2lEB8EYle4OULZpuMz/fBOAaGQo
	 /I9xneifMB8wBkvUN3C/zHcKJHIbs3fqbN9PdrGR8leUtGK+YSMC3ehOgWqLuklcC7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823351;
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
	bh=e3FMibHF4e0uuf23LWdgKQ7GX8+ZTuj0oOlsUFOf2Jc=;
	b=NtaMviUpYRc0wbzvfhl4MELEhfUOenX8V+OZeoleVMITYLEm3fuyO4lTGI6cb1G9Aj3L
	 zPjqBVFTFk9t2VJemn8yrQV4mICm7s/ZdQ4nKPz58SnDBxGY2U/mtC9ybyyk1iXInoVHX
	 VFgHmV5IfxPw/sVQ8oJuhgKQiDSMZmNI9bbouwaQVOulES4fgajyH7QodF7BFx/4Wc1ph
	 RFYPsmiG/084hDykpSc8Vesiw+/1mftWWiLEbESD833/HHHNXQYh+4Fs2VrhZA7gCa289
	 i8WclIXQ1k80UjDRP8SVg80yGtPSgFeQUWumUS5AIv1JfvtevzbNnnS19g5IOXElw5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Qswwv80W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.52
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010052.outbound.protection.outlook.com [52.101.85.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F277C606A68C;
	Wed,  9 Dec 2026 13:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F277C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Qswwv80W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XNDmaAR5BqO/gLPj4fnTZ3dI7jSxqMj7+HJfB94sdbxnmg1LSJ2JZvhHFbmxirQxlwC2A6Ml/28zyevSwCj9taPzibqbQmUUCSQb0UYGXUXESNhP5upSsDZrE9Ax72ENrQyGxv1i9jJZy2OHi6jEnfDq6MNv83Tw6tDHuhyy1DFW3cxYj06vG5RbvIkBKdNImNS/U0BEAWSmQpzMe+Bk+OfKXOkGXdvkPYrHwnqJ7KElWFq1OFEoKXu82UcGxcHKFEn/w8OTzNDADDYTUrQhR0L2Nbw7vPpkTX2SoLc/lSIgBR/+qz8ZQTaj3KlcghkZ1mejo/CsBuHt7MAwoClUwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e3FMibHF4e0uuf23LWdgKQ7GX8+ZTuj0oOlsUFOf2Jc=;
 b=YLRsnL3wbSSygZ1RhDlzLZ5cmIRQYojayBbJX2Dvvy5C2af62IzX0L5Idv4DDhuGwmuU7/XXhhnb99Pvh/9Co87dNdazzf4jevmQezuARbbD2vHrHPpv8vnUJhSzz74bn5rqP265+CI3XJMWSczFVLRL57nHsyxJjYtdp/GWhrFZe8ofWvExUJy79NtkSCGEaycA5qHUM92RzN/JJ29zmiraGPd43f6COAajC5Jb2fSZn4yw7khzPMlBExOzlmTJfoihC4kcsxbSKUl1lAmWqqqkQ6WG6OwtPqGPie44j41BtKMSvXr/CqofWuQ0kcHc0SkmI6329Tc6e3VDrDLIPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e3FMibHF4e0uuf23LWdgKQ7GX8+ZTuj0oOlsUFOf2Jc=;
 b=Qswwv80WB4R81i/zgAQyABurzyXJKLw/Zf8uWGCSWZA4yz+sXgM02VcR62rTedzFHp0lF8PAU7kVy8zBt7koVkvOIlH4vcJ3hmxAiMreUJr7Hve13oJDzLXRgM/nVDkscW9P5+Ppl1cs6AeHXoPNqq0owovNCxB5VdN/rsw86JZyC0EcYhso3F6ytcLA/EjGmDQhOj5fc7+7Nu3urEZsICDyv2i+eT13hBvBQkfdiWxCB+5PqiTh952KB0hrsGkLXHk18dcRUGDgBuzkDNdhX5z5O78ezya2UAe9boV5v0569k0CqxX/w9S/amrdDYuA+AYIUkZxTbmwYXKfHEfVWQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7314.namprd12.prod.outlook.com
 (2603:10b6:930:52::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 13:35:45 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 13:35:43 +0000
Date: Wed, 9 Dec 2026 09:35:42 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: joro@8bytes.org, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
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
Message-ID: <20261209133542.GM139675@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
 <179675319894.947151.6138163221081549696.b4-review@b4>
 <axiYy+Vpp2ZoCe2T@nvidia.com>
 <axinp9Gw4bbLWZ/W@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axinp9Gw4bbLWZ/W@nvidia.com>
X-ClientProxiedBy: YT4PR01CA0382.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:fd::19) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 785c284c-d9bf-4b66-83c7-08df55f952eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|56012099006|4143699003|11063799006|18002099003|22082099003|261026140227099003|261028144727099003|10067099003|261021123027099003|261021135927099003|261009223027099003|261022105027099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	Rt1rWU/qVj7dBs+pZnzknvATNRM2FYTGengzlNeVXOq+BFWqN5DOudYbqbyP51nOJjgsZHdUhqXcXdU4NAcCs3ikMKUzlmhqfxQ9lkiBNQPe6iU7YUiGLaPtiD5UlGapHEf03ER5F47nRqRfyxuF+UTz7cm6FtsvBnvOoYyBCA70wHxG3I1fdLYahVlNFN0VPcx8caP7umOh0V4xC4fhZQSpUtRXMt6u5pRdJDrV0GhZi0/l9saZpUyeWYCmTpnUVSmy/u1+xgzrThQd54l9HvKAff1khAcHulHCartCldaAGRwlTR7y5UtS+v6pwOMruu9zTFh95KlLYbdoqaiUvxoVYwqE2LTFSCKWCFaupVmPGq8JL0tTfvlQpnKUvQbOOMJ0QlUo3djDJvNXI8BUU78x43T6tZ7QFHfytgg3RI/e07VJXTC3C4RTTznb41q+PH4zXzOyHNNVuzxcFLB1CzlQD+Jk56LYTTPcEfU6wEmaXuuz0xWYJSPuhL9VaHAtWSaHgmvKho+rLu7Qqqo6Lnty0goYuGQfEwH/URtk8RRPijiN8TGl8nkY00cub6mSm/P+Q26uIeVuFBrCRbcuZoXnqSVBDLt72QEMK6fTs4j1JIacTZj0CEZk5bOkmqPGbEhlkcJfRyLX9icXuluov+U6GKH2tnUHxI9MmcTxc/A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261026140227099003)(261028144727099003)(10067099003)(261021123027099003)(261021135927099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Z7gtKkPnZqimYxKh3TzalNiZTCdKSQa2bnEd3pmKTrNqzYAGnFSSDX2B0yzj?=
 =?us-ascii?Q?HyTzYFuMsQ17lUUQ5Plk5jBDbChKbqZh/2SbcH1/s514LMRA9/oe4l3b9nM2?=
 =?us-ascii?Q?QDaVjRGkwqk/OW4QatdtDQpsjc0DnmwyfgF3v6KgIPpqabMHLRtGLeK4C8yG?=
 =?us-ascii?Q?oSmd2jOVj3RTA+AtBXaRsuA60dqIBO6M6OR91l+J7NriqlwuBi0yj6jewyJT?=
 =?us-ascii?Q?EnAF45WM3NLoSYLFAKvhhz21PbQjkEoi474tajp7eIVtodkuKiujJapmboAW?=
 =?us-ascii?Q?+OK7YEu3ugc5ra2ppw1l76DADggkdDqgfaksi6m2Vibf3Hq7mdeWt0nb2fHG?=
 =?us-ascii?Q?GhqyD6ZTwxIG2Yskz1hsMX3+KIEYhdqF+WZhongdnBOCmsW1jx+Vnx14V+g4?=
 =?us-ascii?Q?HvWn7VvUXoyQcmed6AsqihQ3o3DvicsqCifWju3sSU+ePg2syKSFN8VEF35u?=
 =?us-ascii?Q?VWM8RkZMlQ7tLKTuLzBqt7OyqGmiQTI4MlDFACPqhtki7WLGreap0SUoOOvB?=
 =?us-ascii?Q?FSepT/E1cEjGy4TSqum3S543Zaiis8IsRv59qtmv3WXTINI2U1hZiPS8Vp40?=
 =?us-ascii?Q?ibkQUotAqKdbGPcVJxI2Au8NUsKskgbCxMnre+eCg9hRfra9ABdiEewtQlqc?=
 =?us-ascii?Q?k8uInwdngbGlcodhESarkgWIYqwUr3oQB1pKQm4+aOA3Xiz4O+jPv1O/QMJQ?=
 =?us-ascii?Q?JUFU6S6eF/FgpGT7jfA6RSaAcIz5c93J5YCZJbtOc+MQlJVBRQ3SEfH39HTt?=
 =?us-ascii?Q?btd5t9b/5UvWCwGw1MwoWIafElo668W8cShUxqNP2wg1CjqjwTLFr3XM6r/k?=
 =?us-ascii?Q?jjlJ23TB8AdkHmLYKq8iBilFkk95L10mqMCAacsCverbIAGNkJxJVn0t2as3?=
 =?us-ascii?Q?8p5BYtQ2N7OXsdpRMlnCJbqInCxYpPgSgM8+ed7Uz1NBT8C/5XfvTWCZB+G4?=
 =?us-ascii?Q?I1rdfPEFQukxDQI43UJ0cP0o703YHUY49sqR4klmuLh10knk/UrP532nF1b2?=
 =?us-ascii?Q?X/+LPOfGIp8KlqGWw2JH1SKcJIg0zRGYWg+rJS3mpQc2P2eSQMWvlG1W0QdX?=
 =?us-ascii?Q?ccadMzT35eJTqZCgqkpahQiRLAPL1YAGgNN/v9WQDITsF1agTtddTKif11K3?=
 =?us-ascii?Q?+Mctt9cRBpgnrcZeD0R3u8OCsI9UCIgO8I0N7o/hpnGNN9qZrrGXXU4IYXBR?=
 =?us-ascii?Q?05zKyLqbUbbnCggMG2+EvJ5NmQ976fjJwclURqgzo49p1VsCFlz8WaljzZaO?=
 =?us-ascii?Q?i1imN3VXUsE5mYICYbM1yHvBIO56wQatYjge0Agy6JXQB23eJtoFrdi9OlBo?=
 =?us-ascii?Q?HbQUYoe1fogW6PBe68Y6lRnTcVfDIsCvw+Ib7n5lfLUo1vhHemw/6yPXegR/?=
 =?us-ascii?Q?9DTP8CLXBQiU2RQSSydJ731EU/XgES5YqDXntXjv2WlMxEBE7q236sZ4+qp5?=
 =?us-ascii?Q?2Lrkq8/mNNvbNUgiQb3nt75IIHI8pyDeTWZEdtMkKrLQpQx56AqEtpit1j/J?=
 =?us-ascii?Q?gYdZci9Q3Rpqu1mwuUJ436a9V+rh1rz7o/+7ejv/dpKa3X+e2C/owWRxoAle?=
 =?us-ascii?Q?GaVUTDPgckGZNfb0pPMdK3Hcm1jJQfyZdROfLLDvz11BSeX5VT7Xax0cNOf3?=
 =?us-ascii?Q?TzN7yOb4ttCUAat9NcPFv/EL4Zma24MpfPaT5G7/s/yU4v8p3D7dMg+5Biej?=
 =?us-ascii?Q?NVGc3XU2B2YDF9aX2S9V2gUrNd/u8dlsXPQS6dKWSheBzE0Z?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 785c284c-d9bf-4b66-83c7-08df55f952eb
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 13:35:43.7325
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7koxiMt9CRszoECn4r39YzU2HsfFNckzVxLRWSnT2L+PJf9HBmPnvAuZTsnaTeOH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7314

On Tue, Dec 08, 2026 at 04:58:15PM -0800, Nicolin Chen wrote:
> On Tue, Dec 08, 2026 at 03:54:54PM -0800, Nicolin Chen wrote:
> > On Tue, Dec 08, 2026 at 02:06:38PM -0400, Jason Gunthorpe wrote:
> > > > [ ... 14 lines skipped ... ]
> > > > Linux's model requires a device to either use T=0 or T=1. Aside from MSI,
> > > > it cannot use T=0 for normal DMA once moved into T=1 mode, since the device
> > > > will have IOVA's that are not valid in T=0.
> > > > 
> > > > A strict IOMMU_RESV_DIRECT region sets require_direct for the device. One
> > > > such region is the MSI doorbell RMR that the VMM creates for an accelerated
> > > > vSMMU. The core then refuses the blocking domain for that device, and the
> > > > IOMMU fails to register. At release, the core also moves such a device to
> > > > an identity domain. Skip both for a device behind a bypassed vIOMMU. This
> > > > vIOMMU is not in the DMA path of the device, so it needs no 1:1 mappings.
> > > > Keep require_direct as reported by firmware, for a future paging domain.
> > > 
> > > This argument gets a bit lost.
> > > 
> > > We need to decide what RMR even means for a CC device. IMHO RMR is
> > > supposed to mean a translation that is continuously in effect from
> > > boot and into the OS. The only translations that could possibly meet
> > > that have to be T=0, so implicitly a RMR must be describing a T=0 DMA
> > > as well.
> > > 
> > > It has to be this way because the T=1 translation MUST be blocked
> > > during the period of LOCKED -> RUN, so it is nonsense to ask for a RMR
> > > on the T=1 space.
> > > 
> > > Thus if RMR only applies to T=0 traffic, by our definition, then we
> > > should ignore it in the vIOMMU driver that handles only T=1 traffic.
> > > 
> > > With that explanation your prior approach to just fully ignore it
> > > (don't read it, don't set require_direct) looks better. When I looked
> > > at the last version I was thinking we'd want to set the RMR back up on
> > > the T=1 flow.. But I can't defend anyone doing that..
> > 
> > Ack. I can revert to v3's, with a better reasoning.
> 
> arm_smmu_rmr_install_bypass_ste() should probably be skipped too:
> 
> @@ -5704,6 +5726,10 @@ static void arm_smmu_rmr_install_bypass_ste(struct arm_smmu_device *smmu)
>         struct list_head rmr_list;
>         struct iommu_resv_region *e;
> 
> +       /* A confidential vIOMMU ignores RMRs, as they only apply to T=0 DMA */
> +       if (is_realm_world())
> +               return;

Yeah, but it shouldn't be is_realm_world, it has to be the viommu is
cc_private.

RMRs still operate normally for non-private vSMMUs (one that controls
T=0)" in relams.

Jason
