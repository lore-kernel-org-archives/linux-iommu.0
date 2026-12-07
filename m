Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644678;
	b=PihhaGnRnVv7nFx6HLibMYloJLPhw7NE7XV/AkAd7wpSd8+Eb7BH9m0MN3omIwK9e0/L
	 v4uoYJCk7pJQ1iFEDEGss9QfAgrimucxUJWAnCWTf3cmG7Bs3nkxBB/ob0i3mBlSjdAfN
	 ISipTV/dut6wt+/P2rqsBNQVbJb+7d0d1KfXOuHmNSXFbmYQTp/R7tTKhAEDLlT6ZcOJo
	 07zJaAoOPuhbgfQAI2qneXNI+qQ1A4w46TdUiZpOk187TvRnxf9Xc+ztSXdXaL5wn75S7
	 iR4/Gb067djatqmkgpw1VkRQ4cQqZdV+csR0rJMdmVAbaPsf1hLhdIBwM0/ZgLo2wPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644678;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F+8NpdVUsOxXQ2cc0EJb2fP/frDfCU3PIkdEG5XfWxM=;
	b=zf8OkYfw3YxcghXpqGohgWgFplTyCysSOMcukr5FQ5ZdBXb+oGu8xZBtqNrl9q4pKsA0
	 OAk6wNzUkALEVjQfRmhnd8+VGK0TKsqQ+CZ7vS7IhB3svxjqLsVFgALWxgs9YdvDGdsjR
	 rUOffPpjwlwKEdTlE4UsqOzpymgLV8Apiy5b7l9RjruXj4chNLoyiR7khDbsR5uLoAukJ
	 ZyM1znhGXzkis9tYg5I4yQPD5KPUrcS9eh448ahntgaj/i/dV2lsCWlIJn+AIbY1/xNmn
	 nTAf1tFAXsKSlllebHj4whugeEUxlvy5reNr8Qnc9XrOtB0ZK7SXbaTN6h6Dc5IPK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XwRlW52Z;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B8B606C665
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B8B606C665
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XwRlW52Z
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644675; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=F+8NpdVUsOxXQ2cc0EJb2fP/frDfCU3PIkdEG5XfWxM=;
	b=XwRlW52ZoCk0FmfLtDp5Bi9xxSZvjp4covcdxi/2ZiVg4YLFncATq+I9LMbY8x+XwgYW9zm/OAE7764we5fb7DYj5Fo3mqH4tVmKGv/SKZ4mXklJDZEQQZtzYA7St9mj4lhhY13KTDDWt4RJnY9tp26Gmnf17Gs+i6rHcZgwCRk=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R431e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuEM_1796644672;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuEM_1796644672 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:53 +0800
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
Subject: [PATCH v4 21/33] iommu/tegra-smmu: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:39 +0800
Message-ID: <20261207115651.989223-22-guanghuifeng@linux.alibaba.com>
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

Implement iova_to_phys_length for Tegra SMMU IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.

The reported length is measured from @iova to the end of the page,
clamped to @last_iova, and a failed translation returns
PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/tegra-smmu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/tegra-smmu.c b/drivers/iommu/tegra-smmu.c
index c7e407d74157..8c0a73bb5dec 100644
--- a/drivers/iommu/tegra-smmu.c
+++ b/drivers/iommu/tegra-smmu.c
@@ -803,21 +803,33 @@ static size_t tegra_smmu_unmap(struct iommu_domain *domain, unsigned long iova,
 	return size;
 }
 
-static phys_addr_t tegra_smmu_iova_to_phys(struct iommu_domain *domain,
-					   dma_addr_t iova)
+static phys_addr_t tegra_smmu_iova_to_phys_length(struct iommu_domain *domain,
+						  dma_addr_t iova,
+						  dma_addr_t last_iova,
+						  size_t *mapped_length)
 {
 	struct tegra_smmu_as *as = to_smmu_as(domain);
 	unsigned long pfn;
+	unsigned long offset = SMMU_OFFSET_IN_PAGE(iova);
 	dma_addr_t pte_dma;
 	u32 *pte;
 
 	pte = tegra_smmu_pte_lookup(as, iova, &pte_dma);
 	if (!pte || !*pte)
-		return 0;
+		return PHYS_ADDR_MAX;
 
 	pfn = *pte & as->smmu->pfn_mask;
 
-	return SMMU_PFN_PHYS(pfn) + SMMU_OFFSET_IN_PAGE(iova);
+	/*
+	 * The reported length is measured from @iova to the end of the
+	 * page, clamped to @last_iova.
+	 */
+	if (mapped_length)
+		*mapped_length = min_t(size_t,
+				       SZ_4K - offset,
+				       last_iova - iova + 1);
+
+	return SMMU_PFN_PHYS(pfn) + offset;
 }
 
 static struct tegra_smmu *tegra_smmu_find(struct device_node *np)
@@ -1007,7 +1019,7 @@ static const struct iommu_ops tegra_smmu_ops = {
 		.attach_dev	= tegra_smmu_attach_dev,
 		.map_pages	= tegra_smmu_map,
 		.unmap_pages	= tegra_smmu_unmap,
-		.iova_to_phys	= tegra_smmu_iova_to_phys,
+		.iova_to_phys_length	= tegra_smmu_iova_to_phys_length,
 		.free		= tegra_smmu_domain_free,
 	}
 };
-- 
2.43.7

