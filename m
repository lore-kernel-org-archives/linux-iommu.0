Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798431646;
	b=sGa01b0M9uAgdaB1Jpwfg4O8XSb3kmX+L/rCoQeBjxPgVh/OQePHCQWHGa6Hx9aPm6Nn
	 yyJSgHyNLi+KhG3AvOxhoqhVQN/om3VIADP4k6px/QplfFJIFBHUgXBqaF+MT7puSURa/
	 VygAZkQYMc2OmvG6JgJIHBpgAKZ6uR948EQuNABgElKXx25dDZp/QyDpUEM8kZ0kei7+E
	 I/DHOsPP/+4tXq3ukVOa2zRsuan79cG1z1cYvCJf2MfMPqtTktHaw1iAtXeGrpmN8tNzI
	 gcBuLDD5IArBoUWDL5z2Sr4I57pP8uwN2IOTpnwjiKnPsSTfYV6fgAJ2R2rJrO4uiWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431646;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=10vRR8wAov2VgmbsBaVRsGDa4S2WGYthhibJWJhLIDE=;
	b=FTw3OtaL5ObsnrCWGbJ+PBo/GsB8y5jPRQNoxCDe8h/WULWt3v93tMJpUdgvQDlEyLHA
	 6W1Av1m/pq9nTnQdfpBBvuPNSNKm7cJJPW/JhObOB5uYv0tIZTFiUl4IjL5ZdPWp8dJNy
	 Opl1GT+WnEhGdFP5swFlHHuJ7J3XoA337xVDXgtM1M4GmYOWRTOJmvpxX0IvaGBKhQ1Md
	 wF9t8wdFR5/19FZKLxXcMXILD4F3c6duc2y6vbAYFH+Yi23Q1aNr6p2u3hgC6+xE8AsRa
	 53NreYmHg9YcetMxjXEW4O6zKvrNT5KbxT1tRAa/JlYCXoiAUOewzZ44GhoFvFEEDfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=TIdykeFi;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 6CB06606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 04:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=TIdykeFi
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH RFC] dma/swiotlb: index IO TLB pools in an XArray
Date: Mon, 28 Dec 2026 12:20:25 +0800
Message-ID: <20261228042025.2195-1-lirongqing@baidu.com>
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
X-ClientProxiedBy: bjkjy-exc13.internal.baidu.com (172.31.51.13) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798431636;
	bh=10vRR8wAov2VgmbsBaVRsGDa4S2WGYthhibJWJhLIDE=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=TIdykeFiGc4WIc8uAjPGn1V9vAkGFBPh4HOkPktlxP3X3VNMx3ozLER/G3MnF6j+3
	 CdozN85Ms6swyaomFgxXkjFMk4SInDJkJ64caWoqVMjG7SvgVpCvJwcGu1ijFrg2r+
	 lU7jIFzm6K5ya4AdBEuFziNQx5OA6f7vUoCs/DpIk+yh2lgLmGTQheZFjCH2jF8umY
	 11+iOjyrgFNWl/aPh45ghiHqCnxsvUTFMhHb2rWrRGbP/GH4vp+qooyQCoKCiP81Bq
	 CdJYwutlEF23146nhtVrtcVTR/wMzNel1mxqbhNfcFXtIlBrdPy1B13CLl5D9hOZLb
	 TiORFdEKp2oDg==

From: Li RongQing <lirongqing@baidu.com>

__swiotlb_find_pool() linearly scans mem->pools and the per-device
transient pool list on every unmap/sync. With thousands of transient
pools this becomes a measurable background CPU hotspot.

Index all IO TLB pools in mem->pools_xa keyed by PFN and look them up
with xa_load() in __swiotlb_find_pool(). Retain the list traversal as a
fallback if XArray node allocation fails. A partially completed range
store is harmless for the same reason: the pool is added to the lists
before it is indexed, so lookups for the unindexed part of its range
fall back to the lists.  The two-step publication cannot race with the
deletion of the pool: transient pools are used only by the allocation
that created them (the allocation search scans mem->pools, never
dev->dma_io_tlb_pools), so while the pool is being indexed it still
holds that in-flight allocation, whose bounce address is only returned
to the driver once the pool is fully published.  A transient pool is
deleted with its single buffer, so nothing can empty it earlier.

