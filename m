Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078243;
	b=evccfZq66YrnK0ugdoFezitdvE4Bjo0YpOGqR/mLiwYvM1IM6c2dLa3Uhl5BtjU4qLaW
	 oV8gpBWsDKBccgVR9+8aJ6Ck72gBOD03bf8DZa9AzFiQMmdgK0PAytmRISGVFcS24LqNL
	 okENYbxLE8ObMblQuwqPQApH1LXCtE5EBUZB9MU2+24Q7+wSL9xdBe9/UoHcPtLPzKRsk
	 TBYM2Hp8HLDydoUkkQm+IvpRBwB9iClSpcQknNliN1T9xbpRIrEgvyRcQ4l1xCmlscorY
	 UBIEUaiuajS04OjiqDCDKeKFPHT/zd4HnUeIG/LUI1voj+eAH7HcG2MaoPJTkmGtm/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078243;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=DJKsNhi89X2IZiPxfmbFQj+1mkrtiTaTxLS6+ZnMfnA=;
	b=JMaqGJlCr3Qjyt/IcgitL2AmIjHh4IKhGEIxTH0Lu45L+CauyN4A6RPdtbUo9Tqa5Qus
	 aiD/qOLl6p1HdpAFRC8S98TTh1wlz6waagOFo1l6YwhN/tN8Sym3DAWIVLKpMJ5yEB3Zh
	 PbsANwG4RblBUacR1cRj+Nmei9fuxBb5zqWtIx2lxQYlUSTshr1w7LFLh6rPCBI0zHu4T
	 Cr7w6+l6wDE9xJ+DFltryT/5EIR/4QvA9pubAtxhYxTLrZ11Mznu1SoJX7GDCgyKN2Tc9
	 Jko7NvRR1jejPXNIP1apvoEEzVPQwZe3mpBfJ+IlqOaJADWIAKafy/zRFi1l5WaErVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=NslmyIPy;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id A0CDD606A31A
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 02:10:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=NslmyIPy
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] dma-direct: look up the swiotlb pool once per unmap
Date: Thu, 24 Dec 2026 10:10:32 +0800
Message-ID: <20261224021032.2348-1-lirongqing@baidu.com>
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
X-ClientProxiedBy: bjhj-exc12.internal.baidu.com (172.31.3.22) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798078241;
	bh=DJKsNhi89X2IZiPxfmbFQj+1mkrtiTaTxLS6+ZnMfnA=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=NslmyIPyeNOWsn1oTDyuY4pSKkrHK3Mn5EjwMKJdR86N/NAvZjmfkxYHCqVBXB9Bj
	 x1CFM//yME124BkirSi2MA5eRhCWbvbS5+H38JPON5QE3pgQL+RUicAI8llEktFuvb
	 FoDrt2BQDmEODHCyzGc0xNIGJwremIXJoEc4Pyhod0AEuKVqEqLpkNSH1nCpB+uQdh
	 Iq+AO5K11PaY+PrlvJqFpqZDZsQVYVGhIE3WdQJpXWT+AG4qh9eNI54pyTduXq6VJq
	 eYYwIFPzsPKso7D5GlF689W1RvI0emtcw7bFWFbguf2Bfos3+aePqH8XKAP+mlPJhM
	 XnP0FiEaR8DeQ==

From: Li RongQing <lirongqing@baidu.com>

A streaming unmap looks up the IO TLB pool twice for the same physical
address: once in the sync-single-for-cpu step and once again in
swiotlb_tbl_unmap_single(). With CONFIG_SWIOTLB_DYNAMIC, the
swiotlb_find_pool() lookup can be expensive: for a device that has
bounced it takes the RCU read lock and linearly scans the pool lists,
so an unmap pays that cost twice.

Look the pool up once in dma_direct_unmap_phys() and use it for both
the sync step and the release. The CPU-side cache maintenance stays
unconditional, and the swiotlb sync part is skipped entirely when the
address is not in any pool, which is what swiotlb_sync_single_for_cpu()
would conclude anyway after its own lookup. A single unmap therefore
performs one pool lookup instead of two, whether or not the buffer was
bounced.

This continues the lookup reduction started by commit 7296f2301a05
("swiotlb: reduce swiotlb pool lookups").

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 kernel/dma/direct.h | 38 ++++++++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/kernel/dma/direct.h b/kernel/dma/direct.h
index a7adadb..f667692 100644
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
 
@@ -90,16 +98,26 @@ static inline void dma_direct_unmap_phys(struct device *dev, dma_addr_t addr,
 		bool flush)
 {
 	phys_addr_t phys;
+	struct io_tlb_pool *pool;
 
 	if (attrs & (DMA_ATTR_MMIO | DMA_ATTR_REQUIRE_COHERENT))
 		/* nothing to do: uncached and no swiotlb */
 		return;
 
 	phys = dma_to_phys(dev, addr);
-	if (!(attrs & DMA_ATTR_SKIP_CPU_SYNC))
-		dma_direct_sync_single_for_cpu(dev, addr, size, dir, flush);
+	pool = swiotlb_find_pool(dev, phys);
+
+	if (!(attrs & DMA_ATTR_SKIP_CPU_SYNC)) {
+		dma_direct_sync_phys_for_cpu(dev, phys, size, dir, flush);
+
+		if (pool)
+			__swiotlb_sync_single_for_cpu(dev, phys, size, dir,
+						      pool);
+	}
 
-	swiotlb_tbl_unmap_single(dev, phys, size, dir,
-					 attrs | DMA_ATTR_SKIP_CPU_SYNC);
+	if (pool)
+		__swiotlb_tbl_unmap_single(dev, phys, size, dir,
+					   attrs | DMA_ATTR_SKIP_CPU_SYNC,
+					   pool);
 }
 #endif /* _KERNEL_DMA_DIRECT_H */
-- 
2.9.4

