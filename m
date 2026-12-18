Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599227;
	b=3jbvQ2eZJcE2SSOtCPEuzpi8V9e/3506/w0rBK6l8ZmHvY99XAI9YjFmBNxAc/V9zx6u
	 Oi0xo1MThISlF28O8Cu1bruuSL2fTm1Bqm8QmHn1QfS6NZD18cc2sOQ1kq2Gf0YPCUG8N
	 7YyQwobb8PCZL2g4OQnxNE9W9LCUS2vm+ZKXE4+AugyUtixTwNiW3k6eIxF43zP2XJFtM
	 UfryaCHUUSsolX3h8e/qRZ46ZTiQX9n3x8Ekv7sIeBn7H+XzYQQVEhnZMTYoQU5p+PRFD
	 Oa82sgLovZ50VVKOCELbGsCuVrApRBhZsdUXAL1k6b9eQSRv7iqLpgCBUWH/PfrmgFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599227;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=pWCMFfKkcbzYaXXcR2F65d4QhfQ0i5GD+VA4Kv+nwZA=;
	b=aFacgMULFz6lVyyBTL2riUh4ayyqKnW+m9873z4K2pidYnVIztcMYrBazdwKCYD2q5mL
	 vEWmTnRmPSDs6qv3hH8CLQxI+RfWQ3aZLlPvpVjZbVWkxnnM2958H2VLPI0i993zUqOIT
	 GJXy3ysvT2n0KAO6QdkAhjzablO5cIzZrgpdundZBD5gOzw1UVJTNyuzX83bN5vHrXHC5
	 0uAbTDitZ5OEoKwrmHrfLMqISE9OHrlxLAKMvSRGandzYOhjQpNWB3CnXLp+1kl3ZCzV8
	 pRLL4zE65yQblR8wgGmoSeJI2asHNn+xsqxQHL/zGsNkYAtZfx5rWrKJvinqthks/qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MIncNF2x;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E6AB606A32F
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 13:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E6AB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MIncNF2x
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4FAF22F;
	Fri, 18 Dec 2026 05:06:54 -0800 (PST)
Received: from [10.57.34.167] (unknown [10.57.34.167])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9893F3F632;
	Fri, 18 Dec 2026 05:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797599217; bh=tlXUgR23R9Ep+kcxAScoIBlKyB+E1vR/TTSWnM+UDk4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=MIncNF2xzrRF4cKGdq73G/5/NKHyD+SH5On5BuMmJCn0Xn8lQqHxatauHRaVwhGgr
	 rT9pB9sn+g63tQWBm49126G/4qBvp8Fx/JRBFovoaNOQaulZKQNgW7jZiv8u8T/xco
	 YirE8hnM5IjXooAt/jTv+bNPqCtqIqGKE8XjKw8w=
Message-ID: <7ecde5a5-692d-4036-b738-db3ed84db910@arm.com>
Date: Fri, 18 Dec 2026 13:06:47 +0000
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
Subject: Re: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime
 transition
To: Jacob Pan <jacob.pan@linux.microsoft.com>
Cc: "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 linux-kernel@vger.kernel.org, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 jroedel@suse.de, mrathor@linux.microsoft.com,
 Zhang Yu <zhangyu1@linux.microsoft.com>
References: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
 <f8ae550d-593f-4d9f-bfa5-d291208a399c@arm.com>
 <20261217210926.000002aa@linux.microsoft.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261217210926.000002aa@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-18 5:09 am, Jacob Pan wrote:
> Hi Robin,
> 
> On Tue, 15 Dec 2026 19:14:59 +0000
> Robin Murphy <robin.murphy@arm.com> wrote:
> 
>> On 2026-12-14 9:58 pm, Jacob Pan wrote:
>>> For IOMMU drivers do not support IOMMU_CAP_DEFERRED_FLUSH, sysfs
>>> transition to DMA-FQ should be prohibited. Otherwise, it may cause
>>> null pointer dereference when flush queue is used w/o driver
>>> provided flush_iotlb_all(). One example is the hyperv pv iommu
>>> driver that implements hypercall based map/unmap ops without direct
>>> IOTLB flush control.
>>>
>>> Fixes: a4fdd9762272 ("iommu: Use flush queue capability")
>>
>> Hmm, I'm struggling to see how that commit affected this path at all?
>> If anything this assumption might go all the way back to
>> 452e69b58c28...
>>
> My thinking was that a4fdd9762272 could have addressed both init and
> sysfs path (missed), in that sense it is incomplete, thus "Fixes".
> 
> 452e69b58c28 introduced the special DMA to DMA-FQ shortcut transition
> but does not prevent identity to DMA-FQ transition. But this patch is
> trying to address all sysfs transitions to DMA-FQ.

