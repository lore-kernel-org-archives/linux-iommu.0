Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027276;
	b=sU5wthShDDUiOvAERy65Di/N+N8ONzTDWMkKj0GN7e30ULn0l7f9j15GUc0S37L0tzaR
	 BDnqcEkYUYh5j59qr+7CKnqJFx878gnSjgQoQJZx9szlpvWrINcXrVWTmQ4QpqPf3IuQ4
	 kPLc5w+L0/SaLzcBZ26COaOSoJvLX7xx16KhMme5YeSdnIjU4NDFF+xTC5b7KWS4ytcVG
	 axMuKIxBW8eHjQ8A1h+X0ehty2ssiirLI/TqoEpOzOcoeiQ4SbtKJejTSJ8MhZ5VoSvhl
	 QppBaodCkfuWqCtVi8+s9khZUeCwmXA8VV3wTDUR7+lIh65wlO+BWm5sS70h8bfJ7aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027276;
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
	bh=cfjqnY72uSgels5KPntUwUv5Kv0r247xPN+gH6/C/Wk=;
	b=B6UGsD6zWybl9PpQ9NVc2dNud/640WRb7rGWKfmqsIR7Xm0YjZmJASLS2hBc+j/viS/V
	 Paqjvyjm5F661T18aZvIHxZUq76BlzpBL0p0BZ4PjM/hjQkTz/+lC/VsdBuMJc7+RPnKu
	 5Y9ymz3Mb2wgXpVqSc5RGFpCz5JXNPSLXRMPvHgyNmWQRyUVQEXY+lGdpCmo2DdsVFIw7
	 NnkbuKG2PxxpR2T7evrjqfVnXk/brqRp6kosfGnozVHNCuYulUBz5N6tgHxG/xj5yf7Ur
	 yiWr4XaiIeMg00U1Oe10eu9bVMs4QcPan4CaxCuCu9Rt7aux/iDWQMsEhpe89O0zEjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U1TBZOri;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.37
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012037.outbound.protection.outlook.com [40.107.209.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA41606A31D;
	Fri, 11 Dec 2026 22:14:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U1TBZOri
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vM3kUbnhE817uOVlZpjhKlMWb41W0PJ15DxpnCb5D/Zt6fMd5kRhzDQ3B4lRTh/oPsSwkCtp4xkefx9hkxF7t1OyHXUNy0mF4RRzdHcVykWCFPGZ2U9cE02bFrz30RxlDUVubSJjXZuOrPE6GEs1gv1wjQdD/S+hipniiTBBJHpK2X2phFmTIN8u0wna6r4ruHDJhoR1XZ1whMusVv5y3PxGwwTKrSzC4Awhm1Xzv2IbZ98XAYhpbuvIGYMwN5W6A3Tilz8o//qMMjard7osF7d2e2lj3r7fF2bWj2OsMlBAdtU+u6rkZcws9XPJ8rHG8xUUUVtnqoxwqcbmZWeN4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cfjqnY72uSgels5KPntUwUv5Kv0r247xPN+gH6/C/Wk=;
 b=Y9PisUUZUohZA1AwVQPFsK8rtt8K2sCA7TdPMMA/q2PY/NnwHSmvpTnO2VnTAlIf2ALW5KX0hdYKqrg0rKWxPtq88STkN+BmvgRhRKIH/283rKKb072gjVI3BeAW6tPrUM605VQeeB57l9Hk3YK/qemp6vnsto9qXe+cGbLnirsbd6WXM7lNAA5i9Mp0/2wTlIeztnQx1Ku4f8u/rk8+lfNNXxYFkbKLqeXPljwu8CDFL3A8YqAnnIwOpxv+W1+kQ7eWX3PhCKu3ns96KPkmxc3M7KAU2o8LdUUaGpFP7t4X3h3ul6DAF47Fo52whOShAhgcRExRQTjTuFAC1dh5LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cfjqnY72uSgels5KPntUwUv5Kv0r247xPN+gH6/C/Wk=;
 b=U1TBZOri/0Xdkp2yM/Y046Z62YC230pY7wl/zs+fHIWRwxJDsP/a6se3ibCCYWrpGTg+VkBVPTUnNhsqRbJmG+whukr47TB7GxlFp2IE7B31gTLE3Tb2NIk+2NQappXdZiOIWhSg5N+4q/mkZcLgu6vhVGqDfQkedUGCAZe4BKpe5mECwWeYIiDhY/vb9Vo4Yfylk6ScMe+cKgKdkcsxtzrPievZcNX3kB5xsne5N6C7oN19DUERpLJS1j0dHHJHfbiMDzUzyz5sLIdkxFjcpFgkAZnKiURwR0YakvwQxzHfw6AalHh1c4rJxrC1dtjxm5yZs7zYfW3oMCtwBjJSCQ==
Received: from DS7PR03CA0278.namprd03.prod.outlook.com (2603:10b6:5:3ad::13)
 by SA9PR12MB477655.namprd12.prod.outlook.com (2603:10b6:806:a5::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:14:30 +0000
Received: from CY4PEPF000392DA.namprd03.prod.outlook.com
 (2603:10b6:5:3ad:cafe::33) by DS7PR03CA0278.outlook.office365.com
 (2603:10b6:5:3ad::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 22:14:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CY4PEPF000392DA.mail.protection.outlook.com (10.167.247.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 22:14:30 +0000
Received: from rnnvmail205.nvidia.com (10.129.68.10) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 11 Dec
 2026 14:14:10 -0800
Received: from rnnvmail204.nvidia.com (10.129.68.6) by rnnvmail205.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 14:14:10 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 14:14:08 -0800
Date: Fri, 11 Dec 2026 14:14:06 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>
CC: Robin Murphy <robin.murphy@arm.com>, <joro@8bytes.org>, Will Deacon
	<will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, "Greg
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
Message-ID: <axx1rksrpuHf7Yg8@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
 <179675319894.947151.6138163221081549696.b4-review@b4>
 <13fb5b58-1945-4c4d-9b68-0dd6d048405e@arm.com>
 <20261211203448.GA3108195@nvidia.com>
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
In-Reply-To: <20261211203448.GA3108195@nvidia.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DA:EE_|SA9PR12MB477655:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f6f6566-34b6-40be-7805-08df57d42096
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|376014|23010399003|1800799024|36860700016|4143699003|11063799006|6133799003|261021123027099003|261021121427099003|261021135927099003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	NI5BvA2BOwDKBkRTlEiGpZ7lMbfLS76d+1lcgK6h2D3ntSOy2CDnrPEFv6kqb1iOwAnkYvmPn9mpWBMn377NGPxp+vDKeDo+/4VNb6Wbfx5/N+O68xRh05CJ+LsaqqU2evmz7I4O0rnKO33H8XH/86IYhsVOKzKNTu0y2TqGORCI1zNRi880flPlsVFgsw4/pMy8aoWkMsAKfhwUqJzTcIPtn7+srZgxo+TShLMDtlHeTucw//iMY7LyC6NgrGEZAVBhdEP5ScMl9BmY40V4y2CDVUCVWLg9dNRTlGUVAbu5hT//JM1+69yjvGC1LDkUZFgNbG+IoMnKSDGVmZSSa8banckxZVSP4SZmIeCv1LZKChZfkNT6ZfZGMpzhDYSSnE/Cw25QkUk/iDKWAixZh3q/soZlLOeSj8mER2Qixcfavq8NQkr3o03CB2jg7HIHP6Tnvlg91rMudaBvB3vNrNHsPfnnzmlrVsJSbbd3LnmOxbdXMaz+GP1B7+Sy5JfU7JjWj9MPN8dJJ6X80+KuNTk1e4YrMnnTQrnD+Ie9W6Z3W8hD7UslXgD0wBiZ5cgAa1ZaLzPYZcQ/zzwi/IePkQhYPOuqsH4p6a/KK3PlkvNbbq4/vh4YrhtkTv4Rv11DMGhZm8s1HSZMZXHRJFc2AYOLQOlYnoSDkSiUX8q14OLeIC28rD9xGU28++C+nCA1n+xXFeAeMUrTOWOSu0PWPA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(4143699003)(11063799006)(6133799003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Eno9Zc4nGXFpXFoRVTxb838cse/+KtsSF3kOkaqbpxLCEtPgBQusWNk3Rk8Z0dxwUqPpek19VqSj7FOVaYxI9ZeB0gd/6dqp8curljXrID6+xjijDNBZlN3Tc2bOC3WmY8VzwniVDOWUoe9EVfbZL9vVm4AabiXTU1VNwcqquqEp86Z/g4IrIU7zQ7zO6v6i5ktq8wOmHn90CYvBzVanT6zE9rToafjnFq3butckEgl9CZ9XB8NivDns7KfmK5gMhDWszMdNfN7IW/LWshKWqEaXOh+1vMEbRk9vYTVyFHJ3uysyyGT1KsC16lRF+7seilsJ5xIDOYZK7kkdLnspiUJuzf59f1PglKLgt+4+P7PC8J1E4hSlGX3uCoWG4l6jX/d0ErVF1fH9UP5vMkHkQ9LEv9flV9xp/OQlrEVeLfDPTE/XRaua7WEpI/HLQmFh
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:14:30.0345
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f6f6566-34b6-40be-7805-08df57d42096
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392DA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA9PR12MB477655

On Fri, Dec 11, 2026 at 04:34:48PM -0400, Jason Gunthorpe wrote:
> On Fri, Dec 11, 2026 at 08:00:16PM +0000, Robin Murphy wrote:
> > On 08/12/2026 6:06 pm, Jason Gunthorpe wrote:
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
> > 
> > At least in Arm CCA terms, I would go as far as loudly rejecting any RMRs
> > associated with a Realm SMMU at all as a firmware bug. 

In that case, maybe arm_smmu_rmr_install_bypass_ste() should error
out for T=1 vSMMU, instead of silently skipping?

> I would love that, unfortunately we still rely on RMR to setup the MSI
> mappings for the guest due to the unresolved issues over there..
> 
> Ah, but maybe we just shouldn't do that anymore?? If there is no T=0
> vIOMMU then we don't need the RMR!
> 
> Nicolin what do you think about that from a qemu side?

I gave it a try. QEMU uses a separate model/driver for a T=1 vSMMU.
It can just skip the RMR in IORT, while a regular T=0 vSMMU should
still expose one.

> Though I heard rumors we might see T=1 MSI down the road, so we'd have
> to really fix the MSI troubles before we get there.

We have some shared interest with riscv, as you might remember:
https://lore.kernel.org/linux-iommu/atoeGhJkcgy2G1tO@orel/

It'd be nice that we should push it forward eventually.

Thanks
Nicolin
