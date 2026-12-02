Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233863;
	b=3zCcZ2eSl9xHoY48JdntDvJDduKFg5msXt8L6TX1XiUr9smHuX1pkvYwJ3ZT+eelGPG0
	 cq1o2guyQzMa0g/LT1M2RZwvg2AgPgvUEgw0LYTgjzWcpHIYF8plMD1jahJ6AqIyFyLRn
	 +W3Q37EdtpJpuuz1OLV8J5jxLdAiQQ9wja8a/FFL6WB5DtFjCcopbv79YCoCibbMyULzj
	 52MC7wbzgFz0ugHR/DGWx33kJHFc6qit9sH+pTzFggZzd37GgTLXHbA9fmdMKM+m1h7E2
	 PbmjmW+/TpGuER5VqT68mqw0PU7ubahrLw+OyaSQZZMbGH8+jixt223vO1j20V4XjRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o/CTlF/i3MmvrOhIsYrSeMJHrlcnRXNY2igRqXLW11Y=;
	b=pHhGRvMIs3VcRbqKWkp+XNwxRoTdpCuAshLp11wPoKzQsXVpKouU7fcKeyP9SJCTTAXZ
	 +vohZivzQd67rQ/nqZu7JYaI5if0ltVkLx5K0Gzvumd4Nkh1jPY1DK+dcca2NdQcFa80F
	 f2CcNJAmj17vPF2fRHKHuVL4FF/+xjJn7OAD50RiGtGtQa0df9gP1YKj/VpoFBJwn2Iqn
	 EIvmOxyUlZe2VsMlRTNeDt91Cwan4hCJfcmMzz0amKW6NTU7ptcr0W8IGwfxitWQRQlyl
	 x0pGAg68vtnsVyH1i3/XBuTv6fGn8RqpXWKIObnPDeZH0UGbHgnru14X9m7VdlcnJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VKOc4LrM;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFE4606A32D
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 17:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFFE4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VKOc4LrM
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cde84cb8803so4149467a12.1
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 09:51:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796233862; x=1796838662; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o/CTlF/i3MmvrOhIsYrSeMJHrlcnRXNY2igRqXLW11Y=;
        b=VKOc4LrM/KTlsJIvHtR1Lx4chdcPAbL3FMhlqSp3l3CQhTJTBHet4L3qOWUpGKK3/F
         40dEBA2CF418JEouPi8AukF2t68MR+KlguNJiodYtI8FOAb4IbcWB3hToQx6ukcpRfjt
         KT0cusuyTGHjupwaY0vRzNygYVuXmAzhp50rAdhJoEnsDEZOHEjk9PbU984L9cezgwQd
         g1t+qv1K/ClxI6rmI2QPrcXiM1w2TiEhLxsqbR8HHd8mtDkCgLn3sEqKwCBGHQ/pm2l0
         FD3khlSWGDLmUEjeim4wUM1yzRe1kwniVz1BfTbzHFu4T5jY8HYZmURk41wRCTpWJwxz
         I21g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233862; x=1796838662;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/CTlF/i3MmvrOhIsYrSeMJHrlcnRXNY2igRqXLW11Y=;
        b=P7fl3UwE5B5mCTsf6LO68RaSKz2P4fT97f9OIyo96gGFeQz1w1S3+aZzlkjiIUijkB
         oCerGN4GxHce3Jcl8ZxXMVQH0Gv+hngJRpC+HPQT/TW/ni/nUrUL7lh2gJ+/DvjoX4Pa
         D6e8sUjSOja1qq5wCVXh7tYHEMkrSWt/Ys63L2IDfzs5lgpeFu8w/mYNX6ORdgullTz8
         KEHkB9ky+oTXC8f67GgTPac9oKjH7HWRQnCgQSKE1QGBZjjJj8NB+1l2sn5O7rdqOX7O
         Qmvzg4o5Jp/qjLJTpzBIkKFJRMfh9nbfGkk2os5mijakjJq7hnIjxiPUmdXBIxI2OCbS
         AlCA==
