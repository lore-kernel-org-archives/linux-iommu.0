Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113454;
	b=mXXgI9Zka+IcF3CpZwlCJYNx/cSH8gWUIunyxjtmIlkvnUluS9/gkbbPRyuYmh3ymBzm
	 q7mTS/NExFrZrtlZn/Hi6/mUAjjweDgQRGSM/SssidzoWwai7HOF8gJ2D8RsnsOHNl4yY
	 b8DwqD7hjnM/zsJvHlVOOhl0GmKmTSEBUxiiSFY9dSVvcTmun1SH//MZNiUk4wfhFFnA6
	 xgvANdOAN3OMhgIOAe1/0VzRrDJlDNzDgcf5ctZJduvSNP5AmaLTO9Z7jB9V39DGdq0p8
	 Pibt/zeAwVSfYdxsy/FZ6Fzy7V+FKwdhSN6g87BSVswpo86cB6Z65eTip4IaXHT2ssg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113454;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=d2Stx4QwiHCtrFirJ6yP404MF4yh/SU7nSNdA+mF+NE=;
	b=HmUaXPGjiYw+yzUDMaVDmAZVQi9PueI+dOIhUZ/y0NHvFPxQ1qHQu1IP7gbPKL4Bdtuy
	 E7F6qVjOSA2GbaSC/qGNMQnBrA/DGkgh/gC/p6zzJ1h9Jjr9ntN2LZo0BL5nEVk1rzoo4
	 rhfNM3Jx0AxDQH0HOL0Us/Ke8wvvLu29lw2u4FEnF+WOzhaQc98l3DZq2gSR97reSsL1t
	 3iNDFXjwOoye+lzgUFkOMFQEVU1IDOhLTKE931jwYC5JaTXg7JdW4lpa0TzYGxo0g0inq
	 /KHsXX3XVieOgJyNkkhKVroT0zK1xjCZ6EARuRuTD3rbnSY+23KnRG8Qsn1NluvsgoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b="N6zADT/a";
	arc=none smtp.remote-ip=103.209.128.202
Received: from mail-m128202.netease.com (mail-m128202.netease.com [103.209.128.202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201A6606A31A
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 08:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=N6zADT/a
Received: from [172.16.12.48] (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56a6dd742;
	Tue, 1 Dec 2026 16:24:02 +0800 (GMT+08:00)
Message-ID: <c361cb4b-a0ac-487c-8443-9c43b8247528@rock-chips.com>
Date: Tue, 1 Dec 2026 16:23:57 +0800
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
Cc: shawn.lin@rock-chips.com, linux-pci@vger.kernel.org, iommu@lists.linux.dev
Subject: Re: [BUG?] PCI: dwc: iMSI-RX target address appears unreserved in
 endpoint IOMMU IOVA domains
To: Robin Murphy <robin.murphy@arm.com>,
 Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
 Manivannan Sadhasivam <mani@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>
References: <179594957382.39737.12984183923146564234@gmail.com>
 <300b1db6-ff8a-4033-ad19-31b0e249059b@arm.com>
From: Shawn Lin <shawn.lin@rock-chips.com>
In-Reply-To: <300b1db6-ff8a-4033-ad19-31b0e249059b@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa230b425a803a4kunm095b99a7100e71e
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZGRhJSVYZTU9CHRhDH0
	tOQkhWFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQkxVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=N6zADT/aGWnGKnvbCXsE5NtXlyeEctZjtyVxj8xbiHmR1rcdtZU9PNhMY7sWYNgMH/EjKSLqsyEP2EES/gFKRVAscopkGWtSTp8r+hmwDNuxzRONP7Qa36ujHe9HkKs4RoO7NSj7itOIlEBqeJCeJTiWh+hXBeqJlmIRMxra67o=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=d2Stx4QwiHCtrFirJ6yP404MF4yh/SU7nSNdA+mF+NE=;
	h=date:mime-version:subject:message-id:from;

在 2026/11/30 星期一 19:18, Robin Murphy 写道:
> On 2026-11-29 10:52 am, Felipe Infante de Castro wrote:
>> Hi all,
>>
>> During a source audit of DesignWare PCIe host MSI handling on Linux
>> v7.3.6 (drivers/pci/controller/dwc/pcie-designware-host.c and
>> drivers/iommu/dma-iommu.c), we found a potential IOVA/MSI address
>> collision when a DWC host uses its integrated MSI receiver (iMSI-RX)
>> with downstream PCI endpoints behind a translating IOMMU.
>>
>> No hardware collision has been observed yet (our test platform currently
>> boots at EL1 without an external PCIe IOMMU), so this is a source-audit
>> report seeking confirmation and guidance on the right fix.
> 
> Yes, we don't support MSI doorbells being upstream of IOMMU translation. 
> It's not a hardware topology that makes much sense in general, as it 
> significantly breaks isolation and any hope of safe interrupt 
> virtualisation. For Arm-based systems, any BSA-compliant system must 
> implement a GIC ITS if it wants to support PCIe MSIs, so we'd usually 
> expect that to be used instead of the integrated widget.
> 

+1. The intergrated widget, iMSI-RX block, has exposed several problems
on Rockchip platforms, for instance, a race between data writeback and
interrupt delivery can lead to reads of stale data, this is something
the ITS ACE5-Lite bypass switch module was meant to help with.


>>
>> When pp->use_imsi_rx is true (no msi-map, msi-parent, or custom

...

>> On a concrete layout we examined (Snapdragon X Elite USB4 tunnelled PCIe
>> root pcie@1c28000 with "config" at 0x4_0010_0000 and ranges at
>> [0x4000_0000, 0x4fff_ffff] and [0x4_1000_0000, 0x4_ffff_ffff]),
>> dmam_alloc_coherent() on the controller platform device (no iommus
>> property of its own, no dma-ranges) allocates a 32-bit RAM address in
>> [0x8080_0000, 0xffff_ffff] -- squarely inside the unreserved
>> [0x5000_0000, 0xffff_ffff] top-down 32-bit IOVA pool handed to
>> downstream endpoints. Any endpoint DMA write to that IOVA risks being
>> swallowed by iMSI-RX as a spurious MSI instead of reaching the SMMU.
>>

Sure, it's a bug in this case. The following approach sounds reasonable 
to me.

>> Candidate fix direction:
>>
>> Record the active PCI-visible MSI target (pp->msi_data) on struct
>> pci_host_bridge when pp->use_imsi_rx is enabled in
>> dw_pcie_msi_host_init(), and expose a PAGE_SIZE-aligned
>> IOMMU_RESV_RESERVED region for it in iommu_dma_get_resv_regions()
>> (drivers/iommu/dma-iommu.c:462). That would cover cold discovery,
>> hot-add, rebind, both 32-bit cfg0_base and coherent-allocation paths,
>> and all IOMMU drivers using iommu_dma_get_resv_regions() (arm-smmu-v3,
>> virtio-iommu, etc.), while surfacing the reservation in
>> /sys/kernel/iommu_groups/*/reserved_regions.
>>
>> Full audit notes:
>> https://github.com/fidecastro/surface-laptop-7-15in-facts/blob/main/ 
>> upstream-reports/linux-pci-dwc-imsi-rx-iova.md
>>
>> Does this look like a real gap in DWC iMSI-RX + dma-iommu, and would a
>> patch along the pci_host_bridge + iommu_dma_get_resv_regions() lines be
>> the right direction?
>>
>> Best regards,
>> Felipe Infante de Castro
>>
>> Signed-off-by: Felipe Infante de Castro 
>> <felipe.infante.de.castro@gmail.com>
> 
> 
> 

