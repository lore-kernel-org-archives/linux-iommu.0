Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315895;
	b=Mt8NYIwZmEg9dEgOzdlQXxLczPD6GvRGRJktOq9DzhcU3EAKZsc/QGdJIAQabqe+EAjq
	 VpT4F26wyPL6PmJkOUDqZr//UgkGDKLHynG/FCkh2kOC6Tw7TAGKUeB6u5FqRSnQnIqf7
	 9+Y430Qq/y8JHuDV3V7OR6t5ydejphets7uuDaIeYfkhwULnXv1krbBweibBLDxYbCypV
	 41R8e0tn+nKSF+Vni3jxni9Oz8QR1u83raCpevu3q1bYHCgqYaZ1+uKCDe2HWY7NYjXr9
	 r5zuKRCHkAEiOioNwl8lvoK2RacSgT09zPeD2vnpOuIzOu6Ybm84y4YWEM9MD3VPjTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315895;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TlZjKS3uPdLigbk+E/Ex8B8QcbDx5iwFnG5iGKitdx8=;
	b=yz4u9c84xIJmUsP/xUJhkCcnm23CkRxnsmu82zTNMiH1pfy+snGm9b9GQbalMa3Vbn2K
	 w70hxjLCmtYbEmBcBAeAE1H6D/hTw21CW+gOys/UdRS/VoooTXPtpMhJx2NiqrpDFjb14
	 C9OFhDBYiYjV2G0iLktRrTpSYvMeH2Q8Csr3O9e89XblSFb0oSWVHuGey0zDQ7/RdzD0k
	 9BrfR3FdZY1zV4zC+OZPyje8AAl9EF0VIs7oA8tct8tT4tEdMFkQ31Y2KhsFM2reYohz4
	 wootkm+VkFLtwaJ0yZjhqwWtNS9LPrTpfGyJyjWVB0X8YUz6y1O0qFcMxkYaOEedbcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kQdX9d66;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC384606A32F
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 16:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC384606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kQdX9d66
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7E7E81477;
	Thu,  3 Dec 2026 08:38:11 -0800 (PST)
Received: from [10.57.93.206] (unknown [10.57.93.206])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 270843F86F;
	Thu,  3 Dec 2026 08:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796315894; bh=j+1phPn6p7zZdfQAv81e1bVK9LHa9p3WaPqV3eNJDjk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=kQdX9d66745b1Mg7vdaXyMJyjaTNQ21DtndyT8F4VZVb3fLq2XLci1rTV476wpj0h
	 UZQmfAddYGcAzqgKA3f8ORxVxNuakKLaERA/LssojhjxpWFg6zwFAmWSF8PWiijYCP
	 EGyc8B1SmyfgOnUb1b3ANKZvLj4h6W85VYbsBRbc=
Message-ID: <b097bf9f-64e4-4df6-8d21-090c1eeb2b7f@arm.com>
Date: Thu, 3 Dec 2026 16:38:10 +0000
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
Subject: Re: [PATCH v2] iommu/dma: Skip iova_to_phys() on unmap when unneeded
To: Joe Damato <joe@dama.to>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261202153325.2819538-1-joe@dama.to>
 <38e90198-68c0-4cb3-959b-4f4c7759a18d@arm.com>
 <axBag6aO+xKKnWBG@devvm20253.cco0.facebook.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <axBag6aO+xKKnWBG@devvm20253.cco0.facebook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-02 5:50 pm, Joe Damato wrote:
> On Wed, Dec 02, 2026 at 04:36:27PM +0000, Robin Murphy wrote:
>> On 02/12/2026 3:33 pm, Joe Damato wrote:
>>> iommu_dma_unmap_phys() looks up the physical address of every mapping
>>> with iommu_iova_to_phys() before unmapping it.
>>>
>>> This is unneeded for a coherent device that does not use a swiotlb.
>>> Skipping this saves a page table walk.
>>>
>>> iommu_dma_sync_single_for_cpu() already skips the walk for these
>>> devices, so do the same in iommu_dma_unmap_phys().
>>>
>>> For these devices the WARN_ON(!phys) is no longer reached, so unmapping
>>> an IOVA that is not mapped no longer warns there. CONFIG_DMA_API_DEBUG
>>> still catches this class of driver bug.
>>
>> Thanks Joe!
>>
>> Acked-by: Robin Murphy <robin.murphy@arm.com>
>>
>> Although now I've made the mistake of remembering we have the higher-level
>> dma_dev_need_sync() thing as well, and starting to wonder how much that now
>> might effectively cover these conditions both here and for
>> iommu_dma_sync_single*()...
> 
> I see what you mean. I did not know about that before, my bad.
> 
> Your call: I would be happy to send a followup cleaning up all of those sites
> to use dma_dev_need_sync once the patch above is applied

Yeah, I think it makes sense to land this as-is as a targeted functional 
improvement for unmaps following the internal sync logic, but if you do 
fancy reasoning through whether the overlap with the external sync flag 
really is 100% for all possible configurations, partial syncs, etc. then 
that can be done as a more general cleanup of the whole lot on top.

(And otherwise, I'd probably end up taking a look at some point now 
anyway, as it seems sufficiently adjacent to another DMA flag thing I 
have in mind...)

Cheers,
Robin.
