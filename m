Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644664;
	b=vnsUANgK4ZnBOIaIBvCcTyK4zNfeTt7L0cR9kcJo9joqgLF2al2pgUhQ/6II/bU4GzPS
	 hpOsxKwUdlacE/R8gs13Qhsj/hLMcyoRVklxg8FCbnPNogsVVz2nmz7slg6lj000Lf8S7
	 +IKxGAjQXoTDCmlVT8529RQqkOxt04Ne9cByOPWxn2KEamXV1MRNavqGLSFBY25DUEQQP
	 yU6sdozGQiLSWh0IpvfS4rXVBRRMDbgOnPlj0jbD0qLtc/dBzKj835mcq6wimCWXa5ERy
	 CKL89ZcYiMfzP3yxyBrd9pjelCdu4kNmxVRFxCWtMwfE4Ec6CWXwwheybvjAl5rGq6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644664;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W6MRJp9MbeW2K4FpjjKZu4V/4B3S2ZGal7an0x9/bjo=;
	b=lui/72KxNvp33yUCXbZ04TTGsrWodbkwEXk0h3KnFsZOblXDoq4BOS3oNE/FCar3vf7e
	 i8CxxciQPNIlYT+jTQl/hRodkpPI8K0EX/1m3hF5/0PyRQk+qGq+Ypjv1Q58eBKWbdihu
	 syjHSpUDnUyamjxjs0C2XiUCxxDfOydOqPieLCMlYOs5PsE6j3rlP7rMb/u1itg/leUD/
	 4ZxzGfIaCy5I1gcG7rwcPvidc8q3HL+TJBaoX0Zpqi2dlWhAAfu68DAz9FmJIkvibHJ9C
	 z4Z3bGoTdesNpkCPRVQqAqj2zPJ8EUOUnzc4LUmEOA+wBZ9vvF75sdjiwVA7t4gGm8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Yf3B9Lv7;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D9D606A687
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D9D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Yf3B9Lv7
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644660; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=W6MRJp9MbeW2K4FpjjKZu4V/4B3S2ZGal7an0x9/bjo=;
	b=Yf3B9Lv7bDg7P64JQJledoMp8Vpj/rbgE06IGTuHH1wV+e1hmoZM4xI7oGweZnX0hdFIjivg3ge+FUpv3qWxbCMLYfzT88FlpRfZTHAmw7hPYNYs3y9OnIjUGv43FywDlylCJuqEF2R2yGU/XLLODMOsdf505TO69R4yjz2Qj0M=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R111e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVptzY_1796644656;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVptzY_1796644656 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:36 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: adrian.larumbe@collabora.com,
	airlied@gmail.com,
	alex@shazbot.org,
	alikernel-developer@linux.alibaba.com,
	baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org,
	iommu@lists.linux.dev,
	jgg@ziepe.ca,
	joro@8bytes.org,
	kevin.tian@intel.com,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	oliver.yang@linux.alibaba.com,
	robh@kernel.org,
	robin.murphy@arm.com,
	shiyu.zsq@linux.alibaba.com,
	steven.price@arm.com,
	suravee.suthikulpanit@amd.com,
	tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com,
	will@kernel.org,
	xlpang@linux.alibaba.com
Subject: [PATCH v4 05/33] iommu/generic_pt: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:23 +0800
Message-ID: <20261207115651.989223-6-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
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

Extend the Generic Page Table framework to implement
iova_to_phys_length. The new API matches the struct iommu_domain_ops
callback: it translates the range starting at @iova and ending at
@last_iova (inclusive) and returns both the physical address and the
length of the physically contiguous mapping.

The walk is now like unmap: it keeps walking entries and stops walking
when it hits a physical address discontiguity, the stop point defines
the result length. Consecutive entries at the same level with the same
size and a physically contiguous output address are merged, with sizes
computed through log2_to_int(). The returned physical address is
adjusted with the offset of @iova within its mapping granularity and
the length is measured from @iova, clamped to @last_iova. When
@mapped_length is NULL the accumulation is skipped and only a single
entry is translated.

