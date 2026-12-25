Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798169922;
	b=2VNkjdx1x63IEe1/5kldxtbrb9apbe8uaQ+Oqjx9VhIdrU7KuTI9opo8B8lvQfU/2kKO
	 NeLhCCvQprmwbAO8l5lRt5FLX6nNLKdD7a1CHPnBq8UxetVrHFlT9Y+t7RbfjVIQ9sx4P
	 TwlAQSz5rM0oo6JPz+Ek+09Dn8UO+jTCDyUfv8+ZTbiZrchR3aGcq6nJvG4qM+C9X61Tn
	 6vCAUy2WRJ1lfL76IcR38zLOUTabGmRmzafPfTeKSqYUf32Cf5ujcGzmSMTkh22Wg/7in
	 7I2wxITUQkzepO7QxQ1P+5ntsy6dYiMLCuoSsVBkffqBeOqdHPHeWzyzLOZcF69lz3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798169922;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=D4ua9KMrPG7a9ai17fMFto0x/JXYwkEMIKU0jvWxX/s=;
	b=0kWtKIt9o+Om6l266RWyjNhzHHtI4pG5wAJ0XMOav8g1wHkQC/K22kUlC54wMJTlhFhr
	 xQVt7ZsTrTsGzjGyXsZA6tg/W7tAqDHPk7hHZOSAUI+m5YbZa4I9Du4rkvtJLdRIm+ph1
	 KQzYOyAovE1HwlROi24AOfmNybDhsFL17n0gibSVpfASIk/4aIylfw9gEjKZmrPHU0Hyx
	 Y+syuQ7ynlTJMhCFxA4kmFKbF54NZV7PJGjrXmA6/Po8Xn7pfhX/sfHplU/G4hstxKwJk
	 JuJ6SbwtzOMf2A/xbzVaq5qyQtWB2am9G04bpyj2BkChByazOtuxHFyFaCxOlY07OQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=fxBhY6r6;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id C5A67606A31A
	for <iommu@lists.linux.dev>; Fri, 25 Dec 2026 03:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A67606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=fxBhY6r6
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH v2] dma-direct: merge the unmap sync into swiotlb_tbl_unmap_single()
Date: Fri, 25 Dec 2026 11:38:19 +0800
Message-ID: <20261225033819.2309-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjhj-exc6.internal.baidu.com (172.31.3.16) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798169912;
	bh=D4ua9KMrPG7a9ai17fMFto0x/JXYwkEMIKU0jvWxX/s=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=fxBhY6r6Uro846+Yv20eJiQ7vBTtlzmI/l0ffCdiciIFPndfeuxsLxuwcYSooUJdf
	 q5yeDhwFJRP/6xlTv8EKS4cVXs030dTIzxXuQuZvPgIMqL5wJzU/SovWPAFuKKJW6y
	 aHNrRDhbrz55u7giKmnXq0D9U0X4M1ysnn5hDwxLfjDHGoWZorvoqL6A/NfWinwETk
	 yxPmbdm1UvcluW0qv7orilUSOJfO3hjJgXdYCqC+lJlOMQ8S0YB4G5ZvPlKKq3ngkJ
	 dRto4voL1j3cCWaeYwXKvH7Ex4dwA/vI9sWUGrF11UBc0+BRsCyjv+h2upVXCNrN7Z
	 24yyRKl0Y3hQw==

From: Li RongQing <lirongqing@baidu.com>

A streaming unmap looks up the IO TLB pool twice for the same physical
address: once in the sync-single-for-cpu step and once again in
swiotlb_tbl_unmap_single(). With CONFIG_SWIOTLB_DYNAMIC, the
swiotlb_find_pool() lookup can be expensive: for a device that has
bounced it takes the RCU read lock and linearly scans the pool lists,
so an unmap pays that cost twice.

Restructure dma_direct_unmap_phys() so that the sync step keeps only
the CPU-side cache maintenance, which is factored out into
dma_direct_sync_phys_for_cpu(), and call swiotlb_tbl_unmap_single()
without forcing DMA_ATTR_SKIP_CPU_SYNC. Unless that attribute is set,
__swiotlb_tbl_unmap_single() then copies the data out of the bounce
buffer for DMA_FROM_DEVICE and DMA_BIDIRECTIONAL mappings before
releasing the slots, which is exactly what the sync step used to do;
the sync step no longer looks the pool up at all.

A single unmap therefore performs one pool lookup instead of two,
whether or not the buffer was bounced, and a bounced unmap makes one
out-of-line call instead of two. This matches the structure of
iommu_dma_unmap_phys(), which also relies on swiotlb_tbl_unmap_single()
for the copy-back.

This continues the lookup reduction started by commit 7296f2301a05
("swiotlb: reduce swiotlb pool lookups").

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
Diff with v1: drops that lookup and lets swiotlb_tbl_unmap_single() do the pool lookup and bounce copy-back itself. 

 kernel/dma/direct.h | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/kernel/dma/direct.h b/kernel/dma/direct.h
index a7adadb..76ccfdd 100644
--- a/kernel/dma/direct.h
+++ b/kernel/dma/direct.h
@@ -69,19 +69,27 @@ static inline void dma_direct_sync_single_for_device(struct device *dev,
 	}
 }
 
-static inline void dma_direct_sync_single_for_cpu(struct device *dev,
-		dma_addr_t addr, size_t size, enum dma_data_direction dir,
-		bool flush)
+static inline void dma_direct_sync_phys_for_cpu(struct device *dev,
+						phys_addr_t phys, size_t size,
+						enum dma_data_direction dir,
+						bool flush)
 {
-	phys_addr_t paddr = dma_to_phys(dev, addr);
-
 	if (!dev_is_dma_coherent(dev)) {
-		arch_sync_dma_for_cpu(paddr, size, dir);
+		arch_sync_dma_for_cpu(phys, size, dir);
 		if (flush)
 			arch_sync_dma_flush();
 		arch_sync_dma_for_cpu_all();
 	}
+}
+
+static inline void dma_direct_sync_single_for_cpu(struct device *dev,
+						  dma_addr_t addr, size_t size,
+						  enum dma_data_direction dir,
+						  bool flush)
+{
+	phys_addr_t paddr = dma_to_phys(dev, addr);
 
+	dma_direct_sync_phys_for_cpu(dev, paddr, size, dir, flush);
 	swiotlb_sync_single_for_cpu(dev, paddr, size, dir);
 }
 
@@ -97,9 +105,8 @@ static inline void dma_direct_unmap_phys(struct device *dev, dma_addr_t addr,
 
 	phys = dma_to_phys(dev, addr);
 	if (!(attrs & DMA_ATTR_SKIP_CPU_SYNC))
-		dma_direct_sync_single_for_cpu(dev, addr, size, dir, flush);
+		dma_direct_sync_phys_for_cpu(dev, phys, size, dir, flush);
 
-	swiotlb_tbl_unmap_single(dev, phys, size, dir,
-					 attrs | DMA_ATTR_SKIP_CPU_SYNC);
+	swiotlb_tbl_unmap_single(dev, phys, size, dir, attrs);
 }
 #endif /* _KERNEL_DMA_DIRECT_H */
-- 
2.9.4

