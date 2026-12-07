Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644665;
	b=2yEgA8Ixy94FxXhvPuKLLojtFn32i4BVIrOic8nRWLadYYJOcseOHSO/jvFe+kpZHkCw
	 huSwpFBPRiOR3Pdj96YIyquD/QNnFG12y8ksGI62w33gZbfg2euFlS0g2QvuIFgODlYRP
	 O3Rwsw9vQ1XjMwxsKFnFJ77jVHEM+idBvlrxnqZMJSRHFJIM2kgjzE9N7a+ZlfgnWFe/K
	 zP8lK1TUj/FfWVNh89a8dUEzPTOb7fG59/4sHYUyq8eN6u8HgWc7j4o/zekbBvVW3/03E
	 iiXAGMhdzNXuP5ZS/VwWmeKQxHS5cW6i5/4p7ovLihVmPE5FXYwvFHIo1brS52InMVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644665;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z4UfTtIIAfyWAbX2Ag7ygQI5C2oIphpFfnxif2vSn8M=;
	b=0uRE8HLt1RKxEQepFZ9GrnbCtEwRJ7NcxQ9iFALIXe0zzz7YJctxCgZ9p9hVVtJ2+Ltu
	 hWE9AlRCthzlvL/CIHtjLSj3tLnfVGekK+rZGo9y0AN/jGepjjZZxHPjwh2lVOVfcqW9v
	 tASukShmQXo/t+GLGvhm0AYhLNdwyryD8G2IWm/gkQQQJOV0CaEAPSncVU64lSrr0S99n
	 /dkoINfxjhEpWxHcnNHf0giw63HiY9In0ZQscPWJa/PhGdPeE1qa8t4hNd+ZD9DVpce1B
	 dSG/MmYgPDfnIoObHicT1oTIQla1j0tALlpQXodtWA1IGNvOIqw6UjUcXi6K9KIJ7Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qWuyqonS;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE085606A68C
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE085606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qWuyqonS
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644662; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Z4UfTtIIAfyWAbX2Ag7ygQI5C2oIphpFfnxif2vSn8M=;
	b=qWuyqonS4l+BSOYkfnAnLTKKm1fHD5hUm/raYLx6390n9ZsCshcmZ3M3MH7m0I/UjE/rFdfbvpKSk23LDu80d4mzd3oegtW6/hiMIweUmK1XEyPshSrdRikvplxiw/+JSmr8j5xmuN56V9PSUizr/aQWoisQIhYp0ZxdOJrDWEw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpu15_1796644659;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpu15_1796644659 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:40 +0800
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
Subject: [PATCH v4 08/33] iommu/qcom_iommu: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:26 +0800
Message-ID: <20261207115651.989223-9-guanghuifeng@linux.alibaba.com>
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

Migrate Qualcomm IOMMU to implement iova_to_phys_length, calling
ops->iova_to_phys_length on the io-pgtable layer.

Adapt to the new callback signature that takes the range end
@last_iova: the length reported by the io-pgtable layer is measured
from @iova to the end of the entry, clamped to @last_iova, and a
failed translation now returns PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 96903cd9cfc2..421e11382eca 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -489,8 +489,10 @@ static void qcom_iommu_iotlb_sync(struct iommu_domain *domain,
 	qcom_iommu_flush_iotlb_all(domain);
 }
 
-static phys_addr_t qcom_iommu_iova_to_phys(struct iommu_domain *domain,
-					   dma_addr_t iova)
+static phys_addr_t qcom_iommu_iova_to_phys_length(struct iommu_domain *domain,
+						   dma_addr_t iova,
+						   dma_addr_t last_iova,
+						   size_t *mapped_length)
 {
 	phys_addr_t ret;
 	unsigned long flags;
@@ -498,10 +500,10 @@ static phys_addr_t qcom_iommu_iova_to_phys(struct iommu_domain *domain,
 	struct io_pgtable_ops *ops = qcom_domain->pgtbl_ops;
 
 	if (!ops)
-		return 0;
+		return PHYS_ADDR_MAX;
 
 	spin_lock_irqsave(&qcom_domain->pgtbl_lock, flags);
-	ret = ops->iova_to_phys(ops, iova);
+	ret = ops->iova_to_phys_length(ops, iova, last_iova, mapped_length);
 	spin_unlock_irqrestore(&qcom_domain->pgtbl_lock, flags);
 
 	return ret;
@@ -602,7 +604,7 @@ static const struct iommu_ops qcom_iommu_ops = {
 		.unmap_pages	= qcom_iommu_unmap,
 		.flush_iotlb_all = qcom_iommu_flush_iotlb_all,
 		.iotlb_sync	= qcom_iommu_iotlb_sync,
-		.iova_to_phys	= qcom_iommu_iova_to_phys,
+		.iova_to_phys_length = qcom_iommu_iova_to_phys_length,
 		.free		= qcom_iommu_domain_free,
 	}
 };
-- 
2.43.7

