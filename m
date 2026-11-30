Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037518;
	b=VAGe2O1y9VPh1p8rg4mH2B9633SBynKIA6xDtZBSbyyke57D4wI+bkOPzwJAnWFz0GsV
	 1tPc8gfIVq43ASMafjSseOsGwc8LJe1PyxASRnjEWKNCUmGstyb2aTczbR0XIChdOjiVq
	 6OpDFL29FpN6p5cYfs1EzGDxbEkOo7xJ2M225hIeYPo2GWLHY3xiUsvTX8szDxRpf5Ked
	 WpVtsgayGiOXboyW+usEBUJiEg4tPf8xwKRWx3nCWW3aJC03ShXJFcBNpQuJSHPz3XBUs
	 2ExVdntieLBKSKId6ac55idHEFSs2wvP7sw+kXd2nmOMhdU9Wla7v18BsoJ0KBVs2hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037518;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SKenraa3wLivpOOXZB6Jlbfe19dP2chpGauWn57RDPo=;
	b=xxlYby+pt48Nk4sKbUhDAUZQSzG7sPrPOol1sEiwpcplNOB/tDUuF1xY32A230EVZqMY
	 VCe6a5UZ2kKVpURn12FNldC3rIWQNviWQgl1v04uyxiDSCA40uUxA8oofqlRCzTrsdTQ8
	 m5SUWb8ZywXsQ/WJbjTAJNoBvT3nh+97M5B6dXoUV8HMZC/Nf6VvDEUAdX2uuQzr3IN8X
	 XIRfX5wygZttY6xqnmkQ4esJsYboCys3ZCTILRpCbxMoDPbEu9EX+Ct5heWlQWuoamkiK
	 eIzmTy2yxHcCR/Z9IMCGFWwiqqtBFsjtaG5Y/nYo6X4chqHHNmWQctNGfmcPTE+C48g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kiY6uA5y;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFC98606A320
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 11:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFC98606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kiY6uA5y
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5E81C1570;
	Mon, 30 Nov 2026 03:18:34 -0800 (PST)
Received: from [10.57.72.109] (unknown [10.57.72.109])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9593B3F86F;
	Mon, 30 Nov 2026 03:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796037517; bh=cZh6xxMHCS5lUD7l0TmiuCkUmPDV7jNiWrfxwulL8wI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=kiY6uA5yiuHwHl9lMsz1iVuEKEgI+wjJngsEQZaKFoUOKlxZ3bhB4ps9V2xdER9PP
	 AJczvi3twZJxLVzi56AFSAsJCrfonsNRAelYbAbRsKx0Qe01/H8xFZcQVx8po7Fws/
	 zHJRFWfk9P+JNidOVbeclom5Z0BroI4gsf8dZVwU=
Message-ID: <300b1db6-ff8a-4033-ad19-31b0e249059b@arm.com>
Date: Mon, 30 Nov 2026 11:18:28 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG?] PCI: dwc: iMSI-RX target address appears unreserved in
 endpoint IOMMU IOVA domains
To: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
 Manivannan Sadhasivam <mani@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>
Cc: linux-pci@vger.kernel.org, iommu@lists.linux.dev
References: <179594957382.39737.12984183923146564234@gmail.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <179594957382.39737.12984183923146564234@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-11-29 10:52 am, Felipe Infante de Castro wrote:
> Hi all,
> 
> During a source audit of DesignWare PCIe host MSI handling on Linux
> v7.3.6 (drivers/pci/controller/dwc/pcie-designware-host.c and
> drivers/iommu/dma-iommu.c), we found a potential IOVA/MSI address
> collision when a DWC host uses its integrated MSI receiver (iMSI-RX)
> with downstream PCI endpoints behind a translating IOMMU.
> 
> No hardware collision has been observed yet (our test platform currently
> boots at EL1 without an external PCIe IOMMU), so this is a source-audit
> report seeking confirmation and guidance on the right fix.

Yes, we don't support MSI doorbells being upstream of IOMMU translation. 
It's not a hardware topology that makes much sense in general, as it 
significantly breaks isolation and any hope of safe interrupt 
virtualisation. For Arm-based systems, any BSA-compliant system must 
implement a GIC ITS if it wants to support PCIe MSIs, so we'd usually 
expect that to be used instead of the integrated widget.

