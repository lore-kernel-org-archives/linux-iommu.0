Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514540;
	b=lTvJPCbSyREtbydokOQcoLqQrSv3e6YpUcDexivWemizfC7r286IEv24b+NCSEhghKT3
	 S1P2b60BJ38QInWn6Nv/2IMiVoW66wGxIxTD3yu3DbfSxzoWOMkYUAaRQ/HsCtWXNoxqN
	 Us3Npg996m25mJPymyGRZ5HieUh8zAz7xPbRRNTPaWLLSYGs70KpKCIhC2qHT29u+50+U
	 wMkCB69bbzdZ9Hpc7/k1My7mXqXpYNnBwsYYwCZI6Lrr1x9H7dKVY/fdtZlRlaJzjA1Q6
	 PrW2je+91hFOL763brfBQzMmq5AkVn+t5/jp3kbe2QkQfRy1OCmWxRDT5BCXIN+1dyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514540;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:DKIM-Signature;
	bh=xeJlZBdo8dd7mLffCbHVpCMtuwzFOfh7CtwVTA6D2ds=;
	b=11WCEfyY0pwD1XX4PJssFyLIaPNvC/lHaH9J4jiwJlHo0/qpd4HQaYaaQ8pK3J3tWMa9
	 NEzyb4BnCLFNqC2bevFowaSwKQddOdx2bQQUCda9bKYCA4n5s7L541UHXNUz2L2KDHEea
	 YwDu2SNpP6Bu7KUlGoHldvC+RE03uyFCf/6RXUWX6+P2IwLTIUvAYfQTmBthvPy5nJ8JT
	 HyuV6aDZVBq0uJozSLQd0Yf769UCTNXi4WbTraYnyDmhIpqeHUcAbre/OD7TNIjPsZQ5j
	 E+Veaz8+XPszMuX8skJpW37SHu/qZxR+F8uRh8B62sJVkcQRaDOdHlXvsA+WbwGPsyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=oXDclwhU;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id B0549606A683
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 03:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0549606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=oXDclwhU
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH 1/2] swiotlb: allocate the slot array with kvmalloc
Date: Tue, 29 Dec 2026 11:22:02 +0800
Message-ID: <20261229032203.2391-2-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261229032203.2391-1-lirongqing@baidu.com>
References: <20261229032203.2391-1-lirongqing@baidu.com>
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
X-ClientProxiedBy: bjhj-exc5.internal.baidu.com (172.31.3.15) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798514535;
	bh=xeJlZBdo8dd7mLffCbHVpCMtuwzFOfh7CtwVTA6D2ds=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=oXDclwhURsz31rMRScyzdLrTVzRQqBZ/bQJYf8Uuk+lDMB/toc9oZZ4VTbEIvoASz
	 ucogvJ90zGAoTYA1VqltTLT7p+LuWc7EbGqL8L4ZogetvBqZrNpkEVCzlGwjnIhgEy
	 FVB4KGrTsBkL9gqdL4HL+HPtU/3i/06EIhyPJrBSrzEqwFXxeGUtSLQD6vBt4Fdlub
	 hcfLaBvIr158Uve9FRo39kVUCy/thvKoVWw0qHaeQiNmr/wvLPTTA5bdJ6imO0bOHK
	 VQwK2HX/i6iylXkCCXAUYM8QIWmh4i2cvdn7eN0Nkj8BDtj68fam3uMFa2FXxBMy/b
	 Zpi49AVAkB3uA==

From: Li RongQing <lirongqing@baidu.com>

The slot array of a dynamically allocated pool is obtained with
__get_free_pages() and must therefore be physically contiguous even
though it is CPU-side metadata only (24 bytes per slot on 64-bit
systems) that is never used for DMA.  On a fragmented system the
order-4 allocation for a 4 MiB pool's 48 KiB slot array can fail after
the TLB buffer (order 10) has already been allocated, making the whole
pool allocation fail even though a smaller pool would fit.  Dynamic
pools and the late default pool are both limited to a single
MAX_PAGE_ORDER-sized TLB buffer, so on 4 KiB-page systems the slot array
never exceeds 48 KiB.

