Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796777932;
	b=R52WkE2YX//TPuu8B+OXoeJyRIhad1FMObmdpezIHZfrMVdm2shvBHjT7nwjEQphXbA2
	 oJaHNa+kVm0JuvJ2RYZ+Gkoc0y94MI4rDuJwbHqbNX1HHXBirBEOjSEM0bi2HhEH3km37
	 1c/XftarPmhqr58Jcz8+73KyK8r2aCcu9MHZE2wg7sPrARdMVbjCDYwL5kJpIAZI3suf9
	 a39PEWVx0qOoOPcTN8ede13AOCwqbz5BWKzvOuT/ydqJLOn4ViYe+CB8BVDxhMygl6OKj
	 D1wOeyv3irdKfUTGHbTlA+IWwuXK6MIyFwhWSyn6vQXiKCCqMZza0fVhNBdTg1ri9Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777932;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dor3wWVxj5w6Qlx3FlI0BB/wF0PSztZwHTEtZXFS8Xg=;
	b=sNZyimE9h4JK5wOn5d+KW1a3PaSr1KgOMuCMUOFJDXwAJBT1gvAKhn8imVnW9AGHpQk9
	 S0HonOg8jQljQ9Y3LXKJXmJZz27e2Zr7vbAx6OTpVShyu+kK47nCGj9NaXl7n1Peg4I93
	 fE4ZxainkTn8C9Ry+nZ7rXhoxRycLTc09n8geQ7lGNL50mvDSM4yfbNjJXrQ+korQw4xz
	 4g9NVvXwUGc1RbhKgX1PNPq/mBDVcog+LLlUi3PHg2oujDPEw42Wck1WgVJVzVuwNbYuG
	 Ig3G8SwI3gJzbUjZErlYiK6Yw0mn8rfqNVBeTQ6x7zzTBgoTAFVeDNrewEvTXgFm3cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OPFkv89I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.55
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012055.outbound.protection.outlook.com [52.101.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88B0606A31D;
	Wed,  9 Dec 2026 00:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B88B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=OPFkv89I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zBGCllJINyrKxA6BsN+5rlJcIlrBUQs5xT7pQcp5ZyTtN82AGuOp7PFN9Hl5Ss9dK8chHaMzurtc0zlxXfVt10pjQQTMqDhjDZaafB+Gf2zuk6bmloDc2aQOQze8SRmp9EfFyP31jZOUe61WxW20iVOQX7TRLXQicp8RYerE9eBLeV4qWRiBK584GV54KnLYN6zm7u97kA4BN/MEdPB6Pqs5L4d7YtP1F+9HbHEiUiXE5m5J+ZzJ2QyQXv6b92IN2lXJHShaQzwEQ72dBgYfrS22jYi9o2oWCBLhCYmQU+GSpyVALS/bSywv54lp/3UVbrodO89Qk/P8G0ZVfNjfZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dor3wWVxj5w6Qlx3FlI0BB/wF0PSztZwHTEtZXFS8Xg=;
 b=kaANH1L7dhz4Jf7UoTBRwgZ/z2EudCGpy3JU2hlfYIRMwda7IvvO+2imdMse1NCtDEC7XH3TYikdyLU7B4LUt09r6t0UJ1YPrYArkOkjrLeknVdxIJVZuTXdF37uh39S3KO4buxOBD8wnt40cLIBjOuc2Wb1nvp9LtlbOA7afw+Whdyh1Ver06JTTdrTsjlbOFQhfO8pcsx7IabjPvVFaFdIjBlJM60fLF4KvtpS3wca+FzhCbFz9zh9vByIycAzKknD+bs/30sAyyd2bY006igi/af2dRuQfb4MULn8+kruS3JNf8EbCaRMe+6ODrXGvb0rlnbb7Hzxc0CGklGFvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dor3wWVxj5w6Qlx3FlI0BB/wF0PSztZwHTEtZXFS8Xg=;
 b=OPFkv89Ix+t8m1MeeRlLQd5nbheyoZbqr38hcRMSjJYPBBwcC7HHxC5EUxzRVfMoycJovrBdUFofeBlJoHTEG/BUg421xsdfFSRIBVCIZ1hDaic+oN0Js/TP/QmtAhiDtDLIEbfOzkSm5KwjYlkuRfAKjYveNRz0NmWWIPNr2UcamrJqnvJJFNYTLfxI8C9b7M6EylasEHCIbdTRHUQbdmkuJjRJk2jcUIJBZWD2ExIvPhxx3fhlHaF0LaJBmC/Y+zF30ZnQZEF3F4ONd3ngLJQUOLMJ0xGBX/GgsDPeMfnTGG8mNRoJ1nL90ads9CQKcjegD7WwRtuCq6m2lM3irw==
Received: from CH0PR13CA0030.namprd13.prod.outlook.com (2603:10b6:610:b1::35)
 by DS0PR12MB8413.namprd12.prod.outlook.com (2603:10b6:8:f9::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 9 Dec 2026 00:58:44 +0000
Received: from BL2PEPF000352CD.namprd02.prod.outlook.com
 (2603:10b6:610:b1:cafe::48) by CH0PR13CA0030.outlook.office365.com
 (2603:10b6:610:b1::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 00:58:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 BL2PEPF000352CD.mail.protection.outlook.com (10.167.249.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 00:58:44 +0000
Received: from drhqmail202.nvidia.com (10.126.190.181) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 16:58:19 -0800
Received: from drhqmail203.nvidia.com (10.126.190.182) by
 drhqmail202.nvidia.com (10.126.190.181) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 16:58:19 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.182)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 16:58:17 -0800
Date: Tue, 8 Dec 2026 16:58:15 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, <aneesh.kumar@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>, <linux-kernel@vger.kernel.org>,
	<iommu@lists.linux.dev>, <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	<shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
Message-ID: <axinp9Gw4bbLWZ/W@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
 <179675319894.947151.6138163221081549696.b4-review@b4>
 <axiYy+Vpp2ZoCe2T@nvidia.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <axiYy+Vpp2ZoCe2T@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CD:EE_|DS0PR12MB8413:EE_
X-MS-Office365-Filtering-Correlation-Id: ac927055-ff30-4952-2825-08df558f92df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|7416014|1800799024|4143699003|11063799006|18002099003|22082099003|261021135927099003|56012099006|261022075727099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|10067099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	oTcl+Sy38kYIkPbUkQuKZQd/jzDm8m+9al1e6J1oXKA3JjH/1dbcm/b6bP/2e4j25g+H41d6paKKsjdjlTd0ikvQUI82YCW8gv1zHiZO7ZSnErwMi/Wr3yEyuzguxGgQv+grzlM6gTwhNpVPnmJvEk+dAuN19tafgRKkKaZJYkyBEf/jXXr7CE5B9rEBJwCZv8sDqKuEq+uQLPM9oDfVwSwAUGXFZxJ7+mgxvdJH3S+jZZokS4UsazXEUWkinPNzg3sbP+01AQ5SShXOuIM66+xFogWAsXaUbjVDDIoLebeUhb4uKdpO5CY6JqR/WeqAcjk5O1ArbTAR97SC5m0i7c1GWZrtIggmLVKEySWNCjxXqHvAY5Wnv25VPyZisfAd8oYnePKmj0jCNmTiFUHv7mJ6sYTZmiajEsJ6Gc+s8Ec92wUDMlKBCKcD10yNat4/Bk/aWMeZkd7FAWkVgLtIYYbKSzrNpF40u9iRWiJs20PwkVPo149gLxsLLELTFuIxhKIXe+bCk+r4yBTf2VJH5eaBpMqx5+kYnudi9hIotsKqFdN5TetRxqaMMuoH/SGtFA7WyDUoux7iLPBIvk6rgqWzeWlyh9ThePt08ejekJBNKxYEc0deuoaisAAWqWnwKns9Rev/Z6LowDRYm8ZBTnU3s0EjFloeV0Hd3LDELGtfTjlKtXIZ2qrQiHqJfnEUmFijVrhH4dPXwO9tt5yOEQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(7416014)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(261021135927099003)(56012099006)(261022075727099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(10067099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	5iLPV6YsB9vADZtJF1rpDMu7lvcjSSBnXxyOpnGPmu3t32iyJkQjYaaEiTR2BuMhI4W+w/xP6ocjOvroHbNk35UjHPkBbrw2oMD6wi+Q34KgghC9XjeOfijKN3fy/oO0H8+hr5kuMs0SqrPhio7CL5oC0BJLC7DvanPSS9u8bit5x0c12dfPwtzbnWC1rywQQpZX1GTXc6Vmtb9BYXlwqbw3UC7U32y3KJd9z7MeD+O45ZZxN2RgyQyTl9uHaWDLjowlENhNFP1gZ8rUmjVlIqaX61Pk2HLfaMuXuxAf8JOdSfLs4fmcohcSoGSyGeuKRwffxg9nEAFQEsPV7HMBbc/Z+JMIomULRVnLkVdQZ5plSqnyd6Ba2vZ7wSxlB31PH686C1Jlwwq1e5yCB9BCQxJO/DOqNJ3BYdfMIvSJW7A80LCHkjXxWjpW+wuBgxu9
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:58:44.0786
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ac927055-ff30-4952-2825-08df558f92df
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8413

On Tue, Dec 08, 2026 at 03:54:54PM -0800, Nicolin Chen wrote:
> On Tue, Dec 08, 2026 at 02:06:38PM -0400, Jason Gunthorpe wrote:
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
> > 
> > With that explanation your prior approach to just fully ignore it
> > (don't read it, don't set require_direct) looks better. When I looked
> > at the last version I was thinking we'd want to set the RMR back up on
> > the T=1 flow.. But I can't defend anyone doing that..
> 
> Ack. I can revert to v3's, with a better reasoning.

arm_smmu_rmr_install_bypass_ste() should probably be skipped too:

@@ -5704,6 +5726,10 @@ static void arm_smmu_rmr_install_bypass_ste(struct arm_smmu_device *smmu)
        struct list_head rmr_list;
        struct iommu_resv_region *e;

+       /* A confidential vIOMMU ignores RMRs, as they only apply to T=0 DMA */
+       if (is_realm_world())
+               return;
+
        INIT_LIST_HEAD(&rmr_list);
        iort_get_rmr_sids(dev_fwnode(smmu->dev), &rmr_list);

Nicolin