Thanks,
Robin.

> 
> Summary of the issue:
> 
> When pp->use_imsi_rx is true (no msi-map, msi-parent, or custom
> ops->msi_init), dw_pcie_msi_host_init() chooses a PCI-visible MSI target
> address pp->msi_data and programs it into PCIE_MSI_ADDR_LO/HI:
> 
>    1. 32-bit cfg0_base branch (pcie-designware-host.c:370-373):
>       pp->msi_data = pp->cfg0_base (from platform reg "config", not from
>       host-bridge ranges).
>    2. Above-4-GiB cfg0_base branch (pcie-designware-host.c:375-390):
>       dmam_alloc_coherent(dev, sizeof(u64), &pp->msi_data, GFP_KERNEL),
>       trying a 32-bit coherent mask first.
> 
> Per the DesignWare PCIe databook note in dw_pcie_msi_host_init()
> (r6.21a s3.10.2.3), any incoming PCIe Memory Write TLP targeting
> MSI_CTRL_ADDR is terminated internally by the iMSI-RX module and never
> reaches the AXI bus / IOMMU.
> 
> When a downstream PCI endpoint attaches to a translating IOMMU domain
> (IOMMU_DOMAIN_DMA / IOMMU_DOMAIN_DMA_FQ), iommu_dma_init_domain() calls
> iova_reserve_iommu_regions() (drivers/iommu/dma-iommu.c:553-583):
> 
>    - iova_reserve_pci_windows() reserves only host-bridge IORESOURCE_MEM
>      windows (from ranges) and gaps outside bridge->dma_ranges. Neither
>      pp->cfg0_base nor a dmam_alloc_coherent() address lies in
>      bridge->windows.
>    - Neither pcie-designware-host.c, arm_smmu_get_resv_regions(), nor
>      viommu_get_resv_regions() registers an IOMMU_RESV_RESERVED region
>      for pp->msi_data.
>    - Under iommu_dma_alloc_iova(), PCI devices with pci_32bit_workaround
>      allocate top-down from 0xffff_ffff first, even with a 64-bit DMA
>      mask.
> 
> On a concrete layout we examined (Snapdragon X Elite USB4 tunnelled PCIe
> root pcie@1c28000 with "config" at 0x4_0010_0000 and ranges at
> [0x4000_0000, 0x4fff_ffff] and [0x4_1000_0000, 0x4_ffff_ffff]),
> dmam_alloc_coherent() on the controller platform device (no iommus
> property of its own, no dma-ranges) allocates a 32-bit RAM address in
> [0x8080_0000, 0xffff_ffff] -- squarely inside the unreserved
> [0x5000_0000, 0xffff_ffff] top-down 32-bit IOVA pool handed to
> downstream endpoints. Any endpoint DMA write to that IOVA risks being
> swallowed by iMSI-RX as a spurious MSI instead of reaching the SMMU.
> 
> Candidate fix direction:
> 
> Record the active PCI-visible MSI target (pp->msi_data) on struct
> pci_host_bridge when pp->use_imsi_rx is enabled in
> dw_pcie_msi_host_init(), and expose a PAGE_SIZE-aligned
> IOMMU_RESV_RESERVED region for it in iommu_dma_get_resv_regions()
> (drivers/iommu/dma-iommu.c:462). That would cover cold discovery,
> hot-add, rebind, both 32-bit cfg0_base and coherent-allocation paths,
> and all IOMMU drivers using iommu_dma_get_resv_regions() (arm-smmu-v3,
> virtio-iommu, etc.), while surfacing the reservation in
> /sys/kernel/iommu_groups/*/reserved_regions.
> 
> Full audit notes:
> https://github.com/fidecastro/surface-laptop-7-15in-facts/blob/main/upstream-reports/linux-pci-dwc-imsi-rx-iova.md
> 
> Does this look like a real gap in DWC iMSI-RX + dma-iommu, and would a
> patch along the pci_host_bridge + iommu_dma_get_resv_regions() lines be
> the right direction?
> 
> Best regards,
> Felipe Infante de Castro
> 
> Signed-off-by: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>

