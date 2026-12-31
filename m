Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716785;
	b=dIB5j8h4EGv80FoUhmJvYoKfYo85Gt6zoZJZVjWdo9eKS3Hfs0LiXztisPZiuG/Cf9ca
	 9c8GI4vdVB0gVcT/b4atIYspXHgIXWuWpSs1wQsD8zsoRX6Lx0ykW1Upy03f/IISvn+Rn
	 iZ8ZJOv6uh23WBouEumMNS0PbEXkLSTOo/nkSmGPTkZSBJj9n7BujUIZ4Dlu7mYTrN0Br
	 f2xqeQPdsXBqFWIZhUNvlW7646tDSc5TDws7FUJOf5Bip/TBW9dr5aAI7dMDoV7zuMmww
	 bJBvmwuopqd7YzOfelSKsCLvmY8fd3sN3KTVJdxjFSdvK+R2FtzYfLRBBPNh4cN1A4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716785;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Content-Language:
	 From:In-Reply-To:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:X-CMS-RootMailID:
	 References;
	bh=fq4XU2J0TyNjuonYgUsde5gO4y6NvD/dri/WG/kNxN0=;
	b=Xq3SLuzl87jIBP1ivyK1GbEOLjFblJlT3RDNA7wGw8uiYYS7c3sPfhPnNX8CU1z6rinI
	 MKMPlzc57nVv4UvFhHfbjoj4m5aXPuYJJu4z0LDKiaDa42Gng+3GC3DAUpfLl4hw8i/il
	 R3f+eG3LSM3/XbyfHSQkbfwT0jBvjrlo2OAHpbkApDj6HVuh8VbZbPJzIorApDR2rJhFq
	 hr7IK+E3cMm/SEc2/Okd8zH3f6aHkx6VNRPCiQVPnFFqCfVtwuGhkY9RB52gSWnlfKp6K
	 BVLr2mBAW5tXFyIqQIx+iKOv9qRqkaL0+WP9J4sTVLEMzYc/HkUMGbdnrlCDjq/A2+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=O9KvUbl2;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90595606A31F
	for <iommu@lists.linux.dev>; Thu, 31 Dec 2026 11:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90595606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=O9KvUbl2
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261231113256euoutp01c9a65e9a8db24fe0b18da7cf7107d6bc~2U2DNBDI00499204992euoutp015
	for <iommu@lists.linux.dev>; Thu, 31 Dec 2026 11:32:56 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261231113256euoutp01c9a65e9a8db24fe0b18da7cf7107d6bc~2U2DNBDI00499204992euoutp015
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798716776;
	bh=fq4XU2J0TyNjuonYgUsde5gO4y6NvD/dri/WG/kNxN0=;
	h=Date:Subject:To:From:In-Reply-To:References:From;
	b=O9KvUbl2H3tWNEng6cwuWyMNLoI67JTY2EFUHXpeb00iQyv9fksQNsXjC7338fioI
	 VRVnsRjJ3xG07RIegM8s8l0Q9JnA49xgrTFp5xRa0W8DHFEtwQBrCxA9d6/oGqIxHP
	 Ixi+MfHOqd+ctMGWYiYNlMbfEJ5mfyVPYvTas6E8=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261231113255eucas1p288d42e645bfb5b24f877218aebeae16c~2U2CzpxGw0343503435eucas1p2c;
	Thu, 31 Dec 2026 11:32:55 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261231113255eusmtip24193804d9049888548898ddb979641dc~2U2CgsvZF1290812908eusmtip2y;
	Thu, 31 Dec 2026 11:32:55 +0000 (GMT)
Message-ID: <7410eb5f-2cf5-48c5-9fdf-06cb8a2dbdd3@samsung.com>
Date: Thu, 31 Dec 2026 12:32:55 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] swiotlb: handle an unset high_memory in
 swiotlb_init_remap()
To: lirongqing <lirongqing@baidu.com>, Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261224111455.1715-1-lirongqing@baidu.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261231113255eucas1p288d42e645bfb5b24f877218aebeae16c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261224111507eucas1p2b69d181388418bf9e051e49d26a46670
X-EPHeader: CA
X-CMS-RootMailID: 20261224111507eucas1p2b69d181388418bf9e051e49d26a46670
References: <CGME20261224111507eucas1p2b69d181388418bf9e051e49d26a46670@eucas1p2.samsung.com>
	<20261224111455.1715-1-lirongqing@baidu.com>

On 24.12.2026 12:14, lirongqing wrote:
> From: Li RongQing <lirongqing@baidu.com>
>
> swiotlb_init_remap() computes phys_limit for the SWIOTLB_ANY case from
> high_memory, but high_memory is a derived value that is only valid after
> free_area_init() has run; set_high_memory() is the generic place that
> initializes it.  The function must not dereference high_memory
> unconditionally.
>
> If swiotlb_init_remap() is reached before high_memory has been set,
> high_memory - 1 underflows and virt_to_phys() stores a bogus phys_limit.
> That limit is used by alloc_dma_pages() to reject memory which cannot be
> addressed and by default_swiotlb_limit(), which Xen uses to implement
> dma_supported(); a corrupted value defeats the first check and makes the
> latter reject otherwise supported DMA masks.
>
> Fall back to the end of DRAM from memblock when high_memory is not
> available yet.  memblock is populated as soon as memory is registered,
> well before any swiotlb initialization, and on the 64-bit systems that
> request SWIOTLB_ANY the two limits are identical.
>
> Fixes: ad96ce3252db ("swiotlb: determine potential physical address limit")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Signed-off-by: Li RongQing <lirongqing@baidu.com>
I've already saw that sashiko report, but it looks that it is purely
theoretical. All current SWIOTLB_ANY users (x86, powerpc, s390, riscv) call
this from arch_mm_preinit(). That runs after mm_core_init_early() ->
free_area_init() -> set_high_memory(). The XEN case is also not real,
because XEN passes remap callback, so can_grow is false, thus phys_limit
is not used.

I would reword the description to point that this is only the hardening
change, fix the braces formatting so checkpatch doesn't complain and add
sashiko link:

https://sashiko.dev/#/bug/linux-ce7f0be6-cb47-4f1d-b662-bac790b2d6be


> ---
>  kernel/dma/swiotlb.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
>
> diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
> index dbf2abd..338816b 100644
> --- a/kernel/dma/swiotlb.c
> +++ b/kernel/dma/swiotlb.c
> @@ -560,9 +560,14 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
>  #ifdef CONFIG_SWIOTLB_DYNAMIC
>  	if (!remap)
>  		io_tlb_default_mem.can_grow = true;
> -	if (flags & SWIOTLB_ANY)
> -		io_tlb_default_mem.phys_limit = virt_to_phys(high_memory - 1);
> -	else
> +	if (flags & SWIOTLB_ANY) {
> +		if (high_memory)
> +			io_tlb_default_mem.phys_limit =
> +				virt_to_phys(high_memory - 1);
> +		else
> +			io_tlb_default_mem.phys_limit =
> +				memblock_end_of_DRAM() - 1;
> +	} else
>  		io_tlb_default_mem.phys_limit = ARCH_LOW_ADDRESS_LIMIT;
>  #endif
>  

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