Transient pools are only visible to the device that created them: the
list lookups scan mem->pools and dev->dma_io_tlb_pools, never another
device's transient pools. Record the owning device in pool->owner when a
transient pool is created (%NULL for pools shared by all devices of the
allocator), and ignore foreign transient pools found in the XArray;
addresses in another device's transient pool then fall through to the
lists and return %NULL, as before.

mem->pools_xa is modified only by swiotlb_pool_xa_insert() and
swiotlb_pool_xa_remove(), which both hold the xa_lock with interrupts
disabled; readers never take the xa_lock, as xa_load() is RCU-based.
The transient-pool insert can run in hardirq context, and
xa_store_range() takes the xa_lock with a plain spin_lock() regardless
of the XArray lock flags (those only control how the lock is reacquired
after being dropped to allocate nodes), so the helpers disable
interrupts explicitly, which is equivalent to acquiring the xa_lock
with spin_lock_irqsave().  Removing a pool cannot fail: erasing a range
with xa_store_range() never allocates memory, so no stale entries can
result from a failed removal.

The XArray of the default allocator is initialized statically next to
the lock and the pool list it mirrors; the reserved-memory allocator
initializes its XArray when its io_tlb_mem is allocated, so every
pools_xa is fully initialized before it can be used.

swiotlb_exit() removes the default pool from the XArray before tearing
it down, so that no entries for the torn-down pool are left behind.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 include/linux/swiotlb.h | 13 +++++++-
 kernel/dma/Kconfig      |  1 +
 kernel/dma/swiotlb.c    | 81 +++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 94 insertions(+), 1 deletion(-)

diff --git a/include/linux/swiotlb.h b/include/linux/swiotlb.h
index 5f24edf4..f035f07 100644
--- a/include/linux/swiotlb.h
+++ b/include/linux/swiotlb.h
@@ -9,6 +9,7 @@
 #include <linux/limits.h>
 #include <linux/spinlock.h>
 #include <linux/workqueue.h>
+#include <linux/xarray.h>
 
 struct device;
 struct page;
@@ -69,6 +70,9 @@ extern void __init swiotlb_update_mem_attributes(void);
  * @node:	Member of the IO TLB memory pool list.
  * @dyn_free:	RCU work item used to free the pool from process context.
  * @transient:  %true if transient memory pool.
