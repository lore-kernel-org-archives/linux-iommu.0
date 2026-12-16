Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797446663;
	b=DP537n/Dxh6gL7dFmm9Bi7ZkLyc+zxZ+GvWTyX0l8u3JgOoDlmObrd1YyoUt1uulQc1c
	 2Yf9p0mCqNe3ecS+RaWLb3a5nIL6NlR6LNCD0qUwwFz/mXh9jsiMVOOkUnuT9HJXgXVSk
	 aKM6+x3KGAwwg4qKikPGK91nAy4t2gi6o/UP/uQY3457u/UR8wCTjAcnFt14pE3MZ2BVm
	 lOFiD0fvZdHOU8sWhMcqNO01R1bXMIsbyW6YBQHL0yQpowOC7aToQ+MfFIFqoHmF+MVLk
	 LlOfl+NmyikVK+w06D0ngA9VMM7Aaax0BtpVI/bZ7QDxp557iU953GxwfaVEn6FOR7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446663;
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
	bh=u9E9TsMnNLrnGnwfI3WxWexb+C6DtfQMEmofQZbtru0=;
	b=ENYPhvLpczTTIPpcN8ed9fVMrY0kMbf+sjul1e1m9PJ1yFVhUuK+FQZPp9AetQaQ5Hqz
	 b/4lEfdn1aEQbeMkckN6JN2AC3y4ARF4POwbsgd4xrMfbjXaDFZxkwrlVkXJKBxgruxHD
	 se81Pa/jmCWukosKqTuUDbMjbKu/3BrxsphbeevnwfTqzhQvlpFRMsumZ0A8e1D4lMs/g
	 FBqTANmuQomqlPV4aau97+eOHf4EbeCh+n942xSfBjaItv2XksdDy2MM+kE0oNIv0ld5S
	 +ggwvjRyt6bsCRc798mTVOUnCdmZ9eua+GOmvW9tBVDvlOmX/LYgkB8SrqZdzP1ENFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="MRzn/WPV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.57
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011057.outbound.protection.outlook.com [52.101.52.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E0D606A327;
	Wed, 16 Dec 2026 18:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37E0D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MRzn/WPV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DCuTahm5wuIDB4VvcCRZCTSsRC9m7Vt7q+fWQQmEicrCStsi+VTLfuTRkuLSD8vo7dALs5X21JQa3el5L2bzAb4FHertiFH/eBIn46FNmmshN8fI+DvPj1OE6U3wHNGzDEkujQOQDTcK4X51eufuAvJDixKTcpH0CObjtvhcUQDn/N5h0yNFhcp0dXr0Rb54b5dgV3FG3qOHNMPnUxkKilNiarVS0oFDv31JYJJq5ZC9CVcmnpnfY9FcPDbN3IeMFuSD2sbNoMUStz2TbSddwFgIYdPXewbNllZy6xsWk8as7iM8XMmWUWSAma7IIeo+LadZ8FDqm9CncKtw67qNXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u9E9TsMnNLrnGnwfI3WxWexb+C6DtfQMEmofQZbtru0=;
 b=VgwngNLc8PHii+RhzM6o1ZOE4IaNDmfHYmZyngu7PNQkZmpa/jyMPPg5FBdKwm4hqIYFxzwjl/JmIRYcgTVtmckDmeZGgoNt/5YM/0mCLSV+SzaMpPckGNwLv4dDn9F4PqIdJqAcytcuozVchWv3CVGQ0/WWZW4ROJ2IIcoYLjoB3ciI35ftXzyzLRpqFHzeAqCCSrE8OlLgdkOx6ufMR5gTIKyvdAl17q6e9nUhZnpY2LFkMGpZ9w7VOgxCmms+ZvnxkbLM3WhBiRMSTE843kSMip/gvueXu39lEjXfXnrwFGtOcXQoI6Si8zyH2CUy2pR3N4WHx4XSiPoOI4DBMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.232) smtp.rcpttodomain=google.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u9E9TsMnNLrnGnwfI3WxWexb+C6DtfQMEmofQZbtru0=;
 b=MRzn/WPVAy+949iXABxr+TxYpC4mGVV/2yArPg7GpTNMsXyMa+n3EWRJutm3hCDVIbpKle3LXwbFfV1ESmGnKvlm30Pjfbot/oIpeb/3nkC+/wkVXMUGm7JR20ew46yF8fDjx7VygumLRGI33AS/n9CWhU7Aad0LpxXJ1dyRVdqzccjvm0GhEhEG7E3XnsfN3x7yKNmDaw0fLHEzWgoyAC8wi8metP1sye7vKUHwb+mUS5pbKajeDL6SLq9w6Wyx3GuNP4wgTSby7GyxQNzmM0OltqEGmPOwHk26YgIGdWboBqflhuqFGCJH/YXyCgblfZdZiex8fgysDPPUR0VUEg==
Received: from DM6PR07CA0121.namprd07.prod.outlook.com (2603:10b6:5:330::33)
 by SA5PPF5D41D38AD.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8cb) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 18:44:07 +0000
