Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925153;
	b=RIXDTE+jwjsyLOxltgsjlxdauEXphRNQ9piH8vv/BqFDf70aZlYNpSFhSGZ/u6jOsnQ5
	 RFWizuakbyLu8jwTdGB0JrnVNxLGyxwgxBlHU5NnIy63UP5fSrrIy+3jlWsJ9ikdk0V+H
	 C+WA+b5UL1BYUVQw38c+FnYFZ8HnKG95WWIgxe+WVTT59qsu2CBNWkc5WPl/YmY40eR3g
	 tsvcKdVnbsBx9E5l5BlIW68j4nxUMeS6shkdfIbZBu4JIuoRsJngplO8g0tCrcOvhXeiO
	 RVHBMxf+b5+DI4226QjI3rBc6Rusge0XJHl+w+c+n3x4SAPQ2vfuwVd32m3YjuCnYFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
	b=au5OoNBr0FX+Myl5hTa9YT0BgUomT7YfD5lDv0XSfX69prANsr9r6rDmR2gzwypNZdf0
	 gJ/6U1GMTbkxAYl8jxXkGtp0/n97PmeZs6wZzZxUCEF/+qhxt8axC3yYNb/OCyWl27hE/
	 LZ0aJD8c1TDfM7qNUq9u0czG2JU3hTMWlvW6JeSfsthjOLOfIn6Muo/HtCpcvMO+sAcRs
	 16KIlir6R0tv+kIqCsORRRKP26Qb9LZQvAJQj9LUySZXwGh77U8UVQu5j1uSwZqIRfkMW
	 559zuLNHZwRsIf7zjKtLgAF+JdLrbvZn52heGdVi60gYWJ1TjZYwky6WITesmg2lPjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OUTfTB++;
	arc=none smtp.remote-ip=209.85.221.70
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com [209.85.221.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DFD60A2602
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 17:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8DFD60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OUTfTB++
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4d16be33341so11687f8f.3
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 09:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925151; x=1797529951; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
        b=OUTfTB++8Y7aB8U/P6daJux0h5lMVM/BsIkXWNG/SNz/5znB6DdwQj/lH2aUHPJvfH
         G+PS6NUv14iCI/80cyrrViywgM0gVRgKw+5ZtB8DRsM7qCMNLBJ+dYQPFgB+xfauNQuk
         oZZN/MdRTNo7iJJ3LPA1jdQisipzGGWiEnad0qM1FYolXm5Yg7FMxq9lEEFthHhDHeGM
         UGsHmKpmQSXadwK0PwE9NQIWSAWuKAzHP9QbBeFJ7LtlPo9dt0Yqo01d6EGF2AyhmDHI
         s0UAeafN9h1YHxm6vkEqKpkFkfPFIFYth6wNL4AiKTA7C9jxuj4wxPt3bzONJA+e+AcO
         Wz5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925151; x=1797529951;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljYCPSRrTW6JHjkFrt3VMW2OJr7J8El52lsI/jso89s=;
        b=YyxkaDz3TzFszdOsh3PkiMY3TDY4DaJVTiVfaeKUMx08/UId4SuXSeh1pYhOH+Aegz
         3gMphjZLbtQM+8LsMRDLjbbXjDsOP1YSZdzsDb0VMZzGyT0lfw4sz7ifEXwthAKRINYR
         aJoOmdGNwIHwE1fBmMa4N7yLV5z2NJMBQuPhEr6u714aQT9l9A/0lEWufeN24Hr7NYXD
         y2e/9CW4TEMgMCts5ZfriFTX+MHTg0ZDP3i0zELl0M9kv+nUshIa2qyufI2NHMPppPhy
         yFWoi2jEEVKM6yowA9gb+51xKPoT0/UHOr5lR5JwaMhQ73OXlr7+9E9MtrbZgWSuc7rj
         ZFiQ==
X-Forwarded-Encrypted: i=1; AL+hErGO0WRYXznA/LVWIYysRvMv4g5hIGsi2niGOqoMmqPk/LUQOv5zgDrc3JQT15KYbgkRJv97LQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/9BTmLVNHpypCSk//rPrgxHbCj6H4QHOolaiKWm0bev4r+5lGA
	QLkt2L2iXAPH/N/bdiAnvUk/rSfphR6xkykKoAEdVZiehrrVy0VQjkJvqj2Or9fx7r3HvDZgVnK
	PE8so4SN5y5iFJCVJXKWLRg==
X-Received: from wmbz15.prod.google.com ([2002:a05:600c:c08f:b0:4ae:362d:4d6c])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:c087:b0:4a3:5aee:2c25 with SMTP id 5b1f17b1804b1-4bc27a34044mr1514815e9.31.1796925150787;
 Thu, 10 Dec 2026 09:52:30 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:08 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-9-vdonnefort@google.com>
Subject: [PATCH v4 8/9] arm64: Introduce zap_direct_map() and restore_direct_map()
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

When memory is lent to secure world (e.g. via Arm FF-A), fatal CPU
speculative reads can still occur while it retains a cacheable direct
mapping. Add zap_direct_map() and restore_direct_map() to allow modules
to unmap and remap lent memory. To zap the direct map, either the entire
direct map is at PTE-level (e.g. rodata=on) or the range lies in a
MEMBLOCK_PTEMAP region (e.g. "lendable-dma-pool").

zap_direct_map() guarantees no CPU access from non-secure is possible by
invalidating the lent memory and the TLB. It also protects against
hibernation until all pages are accessible again.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 arch/Kconfig               |   5 +
 arch/arm64/Kconfig         |   1 +
 arch/arm64/mm/pageattr.c   | 232 +++++++++++++++++++++++++++++++++++++
 include/linux/set_memory.h |  18 +++
 4 files changed, 256 insertions(+)

diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..b466ae33e569 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -359,6 +359,11 @@ config ARCH_HAS_SET_MEMORY
 config ARCH_HAS_SET_DIRECT_MAP
 	bool
 
+# Select if arch provides zap_direct_map() and restore_direct_map()
+config ARCH_HAS_ZAP_DIRECT_MAP
+	bool
+	depends on ARCH_HAS_SET_DIRECT_MAP
+
 #
 # Select if the architecture provides the arch_dma_set_uncached symbol to
 # either provide an uncached segment alias for a DMA allocation, or
diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 9b08b2457a55..b551c8d5effa 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -47,6 +47,7 @@ config ARM64
 	select ARCH_HAS_HW_PTE_YOUNG
 	select ARCH_HAS_SETUP_DMA_OPS
 	select ARCH_HAS_SET_DIRECT_MAP
+	select ARCH_HAS_ZAP_DIRECT_MAP
 	select ARCH_HAS_SET_MEMORY
 	select ARCH_HAS_FORCE_DMA_UNENCRYPTED
 	select ARCH_STACKWALK
diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
index 07d3dd932459..697e77cbb2bf 100644
--- a/arch/arm64/mm/pageattr.c
+++ b/arch/arm64/mm/pageattr.c
@@ -2,11 +2,17 @@
 /*
  * Copyright (c) 2014, The Linux Foundation. All rights reserved.
  */
+#include <linux/atomic.h>
+#include <linux/bsearch.h>
 #include <linux/kernel.h>
+#include <linux/memblock.h>
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/mem_encrypt.h>
 #include <linux/sched.h>
+#include <linux/set_memory.h>
+#include <linux/slab.h>
+#include <linux/suspend.h>
 #include <linux/vmalloc.h>
 #include <linux/pagewalk.h>
 
@@ -374,6 +380,232 @@ int set_direct_map_default_noflush(struct page *page, unsigned int numpages)
 	return __set_direct_map_default_noflush(page, numpages);
 }
 