X-Forwarded-Encrypted: i=1; AL+hErGjMzJ4DDwMQbknb2sgUYkzBuhuAs17l5VRCQSEThoHKyYdBrrDBxYBeeKDAF2jV2d2cUKl4A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/QnTyh2p9kLJLNsYVw5p8mkcaYqw/HbuvYAwxl/PYaMoMPNh0F
	1MJqf0uF8kxVLvGDASzzoZeKzaLXhJge3N/vv7N39dNOz6BPsyS8yCSPHx+QjZkGjYI=
X-Gm-Gg: AZFdTZct6SaVDxUlQv3V1jJjKHJQw0LLfxUjlKWxW/P2iAqJ917kjVOzJkAcuC8u0SH
	VKW/G7YGz7pBvsT0w5b2rrPQ5EYTJQJV5wjG27uEZZJ/TIRFzixNxB6C2uZvoozz9mBLIAJjPeH
	ipb+C0N4vwKZ8aLxXoDynynzHIQnhmS7c4wrvV4nYLvqgsyIydfjsEcewrcpKmYJKE3oNdfUi61
	ZHnreuX4p/EP1xpOqCMA6EhMIhQgXB4EO9UocySTZ2xk0gxFhEV+xZJPEGRhXFi5Qsc83IsiHTc
	LzkrWgceI/f5V3niko0XJz9N15xsh4uEickrz2QGiFYFlqvr+sor9ZE9dQl5zgoUGu1TAUiKURc
	rRxh7nZmrQmJvQJ9zmc2V8umtDMwMZsbdT4CbMrIpLQyrZuj1yeDxz8/dDTditV1Cze2eL8Or8W
	wY246SJBwwhRGMw+BIrQ5emhiif4qysdtaM7mmmbi/jWzqwwvPWYgfPJiWs0Qe6DtIlpvZUE9Vr
	mr2daI1/wB0Q96baHVdrYKFFDcV0JHDHRutVeWiI+ICwHObIx2bbyErBvPvWOuP4LHcQbQxU26k
	4fWzEZz+jVeZbeaHTtkwBEEqhqYwTXHLz+PWz5TC
X-Received: by 2002:a17:90b:2d8a:b0:3ab:189b:6981 with SMTP id 98e67ed59e1d1-3b41c953639mr40918828a91.48.1796233861768;
        Wed, 02 Dec 2026 09:51:01 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:6::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c764a033sm224219a91.1.2026.12.02.09.50.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:51:00 -0800 (PST)
Date: Wed, 2 Dec 2026 09:50:59 -0800
From: Joe Damato <joe@dama.to>
To: Robin Murphy <robin.murphy@arm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] iommu/dma: Skip iova_to_phys() on unmap when unneeded
Message-ID: <axBag6aO+xKKnWBG@devvm20253.cco0.facebook.com>
References: <20261202153325.2819538-1-joe@dama.to>
 <38e90198-68c0-4cb3-959b-4f4c7759a18d@arm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <38e90198-68c0-4cb3-959b-4f4c7759a18d@arm.com>

On Wed, Dec 02, 2026 at 04:36:27PM +0000, Robin Murphy wrote:
> On 02/12/2026 3:33 pm, Joe Damato wrote:
> > iommu_dma_unmap_phys() looks up the physical address of every mapping
> > with iommu_iova_to_phys() before unmapping it.
> > 
> > This is unneeded for a coherent device that does not use a swiotlb.
> > Skipping this saves a page table walk.
> > 
> > iommu_dma_sync_single_for_cpu() already skips the walk for these
> > devices, so do the same in iommu_dma_unmap_phys().
> > 
> > For these devices the WARN_ON(!phys) is no longer reached, so unmapping
> > an IOVA that is not mapped no longer warns there. CONFIG_DMA_API_DEBUG
> > still catches this class of driver bug.
> 
> Thanks Joe!
> 
> Acked-by: Robin Murphy <robin.murphy@arm.com>
> 
> Although now I've made the mistake of remembering we have the higher-level
> dma_dev_need_sync() thing as well, and starting to wonder how much that now
> might effectively cover these conditions both here and for
> iommu_dma_sync_single*()...

I see what you mean. I did not know about that before, my bad.

Your call: I would be happy to send a followup cleaning up all of those sites
to use dma_dev_need_sync once the patch above is applied

or

If you prefer, I can send a v3 as a single patch that cleans up the existing
sites and inserts the call in unmap.
