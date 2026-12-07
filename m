Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644660;
	b=YN58Z76nram3EJYgBjF8oNG8UI473LGDXhx/XlVG4t7372Z/h8J36HEf24Q7FWRBZgo8
	 fgjMyFzngMzu3ymqvMbqUIQ/axNkWgokDrpx0cd+A7Q35ezmFLrVGwk2Ip+4XQDBsGvY+
	 eu2W2mNIeIdMzBKi+P+LPWpschFUVL1g9HHA737Ai6unimI0EsXBcNiGbyjA6i6EwYviN
	 JxzkQXy8cRTm5MKQkfM4rnpYMbw4nCYJpxqmbN+wRwQ6/qMROGHjyzIpEaCzLnB5ZOBnn
	 15uk2EUQ7PMsI8af4fyhvdf1rMo6B1vw1487xLjXQIMQK7S8At7kRzjN45mu+1cl8pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644660;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pSQacAiY59x9kDUQaedYcDSng25wwkJyiJEwwjzmjTE=;
	b=CdNf3HVx/k2FUrUQ+GTQU7T2H/GYUlqepujWJxCgUsBNLIx8Y+qN6pZqqNxCWGalZQz0
	 LMzO/6fvCwVWV09lgslHXMJnEAZksn8xwklddSTaNbNDt7zj7Wx1B57am3rMjByD7scdp
	 ag8Fovqz+1C+U7FEUBbXYf9SIuEoiMDo4fMBFNbPcqSNcs4U9KAo0FRVqAgkvvdLa2B6/
	 E4BaZ+5CY9n5VwfNj7uzNZ5PqloPdi86K7jAgCbfO6APuQN+vt9mHWAlMwkFGh+FpdZyC
	 +hwcPShl8dwTy3dhNIiI0zIxUai8ic9k5r7lPAHMroa4KSaoyLREJHNDkjcLR/z4SRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KPfImdVr;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 760D1606A33E
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 760D1606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=KPfImdVr
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644656; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=pSQacAiY59x9kDUQaedYcDSng25wwkJyiJEwwjzmjTE=;
	b=KPfImdVrf7Iiq5J8Sk6u2GcjHqS6ylX4ajrmZUvlQnHR+Ct5YzaOcfM8gJvjiRNmmtycToRXrWYpQEwP+T1UdF57MHKlC+kyxXZiEnluy6Esm/GNNlH3eLzSyQ1k9Zz3Hkptiyqi8Z4NoCkc25S33jZ6uE5eq1I56OYxCCgLfuI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVptx5_1796644654;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVptx5_1796644654 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:34 +0800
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
Subject: [PATCH v4 03/33] iommu/io-pgtable-arm-v7s: add iova_to_phys_length in io_pgtable_ops
Date: Mon,  7 Dec 2026 19:56:21 +0800
Message-ID: <20261207115651.989223-4-guanghuifeng@linux.alibaba.com>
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

Implement the new iova_to_phys_length callback in the ARM v7s backend.
The mapping granularity is derived from the contiguous entry mask of
the resolved level. The reported length is measured from @iova,
including any offset of @iova within the contiguous entry, to the end
of the entry, clamped to @last_iova. Only a single entry is reported,
the IOMMU core code continues to accumulate on top of that.

Failure to resolve a translation now returns PHYS_ADDR_MAX. The old
arm_v7s_iova_to_phys is kept as a thin wrapper that calls the new
function without a length request and converts PHYS_ADDR_MAX back to 0,
preserving the historical return convention.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/io-pgtable-arm-v7s.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/io-pgtable-arm-v7s.c b/drivers/iommu/io-pgtable-arm-v7s.c
index 1dbef8c55007..749549fa162b 100644
--- a/drivers/iommu/io-pgtable-arm-v7s.c
+++ b/drivers/iommu/io-pgtable-arm-v7s.c
@@ -641,8 +641,10 @@ static size_t arm_v7s_unmap_pages(struct io_pgtable_ops *ops, unsigned long iova
 	return unmapped;
 }
 
-static phys_addr_t arm_v7s_iova_to_phys(struct io_pgtable_ops *ops,
-					unsigned long iova)
+static phys_addr_t arm_v7s_iova_to_phys_length(struct io_pgtable_ops *ops,
+					       dma_addr_t iova,
+					       dma_addr_t last_iova,
+					       size_t *mapped_length)
 {
 	struct arm_v7s_io_pgtable *data = io_pgtable_ops_to_data(ops);
 	arm_v7s_iopte *ptep = data->pgd, pte;
@@ -656,14 +658,35 @@ static phys_addr_t arm_v7s_iova_to_phys(struct io_pgtable_ops *ops,
 	} while (ARM_V7S_PTE_IS_TABLE(pte, lvl));
 
 	if (!ARM_V7S_PTE_IS_VALID(pte))
-		return 0;
+		return PHYS_ADDR_MAX;
 
 	mask = ARM_V7S_LVL_MASK(lvl);
 	if (arm_v7s_pte_is_cont(pte, lvl))
 		mask *= ARM_V7S_CONT_PAGES;
+
+	/*
+	 * The contiguous entry mask derives the mapping granularity. Only a
+	 * single entry is reported, the IOMMU core code continues to
+	 * accumulate on top of that.
+	 */
+	if (mapped_length) {
+		size_t entry_size = ~mask + 1UL;
+		size_t len = entry_size - (iova & ~mask);
+
+		*mapped_length = min_t(size_t, len, last_iova - iova + 1);
+	}
+
 	return iopte_to_paddr(pte, lvl, &data->iop.cfg) | (iova & ~mask);
 }
 
+static phys_addr_t arm_v7s_iova_to_phys(struct io_pgtable_ops *ops,
+					unsigned long iova)
+{
+	phys_addr_t phys = arm_v7s_iova_to_phys_length(ops, iova, iova, NULL);
+
+	return (phys == PHYS_ADDR_MAX) ? 0 : phys;
+}
+
 static struct io_pgtable *arm_v7s_alloc_pgtable(struct io_pgtable_cfg *cfg,
 						void *cookie)
 {
@@ -714,6 +737,7 @@ static struct io_pgtable *arm_v7s_alloc_pgtable(struct io_pgtable_cfg *cfg,
 		.map_pages	= arm_v7s_map_pages,
 		.unmap_pages	= arm_v7s_unmap_pages,
 		.iova_to_phys	= arm_v7s_iova_to_phys,
+		.iova_to_phys_length = arm_v7s_iova_to_phys_length,
 	};
 
 	/* We have to do this early for __arm_v7s_alloc_table to work... */
-- 
2.43.7