+#define DIRECT_MAP_ZAP_DISABLED	-1
+
+struct ptemap_range {
+	phys_addr_t start;
+	phys_addr_t end;
+};
+
+static struct ptemap_range *ptemap_ranges __ro_after_init;
+static unsigned int nr_ptemap_ranges __ro_after_init;
+static atomic_t direct_map_zapped;
+
+static int ptemap_range_cmp(const void *key, const void *elem)
+{
+	const struct ptemap_range *req = key;
+	const struct ptemap_range *r = elem;
+
+	if (req->start < r->start)
+		return -1;
+	if (req->start >= r->end)
+		return 1;
+	return 0;
+}
+
+static bool is_ptemap_range(struct page *page, unsigned int nr)
+{
+	phys_addr_t start = page_to_phys(page);
+	phys_addr_t end = start + ((phys_addr_t)nr << PAGE_SHIFT);
+	struct ptemap_range key = { .start = start, .end = end };
+	const struct ptemap_range *r;
+
+	r = bsearch(&key, ptemap_ranges, nr_ptemap_ranges,
+		    sizeof(*ptemap_ranges), ptemap_range_cmp);
+	return r && end <= r->end;
+}
+
+/**
+ * zap_direct_map() - Remove a page range from the kernel direct map
+ * @page:	First page of the memory region
+ * @nr:		Number of pages
+ *
+ * Cleans and invalidates caches and removes the memory range from the kernel
+ * direct map to prevent speculative CPU accesses. Must be paired with
+ * restore_direct_map().
+ *
+ * Context: Process context. May sleep.
+ * Return:
+ * * 0		- Success.
+ * * -EINVAL	- Invalid @page or @nr is 0.
+ * * -ENODEV	- Direct map cannot be modified and no MEMBLOCK_PTEMAP regions.
+ * * -EFAULT	- MEMBLOCK_PTEMAP regions exist, but [@page, @page + @nr) is
+ *		  outside them.
+ * * -EBUSY	- Direct map zapping is temporarily disabled (hibernation).
+ */
+int zap_direct_map(struct page *page, unsigned int nr)
+{
+	unsigned long start, end;
+	bool in_ptemap;
+	int ret;
+
+	might_sleep();
+
+	if (!page || !nr)
+		return -EINVAL;
+
+	in_ptemap = is_ptemap_range(page, nr);
+	if (!in_ptemap && !can_set_direct_map())
+		return nr_ptemap_ranges ? -EFAULT : -ENODEV;
+
+	/* Provides full ordering */
+	if (!atomic_add_unless(&direct_map_zapped, 1, DIRECT_MAP_ZAP_DISABLED))
+		return -EBUSY;
+
+	start = (unsigned long)page_address(page);
+	end = start + ((unsigned long)nr << PAGE_SHIFT);
+
+	/* Flush any lazy vmap TLB aliases left from a previous use */
+	vm_unmap_aliases();
+
+	dcache_clean_inval_poc(start, end);
+
+	if (in_ptemap)
+		ret = __set_direct_map_invalid_noflush(page, nr);
+	else
+		ret = set_direct_map_invalid_noflush(page, nr);
+
+	if (ret) {
+		atomic_dec(&direct_map_zapped);
+		return ret;
+	}
+
+	flush_tlb_kernel_range(start, end);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(zap_direct_map);
+
+/**
+ * restore_direct_map() - Restore a zapped page range in the direct map
+ * @page:	First page of the memory region
+ * @nr:		Number of pages
+ *
+ * Restores the default kernel direct mapping and invalidates caches for a range
+ * previously zapped with zap_direct_map().
+ *
+ * Context: Any context.
+ */
+void restore_direct_map(struct page *page, unsigned int nr)
+{
+	unsigned long start, end;
+
+	if (WARN_ON_ONCE(!page || !nr))
+		return;
+
+	if (WARN_ON_ONCE(!is_ptemap_range(page, nr) && !can_set_direct_map()))
+		return;
+
+	if (WARN_ON_ONCE(__set_direct_map_default_noflush(page, nr)))
+		return;
+
+	start = (unsigned long)page_address(page);
+	end = start + ((unsigned long)nr << PAGE_SHIFT);
+
+	/*
+	 * In zap_direct_map(), between dcache_clean_inval_poc() and the TLBI,
+	 * CPUs still have valid cacheable mappings and can speculatively
+	 * allocate clean cache lines. Invalidate them before the memory is
+	 * reused.
+	 */
+	dcache_inval_poc(start, end);
+
+	WARN_ON_ONCE(atomic_dec_return_release(&direct_map_zapped) < 0);
+}
+EXPORT_SYMBOL_GPL(restore_direct_map);
+
+static int direct_map_pm_notify(struct notifier_block *nb,
+				unsigned long mode, void *data)
+{
+	/* Prevent hibernation while unmapped pages may be inaccessible */
+	switch (mode) {
+	case PM_HIBERNATION_PREPARE:
+	case PM_RESTORE_PREPARE:
+		if (atomic_cmpxchg_acquire(&direct_map_zapped, 0,
+					   DIRECT_MAP_ZAP_DISABLED))
+			return notifier_from_errno(-EBUSY);
+		break;
+	case PM_POST_HIBERNATION:
+	case PM_POST_RESTORE:
+		atomic_cmpxchg(&direct_map_zapped, DIRECT_MAP_ZAP_DISABLED, 0);
+		break;
+	}
+
+	return NOTIFY_DONE;
+}
+
+static struct notifier_block direct_map_pm_nb = {
+	.notifier_call	= direct_map_pm_notify,
+};
+
+static int __init zap_direct_map_init_ranges(void)
+{
+	struct memblock_region *r;
+	unsigned int nr = 0;
+
+	for_each_mem_region(r) {
+		if (memblock_is_ptemap(r))
+			nr++;
+	}
+
+	if (!nr)
+		return 0;
+
+	ptemap_ranges = kzalloc_objs(*ptemap_ranges, nr);
+	if (!ptemap_ranges)
+		return -ENOMEM;
+
+	for_each_mem_region(r) {
+		phys_addr_t start, end;
+
+		if (!memblock_is_ptemap(r))
+			continue;
+
+		start = PAGE_ALIGN(r->base);
+		end = PAGE_ALIGN_DOWN(r->base + r->size);
+		if (start >= end)
+			continue;
+
+		if (!direct_map_is_ptemap(phys_to_page(start),
+					  (end - start) >> PAGE_SHIFT)) {
+			pr_warn("direct_map: ignoring %pa..%pa: not PTE-mapped\n",
+				&start, &end);
+			continue;
+		}
+
+		if (nr_ptemap_ranges &&
+		    ptemap_ranges[nr_ptemap_ranges - 1].end == start) {
+			ptemap_ranges[nr_ptemap_ranges - 1].end = end;
+		} else {
+			ptemap_ranges[nr_ptemap_ranges].start = start;
+			ptemap_ranges[nr_ptemap_ranges].end = end;
+			nr_ptemap_ranges++;
+		}
+	}
+
+	if (!nr_ptemap_ranges) {
+		kfree(ptemap_ranges);
+		ptemap_ranges = NULL;
+	}
+
+	return 0;
+}
+
+static int __init zap_direct_map_init(void)
+{
+	int ret;
+
+	ret = zap_direct_map_init_ranges();
+	if (ret)
+		pr_warn("direct_map: failed to initialize PTEMAP ranges: %d\n",
+			ret);
+
+	register_pm_notifier(&direct_map_pm_nb);
+
+	return 0;
+}
+early_initcall(zap_direct_map_init);
+
 int __set_memory_enc_dec(unsigned long addr, int numpages, bool encrypt)
 {
 	unsigned long set_prot = 0, clear_prot = 0;
diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..202d90115864 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -5,6 +5,10 @@
 #ifndef _LINUX_SET_MEMORY_H_
 #define _LINUX_SET_MEMORY_H_
 
+#include <linux/errno.h>
+
+struct page;
+
 /**
  * DOC: Kernel page table permissions
  *
@@ -164,6 +168,20 @@ static inline bool can_set_direct_map(void)
 #endif
 #endif /* CONFIG_ARCH_HAS_SET_DIRECT_MAP */
 
+#ifdef CONFIG_ARCH_HAS_ZAP_DIRECT_MAP
+int zap_direct_map(struct page *page, unsigned int nr);
+void restore_direct_map(struct page *page, unsigned int nr);
+#else
+static inline int zap_direct_map(struct page *page, unsigned int nr)
+{
+	return -ENODEV;
+}
+
+static inline void restore_direct_map(struct page *page, unsigned int nr)
+{
+}
+#endif /* CONFIG_ARCH_HAS_ZAP_DIRECT_MAP */
+
 #ifdef CONFIG_X86_64
 int set_mce_nospec(unsigned long pfn);
 int clear_mce_nospec(unsigned long pfn);
-- 
2.56.1.987.g2ec0ab4260-goog

