Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756058;
	b=sdCxiN62cLUvlwzWe1JmI23e8dgyTpfOElBrWnJ5irffFRLc4HF1PbGoFHCkgINl6pcE
	 TqXPeiXyXc3waNA54PO6Jt0EdUYhbpPxWaGGC4L5qSlE6GmpVONWxbim30tPRqnEHH5df
	 paddBWiK2tgnVIbUfE6bLU7NU8+VE7r1UK6CHpnEFn/i0L8aDqU2RYb0GYZZzTNbivytu
	 dYEnfua8zmcFw/i/RsZcBrxPPBdx/SkW4lgf9nByFWrlePFBNAnxCaamnBJJO0/Ijgidj
	 QIzXaaQeeDnuscusC7JlvevI+GHvoXBKqFNyB9CefKiMUg7f9J0MMtlLX0Pna68vSbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756058;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CZWga6Bp7gUi6VMUhnVvUB/gMwnnJ9A49xq/+oUJmB0=;
	b=p9fGQZkuBb8dzYxCzstl3szSi00Ar5IwXtdCWhZBYLjP3L+2MK3RwsYfQmHQHcGHzYyH
	 +lC5inAG7n1b5UGZclPlSqkdq2/hoL4SNNkJ9/91T0hec5AFg+pNaGChfVBy6XIOxWwP3
	 gKmxjKHZxepQ7J7ZWPT07lhH85dR/wN3exbndUlvEDXM9wXikvlmdk73ZqJL0JXykGhKU
	 P/583JlNlQ7jmzY53nQloRxXdS8xz6GTE2m5v403NKXogK1O6EAgj72/PKcWCa0TC5eLD
	 41XPEg0rOBkOBHLdkmTWcqaOVcNWtS9pnwP41Z1brV09HheIHX7Bj7an0hfJ0Lw9wDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bcmb8SXR;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F207C606A330
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 18:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F207C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bcmb8SXR
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6FF7A1476;
	Tue,  8 Dec 2026 10:54:14 -0800 (PST)
Received: from [10.57.91.164] (unknown [10.57.91.164])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E3EFE3F86F;
	Tue,  8 Dec 2026 10:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796756057; bh=k7N8hIuJN/wudwpJYYdPvl9OsYwPT43vezZRRyEntxM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bcmb8SXRzLsClm8fT7XgaifwsXHor0/G74uYqoU1r4T+8dK5eQdOUbttPY9LlQx7Y
	 d62bUMLsxO8ugcc16iQmOu3QoElmpnV3f2swf0vB37Z8k52o4oo4sE4qp2LkqDPpN2
	 bkgqcbMgTdHfRAZPbblSomPV4TqsVbJ+1fvU8I8s=
Message-ID: <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
Date: Tue, 8 Dec 2026 18:54:07 +0000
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
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
 adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
 alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
 boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
 dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
 kevin.tian@intel.com, kvm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 oliver.yang@linux.alibaba.com, robh@kernel.org, shiyu.zsq@linux.alibaba.com,
 steven.price@arm.com, suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
 wei.guo.simon@linux.alibaba.com, will@kernel.org, xlpang@linux.alibaba.com,
 Mostafa Saleh <smostafa@google.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261208000127.GQ1074888@ziepe.ca>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-08 12:01 am, Jason Gunthorpe wrote:
> On Mon, Dec 07, 2026 at 06:27:52PM +0000, Robin Murphy wrote:
>> On 07/12/2026 11:56 am, Guanghui Feng wrote:
>>> This series adds a new iommu_domain_ops callback, iova_to_phys_length(),
>>> that returns both the physical address and the length of the maximal
>>> physically contiguous mapping starting at a given IOVA, bounded by a
>>> caller-supplied endpoint. This allows VFIO and iommufd to efficiently
>>> traverse large IOVA ranges by actual mapping granularity instead of
>>> fixed PAGE_SIZE steps.
>>>
>>> The core IOMMU layer accumulates across entries for drivers that only
>>> report single-entry lengths, so callers always get the maximal
>>> contiguous range from a single call.
>>
>> I can't say I'm much of a fan of churning all the drivers with a fiddly
>> interface which only helps one very specific usage, which most of those
>> drivers will never do anyway...
> 
> IIRC the DMA API had one of these loops too, so I think is it more
> broad that just vfio.

Oh, right, in the new unlink stuff. But that's slightly different as it 
can't do arbitrary accumulation - SWIOTLB slots backing one granule may 
happen to be physically adjacent to other slots or unrelated memory 
backing an adjacent granule.

>> We already have the pgtable_walk interface in io-pgtable, so why not just
>> generalise that up to the IOMMU API level, and have VFIO accumulate physical
>> ranges with its own callback?
> 
> I wanted to do this additionally.
> 
>> reducing the number of IOMMU API calls, then surely having the ability to
>> accumulate multiple physical ranges within a single walk call, without
>> having to restart walking each time, and then make just one combined unmap
>> at the end, is the ultimate?
> 
> It is, but it is more tricky since you have to journal the ranges and
> then be able to restart your walk. Or maybe unmap can be done inside
> the walk without disturbing it, or something.
> 
> Not sure how much benefit it brings, many vfio cases are large page
> and just being able to read the large page alone is already a huge
> optimization.
> 
> Even if we had a walker I'd still want to offer a better interface for
> getting back the iova with a size since that seems to be a common ask
> and is easy to use.

Sure, we don't necessarily have to expose a public API for arbitrary 
walks right away, but since the ideal interfaces for "what size/level is 
this IOVA mapped as?" vs. "tell me the total physically-contiguous 
output range starting from this IOVA" are already slightly different, 
I'd still rather have just the one low-level walk interface between the 
IOMMU core and drivers.

>> obviously be trivial), so initially you'd only need to bother with the
>> VFIO-relevant drivers, but I could see a complete conversion of all the
>> other "embedded" drivers being of some potential benefit to iommu-dma too.
> 
> You see a use case there for walking?

It's small, but in iommu_dma_sync_single_*() and iommu_dma_unmap() it 
would be neat to be able to stuff the non-coherent/SWIOTLB flow inside a 
conditional pagetable walk, to streamline the current iova_to_phys() 
clunkiness.

There's a further idea I had in mind but didn't mention, but chatting 
with Mostafa earlier apparently he's been thinking about too, is that 
for iommu_dma_unmap() and probably various other "do the thing for every 
PA we want to unmap" cases we'd rather not have an extra walk at all, if 
only we could give this same "walk" callback to iommu_unmap() itself, to 
call for each PTE as it's removed. Plus that starts to look quite 
attractive for all those partial-unmap-failure handling cases to be able 
to inherently know that they have definitely done the thing for whatever 
was unmapped, and not done it for what wasn't...

Thanks,
Robin.

> That said, I'm also not keen on seeing all the drivers converted like
> this. It is interesting to look at, and maybe fine, but we should
> start out smaller by adding the new API and then implementing in on
> top of the existing ops, and then optimizing it, possibly only in
> iommupt..
> 
> Then if we add the walk op the call just becomes implemented that way.
> 
> Jason

