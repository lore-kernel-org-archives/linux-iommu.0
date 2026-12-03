Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310132;
	b=Ca1h0Xj9Lpe6jA0Q7x/YGavsV0zL+qU8JjnC2bDz9NUVJ4dE3ANuWy2RGfh7Gnuo/A9j
	 df/3j3t34vNFpSYbE51ctA4T5UwkZsFHctfNH2YwisWvaGHmpIlU8Pp+FPuKxc6k8MA+h
	 dPAR/3CxvbDT3OzB97yjoiByk0ZMQOM137Zo3CzjEkuB/fZnIPmA0SV82OC+L3RjPVSi4
	 U3lULEbn8mHoD/9aOFajfi9bRqIcFXZU/aBIXOadlhXCHYkecvDzKkAR3iyWs2kZItZO/
	 xnXePfqS3G7DEduHP2dK8khHZ8BRjLOb9lUqaGK2ol+EhGKWWm0HcQcY8HgOnarc9eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310132;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Y1vPUUhHdd8h3T9efWf3in9xbht389fucPQBuI1od0k=;
	b=WQOO9SX6Tr8xMg9jAxnBhqoH6maTO58cDSNgLiHAYX2tUnIFnW/7NgDkNCrzCZWuriqR
	 ZFPjRVD3PbOJLdcOaF6M1a1dmHVBwA4H1VR9NsxUnRMujMLTTzQrUovJzJN45WpY1vEAo
	 UMZLitFwi+z+Zt9EajGZOzyeYpldTYUOFPgu8k99oFRa3qHS72oqKWUGzQ8d9aVnK1H+a
	 SkUwISQoTFHBVgl/L6ynryvXllvQU3iR1dPEtNVEpq9qOFFJhXNXZ/p7r2ZXTWLLDFNix
	 WrNdjy5/SiFKBnV/ORHf13dZzbbfnA2y+edBFgOJMqqMRphI+/ImL8QajsizNbt9f8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MXKr234R;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D04606A336
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 15:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D04606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MXKr234R
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796310127; h=Message-ID:Date:MIME-Version:Subject:From:To:Content-Type;
	bh=Y1vPUUhHdd8h3T9efWf3in9xbht389fucPQBuI1od0k=;
	b=MXKr234Rp178UTri1GrhcZn6bWw5i58vqDTDvTrIIf0m7QMVMqaapY1EYRRza+Ubgsn0HIgjpcbNcEJLuDapFpIOUk/Dl8rDGhAfWtJYuM68KYHrtU0mtX735rRXYp3gLTnkLZEg4h2/OBwuXQDOGSXcNFaF2hNhewx/kB+4a2s=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGEYkgy_1796310125;
