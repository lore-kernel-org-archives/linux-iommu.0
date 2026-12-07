Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650060;
	b=mDBumNO242yMWN3T53gebg1KV1+S7q8W3NNW+ivyjwOGhzpkIZevln50r553G6SXlOzu
	 OGurZYwFcDcfKIcIK7Bipvq2BxcCzAbzCBvQNHI1Ouhq7bT58Z1lcBgTPeSVpW0ZqYKKu
	 a3YeijQ2pczEnyg4tHJ8isoLiT0KqQKLLY6BXU4W97Lm3I4JZvGMyhzMjaVP6n2VpkkWF
	 gCr+VPYA9UPM5WSZhM9EjVg3ojMLre3AR6Y/V6zufsgCAEuwUDsSCgg9gvh+4qdx5HAzc
	 tz8w812ziaqb93E03silaufn3g5osvmD/w4hRcpqiFjOtPXzOIKWbZV8gSYv6r/XgCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650060;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ziErU2eNadPfZiuri+z1gl3k8/jz09fn1oCoatzRqXA=;
	b=pQ4I34m95rHLuN05hrA7+hso2djANUIbYBf2GNZqZUsyrEH5NUGRfAOiPDii1OaXTJRw
	 mQIAY9NgPtN+UqTuKUIT8I4XKu2umCYBJaRcSsak1ANqKJKR0aPib9aur6rySjmlFCGaZ
	 lD10V8PrteWEGGGlZfdinpMG1wOIyC6qSltBb2Zf6ljqw0Fg5rDXw8cO2eneuRMXQsRs+
	 GBE8NCmFJJpvHhNQEQxXJKuYQqNlCVVZNKXLBDTGEDa+CVdxbzhitsiEOanzCSDV9Nr4Q
	 DAdSkV7gJBpil+Hv7afuIvLz5X3qY8K/G7c5GaLvvstXMj9M2M2neHwWzDyg4EJnxHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jsagmkAR;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF59606A31F
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 13:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=jsagmkAR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796650057;
	bh=BPnXQX3q4tz9ioodbidJDHU17ibfD+AZCmD0HL3qqJY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=jsagmkAR9k2Qf1igbZaYrvGZKfE30Pfn6k2bO97jWANv8ifsmDsMADxCj9LwgltW2
	 N4maWQOQOYagiejpcW335GcOVPrurxoAvurU+upkhpA2e8APd69YI4xaD7VAOye0HA
	 Eq3D8MjyZex/1NSsczLznlfJRCAJOsN8XK0QZdNdlKyNoGpIE/aU0QCuUjAF95+dhC
	 AFOWEvdKRdKDmtAKFqwF6K3KX5Vsw7YvjkjldnPyvQ6Lxbb1M5un2pJJL8JcfRgrZ7
	 IxAQiZX51hBMy0bL4k8eYPMsHKQaGXQcypABhuMkgDAskXTaaFiEyljKmr9Dlntilx
	 ylo1udzyTzbsw==
Received: from fedora-25.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 98F2E17E0048;
	Mon, 07 Dec 2026 14:27:36 +0100 (CET)
Date: Mon, 7 Dec 2026 14:27:29 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
 alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
 dri-devel@lists.freedesktop.org, dwmw2@infradead.org,
 iommu@lists.linux.dev, jgg@ziepe.ca, joro@8bytes.org, kevin.tian@intel.com,
 kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, liviu.dudau@arm.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 oliver.yang@linux.alibaba.com, robh@kernel.org, robin.murphy@arm.com,
 shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
 suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
 wei.guo.simon@linux.alibaba.com, will@kernel.org, xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 28/33] drm/panthor: switch to iova_to_phys_length
Message-ID: <20261207142729.510d95f3@fedora-25.home>
In-Reply-To: <20261207115651.989223-29-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
	<20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
	<20261207115651.989223-29-guanghuifeng@linux.alibaba.com>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon,  7 Dec 2026 19:56:46 +0800
Guanghui Feng <guanghuifeng@linux.alibaba.com> wrote:

> Migrate panthor_mmu to use ops->iova_to_phys_length(ops, iova, iova,
> NULL) instead of the deprecated ops->iova_to_phys. Only the translation
> is needed to probe whether a page is still mapped while walking a
> sparsely unmapped region, so pass NULL as mapped_length to skip the
> length accumulation.
> 
> The failure indication changed from a zero return to PHYS_ADDR_MAX, the
> loop condition is updated accordingly. The two loop predicates are pure
> and side effect free, so they are reordered to keep the multi line
> condition within the 80 column limit.
> 
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>

Reviewed-by: Boris Brezillon <boris.brezillon@collabora.com>

As a side note, we have a potential new use-case for this hook
in panthor (see [1]).

[1]https://lore.kernel.org/dri-devel/20261207132852.4caa3843@fedora-25.home/T/#t

> ---
>  drivers/gpu/drm/panthor/panthor_mmu.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
> index 86d0b8f9e7d7..c434e3bf89da 100644
> --- a/drivers/gpu/drm/panthor/panthor_mmu.c
> +++ b/drivers/gpu/drm/panthor/panthor_mmu.c
> @@ -944,8 +944,11 @@ static void panthor_vm_unmap_pages(struct panthor_vm *vm, u64 iova, u64 size)
>  			 * are out-of-sync. This is not supposed to happen, hence the
>  			 * above WARN_ON().
>  			 */
> -			while (!ops->iova_to_phys(ops, iova + unmapped_sz) &&
> -			       unmapped_sz < pgsize * pgcount)
> +			while (unmapped_sz < pgsize * pgcount &&
> +			       ops->iova_to_phys_length(ops,
> +						       iova + unmapped_sz,
> +						       iova + unmapped_sz,
> +						       NULL) == PHYS_ADDR_MAX)
>  				unmapped_sz += SZ_4K;
>  
>  			/* We're passed the point where we can try to fix things,