Translation failure now returns PHYS_ADDR_MAX instead of 0,
implementing the "PHYS_ADDR_MAX would be a better error code" vision
noted by commit 41cdc2a3d41b ("iommupt: Return zero for invalid
iova_to_phys() ranges"). The old iova_to_phys() is kept as a thin
wrapper around the new implementation that converts PHYS_ADDR_MAX back
to 0 to preserve its historical external behavior.

Update the IOMMU_PT_DOMAIN_OPS macro to set .iova_to_phys_length.

Also convert the iommufd selftest iommufd_test_md_check_pa() from the
direct ops->iova_to_phys call to iommu_iova_to_phys() in this commit to
maintain bisectability: after IOMMU_PT_DOMAIN_OPS flips to
.iova_to_phys_length, ops->iova_to_phys becomes NULL for mock domains.

The length of the inclusive [@iova, @last_iova] range is computed
through the core iommu_iova_range_len() helper, which saturates at
SIZE_MAX so that a range spanning the whole address space cannot wrap
around to 0, and the same-level scan stops as soon as the accumulated
segment already covers @last_iova, since no further entry can extend
the reported length.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/generic_pt/iommu_pt.h | 148 +++++++++++++++++++++++-----
 drivers/iommu/iommufd/selftest.c    |   2 +-
 include/linux/generic_pt/iommu.h    |  11 ++-
 3 files changed, 133 insertions(+), 28 deletions(-)

diff --git a/drivers/iommu/generic_pt/iommu_pt.h b/drivers/iommu/generic_pt/iommu_pt.h
index 837d835e4fad..ebc51da45688 100644
--- a/drivers/iommu/generic_pt/iommu_pt.h
+++ b/drivers/iommu/generic_pt/iommu_pt.h
@@ -180,57 +180,159 @@ static inline unsigned int compute_best_pgsize(struct pt_state *pts,
 				      pts->range->va, pts->range->last_va, oa);
 }
 
-static __always_inline int __do_iova_to_phys(struct pt_range *range, void *arg,
-					     unsigned int level,
-					     struct pt_table_p *table,
-					     pt_level_fn_t descend_fn)
+struct iova_to_phys_length_data {
+	pt_oaddr_t phys;
+	pt_vaddr_t seg_end;
+	pt_vaddr_t last_va;
+	bool want_length;
+};
+
+static __always_inline int __do_iova_to_phys_length(struct pt_range *range,
+						    void *arg,
+						    unsigned int level,
+						    struct pt_table_p *table,
+						    pt_level_fn_t descend_fn)
 {
 	struct pt_state pts = pt_init(range, level, table);
-	pt_oaddr_t *res = arg;
+	struct iova_to_phys_length_data *data = arg;
+	unsigned int entry_lg2sz;
+	pt_vaddr_t entry_sz;
+	pt_vaddr_t seg_start;
+	pt_oaddr_t expected_oa;
 
 	switch (pt_load_single_entry(&pts)) {
-	case PT_ENTRY_EMPTY:
-		return -ENOENT;
+	case PT_ENTRY_OA:
+		break;
 	case PT_ENTRY_TABLE:
 		return pt_descend(&pts, arg, descend_fn);
-	case PT_ENTRY_OA:
-		*res = pt_entry_oa_exact(&pts);
+	default:
+		return -ENOENT;
+	}
+
+	data->phys = pt_entry_oa_exact(&pts);
+
+	/*
+	 * Without a length request only this entry is translated, skip
+	 * the accumulation scan entirely.
+	 */
+	if (!data->want_length)
 		return 0;
+
+	entry_lg2sz = pt_entry_oa_lg2sz(&pts);
+	entry_sz = log2_to_int(entry_lg2sz);
+	seg_start = log2_set_mod(range->va, 0, entry_lg2sz);
+	data->seg_end = seg_start + entry_sz;
+
+	/*
+	 * Scan the remaining entries at this level. The walk may be
+	 * at the top level for formats that support top-level leaf
+	 * entries (e.g. BCM2712's 4MB leaf at level 1). The number
+	 * of items in the table is used as the scan upper bound.
+	 */
+	pts.end_index = log2_to_int_t(unsigned int, pt_num_items_lg2(&pts));
+	expected_oa = pt_entry_oa(&pts) + entry_sz;
+	pt_next_entry(&pts);
+
+	while (pts.index < pts.end_index && data->seg_end <= data->last_va) {
+		pt_load_entry(&pts);
+		if (pts.type != PT_ENTRY_OA)
+			break;
+		if (pt_entry_oa_lg2sz(&pts) != entry_lg2sz)
+			break;
+		if (pt_entry_oa(&pts) != expected_oa)
+			break;
+		data->seg_end += entry_sz;
+		expected_oa += entry_sz;
+		pt_next_entry(&pts);
 	}
-	return -ENOENT;
+
+	return 0;
 }
