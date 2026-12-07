Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644675;
	b=I978CBMbTlFv/fufPLRXHbF/Fl21M9xu5Wjv0ZkYbiTUbWssPLpWUR0+iOf27hiZJiG0
	 TQ/qy7JTeGlqWsHFMOUHUHXIPJ9gz6o6uuCEBTb4ju0sNLTqEnPDOYl7Bv/njYz5vUN4N
	 Byg35kBPyWT9JN+4XhxOgj1ESZ/Ag5/4owx/0Ete385Ke03sPtVwQk1To28G3o3YhV/Dd
	 8ZTxob2N7nsVZ+zDi/k0Ky658zxlwKZy1WvzYTenyaT2h+0dU+baCNRhS5voLcRftgIS+
	 HZ+wr2nlkzD1XfyeZvUyZdD/SDQ+lIy9nwsokqDWgIVOLegZCZAxZ97sa4IfCUmu0oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644675;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j3kV94zE7pCRX/607PYfv4CiTDbzljq/CBdum9w3sGc=;
	b=DIPsIla86lcEO+V0LtxUmCXUGBUM5t70jw0atqVtGUmhLK/tHKs6EH9+KUd7rsghSKoE
	 Dc0jAtcHv6PhSajb4AsZLb9N886suwVCW/i+XMfdqdSvCFaoJavPdZFXDhmvCBvrwvltv
	 hvnoo6DouR653ElsUvZNpa941D79SUiO5P/G37xUZYC9GcvPAxwDdZpDHdO1cSDrYAJRX
	 qYor72DTLSSigubwcHdYyDm+HJFGNCKNAfo2sGN6FYQdVCXBjpUTCYrFWbZNBHvXjDCd7
	 6FhF7Hsdztqmz2bjDhl3BEfgd4mKVyKkI1EF9NK+0oh4MG+QbbXMVgpMt7hORYi0zGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VSY7RLM7;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0016960A5BCF
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0016960A5BCF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VSY7RLM7
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644671; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=j3kV94zE7pCRX/607PYfv4CiTDbzljq/CBdum9w3sGc=;
	b=VSY7RLM777rbZ1JxZp2O4uuxQS9XlfLIW3R8u/xWZEVqkQoQ2fu6edBdnuV0CYOqegFL7kM9Ipp/pUOMPW1pl/GsKnGDFMHY7WKx0WTFRCS4E6LP0u+0nv4hy7Qm1SQ+gFnzAlIVMOxc03pgvKk6u251pvo0ZVkBny7ylDH2R7Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R181e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpu9Z_1796644667;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpu9Z_1796644667 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:48 +0800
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
Subject: [PATCH v4 16/33] iommu/omap: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:34 +0800
Message-ID: <20261207115651.989223-17-guanghuifeng@linux.alibaba.com>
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

Implement iova_to_phys_length for OMAP IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.

The reported length is measured from @da to the end of the entry
that translates it, clamped to @last_iova, and a failed translation
returns PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/omap-iommu.c | 44 ++++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/drivers/iommu/omap-iommu.c b/drivers/iommu/omap-iommu.c
index 8231d7d6bb6a..28b938486860 100644
--- a/drivers/iommu/omap-iommu.c
+++ b/drivers/iommu/omap-iommu.c
@@ -1592,15 +1592,18 @@ static void omap_iommu_domain_free(struct iommu_domain *domain)
 	kfree(omap_domain);
 }
 
-static phys_addr_t omap_iommu_iova_to_phys(struct iommu_domain *domain,
-					   dma_addr_t da)
+static phys_addr_t omap_iommu_iova_to_phys_length(struct iommu_domain *domain,
+						  dma_addr_t da,
+						  dma_addr_t last_iova,
+						  size_t *mapped_length)
 {
 	struct omap_iommu_domain *omap_domain = to_omap_domain(domain);
 	struct omap_iommu_device *iommu = omap_domain->iommus;
 	struct omap_iommu *oiommu = iommu->iommu_dev;
 	struct device *dev = oiommu->dev;
 	u32 *pgd, *pte;
-	phys_addr_t ret = 0;
+	size_t entry_size = 0;
+	phys_addr_t ret = PHYS_ADDR_MAX;
 
 	/*
 	 * all the iommus within the domain will have identical programming,
@@ -1609,23 +1612,36 @@ static phys_addr_t omap_iommu_iova_to_phys(struct iommu_domain *domain,
 	iopgtable_lookup_entry(oiommu, da, &pgd, &pte);
 
 	if (pte) {
-		if (iopte_is_small(*pte))
+		if (iopte_is_small(*pte)) {
 			ret = omap_iommu_translate(*pte, da, IOPTE_MASK);
-		else if (iopte_is_large(*pte))
+			entry_size = IOPTE_SIZE;
+		} else if (iopte_is_large(*pte)) {
 			ret = omap_iommu_translate(*pte, da, IOLARGE_MASK);
-		else
-			dev_err(dev, "bogus pte 0x%x, da 0x%llx", *pte,
-				(unsigned long long)da);
+			entry_size = IOLARGE_SIZE;
+		} else
+			dev_err_ratelimited(dev, "bogus pte 0x%x, da 0x%llx",
+					    *pte, (unsigned long long)da);
 	} else {
-		if (iopgd_is_section(*pgd))
+		if (iopgd_is_section(*pgd)) {
 			ret = omap_iommu_translate(*pgd, da, IOSECTION_MASK);
-		else if (iopgd_is_super(*pgd))
+			entry_size = IOSECTION_SIZE;
+		} else if (iopgd_is_super(*pgd)) {
 			ret = omap_iommu_translate(*pgd, da, IOSUPER_MASK);
-		else
-			dev_err(dev, "bogus pgd 0x%x, da 0x%llx", *pgd,
-				(unsigned long long)da);
+			entry_size = IOSUPER_SIZE;
+		} else
+			dev_err_ratelimited(dev, "bogus pgd 0x%x, da 0x%llx",
+					    *pgd, (unsigned long long)da);
 	}
 
+	/*
+	 * The reported length is measured from @da to the end of the entry
+	 * that translates it, clamped to @last_iova.
+	 */
+	if (mapped_length && entry_size)
+		*mapped_length = min_t(size_t,
+				       entry_size - (da & (entry_size - 1)),
+				       last_iova - da + 1);
+
 	return ret;
 }
 
@@ -1723,7 +1739,7 @@ static const struct iommu_ops omap_iommu_ops = {
 		.attach_dev	= omap_iommu_attach_dev,
 		.map_pages	= omap_iommu_map,
 		.unmap_pages	= omap_iommu_unmap,
-		.iova_to_phys	= omap_iommu_iova_to_phys,
+		.iova_to_phys_length	= omap_iommu_iova_to_phys_length,
 		.free		= omap_iommu_domain_free,
 	}
 };
-- 
2.43.7

