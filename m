Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644665;
	b=wD+JKj7L2Ss2m+ihjmijlTiau0pafhdpOkzNPNzHrJXCYJbT4y1rmUwnLxucpe2UHUAu
	 fwsMN7/8MaAJ/eRWzwnnzNu3A/6beYxBxRDbnAZisfdHEBoMR7XwtuDUeVBsrJag9lgQd
	 NefkSSQOM2CvyLV+9rfmQGFkGbA9F1Gi/HtDJUeBw8BJqJeTC7/GLUaKKoEYC2tkQ1lii
	 1rITUjWxhVisY5plkwqcwC4D5oAOei1UykE+tRHrHqZa5Y1oALjjBNs5DeH9sdLR2iEk9
	 IVUDnzpQgs4FHP1l5prRImQH0hi8nFTGmzY8wN1XVq91aLU47yszZq4v4bI9hJcMOsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644665;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jciv6SXNcoFRT8aOM+/bzUVrw1TwbhNuVkXX5Z/NJUA=;
	b=y+qG7+J5wIk+BLPGyvRxaVHbfrq+nSLDeufvTSts1ub2PkZpP/QIF9ch2T0qZLEFxNdd
	 DYBF/wPfep5iMDXtgkFPbDLbOHnD8sVvMQWxjS9F0cxmUXGJ6iFyejqfN7pNzOXhdRbmn
	 5c3uSYz5BJphg2nPSEfTGb0soCb238Zp06FwxGzts0sIsqN28X1YmO2L/YaUmvmVfHxSf
	 muaoV2reS0relRVuuaxrVsr1QLYj1GLib6gqgDkQ44bcNW+p84DrvkZVMPGrHIorR0iuw
	 +RZIFpP8BpQXgsLgw2sNDfZFxxldp3sanN3D8uU969DUAB9FBhn3I/ROlMOU8lafuCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ho6iGWgs;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF84606A322
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF84606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ho6iGWgs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644662; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Jciv6SXNcoFRT8aOM+/bzUVrw1TwbhNuVkXX5Z/NJUA=;
	b=Ho6iGWgsYIfnfbcbqTWmu9ws6lTC23Shcw2eXx4s+XZZN5j+8tedlvyN5d6f4p1CdtKyKkMudXToraU9Y0D9rviSu/DtNcnztlmqZU2t9qz4RfcmAn1h8QtCb8PPXXlxZNGoTJamiQu4YLa0tPm8oFkeGdvl0ai3/0Z9zVY8nxc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R711e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpu0A_1796644658;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpu0A_1796644658 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:38 +0800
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
Subject: [PATCH v4 07/33] iommu/arm-smmu: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:25 +0800
Message-ID: <20261207115651.989223-8-guanghuifeng@linux.alibaba.com>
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

Migrate ARM SMMU to implement iova_to_phys_length, calling
ops->iova_to_phys_length on the io-pgtable layer. Update qcom-debug
caller accordingly.

Adapt to the new callback signature that takes the range end
@last_iova: the length reported by the io-pgtable layer is measured
from @iova to the end of the entry, clamped to @last_iova, and a
failed translation now returns PHYS_ADDR_MAX instead of 0. The
hardware translation path reports the conservative page size, the
translation granule is not known there, and its software table walk
fallback and the qcom-debug caller are converted to the new
io-pgtable callback with no length request.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 .../iommu/arm/arm-smmu/arm-smmu-qcom-debug.c  |  4 +-
 drivers/iommu/arm/arm-smmu/arm-smmu.c         | 38 ++++++++++++++-----
 2 files changed, 31 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-debug.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-debug.c
index 2225fc9c8c05..3c0b789e7767 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-debug.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-debug.c
@@ -414,7 +414,9 @@ irqreturn_t qcom_smmu_context_fault(int irq, void *dev)
 		return IRQ_HANDLED;
 	}
 