-PT_MAKE_LEVELS(__iova_to_phys, __do_iova_to_phys);
+
+PT_MAKE_LEVELS(__iova_to_phys_length, __do_iova_to_phys_length);
 
 /**
- * iova_to_phys() - Return the output address for the given IOVA
+ * iova_to_phys_length() - Translate an IOVA returning phys and length
  * @domain: Table to query
  * @iova: IO virtual address to query
+ * @last_iova: Last IO virtual address to translate (inclusive)
+ * @mapped_length: Output for the contiguous mapped length in bytes
  *
- * Determine the output address from the given IOVA. @iova may have any
- * alignment, the returned physical will be adjusted with any sub page offset.
+ * Walk the IOMMU page table to translate @iova to a physical address while
+ * also returning the length of the physically contiguous mapping through
+ * @mapped_length. The walk is like unmap: it keeps walking entries and stops
+ * walking when it hits a physical address discontiguity, the stop point
+ * defines the result length.
+ *
+ * @iova may have any alignment, the returned physical address is adjusted
+ * with any sub page offset, and the length is measured from @iova to the end
+ * of the contiguous segment, clamped to @last_iova. When @mapped_length is
+ * NULL the accumulation is skipped and only a single entry is translated.
  *
  * Context: The caller must hold a read range lock that includes @iova.
  *
- * Return: 0 if there is no translation for the given iova.
+ * Return: The physical address, or PHYS_ADDR_MAX if there is no translation
+ * for the given iova.
  */
-phys_addr_t DOMAIN_NS(iova_to_phys)(struct iommu_domain *domain,
-				    dma_addr_t iova)
+phys_addr_t DOMAIN_NS(iova_to_phys_length)(struct iommu_domain *domain,
+					   dma_addr_t iova,
+					   dma_addr_t last_iova,
+					   size_t *mapped_length)
 {
 	struct pt_iommu *iommu_table =
 		container_of(domain, struct pt_iommu, domain);
+	struct iova_to_phys_length_data data = {
+		.want_length = mapped_length,
+		.last_va = last_iova,
+	};
 	struct pt_range range;
-	pt_oaddr_t res;
 	int ret;
 
+	if (WARN_ON_ONCE(iova > last_iova))
+		return PHYS_ADDR_MAX;
+
 	ret = make_range(common_from_iommu(iommu_table), &range, iova, 1);
+	/*
+	 * 41cdc2a3d41b ("iommupt: Return zero for invalid iova_to_phys()
+	 * ranges") noted "PHYS_ADDR_MAX would be a better error code".
+	 * The length returning API implements exactly that.
+	 */
 	if (ret)
-		return 0;
+		return PHYS_ADDR_MAX;
 
-	ret = pt_walk_range(&range, __iova_to_phys, &res);
-	/* PHYS_ADDR_MAX would be a better error code */
+	ret = pt_walk_range(&range, __iova_to_phys_length, &data);
 	if (ret)
-		return 0;
-	return res;
+		return PHYS_ADDR_MAX;
+
+	if (mapped_length) {
+		size_t maxlen = iommu_iova_range_len(iova, last_iova);
+
+		*mapped_length = min_t(size_t, (size_t)(data.seg_end - iova),
+				       maxlen);
+	}
+	return data.phys;
+}
+EXPORT_SYMBOL_NS_GPL(DOMAIN_NS(iova_to_phys_length), "GENERIC_PT_IOMMU");
+
+/**
+ * iova_to_phys() - Return the output address for the given IOVA
+ * @domain: Table to query
+ * @iova: IO virtual address to query
+ *
+ * Determine the output address from the given IOVA. @iova may have any
+ * alignment, the returned physical will be adjusted with any sub page offset.
+ *
+ * Context: The caller must hold a read range lock that includes @iova.
+ *
+ * Return: 0 if there is no translation for the given iova.
+ */
+phys_addr_t DOMAIN_NS(iova_to_phys)(struct iommu_domain *domain,
+				    dma_addr_t iova)
+{
+	phys_addr_t phys = DOMAIN_NS(iova_to_phys_length)(domain, iova, iova,
+							  NULL);
+
+	return (phys == PHYS_ADDR_MAX) ? 0 : phys;
 }
 EXPORT_SYMBOL_NS_GPL(DOMAIN_NS(iova_to_phys), "GENERIC_PT_IOMMU");
 
