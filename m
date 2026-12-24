Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078233;
	b=acbLpP4AmrsfKK/KRbEShIbQzOVorANf8fING4n2573y0ERjgtTn56QVJPSgRAklMnma
	 mFyFmApe1dukrXDgKjVuruzUHWO/7+jQXPBbq6q6vm0pZUa4tckFHLYl+7kiWLvruyo5d
	 nLl67AAWcOxdkzvLJcYHN95GfNe3zUo1qRwZRPxJ+xRUdpvHmID1DTRLVGSBJzD6DW61x
	 pc6zld99DccTU6uv7zRMOPMtt/YRs2/ZkbGURmCMRKzJofasLsU7MUpY1YJLjB2rlExkz
	 qdtZ4g6+hB0S0aWFz2J86k5nqPaasuLIAlMhnpBZk6MXSD53JKMkAVOG3MbV8IQl3jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078233;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=yk1NOXfXA5L3wNoOOoYZ2fOzvfeyDM1F5114vJ5EypI=;
	b=c/53SZ4l04TTUl6oREMepN2AYCmxeDsAUB8UrJ0IilozE4dqaD6z5okuJ4Zyd4iJPvxg
	 1yUmwf21S6gqNhVZTS00JiKD+n/GYeSruo4RcWRaQVHHt4oLd1eLd//SwobAUgUVNuD42
	 ipGUoqWpPDZaEPIQ4U2IHSOf9xcWBDU4gyeMW56TzUanL4V+GMnL1zoGxADsoKDQChmXh
	 P+KCH2r9Sn+zXFeFvA62970JQhflLvmB6gTVQJcGqn+jmoO0bYdu2yIzU9vvdHn/sEqUH
	 7jGDbstW2vsolQI45soFAwueEU4mYESDcvjV6prhcECFfLli1+V/fIjOs+ZrHiTy48w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=d1x7ra9M;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id F06CD606A31A
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 02:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F06CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=d1x7ra9M
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] swiotlb: skip the pool lookup for no-op sync directions
Date: Thu, 24 Dec 2026 10:09:51 +0800
Message-ID: <20261224020951.2212-1-lirongqing@baidu.com>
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
	s=selector1; t=1798078222;
	bh=yk1NOXfXA5L3wNoOOoYZ2fOzvfeyDM1F5114vJ5EypI=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=d1x7ra9MHzgeeC3trAEB+zXZ3Ro88nMzLG21VGXCqbYvtOKFtHQksHFzdPbVjE/Ho
	 MzOYkFwUarXM/H8EAwX1KFkplRQ8cvbfZZkbt3SUqquUDY5DQCn4nwttrn4KCSXygO
	 n6ZcrtaREMZFT0nqxHi/UJ3z2AQyqwgkXGdomHiAZtCve9gKpuX5kkuFqTJnbZWfZF
	 Nu9x5Eci3CFRHcK8wkzA1WXx7oX1lGG1pXTYaG+r0HGcROHEKeCgrK1xOYaIe3IZ2O
	 hDk1eNsvCyJYzmwnOvTk1GEWIfhfzFLTvnhIPhXJXSF8T69uoOM8TaQd46qnDgz8F0
	 fvyQkR/How9Qw==

From: Li RongQing <lirongqing@baidu.com>

swiotlb_sync_single_for_cpu() only bounces data for DMA_FROM_DEVICE and
DMA_BIDIRECTIONAL buffers, and swiotlb_sync_single_for_device() only for
DMA_TO_DEVICE and DMA_BIDIRECTIONAL ones. The wrappers look up the IO TLB
pool unconditionally and only then discover that there is nothing to do.

With CONFIG_SWIOTLB_DYNAMIC, swiotlb_find_pool() can be expensive: for a
device that has bounced it takes the RCU read lock and linearly scans the
pool lists. A no-op sync should not pay for it at all. Real call sites
hit this constantly: network drivers re-arm received buffers with
dma_sync_single_for_device(..., DMA_FROM_DEVICE), and drivers like
ib_srp and nvme-rdma sync outgoing command buffers with
dma_sync_single_for_cpu(..., DMA_TO_DEVICE). Both are no-ops for
swiotlb bounce buffers yet paid a full pool lookup.

Return early for the no-op direction before the lookup. The behavior is
unchanged for every valid direction, and an invalid direction still
reaches the BUG_ON() check in the __ variants.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 include/linux/swiotlb.h | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/include/linux/swiotlb.h b/include/linux/swiotlb.h
index 5f24edf4..f926f3e 100644
--- a/include/linux/swiotlb.h
+++ b/include/linux/swiotlb.h
@@ -268,8 +268,12 @@ void __swiotlb_sync_single_for_device(struct device *dev, phys_addr_t tlb_addr,
 static inline void swiotlb_sync_single_for_device(struct device *dev,
 		phys_addr_t addr, size_t size, enum dma_data_direction dir)
 {
-	struct io_tlb_pool *pool = swiotlb_find_pool(dev, addr);
+	struct io_tlb_pool *pool;
+
+	if (dir == DMA_FROM_DEVICE)
+		return;
 
+	pool = swiotlb_find_pool(dev, addr);
 	if (unlikely(pool))
 		__swiotlb_sync_single_for_device(dev, addr, size, dir, pool);
 }
@@ -280,8 +284,12 @@ void __swiotlb_sync_single_for_cpu(struct device *dev, phys_addr_t tlb_addr,
 static inline void swiotlb_sync_single_for_cpu(struct device *dev,
 		phys_addr_t addr, size_t size, enum dma_data_direction dir)
 {
-	struct io_tlb_pool *pool = swiotlb_find_pool(dev, addr);
+	struct io_tlb_pool *pool;
+
+	if (dir == DMA_TO_DEVICE)
+		return;
 
+	pool = swiotlb_find_pool(dev, addr);
 	if (unlikely(pool))
 		__swiotlb_sync_single_for_cpu(dev, addr, size, dir, pool);
 }
-- 
2.9.4

