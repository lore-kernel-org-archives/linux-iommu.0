Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279607;
	b=yvCYMQrWHqSb54sP/agpTJmFBSUnvZdnSs9l9PpUwyM4G/8uiE40cWDKUnB97xLalC/R
	 /QrbmPa8Z0+EsDvp1IunGQ98nI30JXS32chLO9YiwEHIDkPwFoEys80hZgKHVSnusHI9l
	 uxwCV5+taztoUjZ77D1sXw1MPtBpk4XEd9cNBgtb/nln6mVZQoK4KCuC0Wi2Ohb/AcJ85
	 mnK2qQgeyJwZLlq0VpePVrTTaAUV1g5+Mx/24oxHOTDhI61YCHCPniCWVFc671ZDikTdU
	 +ke2OyS/T7sqPqOruMRgTIaYcqFxdte8f0GY4mwEm5YsoVxM+hZPCRWnFyz0NIBe/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279607;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qEpUHIIx2AnIMLJHVlnHQGGrZycRARmyHu/Ojptp2wM=;
	b=qozF+s7Jyt7vlUUIvg2QT3GX9Q9Ugy5fCoXK+GMszqzehJPIYa9zF3KV5046GETnQdi3
	 84RNfWckjBSUBUmhKVKL/wX7oHktCDzgzjRqXkc+D4neUCZQxpmsXjgIUtjRmdd5v6XSh
	 60GqkxDE1yRM3OoGRelE2vrwJjafDUph8/4ikRkgJpm49G0LxT9dlS2zCE12FqIidFqGx
	 QMxc+4SjBQfLVybm4n6PGfXJV8XKCZOUnw+Dn/EAddSlu4Y78DQ7AyxJm33VEU6yCP4bT
	 darEhDCOJVw8t+a6Hu5M5nrS1W4bSIxvCvFTsqsyt4CzvtCqoizMc9+fQiuTwnH+0Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JXJk3LgV;
	arc=none smtp.remote-ip=95.215.58.100
Received: from mta1.migadu.com (out-100.mta1.migadu.com [95.215.58.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88050606A31D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 20:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88050606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JXJk3LgV
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=aaOjf2u+XWt16ZoHQ2Ag7ZHv7NkWZlS5oqwhu0nOio8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797279603; v=1; x=1797884403;
 b=JXJk3LgVbxzPq+sjWDBn8jyFcHAxziI297U9Z5b0gaDnABoSW9pO7lhHsKxhQAEigJNvEZvx
 b8pT43+dwqvOjxbnh65GX/y21J66QftpFhe1w8adQDrFSxQCdk1zUl4YJYGjsicw5XaCKpWWyt0
 Vqg7hjBYgmU3LB9rWMwswTZw=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2231649b4c9c07b7;
	Mon, 14 Dec 2026 20:20:02 +0000
X-Mizu-Trace-ID: 2231649b4c9c07b7
X-Migadu-Flow: FLOW_OUT
Message-ID: <fa75580b-c1f3-4d12-baa0-0b2e602c8af1@linux.dev>
Date: Mon, 14 Dec 2026 12:19:56 -0800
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
To: Kohei Enju <enju.kohei@fujitsu.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 Robin Murphy <robin.murphy@arm.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>
References: <asYZFXGyafRjjBS0@arm.com> <asYiOgskwi8JYLe_@willie-the-truck>
 <yq5awlrt3dwo.fsf@kernel.org> <yq5av77c92oo.fsf@kernel.org>
 <aseRzPshcoys7AJS@arm.com> <yq5ao6d48dqr.fsf@kernel.org>
 <auR0fT1yrKQ9wbm8@FCCLS0092175.localdomain> <yq5a8q3d9oe6.fsf@kernel.org>
 <avRKiCBs81XSYMqW@FCCLS0092175.localdomain> <yq5a33t6qrvc.fsf@kernel.org>
 <awk97nvn_HKgONmF@FCCLS0092175.localdomain>
Content-Language: en-US
From: Atish Patra <atish.patra@linux.dev>
In-Reply-To: <awk97nvn_HKgONmF@FCCLS0092175.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 11/27/26 12:32 AM, Kohei Enju wrote:
> On 11/12 15:43, Aneesh Kumar K.V wrote:
>> Kohei Enju <enju.kohei@fujitsu.com> writes:
>>
>>> Hi Aneesh,
>>>
>>> On 11/01 09:47, Aneesh Kumar K.V wrote:
>>> [...]
>>>>> Hi Aneesh,
>>>>>
>>   [ ... 35 lines skipped ... ]
>>
>>> Overall, I would prefer the dynamic sizing approach. However, I believe
>>> the initial pool size still matters.
>>>
>>> Also, as Catalin pointed out earlier in the following message:
>>>
>>>      https://lore.kernel.org/all/ann6noRzoPLL9kDY@arm.com/
>>>
>>> the arm64 adjustment also reduces the target size used for dynamic
>>> pool allocation, since both the initial pool and dynamic allocation
>>> currently use default_nslabs.
>>>
>>> I am testing the patch below to decouple the initial pool size from the
>>> dynamic allocation target. It adds swiotlb_adjust_initial_size() for
>>> callers that only want to reduce the initial allocation, while keeping
>>> the existing swiotlb_adjust_size() semantics for callers that want to
>>> adjust both sizes.
>>>
>> Should we instead update the logic so that reducing the swiotlb size
>> leaves the dynamic allocation size unchanged, while increasing it also
>> bumps the dynamic allocation size?
> Sorry for the late response.
>
> That makes sense for the arm64 and RISC-V cases. However, for
> plat_swiotlb_setup() in arch/mips/cavium-octeon/dma-octeon.c, I'm not
> sure whether we also want to preserve the dynamic allocation target when
> reducing the initial pool size.
>
> Do we want that change on Octeon too? If not, I'd prefer a separate API
> so that we can preserve the existing behavior and explicitly update only
> the callers that need to reduce the initial pool size independently of
> the dynamic allocation target.

I tested both approaches on Nvidia Grace hardware for pKVM guests with 
1G/2G with ACPI.
It seems to solve the boot problem with SWIOTLB_DYNAMIC=y. However, the 
below warning still appears 3-4 times as the virtio-block keeps using 
the default
pool (sized by default_nslabs) until swiotlb_dyn_alloc is done in the 
workqueue.

virtio-pci 0000:00:01.0: swiotlb buffer is full (sz: 65536 bytes), total 
512 (slots), used 481 (slots)
virtio-pci 0000:00:01.0: swiotlb buffer is full (sz: 262144 bytes), 
total 1024 (slots), used 929 (slots)


Can we invoke swiotlb_dyn_alloc() earlier (e.g., in a postcore_initcall 
or subsys_initcall) just for confidential guests (mem->cc_shared)
to avoid these spurious warnings ? Any other mechanism would do as well.

Happy to test it in our setup whatever approach is agreed upon.

> Thanks,
> Kohei