+ * @owner:	Device that exclusively owns this pool. Only transient pools
+ *		have an owner; %NULL means the pool is shared by all devices
+ *		of the allocator.
  * @cc_shared:	%true if the pool memory is shared for confidential computing.
  */
 struct io_tlb_pool {
@@ -85,6 +89,7 @@ struct io_tlb_pool {
 	struct list_head node;
 	struct rcu_work dyn_free;
 	bool transient;
+	struct device *owner;
 	bool cc_shared;
 #endif
 };
@@ -102,6 +107,10 @@ struct io_tlb_pool {
  * @phys_limit:	Maximum allowed physical address.
  * @lock:	Lock to synchronize changes to the list.
  * @pools:	List of IO TLB memory pool descriptors (if dynamic).
+ * @pools_xa:	XArray of IO TLB pools, indexed by PFN. Modified only by
+ *		swiotlb_pool_xa_insert()/swiotlb_pool_xa_remove(), which
+ *		hold the xa_lock with interrupts disabled; readers use
+ *		xa_load() and never take the lock.
  * @dyn_alloc:	Dynamic IO TLB pool allocation work.
  * @total_used:	The total number of slots in the pool that are currently used
  *		across all areas. Used only for calculating used_hiwater via boot
@@ -123,6 +132,7 @@ struct io_tlb_mem {
 	u64 phys_limit;
 	spinlock_t lock;
 	struct list_head pools;
+	struct xarray pools_xa;
 	struct work_struct dyn_alloc;
 #endif
 #ifdef CONFIG_DEBUG_FS
@@ -161,7 +171,8 @@ static inline struct io_tlb_pool *swiotlb_find_pool(struct device *dev,
 	 * If a SWIOTLB address is checked on another CPU, then it was
 	 * presumably loaded by the device driver from an unspecified private
 	 * data structure. Make sure that this load is ordered before reading
-	 * dev->dma_uses_io_tlb here and mem->pools in __swiotlb_find_pool().
+	 * dev->dma_uses_io_tlb here and mem->pools or mem->pools_xa in
+	 * __swiotlb_find_pool().
 	 *
 	 * This barrier pairs with smp_mb() in swiotlb_find_slots().
 	 */
diff --git a/kernel/dma/Kconfig b/kernel/dma/Kconfig
index c73f280..1289cfb 100644
--- a/kernel/dma/Kconfig
+++ b/kernel/dma/Kconfig
@@ -112,6 +112,7 @@ config SWIOTLB_DYNAMIC
 	bool "Dynamic allocation of DMA bounce buffers"
 	default n
 	depends on SWIOTLB
+	select XARRAY_MULTI
 	help
 	  This enables dynamic resizing of the software IO TLB. The kernel
 	  starts with one memory pool at boot and it will allocate additional
diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index db65e87..c476b7f 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -44,6 +44,7 @@
 #include <linux/string.h>
 #include <linux/swiotlb.h>
 #include <linux/types.h>
+#include <linux/xarray.h>
 #ifdef CONFIG_DMA_RESTRICTED_POOL
 #include <linux/of.h>
 #include <linux/of_fdt.h>
@@ -89,6 +90,7 @@ static void swiotlb_dyn_alloc(struct work_struct *work);
 static struct io_tlb_mem io_tlb_default_mem = {
 	.lock = __SPIN_LOCK_UNLOCKED(io_tlb_default_mem.lock),
 	.pools = LIST_HEAD_INIT(io_tlb_default_mem.pools),
+	.pools_xa = XARRAY_INIT(io_tlb_default_mem.pools_xa, 0),
 	.dyn_alloc = __WORK_INITIALIZER(io_tlb_default_mem.dyn_alloc,
 					swiotlb_dyn_alloc),
 };
@@ -414,6 +416,71 @@ static void swiotlb_init_io_tlb_pool(struct io_tlb_pool *mem, phys_addr_t start,
 	return;
 }
 
+#ifdef CONFIG_SWIOTLB_DYNAMIC
+
+/**
+ * swiotlb_pool_xa_insert() - index a memory pool for lookup
+ * @mem:	Software IO TLB allocator.
+ * @pool:	Memory pool to be indexed.
+ *
+ * Index the pool so lookups do not need to walk the pool lists. A failure
+ * to allocate XArray nodes is harmless: lookups fall back to the lists.
+ */
+static void swiotlb_pool_xa_insert(struct io_tlb_mem *mem,
+				   struct io_tlb_pool *pool)
+{
+	unsigned long first, last, flags;
+	void *err;
+
+	first = pool->start >> PAGE_SHIFT;
+	last = (pool->end - 1) >> PAGE_SHIFT;
+
+	/*
+	 * xa_store_range() takes the xa_lock with a plain spin_lock(),
+	 * regardless of the XArray lock flags, so disable interrupts
+	 * explicitly, which is equivalent to acquiring the xa_lock with
+	 * spin_lock_irqsave().  This is safe because these two helpers are
+	 * the only writers of mem->pools_xa and both hold the xa_lock with
+	 * interrupts disabled, while readers never take the lock (xa_load()
+	 * is RCU-based).
+	 */
+	local_irq_save(flags);
+	err = xa_store_range(&mem->pools_xa, first, last, pool, GFP_ATOMIC);
+	local_irq_restore(flags);
+	if (xa_is_err(err))
+		pr_warn_ratelimited("Failed to insert swiotlb pool at %pa\n",
+				    &pool->start);
+}
+
+/**
+ * swiotlb_pool_xa_remove() - remove a memory pool from lookup
+ * @mem:	Software IO TLB allocator.
+ * @pool:	Memory pool to be removed.
+ */
+static void swiotlb_pool_xa_remove(struct io_tlb_mem *mem,
+				   struct io_tlb_pool *pool)
+{
+	unsigned long first, last, flags;
+	void *err;
+
+	first = pool->start >> PAGE_SHIFT;
+	last = (pool->end - 1) >> PAGE_SHIFT;
+
+	/*
+	 * Storing a NULL entry with xa_store_range() erases the whole range
+	 * and cannot fail: erasing never allocates memory.  As in
+	 * swiotlb_pool_xa_insert(), disable interrupts around the call.
+	 */
+	local_irq_save(flags);
+	err = xa_store_range(&mem->pools_xa, first, last, NULL, GFP_ATOMIC);
+	local_irq_restore(flags);
+	if (xa_is_err(err))
+		pr_warn_ratelimited("Failed to remove swiotlb pool at %pa\n",
+				    &pool->start);
+}
+
+#endif /* CONFIG_SWIOTLB_DYNAMIC */
+
 /**
  * add_mem_pool() - add a memory pool to the allocator
  * @mem:	Software IO TLB allocator.
@@ -426,6 +493,7 @@ static void add_mem_pool(struct io_tlb_mem *mem, struct io_tlb_pool *pool)
 	list_add_rcu(&pool->node, &mem->pools);
 	mem->nslabs += pool->nslabs;
 	spin_unlock(&mem->lock);
+	swiotlb_pool_xa_insert(mem, pool);
 #else
 	mem->nslabs = pool->nslabs;
 #endif
@@ -668,6 +736,7 @@ void __init swiotlb_exit(void)
 #ifdef CONFIG_SWIOTLB_DYNAMIC
 	io_tlb_default_mem.can_grow = false;
 	cancel_work_sync(&io_tlb_default_mem.dyn_alloc);
+	swiotlb_pool_xa_remove(&io_tlb_default_mem, mem);
 	spin_lock(&io_tlb_default_mem.lock);
 	list_del_rcu(&mem->node);
 	io_tlb_default_mem.nslabs -= mem->nslabs;
@@ -947,6 +1016,14 @@ struct io_tlb_pool *__swiotlb_find_pool(struct device *dev, phys_addr_t paddr)
 	struct io_tlb_pool *pool;
 
 	rcu_read_lock();
+	pool = xa_load(&mem->pools_xa, paddr >> PAGE_SHIFT);
+	/* Transient pools are only visible to the device that owns them. */
+	if (pool && pool->owner && pool->owner != dev)
+		pool = NULL;
+	if (pool && paddr >= pool->start && paddr < pool->end)
+		goto out;
+
+	/* Fall back to the lists for pools not present in the XArray. */
 	list_for_each_entry_rcu(pool, &mem->pools, node) {
 		if (paddr >= pool->start && paddr < pool->end)
 			goto out;
@@ -971,6 +1048,7 @@ static void swiotlb_del_pool(struct device *dev, struct io_tlb_pool *pool)
 {
 	unsigned long flags;
 
+	swiotlb_pool_xa_remove(dev->dma_io_tlb_mem, pool);
 	spin_lock_irqsave(&dev->dma_io_tlb_lock, flags);
 	list_del_rcu(&pool->node);
 	spin_unlock_irqrestore(&dev->dma_io_tlb_lock, flags);
@@ -1387,10 +1465,12 @@ static int swiotlb_find_slots(struct device *dev, phys_addr_t orig_addr,
 	}
 
 	pool->transient = true;
+	pool->owner = dev;
 	spin_lock_irqsave(&dev->dma_io_tlb_lock, flags);
 	list_add_rcu(&pool->node, &dev->dma_io_tlb_pools);
 	spin_unlock_irqrestore(&dev->dma_io_tlb_lock, flags);
 	inc_transient_used(mem, pool->nslabs);
+	swiotlb_pool_xa_insert(mem, pool);
 
 found:
 	WRITE_ONCE(dev->dma_uses_io_tlb, true);
@@ -2082,6 +2162,7 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 #ifdef CONFIG_SWIOTLB_DYNAMIC
 		spin_lock_init(&mem->lock);
 		INIT_LIST_HEAD_RCU(&mem->pools);
+		xa_init(&mem->pools_xa);
 #endif
 		add_mem_pool(mem, pool);
 
-- 
2.9.4