Received: from 30.221.134.218(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGEYkgy_1796310125 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 23:02:06 +0800
Message-ID: <3e4145db-15e7-4165-bfec-28d2dc95563b@linux.alibaba.com>
Date: Thu, 3 Dec 2026 23:02:04 +0800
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
Subject: Re: [PATCH v7 0/3] iommufd: Recommended reservations query and opt-in
 IOAS reservation
From: "guanghuifeng@linux.alibaba.com" <guanghuifeng@linux.alibaba.com>
To: jgg@nvidia.com
Cc: alex@shazbot.org, iommu@lists.linux.dev, jgg@ziepe.ca, joro@8bytes.org,
 kevin.tian@intel.com, kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
 robin.murphy@arm.com, will@kernel.org
References: <179502940167.3851267.4719665473088413793.b4-review@b4>
 <20261119070905.1336240-1-guanghuifeng@linux.alibaba.com>
In-Reply-To: <20261119070905.1336240-1-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Jason

A gentle reminder on this series. v7, sent on Nov 19, addressed the
 >= ULONG_MAX bounds check you pointed out in your review of v6.

Please let me know if anything else is needed --
further changes, more information, or a RESEND -- and I'll follow up
promptly.

Thank you very much for all the review so far.

Best regards
Guanghui Feng




在 2026/11/19 15:09, Guanghui Feng 写道:
> This series lets userspace learn which IOVA ranges the kernel
> recommends avoiding for a device, and optionally feed them back so
> the IOAS allocator enforces them.
> 
> The motivating case is a PCI device behind a PCIe switch: DMA using
> IOVAs that fall inside the host bridge MMIO windows may be misrouted
> as peer-to-peer traffic instead of reaching the root complex for IOMMU
> translation.  The DMA IOVA layer already avoids these windows
> internally, but passthrough userspace had no way to learn about them.
> Per commit cd2c9fcf5c66 ("iommu/dma: Move PCI window region reservation back into dma specific path.")
> this information must not be forced through the IOMMU reserved-region
> API, so the series is fully opt-in:
> 
>    Patch 1 adds iommu_for_each_pci_mmio_window(), a callback-based
>    iterator in the IOMMU core, and refactors dma-iommu.c to share it.
> 
>    Patch 2 adds IOMMU_GET_RECOMMENDED_RESERVATIONS, a per-device query
>    returning recommended ranges (currently PCI host bridge MMIO
>    windows) as struct iommu_iova_range entries.  Advisory only.
> 
>    Patch 3 adds IOMMU_IOAS_RESERVE_IOVAS, letting userspace send
>    chosen ranges back in to restrict the IOAS allocator: reserved
>    ranges disappear from IOMMU_IOAS_IOVA_RANGES and are rejected by
>    mapping.  Overlapping reservations are permitted, so the same
>    ranges recommended for several devices behind one host bridge can
>    each be reserved independently.
> 
> Typical flow: bind device -> query recommendations -> reserve chosen
> ranges -> map.  Userspace that ignores the new ioctls sees no
> behaviour change.
> 
> [1] https://lore.kernel.org/all/20260921115513.GK11599@ziepe.ca/
> [2] https://lore.kernel.org/all/20261027182947.GI1685504@ziepe.ca/
> [3] https://lore.kernel.org/all/20261027183418.GJ1685504@ziepe.ca/
> 
> v6: https://lore.kernel.org/all/20261028090453.2392991-1-guanghuifeng@linux.alibaba.com/
> v5: https://lore.kernel.org/all/20261028071906.2325378-1-guanghuifeng@linux.alibaba.com/
> v4: https://lore.kernel.org/all/20261025133000.205508-1-guanghuifeng@linux.alibaba.com/
> v3: https://lore.kernel.org/all/20261004162213.3787623-1-guanghuifeng@linux.alibaba.com/
> v2: https://lore.kernel.org/all/20260921103922.1113752-1-guanghuifeng@linux.alibaba.com/
> v1: https://lore.kernel.org/all/20260921070234.897736-1-guanghuifeng@linux.alibaba.com/
> 
> Changes since v6:
> - Patch 3: use > ULONG_MAX instead of >= ULONG_MAX for the range
>    bounds check.  struct iommu_iova_range is an inclusive [start, last]
>    interval and ULONG_MAX is a valid upper bound (iopt_table_add_domain()
>    reserves up to ULONG_MAX), so >= wrongly rejected ranges ending at
>    ULONG_MAX.  Per Jason's review of v6.
> 
> Changes since v5:
> - Patch 3: reject ranges with start or last >= ULONG_MAX with
>    -EOVERFLOW, matching the existing checks in IOMMU_IOAS_MAP/UNMAP/
>    COPY; on 32-bit kernels such ranges would be silently truncated
>    when passed to iopt_reserve_iova(), and a wrapped pair could even
>    insert an inverted node into the reserved interval tree (reported
>    by the Sashiko AI review of v5).
> - Patch 3: drop the iommufd_ucmd_respond() call - all fields of
>    struct iommu_ioas_reserve_iovas are inputs and the handler never
>    modifies them, matching iommufd_ioas_allow_iovas() which also
>    returns directly (reported by the Sashiko AI review of v5).
> 
> Changes since v4 (all per Jason's review [2][3]):
> - Patch 1: drop the single-pointer wrapper struct in dma-iommu.c and
>    pass the iova_domain directly as callback data.
> - Patch 1: drop the typedef kdoc and trim the iterator kdoc to the
>    essential description.
> - Patch 1: WARN_ON(!bridge) instead of a silent check; inline the
>    start/end temporaries.
> - Patch 2: reuse struct iommu_iova_range instead of adding a new
>    per-window struct.
> - Patch 2: rename away from PCI-specific naming: the interface is now
>    IOMMU_GET_RECOMMENDED_RESERVATIONS reporting recommended reserved
>    regions, with PCI host bridge MMIO windows as the first source.
> - Patch 3 (new): add IOMMU_IOAS_RESERVE_IOVAS so userspace can send
>    the ranges back in to create a restriction for the allocator, as
>    requested in [3].  The NULL-owner cleanup in iopt_destroy_table()
>    is no longer conditional on CONFIG_IOMMUFD_TEST since production
>    userspace can now create such reservations.
> 
> Changes since v3:
> - Helper redesigned as a callback iterator shared with dma-iommu.c
>    (v4 changes).
> 
> Changes since v2:
> - Redesign from forced reservation to opt-in query (v3 changes).
> 
> The suggested removal of the now-redundant IOMMU_TEST_OP_ADD_RESERVED
> selftest op (switching the selftests to IOMMU_IOAS_RESERVE_IOVAS for
> coverage) will follow as a separate patch.
> 
> Guanghui Feng (3):
>    iommu: Add iommu_for_each_pci_mmio_window() iterator
>    iommufd: Add IOMMU_GET_RECOMMENDED_RESERVATIONS ioctl
>    iommufd: Add IOMMU_IOAS_RESERVE_IOVAS ioctl
> 
>   drivers/iommu/dma-iommu.c               | 22 +++++---
>   drivers/iommu/iommu-priv.h              | 17 ++++++
>   drivers/iommu/iommu.c                   | 37 +++++++++++++
>   drivers/iommu/iommufd/device.c          | 65 ++++++++++++++++++++++
>   drivers/iommu/iommufd/io_pagetable.c    |  7 ++-
>   drivers/iommu/iommufd/ioas.c            | 51 +++++++++++++++++
>   drivers/iommu/iommufd/iommufd_private.h |  2 +
>   drivers/iommu/iommufd/main.c            |  7 +++
>   include/uapi/linux/iommufd.h            | 73 +++++++++++++++++++++++++
>   9 files changed, 271 insertions(+), 10 deletions(-)
> 

