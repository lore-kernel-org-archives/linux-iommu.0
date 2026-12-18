Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621742;
	b=dBmnb1czMwzXF/rMfxY5+oa0T1zUompbcl437O2TU4rrUFnKUFdezEkvnjO2bMJ7wwj8
	 dfu0jbFj2jmgkO42voXEwZPsxHGCbvSjsb28MWq9Xtq9gwiy9+oRbttCn4H2Y6dkkb3KU
	 0OR1MztfLRCUCd7uCB/rDZ7pY7srZ4prV7eZB/B6HXUSpV9FXX4LrEdfhUI2O7JUa4wW7
	 345d8JaU8pHqdsRXyA8fopJfzQFuApTHg3ztYvr/7ESxcGnYj78NR06BR02P7r5zMGFg+
	 MX1J0IfkI8J/ktEpEAhDbc8KJFZVGJVYm+qMX9u5cIjid0c7VfCyBvmi/T3CUC1fHmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621742;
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
	bh=r2PblLbJx3Ret5AcrBMHIDx5nK6pGIWbiZdf5hZHrWE=;
	b=XioqBG5+wVkUg+jPiDhsGSXfeH1R14gsW+Ib3PQxbIj2OO/qImK3nqHv7SwctY73Np7L
	 vls8R+kv1gqwR8b6piUDwvzc1VIkJCURE9hvXSHv/ET+Vu5mAr5yedxaf0pHKJEpboL1l
	 CpJG47ZPUkzUOtO1mXJWQVo1UoHqv1r9pk3wtQw4DBv0ae71PTymM94VrctX8Pqz86WyS
	 3WmoJegVrJl4+oNfD0Ij2FCiO+JOhK+5mLOMsFQJ/5eJYetu1SNWBk1d7CrIfi8bKrCua
	 V8EIZQgEurwpdDlRkK8UpEJ4PQY2k792ZGpVeDAvakSxtx7qrOZFFIyZbOHNr2jxxUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q4t0rP75;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.9
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011009.outbound.protection.outlook.com [40.93.194.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13B86076999;
	Fri, 18 Dec 2026 19:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13B86076999
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q4t0rP75
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=brOr9e70iuYV6mC2iuoseW+veTZQ3zBqGdOK3+HUPekiIF/2maYVph1pIEd2PahLZ3etRJhLBCaXolAY9F76xW7iIFhVn3EIOE7tVxC9IFyFMIG3oDkzsiq6yD2dJoVOTKQ/e4R2akUwiFx6BYNCcvCQrPFVT6+xQEAcdlrtZGTprAh+fLV99qbYo2lU+x05IXaKQZAM8rLaqaQWqyRuWUD5+Zw7dkApCNvCTxL/t8XSs2cxuDfiVuvPvCuYeHXr/XiInSvYTQJWb+sdcQ9aL+3eosDLFq/HxWk3RN9oNTp7pTsWxHBZTAnu2ryjJX35lhUyHU8ckAVeH7IjV9N13g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r2PblLbJx3Ret5AcrBMHIDx5nK6pGIWbiZdf5hZHrWE=;
 b=dIrFPkT3Yi27adg+7/3sGMi7zaBTC1Oaxm50WGcoFn+nMQdlp/pl6D1ga+C+FUGj+MdfwoKuNQX2PFo+AMJraLOPQCavat0sh2HPPnVmv8Pn3KlA/BEuJORXkNbrJEe1XdWdOC6PSlnZ9n6UzHeyLaMPI1H4II+3WCfDutkOAcUnjk4FWGFyN46mpve28EnhThohUgJYhzRVVPhu9Vthz2aVRNbmQ99MhSCccBeNfGsmdC3L4zCNv8k3bd1JgHkltXVEQe7PMLNwv0WuQw2Gpk778/0jKtXxFuEF5HRWb7qkIHrHuO3xU3WRdw6BIVYbgkipWEIp6vSHySTaMBVdVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=google.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r2PblLbJx3Ret5AcrBMHIDx5nK6pGIWbiZdf5hZHrWE=;
 b=q4t0rP75JhBeZNtuQ4YbtcmhoqC7uYjpuGcj4dqZX7gHfO+ZZdjwAE0uYkYCzyN+W7hca5N89WBli2UuSDf4ySsh6V9+4M39iWQ6kifbgRlwUnUaQCyP89T5cljEW5+d+S+FHdrWZLkrGFV43IAq3vkkFMmQFMA2qGAhNDmL+9Hu8+qz7dUMztsvpOcRiHCXWbPBVMcVZJG57KjiCx7hFZRReWkIZ/e62+6q08/SCYKuKqhVjNCrCzdu6IkGZ5W9sIM+a+XeBrbYTPrRCpHv5VAF+0boohTZSJYfiGvk+mM7jgWE1idWa9vtoj9T+n8d5vcQgTNZvUg9kQQ4aeDsbA==
Received: from CH0PR03CA0085.namprd03.prod.outlook.com (2603:10b6:610:cc::30)
 by DM4PR12MB7550.namprd12.prod.outlook.com (2603:10b6:8:10e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 19:22:06 +0000
Received: from BL2PEPF000352CD.namprd02.prod.outlook.com
 (2603:10b6:610:cc:cafe::90) by CH0PR03CA0085.outlook.office365.com
 (2603:10b6:610:cc::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 19:22:04 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 BL2PEPF000352CD.mail.protection.outlook.com (10.167.249.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Fri, 18 Dec 2026 19:22:04 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 11:21:37 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Fri, 18 Dec
 2026 11:21:36 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Fri, 18 Dec 2026 11:21:34 -0800
Date: Fri, 18 Dec 2026 11:21:34 -0800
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
Message-ID: <ayWHvh9oLEcfSAv+@nvidia.com>
References: <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
 <ayPIwqfWpLVZYClX@google.com>
 <ayQbBpmBdgxUoymV@nvidia.com>
 <ayQyZGV5zezIJVAy@google.com>
 <ayRACzgxSzcBSYUi@nvidia.com>
 <ayUFX1F4groYVl2k@google.com>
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
In-Reply-To: <ayUFX1F4groYVl2k@google.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CD:EE_|DM4PR12MB7550:EE_
X-MS-Office365-Filtering-Correlation-Id: 7eab3812-727d-4f98-81d2-08df5d3c3317
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|36860700016|82310400026|18002099003|22082099003|261028144727099003|10067099003|261022075727099003|261021135927099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|6133799003|4143699003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	QAXKkx+R0mmg5Nir94qo+Yo2g/vz4UOhPEs4Cxllim+P9ZCf7Sin2mpSHHzxRBgTg8X4UdzlfRRCDc/cfXaPkPa+V2Vn2TO/rSzCXF+6zlThl9CWTSzFiNYqvzVU0j+4HUdgGJZooJQdiOHb4wIMpz/Ag8/riM8zoTT7n24WLg2ed0imvDCQkhK+j+JIWFuhC6ywqymfnANSiQ8z6ypooDdmgiJqzJ0SELoIUHztnk+QEoeiSzoynkkZR3uhlRv6BtgdrSgHbhRf3lqkKHlsuJDhKc40EB1gQRBSR1cRtrm7NbjZLj6B8gPqMFa3RI7Y8phEIzCxZ4PH0be3EPzERnoieHu95nh/XQmE1TqGDF0bwvlxa2hfIYg7Djy7syw1X8sHdnnVh8+jehHLMyRb18yWisGzxJxo9zBTvtzdqO8jDTTk9uaUUDl9ue2UFRsHvKiH0KtPU+5rse2uBA34avbD3qAaDsO/8JEqszdimiNMR7ztE4nzckArMwWw+mC5QH5peow/WUQeTGlI32CeMe6iJPTnYlOQeEs1lc+iugTL9aDUHK6zkQWQMQNQItWs9LcPiJV2unYfv6boiPleBDdLbQzN/vZu5r+RPdb6nWTfzeAtfPYpzphClCkdltpOr29JskYuskkihpEKTMs+lh7IF5Mw61sTGQwejaCEeDunp3Y+LmTRQxwjmSFl3z8xDKQPRpQ177XPMY7wftAvjA==
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(36860700016)(82310400026)(18002099003)(22082099003)(261028144727099003)(10067099003)(261022075727099003)(261021135927099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(6133799003)(4143699003)(56012099006)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	hkGhAtYKBaR5YX6s9yyd/1gXMtaTUv7AQZZEsmbysq5fHydmJ6NgJvZ1Xt69eNugNayow4KY1pOxtD696QIB8NVz9FD9YeSnw2j/Ds9hj7OSNURjTSwLKetdpddPwzmcYYI5mSdEHCJgUawAsfmm+57Uaas7JXDfZ642ENluhNg5h4HFrYOIG1DQfe4aVfdCIRMvksrv9JeP2pEJo6P8gQfEB1b6BZ8EwdFCVgV1CCThWIqkLxOwrn39EIqhNMYuC0feCJUDemH6PS9hboMP0zOLLrrquLvEd8r/DCjF1AbGmwi4oRfzQK8SHwIjZzzShYKgosbwF1zJfKYBNKaqCNDfGq7WUjMqoqeBxqTp8nPbPua3X909HWSaqO0ODCdVvBOYEIynxEaEpDzNARX5HfnIH06Qcf6yh52Vp9WDILqn7bHxwCB32tkIc8ad5LG/
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:22:04.4506
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7eab3812-727d-4f98-81d2-08df5d3c3317
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CD.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7550

On Fri, Dec 18, 2026 at 10:05:19AM +0000, Mostafa Saleh wrote:
> On Thu, Dec 17, 2026 at 12:03:23PM -0800, Nicolin Chen wrote:
> > On Thu, Dec 17, 2026 at 07:05:08PM +0000, Mostafa Saleh wrote:
> > > On Thu, Dec 17, 2026 at 09:25:26AM -0800, Nicolin Chen wrote:
> > > > But one can argue that FW (e.g. DTB) is supposed to describe the
> > > > HW accurately, as it's not a "config" to turn on and off certain
> > > > features. And the realm SMMU on NVIDIA chip does support CMDQV.
> > > > So, such a FW describing CMDQV is accurate.
> > > 
> > > No, this is not about config vs HW, this is virtualization. The
> > > hypervisor provides a virtual platform (with device passthrough in
> > > some cases) and the HW description presented must match it, that
> > > includes IPA, virtual SID, GSIs and interrupt controller, supported
> > > features, CPU topology, etc... and many of those have nothing to do
> > > with the real HW.
> > 
> > Again. The "HW description" is written by VMM. Neither kernel nor
> > RMM could control. Letting it probe in the guest kernel does not
> > sound safe per CC standard. So, kernel must do something about it.
> 
> We both agree that the VMM is not trusted, my argument is that this is
> not the kernel's problem and the CoCo environment should ensure the
> guest gets a correct view of the virtual topology, for example in pKVM
> the guest bootloader (pvmfw) does that, it santizes the device tree
> before booting the guest, and any kind of attestation is also done
> there and not in Linux drivers.

But RMM does not have something like pvmfw. It is kernel's job to
validate each description against the RMM through RSI, by its IPA
range.

And, CMDQV doesn't have an RSI yet for validation. If kernel does
not reject that: nothing would validate it; kernel would trust it
and probe the emulated CMDQV; it would live in the T=0 space; and
kernel would issue commands to the VCMDQs that cannot invalidate
T=1 cache. Is this safe?

> Linux is not written in a way (and it can't be) to defend against a
> malicious device tree/ACPI table, who knows what kind of bizarre
> configuration the VMM can create or lead to probing of other features
> or devices opening up a massive attack surface in the guest.

I think this point contradicts Robin's remarks on RMR rejection.

The RMR rejection is the kernel refusing a firmware table, based
on is_realm_world() and on what the RMM allows. No RSI validates
an RMR either. The CMDQV rejection works the same way. The only
difference is that an RMR is always a bug, while a CMDQV is only
unsupported until an RSI exists for it.

And an ACPI/DSDT table describing CMDQV isn't really malicious..

Let's say a future kernel would support CMDQV in realm correctly
after its RSI gets released in the RMM spec. A future QEMU would
support CMDQV and create the DSDT table accordingly. What if the
future QEMU runs the old kernel where RSI isn't ready?

> > > For example, KVM hides many CPU features from the VM, or vfio-pci
> > > will trap and emulate the config space (vfio_pci_config.c) for the
> > > guest and it hides many capabilities (/* not yet */) as PASID, instead
> > > of the guest figuring out it is being virtualized and ignoring it
> > > from the PCI driver code.
> > 
> > Both of the examples hide a feature in the device's own registers,
> > not in a firmware table. On the other hand, CMDQV isn't detectable
> > via any VSMMU register.
> > 
> 
> This is not about the mechanism, there are not many upstream examples
> for the device tree due to the weak support for VFIO-platform. But the
> same argument holds: The guest sees the virtual topology and not the
> physical one.
> 
> Checks as is_realm_world() and arm_smccc_hypervisor_has_uuid() shouldn't
> be abused by the guest drivers but this up to Will and Robin decide.

If you concern is about abusing the is_realm_world() check, I'll
group all realm specific validations together in the realm probe
function running validating RSI/RMR/CMDQV. Then, we would have a
single is_realm_world().

Thanks
Nicolin