Allocate the slot array with kvmalloc(), which falls back to vmalloc()
when contiguous pages cannot be found, and free it with kvfree(), so
the allocation order no longer has to be recomputed when freeing.  The
late default pool's slot array is switched to kvzalloc() for the same
reason; the boot-time default pool keeps its memblock allocation,
since slab is not available when it is created, and the
reserved-memory pool already uses kvzalloc().

The transient pool path passes GFP_NOWAIT; it covers at most
IO_TLB_SEGSIZE slots (128 * 24 = 3 KiB), which does not exceed a page,
so kvmalloc() serves it from the kmalloc slab path and never reaches
the vmalloc() fallback.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 kernel/dma/swiotlb.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 5ac9a0e..3dab89b 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -632,7 +632,7 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 {
 	struct io_tlb_pool *mem = &io_tlb_default_mem.defpool;
 	unsigned long nslabs = ALIGN(size >> IO_TLB_SHIFT, IO_TLB_SEGSIZE);
-	unsigned int order, area_order, slot_order;
+	unsigned int order, area_order;
 	bool leak_pages = false;
 	unsigned int nareas;
 	unsigned char *vstart = NULL;
@@ -703,9 +703,7 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	if (!mem->areas)
 		goto error_area;
 
-	slot_order = get_order(array_size(sizeof(*mem->slots), nslabs));
-	mem->slots = (void *)__get_free_pages(GFP_KERNEL | __GFP_ZERO,
-					      slot_order);
+	mem->slots = kvzalloc_objs(*mem->slots, nslabs);
 	if (!mem->slots)
 		goto error_slots;
 
@@ -726,7 +724,7 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 	return 0;
 
 error_decrypt:
-	free_pages((unsigned long)mem->slots, slot_order);
+	kvfree(mem->slots);
 error_slots:
 	free_pages((unsigned long)mem->areas, area_order);
 error_area:
@@ -779,7 +777,7 @@ void __init swiotlb_exit(void)
 		free_pages((unsigned long)mem->areas, area_order);
 		if (!leak_pages)
 			free_pages(tbl_vaddr, get_order(tbl_size));
-		free_pages((unsigned long)mem->slots, get_order(slots_size));
+		kvfree(mem->slots);
 	} else {
 		memblock_free(mem->areas,
 			array_size(sizeof(*mem->areas), mem->nareas));
@@ -959,7 +957,6 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
 		gfp_t gfp)
 {
 	struct io_tlb_pool *pool;
-	unsigned int slot_order;
 	void *tlb_vaddr;
 	struct page *tlb;
 	size_t pool_size;
@@ -987,9 +984,7 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
 		tlb_size = nslabs << IO_TLB_SHIFT;
 	}
 
-	slot_order = get_order(array_size(sizeof(*pool->slots), nslabs));
-	pool->slots = (struct io_tlb_slot *)
-		__get_free_pages(gfp, slot_order);
+	pool->slots = kvmalloc_objs(*pool->slots, nslabs, gfp);
 	if (!pool->slots)
 		goto error_slots;
 
@@ -1029,10 +1024,9 @@ static void swiotlb_dyn_free_work(struct work_struct *work)
 {
 	struct io_tlb_pool *pool =
 		container_of(to_rcu_work(work), struct io_tlb_pool, dyn_free);
-	size_t slots_size = array_size(sizeof(*pool->slots), pool->nslabs);
 	size_t tlb_size = pool->end - pool->start;
 
-	free_pages((unsigned long)pool->slots, get_order(slots_size));
+	kvfree(pool->slots);
 	swiotlb_free_tlb(pool->vaddr, tlb_size, pool->cc_shared);
 	kfree(pool);
 }
-- 
2.9.4

