Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644661;
	b=VBb/y2hnmigSewGcQnZmPtY2F5kpe9beM8o/GkOs6EQbYnPRBTiWCvWCN7NZSYiRn3dg
	 9qXUzh0lPGUcZY2gCCYpp4k7+LS/5PPkNWRdr6TQyx3bGaBhRsDPJnHSB7Oz6ecVmiPIF
	 O/2H1miztAX5HTm8mKCmh6TlrfJkXZ5qnWLnTAmFKL1Db8GNAFAkx+X0Hli+PwxEHnhPs
	 4+3+GOm44RNhEJPLp+MxGgUsLbU2lIlUo7YJwbvd5RqCf9GrXFi/8mpcQ32GJWlmnjzn7
	 ijpanzkA1SQtkieny93dBHp5Y5NXebbB0btfreKWIILHS5jmVmdvRamBycS8qrDS6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644661;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n6pUdrDx2lyLOyzcxm7RSLehvXOQrnyCBw1lEVS5xsc=;
	b=0DRanu+H8fGtThC7FUtD+VBB1HLpmVo/dJoblVyLKYzLE2wmz9SgSisq73yEjygi8o8B
	 0NiIJLyuJX7LLltpsAcd7iLES9FsRvjYsRCmpO4DA6EC1ky22/s3KurLOqxXfDfLPGoc4
	 L7/7TdvU30WGQs7382nAYq6WsynN3VfMTQa+BAV6bWAPzbxFT/5VjT/AyzsfvcgCNxoSO
	 vhgpM2aReuMY4Rrna6c/RyMTjUx8dOwiFXbuzOlI8keK+ETBkIar0mYvXPvqWrjpV4bm4
	 wHUtVPbTQ2hWpff/4V3NpFSYz3QnG2CKJmWxfGbXj3ztbSxAeCbommntoeCVqn04TVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pMU9XIc4;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C917606A68F
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C917606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=pMU9XIc4
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644655; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=n6pUdrDx2lyLOyzcxm7RSLehvXOQrnyCBw1lEVS5xsc=;
	b=pMU9XIc4T+362Bo30lrh+ni7OFM7TH/mka+vwEyYdSPaLZLQ2Z9Qknc9AoLiaqd13U/AqvFP+DSuYBPm3hz395E9iovaLrY8NaRVk5qRGGENdVLgRHbUHhHKJcD/itZrdtSnkcPgb3HIFWiPGgWLhAmKl1/GVAHcrbuX4ysw7H8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVptwt_1796644653;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVptwt_1796644653 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:33 +0800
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
Subject: [PATCH v4 02/33] iommu/io-pgtable-arm: add iova_to_phys_length in io_pgtable_ops
Date: Mon,  7 Dec 2026 19:56:20 +0800
Message-ID: <20261207115651.989223-3-guanghuifeng@linux.alibaba.com>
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

Add the iova_to_phys_length callback to struct io_pgtable_ops alongside
the existing iova_to_phys. The new callback translates the range
starting at @iova and ending at @last_iova (inclusive) and reports the
mapped length through @mapped_length, with the same semantics as
iommu_domain_ops::iova_to_phys_length.

Implement it in the ARM LPAE backend: the page table walk resolves the
level of the entry translating @iova and returns the block size of that
level as the mapping granularity. The reported length is measured from
@iova, including any offset of @iova within the block, to the end of the
block, clamped to @last_iova. Only a single entry is reported, the IOMMU
core code continues to accumulate on top of that.

Failure to resolve a translation now returns PHYS_ADDR_MAX. The old
arm_lpae_iova_to_phys is kept as a thin wrapper that calls the new
function without a length request and converts PHYS_ADDR_MAX back to 0,
preserving the historical return convention.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/io-pgtable-arm.c | 33 +++++++++++++++++++++++++++++----
 include/linux/io-pgtable.h     | 13 +++++++++++++
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
index 476c0e25631a..efad2c873644 100644
--- a/drivers/iommu/io-pgtable-arm.c
+++ b/drivers/iommu/io-pgtable-arm.c
@@ -765,8 +765,10 @@ static int visit_iova_to_phys(struct io_pgtable_walk_data *walk_data, int lvl,
 	return 0;
 }
 
