Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539629;
	b=Mc3tn3wFG0WAlrrc2FpZDNpw/2m0OfisYN97oUbEC6S1YNuCpOaW7bV1ZWz21E2gdpDi
	 5nxaXVfvXHAVePB+rXwhN/AoVsZX4zZnfpfO8JUfUSjdLfEpaR6O2Nuu5IE4yPXc9V2eB
	 L0CedCmgxXCAugy8vE+M8M4tQ1boWlzEMtoOGiv1x0N/psxZHghxjMjStd5Ze+cW1oxep
	 uogNc8b2l0AAAAuLG9OLwR9Yjt8Ob+bEQM8u6+SK9p+qiDqNV9gFFp85qRpqFaNKBLSFJ
	 cn2yeU5CK0/Z4nbPORNxGVnQvutzFpRFSVz552KxKFdAk/f+QHEbAVbe5xmGsQg5VKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539629;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8vZ4HoeCc7bbZxYaFphtRIdONXjxvSaoBHsPevnkFqs=;
	b=sSsjWzyajXx5vVNoWlMPPzwx3FHqeHxDBWXlzrcUGQ/zcNZw+DmuoFbXuk0Lt62pqSK5
	 zimtIkObNgsPA8NCbXL1eiUUV6615uh4wZRe/UpsjoEGpIwxxlyHleNTBcNeghSzilGmQ
	 pLSvnq8A5xoauR9znHfFiBPnwdBRPVhtTZJ2832o4oWchz4+ciACtlfnXC2XZNxpvqEQx
	 JAAyUWoOw23KJA1GN/iyPFWc10bstqV3cS0Z3DkiFhyoTDvG32GB6sH0hDisj+kpfPaZr
	 0xXYKG03oU/uejCYlCnZOIQgry7qQmPcftap/5aatd5hDEhDXLgqdbPJSex27fN1Lyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="OtSv/0KJ";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F29F4606A323
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 20:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F29F4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=OtSv/0KJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 01FB5143D;
	Thu, 17 Dec 2026 12:33:44 -0800 (PST)
Received: from [10.57.33.50] (unknown [10.57.33.50])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D4C8B3F628;
	Thu, 17 Dec 2026 12:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797539626; bh=MvOEpc4ncYuqR8xPe5jPAMwuhVuwFHA+Dqe88SMucQM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=OtSv/0KJf2xADKXrJNKv4Sa42+tmB31jYM6JGV25AObaYPFaMHb1dzNCqOSjS32Mv
	 vxPSA/+RSZeMn0xak52jhuEb5SWxK04IDtEGuleq9vs+0hp8QsKXKzOLQTuJFxgVjC
	 1Cvq1DepZ1NFlREkxyAkhWUlWnqQ1XK+To5RdHLw=
Message-ID: <779b828d-c590-41ec-a78a-54ffede87d05@arm.com>
Date: Thu, 17 Dec 2026 20:33:41 +0000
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
Subject: Re: [PATCH 3/3] PCI/P2PDMA: Reject bus addresses beyond the client
 DMA mask
To: Bjorn Helgaas <helgaas@kernel.org>,
 Stuart Summers <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org, linux-pci@vger.kernel.org,
 iommu@lists.linux.dev, linux-block@vger.kernel.org, linux-mm@kvack.org,
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com,
 alan.previn.teres.alexis@intel.com, fei.yang@intel.com,
 anoop.c.vijay@intel.com, riana.tauro@intel.com, matthew.d.roper@intel.com,
 matthew.brost@intel.com, Leon Romanovsky <leonro@nvidia.com>,
 Logan Gunthorpe <logang@deltatee.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Lukas Wunner <lukas@wunner.de>, Marek Szyprowski <m.szyprowski@samsung.com>
References: <20261217184021.GA2764435@bhelgaas>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261217184021.GA2764435@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-17 6:40 pm, Bjorn Helgaas wrote:
> [+cc other P2PDMA and DMA mapping folks]

Thanks Bjorn.

> On Wed, Dec 16, 2026 at 09:58:40PM +0000, Stuart Summers wrote:
>> PCI_P2PDMA_MAP_BUS_ADDR mappings use the provider's bus address directly,
>> with no IOVA allocation or dma_capable() check. A client with a DMA mask
>> narrower than the provider's BAR bus address is handed an address it cannot
>> reach, and silently truncates it.
>>
>> Return DMA_MAPPING_ERROR if the client can't support the address width
>> requested.

The general principle seems sound, however I'm not sure what the current 
expectations are WRT whether devices with significant DMA limitations 
are expected to be supported for P2P at all...

[...]
>> diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
>> index 873de20a2247..942674d9c058 100644
>> --- a/include/linux/pci-p2pdma.h
>> +++ b/include/linux/pci-p2pdma.h
>> @@ -202,14 +202,29 @@ pci_p2pdma_state(struct pci_p2pdma_map_state *state, struct device *dev,
>>    * pci_p2pdma_bus_addr_map - Translate a physical address to a bus address
>>    *			     for a PCI_P2PDMA_MAP_BUS_ADDR transfer.
>>    * @provider:	P2P provider structure
>> + * @dev:	client device performing the DMA
>>    * @paddr:	physical address to map
>> + * @size:	length of the range
>>    *
>>    * Map a physically contiguous PCI_P2PDMA_MAP_BUS_ADDR transfer.
>> + *
>> + * Such a transfer bypasses IOVA allocation and DMA address translation, so
>> + * nothing else ensures that the provider's bus address fits within the
>> + * client's DMA mask.
>> + *
>> + * Return: the bus address, or %DMA_MAPPING_ERROR if @dev cannot reach it.
>>    */
>>   static inline dma_addr_t
>> -pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, phys_addr_t paddr)
>> +pci_p2pdma_bus_addr_map(struct p2pdma_provider *provider, struct device *dev,
>> +			phys_addr_t paddr, size_t size)
>>   {
>> -	return paddr + provider->bus_offset;
>> +	dma_addr_t addr = paddr + provider->bus_offset;
>> +
>> +	if (addr + size - 1 > min_not_zero(dma_get_mask(dev),
>> +					   dev->bus_dma_limit))

For PCI, bus_dma_limit almost always represents a constraint of how the 
host bridge is wired to the upstream system interconnect beyond; I don't 
believe PCI bridges are allowed to truncate addresses *within* a 
hierarchy so I wouldn't think it applies here.

Thanks,
Robin.

>> +		return DMA_MAPPING_ERROR;
>> +
>> +	return addr;
>>   }
>>   
>>   #endif /* _LINUX_PCI_P2P_H */
