Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=20.188.111.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482759;
	b=MhNhQbHO/mO+6yqqe4ayIluShE3sSP5C1KNHBvSMkoHQAZw1nIbSUz7E8ksQ652z+2y1
	 x3Ze9CjWSWOCHxlMirTWBac9cr+Xckd5ie+E2cXnZQQiNMaRNWRAc3FDvavgjudk7Jx2P
	 /jrBuhdntKQHScVboSx6Pdn+KC/hKPuztvJpomxhzNiOMUTCekEmFxVISKi9indylC323
	 cvnmv8R3ulUkZ19hJxI9Dseo+KrvQIUmny44v+Gmi2LI2RoFREeClK7bCmlyWGEXVEqiY
	 ZyZ18oqMHWGLX6Ld1+DO97idaBPIdKzDXIp9c6H7tjGngmn2mQThUVB8pmtHnIMvJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482759;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BDwuM6fP9JgYFBW2OLA9jiIJ+6/OOVLiYmfAZYjC0MA=;
	b=kUbtZlHGaJAfB6mpkA7uo3CFyAmUjK0wqdB9exGI/GGL/NLVZkwYrw0vD2XlIU7HrrvI
	 aAmrGc8mcTFinGtqWChOWJhQ+/6b14H1yeQ4wpLJQ3t7dLSa0K7i5D316VlpVg0VacsGm
	 umV546CWV+5Y38Hvw+b0CcarR6Jhn2rqoPAasISPVYYID9hIG82idKWPpBodjO8IR3aFr
	 LAHJm2DlXiixXZywh3EgACLx5u9vL8K+aK5Vj5L1WqtPrSBS4gbIDdgKtq5YVW63DAWQG
	 Z0Lr6YtTAEmqZxnhp1sNqrs50yZGj0GK07zTxYJVZQsjlxou+R7TR75vqTS1pBvr87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=20.188.111.126
Received: from azure-sdnproxy.icoremail.net (l-sdnproxy.icoremail.net [20.188.111.126])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 33409606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 18:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33409606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEC2F+kYqzJrQ8YyAA--.60355S2;
	Tue, 29 Dec 2026 02:32:04 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: iommu@lists.linux.dev,
	baolu.lu@linux.intel.com,
	dwmw2@infradead.org
Cc: joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	kevin.tian@intel.com,
	zhenzhong.duan@intel.com,
	yi.l.liu@intel.com,
	julia.lawall@inria.fr,
	lkp@intel.com
Subject: [PATCH] iommu/vt-d: Annotate lock requirements for context and domain helpers
Date: Tue, 29 Dec 2026 02:31:48 +0800
Message-Id: <20261228183148.1715174-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:MgGowEC2F+kYqzJrQ8YyAA--.60355S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr4UAFWUuw1fZryDAFWfAFb_yoW8tFy7pa
	17Wr98W3y5XFs2gFsruF42vFyYgwn5Ja42gas5K3yruF15tFyDWFWjgFW0kryrAr4xGr1a
	yw1Utr1DCr45CFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6ryl42xK82IYc2Ij64vIr41l4I8I3I
	0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWU
	GVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI
	0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUyZmRDUUUU
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAAFsA

Coccinelle reports that domain_set_dirty_tracking() asserts that
domain->lock is held but lacks a corresponding __must_hold annotation.
The same check flags domain_support_force_snooping() for domain->lock
and copied_context_tear_down() for iommu->lock.

All callers already hold the respective lock.  Annotate the three
helpers so that context analysis can check the locking requirements
at call sites.  Keep the existing runtime assertions.

OpenAI Codex assisted with analysis, the patch, the commit message
and testing.

Fixes: 922e2598a40f ("iommu/vt-d: Rename device_set_dirty_tracking() and pass dmar_domain pointer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261228103747.VToMWwIl-lkp@intel.com/
Reported-by: Julia Lawall <julia.lawall@inria.fr>
Link: https://lore.kernel.org/r/28691899-3848-3ff1-5ffa-37d4d49fac49@inria.fr/
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 drivers/iommu/intel/iommu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index e4bfa1a4ad..8ed9d20f84 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -1128,6 +1128,7 @@ void domain_detach_iommu(struct dmar_domain *domain, struct intel_iommu *iommu)
 static void copied_context_tear_down(struct intel_iommu *iommu,
 				     struct context_entry *context,
 				     u8 bus, u8 devfn)
+	__must_hold(&iommu->lock)
 {
 	u16 did_old;
 
@@ -3321,6 +3322,7 @@ static void intel_iommu_tlb_sync(struct iommu_domain *domain,
 }
 
 static bool domain_support_force_snooping(struct dmar_domain *domain)
+	__must_hold(&domain->lock)
 {
 	struct device_domain_info *info;
 	bool support = true;
@@ -3867,6 +3869,7 @@ static void *intel_iommu_hw_info(struct device *dev, u32 *length,
 
 /* Set dirty tracking for the devices that the domain has been attached. */
 static int domain_set_dirty_tracking(struct dmar_domain *domain, bool enable)
+	__must_hold(&domain->lock)
 {
 	struct device_domain_info *info;
 	struct dev_pasid_info *dev_pasid;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

