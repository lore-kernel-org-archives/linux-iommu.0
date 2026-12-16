Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797458805;
	b=YvRUcxxhXVWSPb3E+PfM2t9HfO9dXIEEyo3MMBBYvA8rfxrvpyATXO+y10SL0zUUnFz/
	 t9r4HaG2rkV+ylT4Km9FhGRm/j6gDfOv9J/rMpyQcD0oDGUQDDMVDCcJ3AhHyglTmlAYC
	 1Z2Mcq3e3dK7nUoaZ2CWjEHrqDOmi5TeICyvzLZDQ8lGSFJCF6yDFkJ754FNSGVFtVZ98
	 j0cUK96z666YfRn9VksDXb/c4InlGwlnA4NDdSuBC70I0hpRAXsGjbL8zq4HiU5fPyZ7k
	 IxRKPbvnLa1u5BolxPAETF1lnxce8ydwxLZnwUEghD1A8DLN2ijWt9aQRrQX8ntvRGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458805;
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
	bh=Hhn8iFCtl5gNVKo1N4VrhDOH5Cye9mdfHm9iFXdp3c8=;
	b=a2wg8E8IY6ob0rCXEqPD+apzw3/yNTJaJ6U7Tf7Zh//zjWqTGlGAoCjee4tm8jbUZqZP
	 iKa8iSGs6ykr/xYTevIbwf0hwEeivE1hRV3vtO718huCJV81uU67nLdXIh9hk7PSuwWNN
	 EchDaSOwN4cVaPkBP4RYo/2s7UeJKryvKA/HLyWsGa1AQUlr42FpwvtkTNu/bvcPFGTq5
	 RsRWo35VndZUShszxSHQt7TOqZSCIm4daUK/IjBtk+nlNWupI0G8kSTCIjCX7ml3SiCpA
	 RpokRlzw/oYOOtC2/Uch+EMz9YePHldhz0wNzYwfKr1KloxY6X9nK4St6ro9oDTPH6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fG3kmXy5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.57
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011057.outbound.protection.outlook.com [52.101.57.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83229606A322;
	Wed, 16 Dec 2026 22:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83229606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fG3kmXy5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xg62lbGK1GZHtz1vEAXcrIjp+NSeTj/LvvRgr2GXrUK6XM5O98P1utQZdTTjMX8juFj7ZNUumM4JYrEwXKQmXVulr+j7bCeaDyTiAqV1daqGdAR+ndmXSIhNyMkLj3sNC4snSUtGltpSQLJSUxs4r5VOV5niBQ1l4lsyd4v/uM8LOOxv1E3KZI8+Asyi8RagAcFr+svkm+Vbr1d5YirIwZYOQ1lBG9/A63EB/sg2lvp0ItjzimlalMY3lmpW4hMvFC0DjAOYLrHhdyL1p3AKAfW6pPgJ/RW2Rb8n4258lMep9rcRMI7MgFiqnE3kkepKnKXnBzYUb+tUUruVxnjMGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hhn8iFCtl5gNVKo1N4VrhDOH5Cye9mdfHm9iFXdp3c8=;
 b=qrw+UMvSNpYLaDXvQ/8ItQ6FYOtaM0idHvu4R7OU6DaSenxKquTMecPo6J1Wq4JUHgK+744my2l2G1EchD822Ql5LcN3jP97XI+Nmj59+MAbNLSU5xR4pX85NgenhTPsgZ7banH0h96SyXiwHzA1hminL9lWVKbiHDZrd8t6qa4aJjxfG7S+jgYjIhPeZUczW6eDeIWJExapqCDamgWIMbqyJFUHcY/mPPnFNfdpakrXmFstzIjw1mt4WPImgi0gvEjAdJGmpnrpvBHxWaoopygwfX9n6T3ZLUuidIwCu0GCpGFg30K8pkUMakxsZVrEk6AmZzN8ZdnQQuZRR73odA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=google.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hhn8iFCtl5gNVKo1N4VrhDOH5Cye9mdfHm9iFXdp3c8=;
 b=fG3kmXy58tQYJ76u93JA7arFFoVPEQiFQcXddjsQR4XmsF3N6r1IJm4vuiQwM3URP9878r8AC3/M/8RKkUaDGg6Xpsj7kHnCs91AnFhlHZC4cCqZnv5THRPQDmplJwIW2WWGMqqHAU26BSkRzHL7HQUi9Y+SXinjRrq2LOyfYyYGrfPJNgub185K67sj9ujb2ROIqqnGlaH1fg19cwvmDDEn6o1yBh9+hSVVEconEe1STwOfx2gE9C+BMRVND4GobTnKRAzcayu/fcOHzAZMlyMbR/5i17hkTFO1ZdpcMtdA8+GnBfKVQqnZljKeosO0Bqwzh+vI5MIcovZjA3Gm3Q==
Received: from CYZPR17CA0022.namprd17.prod.outlook.com (2603:10b6:930:8c::6)
 by SN7PR12MB6669.namprd12.prod.outlook.com (2603:10b6:806:26f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 22:06:39 +0000
Received: from CY4PEPF000392DA.namprd03.prod.outlook.com
 (2603:10b6:930:8c:cafe::6) by CYZPR17CA0022.outlook.office365.com
 (2603:10b6:930:8c::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 22:06:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 CY4PEPF000392DA.mail.protection.outlook.com (10.167.247.120) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 22:06:38 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 14:06:08 -0800
Received: from rnnvmail202.nvidia.com (10.129.68.7) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 14:06:08 -0800
Received: from nvidia.com (10.127.8.11) by mail.nvidia.com (10.129.68.7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Wed, 16 Dec 2026 14:06:06 -0800
Date: Wed, 16 Dec 2026 14:06:04 -0800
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
Message-ID: <ayMLTHgvf+ujUe3h@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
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
In-Reply-To: <ayLpwmTtdOXym2V_@google.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY4PEPF000392DA:EE_|SN7PR12MB6669:EE_
X-MS-Office365-Filtering-Correlation-Id: d2ddf6d9-61f4-4b19-805b-08df5bc0dbab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|376014|7416014|1800799024|82310400026|18002099003|22082099003|10067099003|261026121527099003|261021135927099003|261009223027099003|261102123227099003|261021121427099003|261021123027099003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	QZUOjaorNN7niZtbk1loDUth5aTHQannt2s9Sh+NbN8pYBDBFMhHkeWvwcvekqSCb9E2uxWo3TxptyrmjeUrchXVAZ/G/Chb4xx6HcW8mc/dPEAQMfUxHCoVFkv1baBojxDCs9DVQUpHSikjSY6zd+kjRejd40xf8Gbwv2WBAw+lvM0j9Um4S3838OXhTkNWPL7Pf+ToybdxdMf296dADx9XF2YugO+bccysGh/vqumlgrVPF/Fu8U7RchiYtCo4ZVMApnwkDhb9p5seTXlmF0Ry8raURwRMc2AHxgdM+IagemVAbbJrhSOMlZi7XQ+iXahWG8Qo0ZlAFr2s+CP+Z4YGupAkmarOdYB3CFlarU12PlA0qoICQ/6RoiDd+dEh6lU4BkAyfA+KAqeLjgQLUKBdnGREt6O1OrysFalTr/+lxUcZvl0ZEJ51FJ0TndtLhljiIjNJjddHc4TN57C7QMmynmldjm18Oi6dMN7wW4BTqpE5CIQe0EZZjgaRDPG7VOAbD5f7MEd4CiPoqiDrQNoIKEkNq97FNu5BvSOSl4WLTphefHFBClljuTRGUu1kdiOjz8j2kWZgT9C+cKFLtBpQut0hcRPfgLLbziCK3SvxroSgGlSa0WwbHqvjz/uwCdTvxTm16Yvt8vanSpS8zc6hN/8jo8pX7aOl81iAqYBN50gCiK80OpXyh/xTz5Flrf1NuUWvRcF6Qr0zSBa41A==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(376014)(7416014)(1800799024)(82310400026)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021135927099003)(261009223027099003)(261102123227099003)(261021121427099003)(261021123027099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nkUYUEKGXDwplN0izi3cRcGtYI0VhriQApb+JyotopCdxae9oegkw0Ely512GJ/H3Z8uhPZLnGhvICKISHJpsaXLUHRt2oNJutGjm160TwFb4j0Q9Jv2S9qRhhnC/uIqTy/AcKrGNo/82njvUP3yZ34Pr3wnCmEpMX3sc7xUfv8PLUx4pfINDfuEUMtxkHwwCGQ0U21Sj4nZvoPGEX5TgVaT5DsLo6FmahmHdM/vOCxDK4hR9Gfrh3Rg2wIdLCw1ugOj3vtH98NZ0WoCIoMW/JUC8W+aoVPZxhBZfB/tLOb350lZ2vRoYqKAy4dwGjAw/J5dFaBMuYJB9wZd/yiJ8H+RlXhnUst93reADMBWU+IHxzJSQmGm6/LlOIOjt65qsgHqaNWOfJgZ2Hr5VWGB96N7R3h5QLIxi6gu/oBQRjN82a6AC3AQtQ6KyR/Lbxzc
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 22:06:38.6258
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d2ddf6d9-61f4-4b19-805b-08df5bc0dbab
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY4PEPF000392DA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB6669

On Wed, Dec 16, 2026 at 07:42:58PM +0000, Mostafa Saleh wrote:
> On Wed, Dec 16, 2026 at 10:43:30AM -0800, Nicolin Chen wrote:
> > On Wed, Dec 16, 2026 at 05:20:27PM +0000, Mostafa Saleh wrote:
> > > On Mon, Nov 30, 2026 at 11:33:58PM -0800, Nicolin Chen wrote:
> > > > @@ -5545,6 +5547,15 @@ static void tegra_cmdqv_dt_probe(struct device_node *smmu_node,
> > > >  	struct platform_device *pdev;
> > > >  	struct device_node *np;
> > > >  
> > > > +	/*
> > > > +	 * A realm can have a CMDQV. But neither the RMM spec nor the firmware
> > > > +	 * supports the CMDQV yet. So, a realm guest has no way to verify it via
> > > > +	 * the RMM yet. Thus, its MMIO space cannot be used. Realms only get the
> > > > +	 * standard SMMU for now.
> > > > +	 */
> > > > +	if (is_realm_world())
> > > > +		return;
> > > > +
> > > 
> > > This seems like the wrong place to have such checks. Shouldn't the RMM
> > > or the guest bootloader enforce that and not the driver code (i.e
> > > there is no handle for it and this function will return anyway in the
> > > next line?)
> > > 
> > > For example in pKVM, pvmfw will check the DTB to reject any silly
> > > configs from the untrusted host.
> > 
> > But CMDQV is not a "silly" config. The SMMU HW supports CMDQV in
> > both T=0 and T=1 world. Rejecting in the firmware would be wrong.
> > 
> 
> By silly I mean inconsistent, if the guest can see a cmdqv, it should
> be able to use it, otherwise it shouldn't be in the firmware tables.
> The device tree describes the virtual topology of the guest not the
> physical one, and then make the guest rely on some heuristics.

Kernel cannot control VMM, thus shouldn't assume VMM won't do that.

> > > I'd expect that CCA to have something similar or it can attest
> > > it from RSI?
> > 
> > That's the missing piece. RMM spec needs to define the RSI first.
> > We'll have our CCA team working on this. So, until the kernel can
> > attest via RSI, it has to avoid enabling the feature like this.
> 
> But that's more than just the cmdqv, if the device tree is not trusted,
> what happens if the VMM adds "arm,instdata-override", or add/remove
> "dma-coherent"... at some point it becomes hard to reason about the
> guest correctness.
> 
> I am also curious, is there any sort of validation done on the DT/ACPI
> (for virtual devices, GIC ...) in CCA?

RMM validates a given IPA window for a vSMMU. So, anything related
to the vSMMU, so long as it's within that window (e.g. IDR values),
can be validated by RMM. But CMDQV lives outside the window.

And note that, in ACPI world, SMMU is described by IORT that has no
trace of CMDQV at all. Instead, CMDQV is described by DSDT. And the
kernel probes CMDQV unconditionally (in acpi_smmu_iort_probe_model)
as there is no way to tell from the SMMU properties in IORT whether
CMDQV is supported or not.

Once RMM spec supports CMDQV, kernel can add RSI validation in the
CMDQV driver and drop that gate accordingly.

Thanks
Nicolin
