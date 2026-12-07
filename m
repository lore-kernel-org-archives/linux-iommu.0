Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644662;
	b=nfEPOMsd6MYLmBg2UbFV9isRfppyt7htRrzRGAxklimWB9udEwk3FpTJAgawCfvmR52/
	 rL+3w7RotUgwk8276fnDEccq5OafPd0aPbaap++h4DeZYPx9VQOGOEltiZVbH94OU/3mo
	 vDH6huH8e8eX+skgsIUPTf/+bKMTjlXKixZIqXTGXGn0CbOf5t7H6dibJ/HmVr5Hu2C+Y
	 vwOGbKLPO6tct7yTEYumP7P+6N9ksIQLkw6WuciGP1H9JRoQpvHJprqLwMDEHMUqmMES9
	 JNsG17jJ5WQUyIkHaOxzeKl4VMEakJrXE+NoiFMhCFR4HrbgOoTB9mUQ6obxr2i9h/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644662;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PEC673c9mFXYszUuh/H9YnJ9iUHDf7GGDQidfK0ijyc=;
	b=IukswrsaNqj8AeKXG3RAiGI8x6eChBrXaiaR8M2sN9c183vxIb8XqXwez0sHdTGR4CX3
	 PqnQ/fo9M9bKbxXSO9OVZpjpESPXS2jjA6Tr+HW4UKRZ5M2glJyTvSktet2V80Kp3lDH2
	 exJRPQwH2asgm2lbgnfsaVS+nCdHVM4IN+WCRfGrlnE3PiY+nR6egHEMqwDr24T/+wiA6
	 RmHp4PpqKDU1s5nCQrpAiFYTvj2KqLNrPAD+E3L4unFvl6h17v9lxkFDnXSquoOBfQiWC
	 6E8TN7GRgZHpYoRSOuPMl/iiQWamE9MiaLvDluzCJjh2598QyixRKdqyT/lK10veJzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Hwc3Cygu;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAA2606A69B
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AAA2606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Hwc3Cygu
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644657; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=PEC673c9mFXYszUuh/H9YnJ9iUHDf7GGDQidfK0ijyc=;
	b=Hwc3Cygu1tjbRlSO4E4vZfJvHxQ9KdtHrTmJFOzFXNgPv2pqx93yZiVu0n5mYRSNbTdPPD2WhQrUtTQswo1dl50+tHYxbSed52fsjY2lJGuQ8csxgM0gHjkCwLT1HHFEfqkIzfbZiXQ1GTs80WS4KFiL2IY1qN5ZaPoa+yVTB9E=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVptyD_1796644655;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVptyD_1796644655 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:35 +0800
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
Subject: [PATCH v4 04/33] iommu/io-pgtable-dart: add iova_to_phys_length in io_pgtable_ops
Date: Mon,  7 Dec 2026 19:56:22 +0800
Message-ID: <20261207115651.989223-5-guanghuifeng@linux.alibaba.com>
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

Implement the new iova_to_phys_length callback in the DART backend.
The format uses a single fixed page size from cfg.pgsize_bitmap, the
reported length is measured from @iova, including any offset of @iova
within the page, to the end of the page, clamped to @last_iova. Only a
single entry is reported, the IOMMU core code continues to accumulate
on top of that.

Failure to resolve a translation now returns PHYS_ADDR_MAX. The old
dart_iova_to_phys is kept as a thin wrapper that calls the new function
without a length request and converts PHYS_ADDR_MAX back to 0,
preserving the historical return convention.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/io-pgtable-dart.c | 34 +++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/drivers/iommu/io-pgtable-dart.c b/drivers/iommu/io-pgtable-dart.c
index cbc5d6aa2daa..4f61ed4fec6f 100644
--- a/drivers/iommu/io-pgtable-dart.c
+++ b/drivers/iommu/io-pgtable-dart.c
@@ -333,29 +333,46 @@ static size_t dart_unmap_pages(struct io_pgtable_ops *ops, unsigned long iova,
 	return i * pgsize;
 }
 
-static phys_addr_t dart_iova_to_phys(struct io_pgtable_ops *ops,
-					 unsigned long iova)
+static phys_addr_t dart_iova_to_phys_length(struct io_pgtable_ops *ops,
+					    dma_addr_t iova,
+					    dma_addr_t last_iova,
+					    size_t *mapped_length)
 {
 	struct dart_io_pgtable *data = io_pgtable_ops_to_data(ops);
+	size_t pgsize = data->iop.cfg.pgsize_bitmap;
 	dart_iopte pte, *ptep;
 
 	ptep = dart_get_last(data, iova);
 
 	/* Valid L2 IOPTE pointer? */
 	if (!ptep)
-		return 0;
+		return PHYS_ADDR_MAX;
 
 	ptep += dart_get_last_index(data, iova);
 
 	pte = READ_ONCE(*ptep);
 	/* Found translation */
 	if (pte) {
-		iova &= (data->iop.cfg.pgsize_bitmap - 1);
+		if (mapped_length) {
+			size_t len = pgsize - (iova & (pgsize - 1));
+
+			*mapped_length = min_t(size_t, len,
+					       last_iova - iova + 1);
+		}
+		iova &= (pgsize - 1);
 		return iopte_to_paddr(pte, data) | iova;
 	}
 
 	/* Ran out of page tables to walk */
-	return 0;
+	return PHYS_ADDR_MAX;
+}
+
+static phys_addr_t dart_iova_to_phys(struct io_pgtable_ops *ops,
+				     unsigned long iova)
+{
+	phys_addr_t phys = dart_iova_to_phys_length(ops, iova, iova, NULL);
+
+	return (phys == PHYS_ADDR_MAX) ? 0 : phys;
 }
 
 static struct dart_io_pgtable *
@@ -397,9 +414,10 @@ dart_alloc_pgtable(struct io_pgtable_cfg *cfg)
 	data->bits_per_level = bits_per_level;
 
 	data->iop.ops = (struct io_pgtable_ops) {
-		.map_pages	= dart_map_pages,
-		.unmap_pages	= dart_unmap_pages,
-		.iova_to_phys	= dart_iova_to_phys,
+		.map_pages		= dart_map_pages,
+		.unmap_pages		= dart_unmap_pages,
+		.iova_to_phys		= dart_iova_to_phys,
+		.iova_to_phys_length	= dart_iova_to_phys_length,
 	};
 
 	return data;
-- 
2.43.7