Prior to 452e69b58c28, any sysfs transition required reallocating the 
default domain, so a request for DMA_FQ would just fall back to DMA if 
the driver didn't understand DMA_FQ. At that point the original check 
for flush_iotlb_all was long gone since it was implied by being able to 
allocate a DMA_FQ domain, so AFAICS, in adding that code to call 
init_fq() and rewrite the domain type *without* going through 
domain_alloc or otherwise consulting the driver, apparently I created 
this bug there and then. Oops, sorry!

>>> Signed-off-by: Jacob Pan <jacob.pan@linux.microsoft.com>
>>> ---
>>>    drivers/iommu/dma-iommu.c | 11 ++++++++---
>>>    drivers/iommu/dma-iommu.h |  5 +++--
>>>    drivers/iommu/iommu.c     |  4 +++-
>>>    3 files changed, 14 insertions(+), 6 deletions(-)
>>>
>>> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
>>> index 78742aeba932..868f85d120f9 100644
>>> --- a/drivers/iommu/dma-iommu.c
>>> +++ b/drivers/iommu/dma-iommu.c
>>> @@ -86,6 +86,9 @@ struct iommu_dma_msi_cookie {
>>>    static DEFINE_STATIC_KEY_FALSE(iommu_deferred_attach_enabled);
>>>    bool iommu_dma_forcedac __read_mostly;
>>>    
>>> +static bool iommu_domain_supports_fq(struct device *dev,
>>> +				     struct iommu_domain *domain);
>>> +
>>>    static int __init iommu_dma_forcedac_setup(char *str)
>>>    {
>>>    	int ret = kstrtobool(str, &iommu_dma_forcedac);
>>> @@ -331,11 +334,14 @@ static int iommu_dma_init_fq_percpu(struct
>>> iommu_dma_cookie *cookie) }
>>>    
>>>    /* sysfs updates are serialised by the mutex of the group owning
>>> @domain */ -int iommu_dma_init_fq(struct iommu_domain *domain)
>>> +int iommu_dma_init_fq(struct iommu_domain *domain, struct device
>>> *dev) {
>>>    	struct iommu_dma_cookie *cookie = domain->iova_cookie;
>>>    	int rc;
>>>    
>>> +	if (!iommu_domain_supports_fq(dev, domain))
>>
>> Just check domain->ops->flush_iotlb_all - that's the thing we
>> actually depend on, and it was always the intent that even if a
>> driver doesn't think flush queues are worthwhile by default, the user
>> would still be able to try them out via sysfs to check any
>> performance difference.
> But some drivers could have ops->flush_iotlb_all but don't want to use
> it for certain devices. The cap check is per device,
> device_iommu_capable()
> 
> e.g. 53f8e9ad7653 for s390.
>   case IOMMU_CAP_DEFERRED_FLUSH:
> 		return zdev->pft != PCI_FUNC_TYPE_ISM;
> 

That is entirely the point I was getting at: since DMA_FQ was decoupled 
from explicit driver support, CAP_DEFERRED_FLUSH only indicates whether 
the driver knowingly implements optimisations that are likely to make 
flush queues significantly beneficial to performance, i.e. deferring the 
actual TLB maintenance work to iotlb_sync rather than issuing it 
directly from unmap_pages and only using iotlb_sync to wait for 
completion. Indeed that is free to be per-device if the driver really 
thinks so. However, if a driver implements domain_ops::flush_iotlb_all, 
it must work as expected, irrespective of which devices may or may not 
be attached to that domain, or the driver is just broken. Therefore, as 
long as the callback is present then the functional dependency for 
DMA_FQ to work is satisfied, so users should be able to choose it if 
they wish.

There's a big difference between the user telling us "I want to try 
this", and us telling them "we think this is good enough that you 
probably want it by default". The whole point of the sysfs interface is 
to give the user fine-grained control to change things *away* from 
whatever our default choice was.

Not to mention that that way it's also a trivial patch with no potential 
empty-group race concern...

Thanks,
Robin.