Received: from DS8PEPF000000DE.namprd05.prod.outlook.com
 (2603:10b6:5:330:cafe::12) by DM6PR07CA0121.outlook.office365.com
 (2603:10b6:5:330::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 18:44:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.232) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.232 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.232; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.232) by
 DS8PEPF000000DE.mail.protection.outlook.com (10.167.23.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 18:44:07 +0000
Received: from drhqmail201.nvidia.com (10.126.190.180) by mail.nvidia.com
 (10.127.129.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 10:43:35 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail201.nvidia.com (10.126.190.180) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:43:34 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.180)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Wed, 16 Dec 2026 10:43:32 -0800
Date: Wed, 16 Dec 2026 10:43:30 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Mostafa Saleh <smostafa@google.com>
CC: Jason Gunthorpe <jgg@nvidia.com>, <joro@8bytes.org>, Will Deacon
	<will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	<rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold
	<johan@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
	<aneesh.kumar@kernel.org>, Mark Rutland <mark.rutland@arm.com>, "Pranjal
 Shrivastava" <praan@google.com>, <linux-kernel@vger.kernel.org>,
	<iommu@lists.linux.dev>, <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	<shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <ayLb0nMus7Nw6dHx@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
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
In-Reply-To: <ayLIW_pfXCMyldTX@google.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS8PEPF000000DE:EE_|SA5PPF5D41D38AD:EE_
X-MS-Office365-Filtering-Correlation-Id: c540e20b-fe24-46aa-b3dc-08df5ba490c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|7416014|36860700016|1800799024|11063799006|4143699003|56012099006|22082099003|18002099003|261102123227099003|261021121427099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	u9c3h/+6TyWDmHokaEqzBrvi2ouUQjtIQXtHm5oBNJmZKaHgKylpK0luUZM4JY/2NK9VDciPeAWLkOBkOAR1pUOFasl0c3Pd/i4jVFVFVSs2WqpPZN6XgqkYmCPZmFW/5KNn3xniRGtlkMzTZmvqLoKs/wC3o60C/YTX+N5HMuta7jg3V8ubwBTN/KHp7Mz0DJ2VEzFrJuY5DM+Hlz9+XmuR2ITeuwIh+0vnuj0TiyCsdpM2YMI7jyVXO5pYYmmn86GaKC6uPlDFqiEn6TdzhoXjVfwgOA8KyCkJsVfS9l1yAgrdU0rAt6llQ5hGiBzFHg15fr7oXnB28uiUL0lZGKanWFO2G12/adxug4HUupPUoUbi6LxlwCljN6m57Itwwj2lImEqKK8L/S36c1ar/CMpe5FFfqir8W2mNxDQcUDjPFppGiIP2qoXGadO4wq+m+HyqUr8h6rJIBXAsM8apQnKPJLISMMINrsck6XcqwEIMw7lkF1kDCiNjSGj2IXqEVYrHoLxgWk6ChDbJwBIkJYa6FbMKUthE/bzrW/dh8sA310k2XpdMhX1NFOBGVoaEpZnBp7MizbNMLlEoTSZUdOGRknN7wXhPMsLTXW9LTKD2Vq7D6UfAXy0UL8kH92rGj+a2DoDotycub2wwHkJ84ODOjIYHnEbht9JY7gGAoZMbTWWe8jI0gmxWFAAyJqoUCdNfCL20P8rKxgZnQH2fA==
X-Forefront-Antispam-Report:
	CIP:216.228.118.232;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(7416014)(36860700016)(1800799024)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	DzAVFOJaMV+0XCJqDhssywVM9Ne/+gcgCaYQpd60ZUMASaRIpUmtamivQ3DqF+PrjhyaByQumOURsgYCZXkDThE2au+ndDNKKcVNZ91CjmGfrEx5ZhUPMGrGrVK5iuMktO+kNOdxbBIygsW7dfPAeYiWwGAiClja56QEDVHlV5iXu5bTU5F7KQDPzQ6QvuttRG2mw9FlYIAmEaavPLushGVe9BeGO2Tpr3WI/vKMl4E4jfb0cq8TE+5s8EUa9N5lLy9cD62mjfmzRlbqkiWbRSNKETMlAftmzNEZ9/1Uencsj/q+wCnoAIEIWmwn4BLF48M27qe2VWwcqX2zx9miJGU2onhQ6Z6bUO7KcCMCacPUg6tPjsdbZZC+LCA+E8dy7hAt0j7GzWiRSG908vAbE122kfWX04DVTooGQWuXf8HPO5CG0BsZZWjqb/+OYGKP
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:44:07.0436
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c540e20b-fe24-46aa-b3dc-08df5ba490c9
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.232];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000DE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF5D41D38AD

On Wed, Dec 16, 2026 at 05:20:27PM +0000, Mostafa Saleh wrote:
> On Mon, Nov 30, 2026 at 11:33:58PM -0800, Nicolin Chen wrote:
> > @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
> >  	struct platform_device *pdev;
> >  	struct device_node *np;
> >  
> > +	/*
> > +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> > +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> > +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> > +	 * standard SMMU for now.
> > +	 */
> > +	if (is_realm_world())
> > +		return;
> > +
> 
> This seems like the wrong place to have such checks. Shouldn't the RMM
> or the guest bootloader enforce that and not the driver code (i.e
> there is no handle for it and this function will return anyway in the
> next line?)
> 
> For example in pKVM, pvmfw will check the DTB to reject any silly
> configs from the untrusted host.

But CMDQV is not a "silly" config. The SMMU HW supports CMDQV in
both T=0 and T=1 world. Rejecting in the firmware would be wrong.

> I'd expect that CCA to have something similar or it can attest
> it from RSI?

That's the missing piece. RMM spec needs to define the RSI first.
We'll have our CCA team working on this. So, until the kernel can
attest via RSI, it has to avoid enabling the feature like this.

Nicolin
