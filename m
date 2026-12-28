Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469298;
	b=rYg4FGiHQKpOnzwJxH0AM3G7cbs6blIzaYpyM2gaX4/9nhFwGXJEKQNwb4+3wkjhlu8+
	 tbo6ZCzhsPal4HcoUEINEr1+/7if5O2J4RB5lIiMtIMBtFM4IReMoZmSX50GRSWKXTdeF
	 Kx7OfZwZD+ctYwF/LcoAQb5Qf/m8u1xer0tivK9n5yBEtonYgYQv/U+kr+v9mc471VYuY
	 aEd6fMb2jQupToD40rUP+T9DfO5z0LXAOiBVFvR//4cm3fJxOihk8JLIbzmoXNzX/+VUG
	 zanYIHkdBebsws7FWz1eHL1otmHxO9PFS00lMYAtNVo6eoGdDDsR+8YsJjrZdngCtnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469298;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Q8qgfy9cKg0Uo0/k04UIUyPaVCR5FUHkeF5WJVCixjU=;
	b=IpgCQod88hYQmfDXWTdnr7wgpHupdVrZb3OTuR6/bLgrn+erRbhnjAEdgE9L6WNHqNqJ
	 q4dZVD/lYPh07RhhKRZFGi1vgB42AfSFwAkiCG58oCUC+rnSsy1nqZVpSfx9Kf83T212f
	 F9+l3YPb2cSX3ABgbOsBYyHiMWW9+yQZJ6NUzYwjXej/gcckTG24Ma7rh4J+PESTXqJrm
	 Z+CID+fsRTvsJfUh5WeG3lYX7UOTjbW1BBYBtoZWGga3bqDVlFm1MYZvzZnSW1cFt+Jb7
	 LAY8SH2svBNHYaU+PEC8RtBiGZk7PdKc0Y5YlO1LtDHvrCp7Q04OjLvQqJ05BJBJNZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LC9J8XfT;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EC2606A685
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 14:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EC2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LC9J8XfT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798469297; x=1830005297;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Q8qgfy9cKg0Uo0/k04UIUyPaVCR5FUHkeF5WJVCixjU=;
  b=LC9J8XfTYoRV8sBoAJ++KBX8TjtFhl3I7VKGIgYiCVaocljOAJVjesqj
   mI2VVz+wD+LO0WZS1BwfWC0NBoQFJlZbFKZv0sPTy1rsK5ZBt/MWsTklB
   h7mwS09OVFBDpEfbqu+z14nlOqzxyoj48+UsWZYsZ9b3sjIoumVTdNEj/
   SjnbHFAdzAbPXVl6IjIqHhyg0w3JiZgAlY8/SJJ3GdYRix+lktgqVgmnK
   v5/m495rt3rbSQtWxt1z0yDCjEN5rEl0wze297geuIaH8oTsrrIZS9MNz
   i1CYLl2/4E4P9tzPmi9kqMChY5MFd0PMPSmkoXy6IG7spPbPdkoZ+XF0R
   Q==;
X-CSE-ConnectionGUID: hchsVMfnRbO6DDGwlHbewg==
X-CSE-MsgGUID: /M94Ypo0Sti5hO+6T+6r3g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7290702"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7290702"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 06:48:17 -0800
X-CSE-ConnectionGUID: eL3GXSpVTGylaAKupzaHmQ==
X-CSE-MsgGUID: ddCn8hdfQMyrR43vuj4sbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="17068123"
Received: from ubuntu.bj.intel.com ([10.238.152.72])
  by fmviesa003.fm.intel.com with ESMTP; 28 Dec 2026 06:48:15 -0800
From: Jun Miao <jun.miao@intel.com>
To: m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	jun.miao@intel.com
Cc: iommu@lists.linux.dev
Subject: [PATCH] dma: swiotlb: Avoid redundant store to dev->dma_uses_io_tlb
Date: Mon, 28 Dec 2026 22:46:39 +0800
Message-Id: <20261228144639.1142795-1-jun.miao@intel.com>
X-Mailer: git-send-email 2.32.0
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With CONFIG_SWIOTLB_DYNAMIC, swiotlb_find_slots() sets
dev->dma_uses_io_tlb on every successful allocation, although the flag
is only ever cleared in swiotlb_dev_init(). At the same time,
swiotlb_find_pool() reads the flag on every unmap and sync of a
streaming mapping.

When many CPUs map through the same device at a high rate, the
unconditional store pulls the cache line into exclusive state on the
mapping CPU and invalidates it on all other CPUs, so the line moves
between CPUs on every mapping and every unmap and sync on another CPU
misses on it. dev->dma_io_tlb_mem, which is read on every map, unmap
and sync, sits next to the flag in struct device and is very likely in
the same cache line, so it is slowed down as well.

The effect is large in confidential guests, where all streaming DMA is
bounced through swiotlb. In a TDX guest with 208 vCPUs and a 32-queue
virtio-net device (vhost-net backend), pktgen sending minimum-size
packets from 32 threads reaches:

  without this patch:  6.56 Mpps
  with this patch:    21.03 Mpps

A system-wide profile of the run without this patch:

  59.75%  [k] default_idle_call
  22.47%  [k] _raw_spin_unlock_irqrestore <-swiotlb_search_pool_area()
   5.01%  [k] swiotlb_find_slots
   2.51%  [k] __pv_queued_spin_lock_slowpath
   2.43%  [k] dma_unmap_phys
   1.83%  [k] __tdcall_saved_ret
   0.97%  [k] sg_init_table
   0.68%  [k] __local_bh_enable_ip
   0.62%  [k] pktgen_thread_worker

Only store the flag if it is not set yet. If the store is skipped, this
CPU has already observed the earlier store, and the full barrier that
follows is cumulative, so the ordering that the existing comment
describes still holds.

Signed-off-by: Jun Miao <jun.miao@intel.com>
---
 kernel/dma/swiotlb.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index db65e8713958..db7ebc7e4484 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -1393,7 +1393,12 @@ static int swiotlb_find_slots(struct device *dev, phys_addr_t orig_addr,
 	inc_transient_used(mem, pool->nslabs);
 
 found:
-	WRITE_ONCE(dev->dma_uses_io_tlb, true);
+	/*
+	 * The flag is never cleared once set. Avoid dirtying the cache line,
+	 * which swiotlb_find_pool() reads on every unmap and sync.
+	 */
+	if (!READ_ONCE(dev->dma_uses_io_tlb))
+		WRITE_ONCE(dev->dma_uses_io_tlb, true);
 
 	/*
 	 * The general barrier orders reads and writes against a presumed store
@@ -1403,6 +1408,8 @@ static int swiotlb_find_slots(struct device *dev, phys_addr_t orig_addr,
 	 * First, the store to dev->dma_uses_io_tlb must be ordered before the
 	 * presumed store. This guarantees that the returned buffer address
 	 * cannot be passed to another CPU before updating dev->dma_uses_io_tlb.
+	 * If the store was skipped above, the barrier is cumulative, so the
+	 * earlier store that this CPU observed is ordered the same way.
 	 *
 	 * Second, the load from mem->pools must be ordered before the same
 	 * presumed store. This guarantees that the returned buffer address
-- 
2.43.0