-static phys_addr_t arm_lpae_iova_to_phys(struct io_pgtable_ops *ops,
-					 unsigned long iova)
+static phys_addr_t arm_lpae_iova_to_phys_length(struct io_pgtable_ops *ops,
+						dma_addr_t iova,
+						dma_addr_t last_iova,
+						size_t *mapped_length)
 {
 	struct arm_lpae_io_pgtable *data = io_pgtable_ops_to_data(ops);
 	struct iova_to_phys_data d;
@@ -776,16 +778,38 @@ static phys_addr_t arm_lpae_iova_to_phys(struct io_pgtable_ops *ops,
 		.addr = iova,
 		.end = iova + 1,
 	};
+	size_t block_size;
 	int ret;
 
 	ret = __arm_lpae_iopte_walk(data, &walk_data, data->pgd, data->start_level);
 	if (ret)
-		return 0;
+		return PHYS_ADDR_MAX;
+
+	/*
+	 * The walk stops at the level of the entry translating @iova, its
+	 * block size is the mapping granularity. Only a single entry is
+	 * reported, the IOMMU core code continues to accumulate on top of
+	 * that.
+	 */
+	block_size = ARM_LPAE_BLOCK_SIZE(d.lvl, data);
+	if (mapped_length) {
+		size_t len = block_size - (iova & (block_size - 1));
+
+		*mapped_length = min(len, iommu_iova_range_len(iova, last_iova));
+	}
 
-	iova &= (ARM_LPAE_BLOCK_SIZE(d.lvl, data) - 1);
+	iova &= (block_size - 1);
 	return iopte_to_paddr(d.pte, data) | iova;
 }
 
+static phys_addr_t arm_lpae_iova_to_phys(struct io_pgtable_ops *ops,
+					 unsigned long iova)
+{
+	phys_addr_t phys = arm_lpae_iova_to_phys_length(ops, iova, iova, NULL);
+
+	return (phys == PHYS_ADDR_MAX) ? 0 : phys;
+}
+
 static int visit_pgtable_walk(struct io_pgtable_walk_data *walk_data, int lvl,
 			      arm_lpae_iopte *ptep, size_t size)
 {
@@ -982,6 +1006,7 @@ arm_lpae_alloc_pgtable(struct io_pgtable_cfg *cfg)
 		.map_pages	= arm_lpae_map_pages,
 		.unmap_pages	= arm_lpae_unmap_pages,
 		.iova_to_phys	= arm_lpae_iova_to_phys,
+		.iova_to_phys_length = arm_lpae_iova_to_phys_length,
 		.read_and_clear_dirty = arm_lpae_read_and_clear_dirty,
 		.pgtable_walk	= arm_lpae_pgtable_walk,
 	};
diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
index e19872e37e06..91eb3868d2d5 100644
--- a/include/linux/io-pgtable.h
+++ b/include/linux/io-pgtable.h
@@ -203,6 +203,16 @@ struct arm_lpae_io_pgtable_walk_data {
  * @map_pages:    Map a physically contiguous range of pages of the same size.
  * @unmap_pages:  Unmap a range of virtually contiguous pages of the same size.
  * @iova_to_phys: Translate iova to physical address.
+ * @iova_to_phys_length: Translate the iova range starting at @iova and ending
+ *			at @last_iova (inclusive) to a physical address, and
+ *			optionally report the mapped length. Returns the physical
+ *			address corresponding to @iova, including any offset of
+ *			@iova within its mapping granularity, or PHYS_ADDR_MAX if
+ *			the translation fails. When @mapped_length is non-NULL it
+ *			is set to the number of bytes starting at @iova that map
+ *			physically contiguously, up to the first physical
+ *			discontiguity or @last_iova, whichever comes first. When
+ *			@mapped_length is NULL only a single entry is translated.
  * @pgtable_walk: (optional) Perform a page table walk for a given iova.
  * @read_and_clear_dirty: Record dirty info per IOVA. If an IOVA is dirty,
  *			  clear its dirty state from the PTE unless the
@@ -220,6 +230,9 @@ struct io_pgtable_ops {
 			      struct iommu_iotlb_gather *gather);
 	phys_addr_t (*iova_to_phys)(struct io_pgtable_ops *ops,
 				    unsigned long iova);
+	phys_addr_t (*iova_to_phys_length)(struct io_pgtable_ops *ops,
+					   dma_addr_t iova, dma_addr_t last_iova,
+					   size_t *mapped_length);
 	int (*pgtable_walk)(struct io_pgtable_ops *ops, unsigned long iova, void *wd);
 	int (*read_and_clear_dirty)(struct io_pgtable_ops *ops,
 				    unsigned long iova, size_t size,
-- 
2.43.7

