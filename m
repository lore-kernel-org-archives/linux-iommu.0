Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453509;
	b=TyyuZ6PHzWX61CXZBLacyvQRRFXl6/lMZ0LB0ad+15dzsFpIrSjEaAsGujlw4pvqSBbU
	 KajsXe61ErbIH1E5ihBxWcmwYrQ/YrcBTjQuFKJZS1q2CQ8oPupeFRw4Ovt2zIw8OJktP
	 WmFuCZgH+J3d0RpLS7Dvp4SDQNilfyrGGyF2SAl5qoc8gq7hZ9/i0mDXcQC5gNAd1lA0W
	 Q6jnTirw5VqvwOTdrJGFEtL1S0fS55LyynRFUkaQQ7FGS9W9rMmbgp1CnYSMO3xOVk/WZ
	 0LhMhckcVqvDuTmOZ6/pI+lTZ/nfY+gAmbdNMHrrV1ToFYFUWD8/FyPl+FhXEw9TyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453509;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=OFXkjyN5GVQ3EYu+IpLzeRGSvhMM+oBb9O/vRHfzwAA=;
	b=cryQDlZbgk8Vt3I8dvJCYJpO1G03kuAnPkmyKvxWBH9Gu/N4icBQKa/h+54CVzDdkTls
	 FoEgAkdawpOFefrhqL0119mSkvLo9gZe9POTotv0Zd6KMzVcjeFepCzPGqb9kbzQuuCnm
	 2D1rQfBiq5DW1FJz1BlBUpPCzDxEwip6I/28/rTrQkYGmJnB3mMC+OKKQpXyUV8B+ikVs
	 yO4DFTFKql4MvA9qMOHt7KkAI/pq7IRh3nwmEJjN9SLq9ZR/78eJae00FmOtSX6swyjgr
	 yRzuE0uDm/day7mzAwiynemmov3VoROO6I8MzuH6wqyUuYx11RpiuwuO2JqRJHRaCHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mkR2f1+m;
	arc=none smtp.remote-ip=91.218.175.17
Received: from mta0.migadu.com (out-17.mta0.migadu.com [91.218.175.17])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06B4606A690
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 20:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D06B4606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mkR2f1+m
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=OP10HXQwqEsV4jhm1xX7tvWAAA9gwvXO5mOyjwbgru4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797453506; v=1; x=1798058306;
 b=mkR2f1+mHWbiGoHAvIsUK8qLaAr5PkTQWlt68a4YcWMArMJG9fZNzkH0k+3RY9JnRO5ffZCS
 9XYfs+TOgiIAVXZbFYn6IatHEWyItKVFhZifUfWcO3RDSS+zb+adVoPBRkFhUPUmE4DRGIs8oys
 sn3URN9u18xI6iJPH12T1l7U=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 044c7ea2608035c2;
	Wed, 16 Dec 2026 20:38:26 +0000
X-Mizu-Trace-ID: 044c7ea2608035c2
X-Migadu-Flow: FLOW_OUT
Message-ID: <0484ce15-9225-4dd8-9336-6ff1baebd1ef@linux.dev>
Date: Wed, 16 Dec 2026 12:38:22 -0800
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
Subject: Re: [PATCH v6 6/8] dma: swiotlb: Centralize memory-encryption pool
 sizing
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Will Deacon <will@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 =?UTF-8?B?UGV0ciBUZXNhxZnDrWs=?= <ptesarik@suse.com>
References: <yq5awlrt3dwo.fsf@kernel.org> <yq5av77c92oo.fsf@kernel.org>
 <aseRzPshcoys7AJS@arm.com> <yq5ao6d48dqr.fsf@kernel.org>
 <auR0fT1yrKQ9wbm8@FCCLS0092175.localdomain> <yq5a8q3d9oe6.fsf@kernel.org>
 <avRKiCBs81XSYMqW@FCCLS0092175.localdomain> <yq5a33t6qrvc.fsf@kernel.org>
 <awk97nvn_HKgONmF@FCCLS0092175.localdomain>
 <fa75580b-c1f3-4d12-baa0-0b2e602c8af1@linux.dev>
 <ayJE9z7gxOF4fI6Q@FCCLS0092175.localdomain>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <ayJE9z7gxOF4fI6Q@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/16/26 12:22 AM, Kohei Enju wrote:
