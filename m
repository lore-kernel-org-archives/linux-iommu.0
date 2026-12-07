Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644682;
	b=A7HmAiHDUcIMvvhz6hYkvX5RECc1TGM2U+5ls5ZoanOwSAPufdzSCaXeSgy2SrREOFoz
	 W+Ko4k98mI+4Uka47TbFWPYSUbZL2s4pbbpqUH8E3jf7P/31AQ8QnhIBwRBd5aXbhNCrw
	 13TthkVu75sWUM5gzNruSDYTfLPwMK7vV7TT5LAjGkZoaIEFU1/5iUHqcLcR2YqeD079b
	 FKlq8dv7N6KGsu0tHmsWkYUOBzZWnI+4p9jABCBL1AB9X5JcaOAwkYVTVikdRKQlJ0SJk
	 xQkUhw8erjU3FQttgAXaefzWsCvqYbiDOplgqfAY3zIHqrCJbfprISIvLZn/6TYAZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644682;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D8cqKhfr2NB0fGwuy9S1W4lgyADUteW95Ag9dWYTJVc=;
	b=ocN9+9o4SqfCzIvHq7i/RXCqoaZi9LivF+F1An22nUAU2Adol/gTN8YOiBMTsoUBnBIA
	 IxTN4JRfGikMBDmgVhLbETbQvtmLohS2116yktsWsNUncLCgPDISvfm39iGVSv/S25nG+
	 aTovxen42IFHt6mhxXLS4sjWjzIR6+4KPJ09FX/8H6eG0ElCB8FavP+tQiOqjCGujXb5h
	 U7N03aSNWuu636hGV1bk8I6BaSu94+bfgrWnrymIVXHeGYwihCwI+X326n7iztBrRCWQE
	 YkvZVDAQOrHcmfOIwzc6l93qYMFzSK/6usYfCow/g/H9nr2JDJe3zdGIvutOWwQQgRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k4Y7Bu2h;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28382606AF24
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28382606AF24
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=k4Y7Bu2h
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644679; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=D8cqKhfr2NB0fGwuy9S1W4lgyADUteW95Ag9dWYTJVc=;
	b=k4Y7Bu2hTIwOntmmvdyHXjQMwfMBYHbUoSLM7XLOM5G3n1VFodlYRHMu5YlYLaEHB+CzBS69vhjYnsRQklKvRliBeIy8+7uACEbLYF3Vy+cJctgJluIgFMdzCMVUz8ro0VtAB1XOcyvWdam48vCTuvp4M7kcaYdpthgzVQ2ZgjQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R271e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuH5_1796644674;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuH5_1796644674 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:55 +0800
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
Subject: [PATCH v4 23/33] iommu/vsi-iommu: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:41 +0800
Message-ID: <20261207115651.989223-24-guanghuifeng@linux.alibaba.com>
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

Implement iova_to_phys_length for vsi IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.

The reported length is measured from @iova to the end of the page,
clamped to @last_iova, and a failed translation returns
PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/vsi-iommu.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/vsi-iommu.c b/drivers/iommu/vsi-iommu.c
index f0963e0406c7..f6cf47eda465 100644
--- a/drivers/iommu/vsi-iommu.c
+++ b/drivers/iommu/vsi-iommu.c
@@ -290,14 +290,18 @@ static struct iommu_domain *vsi_iommu_domain_alloc_paging(struct device *dev)
 	return NULL;
 }
 
-static phys_addr_t vsi_iommu_iova_to_phys(struct iommu_domain *domain,
-					  dma_addr_t iova)
+static phys_addr_t
+vsi_iommu_iova_to_phys_length(struct iommu_domain *domain,
+			      dma_addr_t iova, dma_addr_t last_iova,
+			      size_t *mapped_length)
 {
 	struct vsi_iommu_domain *vsi_domain = to_vsi_domain(domain);
-	phys_addr_t pt_phys, phys = 0;
+	phys_addr_t pt_phys, phys;
 	unsigned long flags;
 	u32 dte, pte;
 	u32 *page_table;
+	u32 offset = vsi_iova_page_offset(iova);
+	bool found = false;
 
 	spin_lock_irqsave(&vsi_domain->lock, flags);
 	dte = vsi_domain->dt[vsi_iova_dte_index(iova)];
@@ -310,10 +314,22 @@ static phys_addr_t vsi_iommu_iova_to_phys(struct iommu_domain *domain,
 	if (!vsi_pte_is_page_valid(pte))
 		goto unlock;
 
-	phys = vsi_pte_page_address(pte) + vsi_iova_page_offset(iova);
+	phys = vsi_pte_page_address(pte) + offset;
+	found = true;
 
 unlock:
 	spin_unlock_irqrestore(&vsi_domain->lock, flags);
+	if (!found)
+		return PHYS_ADDR_MAX;
+
+	/*
+	 * The reported length is measured from @iova to the end of the
+	 * page, clamped to @last_iova.
+	 */
+	if (mapped_length)
+		*mapped_length = min_t(size_t, SPAGE_SIZE - offset,
+				       last_iova - iova + 1);
+
 	return phys;
 }
 
@@ -667,7 +683,7 @@ static const struct iommu_ops vsi_iommu_ops = {
 		.attach_dev		= vsi_iommu_attach_device,
 		.map_pages		= vsi_iommu_map,
 		.unmap_pages		= vsi_iommu_unmap,
-		.iova_to_phys		= vsi_iommu_iova_to_phys,
+		.iova_to_phys_length	= vsi_iommu_iova_to_phys_length,
 		.free			= vsi_iommu_domain_free,
 	}
 };
-- 
2.43.7