-	phys_soft = ops->iova_to_phys(ops, cfi.iova);
+	phys_soft = ops->iova_to_phys_length(ops, cfi.iova, cfi.iova, NULL);
+	if (phys_soft == PHYS_ADDR_MAX)
+		phys_soft = 0;
 
 	tmp = report_iommu_fault(&smmu_domain->domain, NULL, cfi.iova,
 				 cfi.fsynr & ARM_SMMU_CB_FSYNR0_WNR ? IOMMU_FAULT_WRITE : IOMMU_FAULT_READ);
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 8d50a4ad221d..c79ea9295a29 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -1342,11 +1342,11 @@ static phys_addr_t arm_smmu_iova_to_phys_hard(struct iommu_domain *domain,
 	u64 phys;
 	unsigned long va, flags;
 	int ret, idx = cfg->cbndx;
-	phys_addr_t addr = 0;
+	phys_addr_t addr = PHYS_ADDR_MAX;
 
 	ret = arm_smmu_rpm_get(smmu);
 	if (ret < 0)
-		return 0;
+		return PHYS_ADDR_MAX;
 
 	spin_lock_irqsave(&smmu_domain->cb_lock, flags);
 	va = iova & ~0xfffUL;
@@ -1363,7 +1363,7 @@ static phys_addr_t arm_smmu_iova_to_phys_hard(struct iommu_domain *domain,
 			"iova to phys timed out on %pad. Falling back to software table walk.\n",
 			&iova);
 		arm_smmu_rpm_put(smmu);
-		return ops->iova_to_phys(ops, iova);
+		return ops->iova_to_phys_length(ops, iova, iova, NULL);
 	}
 
 	phys = arm_smmu_cb_readq(smmu, idx, ARM_SMMU_CB_PAR);
@@ -1371,6 +1371,7 @@ static phys_addr_t arm_smmu_iova_to_phys_hard(struct iommu_domain *domain,
 	if (phys & ARM_SMMU_CB_PAR_F) {
 		dev_err(dev, "translation fault!\n");
 		dev_err(dev, "PAR = 0x%llx\n", phys);
+		addr = PHYS_ADDR_MAX;
 		goto out;
 	}
 
@@ -1381,20 +1382,37 @@ static phys_addr_t arm_smmu_iova_to_phys_hard(struct iommu_domain *domain,
 	return addr;
 }
 
-static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
-					dma_addr_t iova)
+static phys_addr_t arm_smmu_iova_to_phys_length(struct iommu_domain *domain,
+					dma_addr_t iova, dma_addr_t last_iova,
+					size_t *mapped_length)
 {
 	struct arm_smmu_domain *smmu_domain = to_smmu_domain(domain);
 	struct io_pgtable_ops *ops = smmu_domain->pgtbl_ops;
+	phys_addr_t phys;
 
 	if (!ops)
-		return 0;
+		return PHYS_ADDR_MAX;
 
 	if (smmu_domain->smmu->features & ARM_SMMU_FEAT_TRANS_OPS &&
-			smmu_domain->stage == ARM_SMMU_DOMAIN_S1)
-		return arm_smmu_iova_to_phys_hard(domain, iova);
+			smmu_domain->stage == ARM_SMMU_DOMAIN_S1) {
+		phys = arm_smmu_iova_to_phys_hard(domain, iova);
+		if (phys == PHYS_ADDR_MAX)
+			return PHYS_ADDR_MAX;
+
+		/*
+		 * The hardware translation resolves a single 4KB page
+		 * and does not report the mapping granularity, report
+		 * the remaining bytes of the 4KB page clamped to
+		 * @last_iova.
+		 */
+		if (mapped_length)
+			*mapped_length = min_t(size_t,
+						SZ_4K - (iova & (SZ_4K - 1)),
+						last_iova - iova + 1);
+		return phys;
+	}
 
-	return ops->iova_to_phys(ops, iova);
+	return ops->iova_to_phys_length(ops, iova, last_iova, mapped_length);
 }
 
 static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
@@ -1649,7 +1667,7 @@ static const struct iommu_ops arm_smmu_ops = {
 		.unmap_pages		= arm_smmu_unmap_pages,
 		.flush_iotlb_all	= arm_smmu_flush_iotlb_all,
 		.iotlb_sync		= arm_smmu_iotlb_sync,
-		.iova_to_phys		= arm_smmu_iova_to_phys,
+		.iova_to_phys_length	= arm_smmu_iova_to_phys_length,
 		.set_pgtable_quirks	= arm_smmu_set_pgtable_quirks,
 		.free			= arm_smmu_domain_free,
 	}
-- 
2.43.7