> On 12/14 12:19, Atish Patra wrote:
>> On 11/27/26 12:32 AM, Kohei Enju wrote:
>>> On 11/12 15:43, Aneesh Kumar K.V wrote:
>>>> Kohei Enju <enju.kohei@fujitsu.com> writes:
>>>>
>>>>> Hi Aneesh,
>>>>>
>>>>> On 11/01 09:47, Aneesh Kumar K.V wrote:
>>>>> [...]
>>>>>>> Hi Aneesh,
>>>>>>>
>>>>    [ ... 35 lines skipped ... ]
>>>>
>>>>> Overall, I would prefer the dynamic sizing approach. However, I believe
>>>>> the initial pool size still matters.
>>>>>
>>>>> Also, as Catalin pointed out earlier in the following message:
>>>>>
>>>>>       https://lore.kernel.org/all/ann6noRzoPLL9kDY@arm.com/
>>>>>
>>>>> the arm64 adjustment also reduces the target size used for dynamic
>>>>> pool allocation, since both the initial pool and dynamic allocation
>>>>> currently use default_nslabs.
>>>>>
>>>>> I am testing the patch below to decouple the initial pool size from the
>>>>> dynamic allocation target. It adds swiotlb_adjust_initial_size() for
>>>>> callers that only want to reduce the initial allocation, while keeping
>>>>> the existing swiotlb_adjust_size() semantics for callers that want to
>>>>> adjust both sizes.
>>>>>
>>>> Should we instead update the logic so that reducing the swiotlb size
>>>> leaves the dynamic allocation size unchanged, while increasing it also
>>>> bumps the dynamic allocation size?
>>> Sorry for the late response.
>>>
>>> That makes sense for the arm64 and RISC-V cases. However, for
>>> plat_swiotlb_setup() in arch/mips/cavium-octeon/dma-octeon.c, I'm not
>>> sure whether we also want to preserve the dynamic allocation target when
>>> reducing the initial pool size.
>>>
>>> Do we want that change on Octeon too? If not, I'd prefer a separate API
>>> so that we can preserve the existing behavior and explicitly update only
>>> the callers that need to reduce the initial pool size independently of
>>> the dynamic allocation target.
>> I tested both approaches on Nvidia Grace hardware for pKVM guests with 1G/2G
>> with ACPI.
> Hi Atish,
>
> Thanks for testing both approaches.
>
>> It seems to solve the boot problem with SWIOTLB_DYNAMIC=y. However, the
>> below warning still appears 3-4 times as the virtio-block keeps using the
>> default
>> pool (sized by default_nslabs) until swiotlb_dyn_alloc is done in the
>> workqueue.
>>
>> virtio-pci 0000:00:01.0: swiotlb buffer is full (sz: 65536 bytes), total 512
>> (slots), used 481 (slots)
>> virtio-pci 0000:00:01.0: swiotlb buffer is full (sz: 262144 bytes), total
>> 1024 (slots), used 929 (slots)
> When the existing pools cannot satisfy a mapping, SWIOTLB queues the
> worker and also tries to allocate a transient pool for that request.
> The warning means that the DMA mapping failed on that attempt, but it
> doesn't tell us whether the block I/O ultimately failed. Were the
> warnings the only symptom, or did you also see I/O errors or noticeable
> boot delays?
Warnings are only symptoms and confusing. Since these are smaller 
VMs(1G2/2G, 2vcpu), I did not
see any noticeable boot delays.

I/O error or boot failure only happens if SWIOTLB_DYNAMIC is not 
specified or the swiotlb size is not specified in the command line 
argument.

>> Can we invoke swiotlb_dyn_alloc() earlier (e.g., in a postcore_initcall or
>> subsys_initcall) just for confidential guests (mem->cc_shared)
>> to avoid these spurious warnings ? Any other mechanism would do as well.
> I think the initial pool size is still an open question. My earlier
> proposal was to let arm64 reduce the initial allocation without also
> reducing the target size for dynamic allocations. That lets us tune the
> two independently, but it doesn't tell us how much space we need for
> early boot I/O.
>
> I'd be reluctant to trigger an early allocation based on mem->cc_shared
> alone. As Will pointed out in the earlier sizing discussion [1], some
> guests may never use the default pool. If the warnings were the only
> symptom, I'd prefer to keep the on-demand behavior.

Understood. So how about kicking the dynamic allocation on that first 
mapping in a CC guest, instead of waiting for the pool to fill?
I think restricted DMA pools never set can_grow so all devices in the 
bounce through a restricted pool.
But this doesn't close the race between usage and allocation fully but 
narrow down significantly.

If that is not feasible as well, we should document this behavior for 
pKVM guests with
ACPI boot so that other users are aware of it ?

> [1] https://lore.kernel.org/all/asYiOgskwi8JYLe_@willie-the-truck/
>
> Thanks,
> Kohei
>
>> Happy to test it in our setup whatever approach is agreed upon.
>>
>>> Thanks,
>>> Kohei