diff --git a/drivers/iommu/iommufd/selftest.c b/drivers/iommu/iommufd/selftest.c
index 25387969ab75..7182759996d0 100644
--- a/drivers/iommu/iommufd/selftest.c
+++ b/drivers/iommu/iommufd/selftest.c
@@ -1222,7 +1222,7 @@ static int iommufd_test_md_check_pa(struct iommufd_ucmd *ucmd,
 		pfn = page_to_pfn(pages[0]);
 		put_page(pages[0]);
 
-		io_phys = mock->domain.ops->iova_to_phys(&mock->domain, iova);
+		io_phys = iommu_iova_to_phys(&mock->domain, iova);
 		if (io_phys !=
 		    pfn * PAGE_SIZE + ((uintptr_t)uptr % PAGE_SIZE)) {
 			rc = -EINVAL;
diff --git a/include/linux/generic_pt/iommu.h b/include/linux/generic_pt/iommu.h
index 13ebb72a67de..d6ae494670e2 100644
--- a/include/linux/generic_pt/iommu.h
+++ b/include/linux/generic_pt/iommu.h
@@ -251,6 +251,9 @@ struct pt_iommu_cfg {
 #define IOMMU_PROTOTYPES(fmt)                                                  \
 	phys_addr_t pt_iommu_##fmt##_iova_to_phys(struct iommu_domain *domain, \
 						  dma_addr_t iova);            \
+	phys_addr_t pt_iommu_##fmt##_iova_to_phys_length(                       \
+		struct iommu_domain *domain, dma_addr_t iova,                 \
+		dma_addr_t last_iova, size_t *mapped_length);                \
 	int pt_iommu_##fmt##_read_and_clear_dirty(                             \
 		struct iommu_domain *domain, unsigned long iova, size_t size,  \
 		unsigned long flags, struct iommu_dirty_bitmap *dirty);        \
@@ -267,11 +270,11 @@ struct pt_iommu_cfg {
 	IOMMU_PROTOTYPES(fmt)
 
 /*
- * A driver uses IOMMU_PT_DOMAIN_OPS to populate the iommu_domain_ops for the
- * iommu_pt
+ * A driver uses IOMMU_PT_DOMAIN_OPS to populate the iommu_domain_ops for
+ * the iommu_pt
  */
-#define IOMMU_PT_DOMAIN_OPS(fmt)                        \
-	.iova_to_phys = &pt_iommu_##fmt##_iova_to_phys
+#define IOMMU_PT_DOMAIN_OPS(fmt)                                          \
+	.iova_to_phys_length = &pt_iommu_##fmt##_iova_to_phys_length
 #define IOMMU_PT_DIRTY_OPS(fmt) \
 	.read_and_clear_dirty = &pt_iommu_##fmt##_read_and_clear_dirty
 
-- 
2.43.7

