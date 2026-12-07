Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644670;
	b=N0uWM5PDdwjm8PEvpYR5guSlW6q9YnY9MCDnDpzs9mSY9inXRsfhDDtdHlFHVhQNlzBX
	 Eq1gOAyYezAt9eby8c0FhVCJVYKIkdL83I4ek5BDzc+iDoOlkU8OIhr9MyZSTjXPZvz6o
	 q1Nhi6KEOOTAWPxmqX7PqukW5Mj/NFC3Fkr8LZhWm5W7ZWIqJeKQrssHMb9b6I+T4HA5I
	 Pg+vFYFCduE54a7OyCMpxO4BFDBLNF/JqJyzGIEo3r1JkAOK00EVN+MnL4M7LELDWkX4m
	 AYKZt4Z3fK2IjXwiFmyJyLlQwweMrIVZtkvC7+VH/VHyB2FZMtNQROKiYbAEXU41otA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644670;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dAtFSdB7YqUcngkMcKkXoUiivAUgIUCu3n52GUBhhRg=;
	b=mtJF3QTopUAmCHO7ESlWumqH2+AhYTuXxIDP/zB1tcVBaD3Z45iRfWHeIMaqRo9jHBHN
	 nD74Yi16yF2L3aHy//ELZN50cbB0meqwScQObc55vm8A53aJ3c0FZbn4hAqmj9t8E3CBK
	 qqJpmgAcZsSm5faHAGLpNFFIjxnfI04LaYYmEfp9NfQ0bprUucNrZ5nfaXKJUEvvBdIBR
	 CRfpSVpA4KNm3phGjaflnG3h9hCM2rNyL76TS0EgCpJB3iEgqNUhSjQd3zBk8f+SNi2CT
	 UCYN5tze1tL0qrQanlOtH6bQykxQVg9pP9gGJ+5MdirzAMh10YakGQx+mwmtTwxd60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rVATa7sz;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7E6606A32F
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF7E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rVATa7sz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644666; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dAtFSdB7YqUcngkMcKkXoUiivAUgIUCu3n52GUBhhRg=;
	b=rVATa7szc9autQ2mU4QBhxdYjAsQZQ0XyH/eTOIbkJjvfLKeoA0syyx8WOtPAgK4fy65Zev2bb5rSMJ+EDxOkGUo+8VZVeaTrsObd9lnem+OWXVmIbYNv7KJgnmNWXhrJFYyQIYVbEsW9ZH/mOSSZ3vC0JDzVh5cFmEDwn2bxSY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpu4a_1796644663;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpu4a_1796644663 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:44 +0800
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
Subject: [PATCH v4 12/33] iommu/exynos: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:30 +0800
Message-ID: <20261207115651.989223-13-guanghuifeng@linux.alibaba.com>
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

Implement iova_to_phys_length for Exynos IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.

The reported length is measured from @iova to the end of the entry
that translates it, clamped to @last_iova, so it never exceeds the
requested range, and a failed translation returns PHYS_ADDR_MAX
instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/exynos-iommu.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 7c337ba96a01..24be962e4c44 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -1401,13 +1401,15 @@ static size_t exynos_iommu_unmap(struct iommu_domain *iommu_domain,
 	return 0;
 }
 
-static phys_addr_t exynos_iommu_iova_to_phys(struct iommu_domain *iommu_domain,
-					  dma_addr_t iova)
+static phys_addr_t
+exynos_iommu_iova_to_phys_length(struct iommu_domain *iommu_domain,
+				    dma_addr_t iova, dma_addr_t last_iova,
+				    size_t *mapped_length)
 {
 	struct exynos_iommu_domain *domain = to_exynos_domain(iommu_domain);
 	sysmmu_pte_t *entry;
 	unsigned long flags;
-	phys_addr_t phys = 0;
+	phys_addr_t phys = PHYS_ADDR_MAX;
 
 	spin_lock_irqsave(&domain->pgtablelock, flags);
 
@@ -1415,13 +1417,26 @@ static phys_addr_t exynos_iommu_iova_to_phys(struct iommu_domain *iommu_domain,
 
 	if (lv1ent_section(entry)) {
 		phys = section_phys(entry) + section_offs(iova);
+		if (mapped_length)
+			*mapped_length = min_t(size_t,
+					 SECT_SIZE - section_offs(iova),
+					 last_iova - iova + 1);
 	} else if (lv1ent_page(entry)) {
 		entry = page_entry(entry, iova);
 
-		if (lv2ent_large(entry))
+		if (lv2ent_large(entry)) {
 			phys = lpage_phys(entry) + lpage_offs(iova);
-		else if (lv2ent_small(entry))
+			if (mapped_length)
+				*mapped_length = min_t(size_t,
+						 LPAGE_SIZE - lpage_offs(iova),
+						 last_iova - iova + 1);
+		} else if (lv2ent_small(entry)) {
 			phys = spage_phys(entry) + spage_offs(iova);
+			if (mapped_length)
+				*mapped_length = min_t(size_t,
+						 SPAGE_SIZE - spage_offs(iova),
+						 last_iova - iova + 1);
+		}
 	}
 
 	spin_unlock_irqrestore(&domain->pgtablelock, flags);
@@ -1513,7 +1528,7 @@ static const struct iommu_ops exynos_iommu_ops = {
 		.attach_dev	= exynos_iommu_attach_device,
 		.map_pages	= exynos_iommu_map,
 		.unmap_pages	= exynos_iommu_unmap,
-		.iova_to_phys	= exynos_iommu_iova_to_phys,
+		.iova_to_phys_length = exynos_iommu_iova_to_phys_length,
 		.free		= exynos_iommu_domain_free,
 	}
 };
-- 
2.43.7

