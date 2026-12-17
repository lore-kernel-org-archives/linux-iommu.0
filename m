Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512657;
	b=0Xw+EYasQbtw7unkLCLsuAhMG1bKNy4Q1o67KJS5k5ttdPiDoiY/E/dqOlVZn6V5pmEf
	 dVN+rttuNNJodlkr6TWmEFLmEgb8HfVQ0u1DbtIDdQRSZbIJWKSsWWUVz988ZR5XKh2zb
	 nHfU51eF7eawoVnwTndyAGQ8CUYa0JicWKE2glfS/bt3AGpIILs7h4bC7lX68IZquJi+/
	 Aqfta++RAHpm8iH50+HOPUescptmDO2WKGU1yWW7eeMzt/08RooysDJyb4KXpYRu5g5sQ
	 0gJjyXcfP+HMXTuYG0yfo9zQRjZAciBtZRlHp1spmVoNB0Yy90xnl7MMSioCGUlrD/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TnGTedpUNfQIelCEJU7jP7lHjlY8IE91r/M71Kds6yA=;
	b=NHDmnzgzuhbx6mzrwMkG8gvc/aG5dsdCzc8fDHbYU23aDAm0rcMAmMVkWgo3z2OZLiiB
	 b+/9j/Y2eWRe2rnyYCaXISmK6aSagIPA975nPBOcxuSEaUaN9g9TDzVvi+CP8xhcW/xrc
	 APgmmexgopUyN/t5GeknRjf2R8Iwmg2OK2yP0SXONCRhUUj+xhDyv7waZj7yp+zB/awMZ
	 iOYcl8iHvreJ7Rqpa01INyxdQa4PTPrbwVHuCVgezypEwqed/QuD4TKMEaX9n6z/OeOXh
	 MGNw5PC5xk+gMV1hH36ZqQmbohllAbrrbemKOF9FLBfbh5lhOi013sNdE1NivyHl/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kumVB5Gt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EAF606A31D;
	Thu, 17 Dec 2026 13:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kumVB5Gt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE151F00936;
	Thu, 17 Dec 2026 13:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512657;
	bh=TnGTedpUNfQIelCEJU7jP7lHjlY8IE91r/M71Kds6yA=;
	h=From:To:Cc:Subject:Date;
	b=kumVB5GtRw4a9ZM7ZAwTgFaGbCV8Wcvozll0fbSJTV8XLanwjJGUtZKQ2cJDs6byH
	 WzMwVGGoyihePVRf+d7JJD4cj6zAqCxi0ywt2D+RnQSj5+ONANv8KC7HyZqL0oHZC7
	 bPpPs4HTQiPmM+ict1kLlcf10kY1SMRw5UrB+CSFQX2mGrOk/DDNltvVQfCpv6tslj
	 NsyofHhHIILH4Q3sIm0QIB36sPO3/sM0Cakj6CinF07y2WSw5y63K4Gj0SDOJ2XCLt
	 Boo2mG42eVnLHQJMPGd3LO261a0yZxsteWsoIaWwZ0xS/1GsOsiKQSaB/7ui0zPuRJ
	 F8P9VfxRsZ8rw==
From: Sasha Levin <sashal@kernel.org>
To: David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	Dan Carpenter <error27@gmail.com>,
	Ethan Zhao <haifeng.zhao@linux.intel.com>,
	iommu@lists.linux.dev
Subject: [PATCH] iommu/vt-d: Make device_rbtree_lock a raw spinlock
Date: Thu, 17 Dec 2026 08:04:14 -0500
Message-ID: <20261217130414.2741342-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

When a device-TLB invalidation times out, for example because an ATS
device was surprise removed while it still had DMA mappings,
qi_check_fault() looks up the device by the ITE source ID to see if it
is still present. It does this from qi_submit_sync() with the raw
q_lock held and interrupts disabled, and device_rbtree_find() takes
device_rbtree_lock, which is a spinlock_t.

On PREEMPT_RT a spinlock_t is a sleeping lock, so this takes a sleeping
lock in atomic context. On other kernels lockdep with
CONFIG_PROVE_RAW_LOCK_NESTING, which is on by default on x86, reports
an invalid wait context. Any user whose DMA leads to a device-TLB
invalidation can hit this on hardware that reports the time-out source
ID, once the device stops answering.

All sections under device_rbtree_lock are a single rb-tree lookup,
insert or erase, so make it a raw_spinlock_t.

Found with slockdep.

Fixes: 80a9b50c0b9e ("iommu/vt-d: Improve ITE fault handling if target device isn't present")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/iommu/intel/dmar.c  |  2 +-
 drivers/iommu/intel/iommu.c | 12 ++++++------
 drivers/iommu/intel/iommu.h |  2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/iommu/intel/dmar.c b/drivers/iommu/intel/dmar.c
index 6377ba97a9ea6..74b901957979e 100644
--- a/drivers/iommu/intel/dmar.c
+++ b/drivers/iommu/intel/dmar.c
@@ -1168,7 +1168,7 @@ static int alloc_iommu(struct dmar_drhd_unit *drhd)
 	iommu->msagaw = msagaw;
 	iommu->segment = drhd->segment;
 	iommu->device_rbtree = RB_ROOT;
-	spin_lock_init(&iommu->device_rbtree_lock);
+	raw_spin_lock_init(&iommu->device_rbtree_lock);
 	mutex_init(&iommu->iopf_lock);
 	iommu->node = NUMA_NO_NODE;
 	spin_lock_init(&iommu->lock);
diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 5a2e705a2f2e0..d1b2a440a2caf 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -123,11 +123,11 @@ struct device *device_rbtree_find(struct intel_iommu *iommu, u16 rid)
 	struct rb_node *node;
 	unsigned long flags;
 
-	spin_lock_irqsave(&iommu->device_rbtree_lock, flags);
+	raw_spin_lock_irqsave(&iommu->device_rbtree_lock, flags);
 	node = rb_find(&rid, &iommu->device_rbtree, device_rid_cmp_key);
 	if (node)
 		info = rb_entry(node, struct device_domain_info, node);
-	spin_unlock_irqrestore(&iommu->device_rbtree_lock, flags);
+	raw_spin_unlock_irqrestore(&iommu->device_rbtree_lock, flags);
 
 	return info ? info->dev : NULL;
 }
@@ -138,9 +138,9 @@ static int device_rbtree_insert(struct intel_iommu *iommu,
 	struct rb_node *curr;
 	unsigned long flags;
 
-	spin_lock_irqsave(&iommu->device_rbtree_lock, flags);
+	raw_spin_lock_irqsave(&iommu->device_rbtree_lock, flags);
 	curr = rb_find_add(&info->node, &iommu->device_rbtree, device_rid_cmp);
-	spin_unlock_irqrestore(&iommu->device_rbtree_lock, flags);
+	raw_spin_unlock_irqrestore(&iommu->device_rbtree_lock, flags);
 	if (WARN_ON(curr))
 		return -EEXIST;
 
@@ -152,12 +152,12 @@ static void device_rbtree_remove(struct device_domain_info *info)
 	struct intel_iommu *iommu = info->iommu;
 	unsigned long flags;
 
-	spin_lock_irqsave(&iommu->device_rbtree_lock, flags);
+	raw_spin_lock_irqsave(&iommu->device_rbtree_lock, flags);
 	if (!RB_EMPTY_NODE(&info->node)) {
 		rb_erase(&info->node, &iommu->device_rbtree);
 		RB_CLEAR_NODE(&info->node);
 	}
-	spin_unlock_irqrestore(&iommu->device_rbtree_lock, flags);
+	raw_spin_unlock_irqrestore(&iommu->device_rbtree_lock, flags);
 }
 
 struct dmar_rmrr_unit {
diff --git a/drivers/iommu/intel/iommu.h b/drivers/iommu/intel/iommu.h
index 5b3d234ae2659..da79c839501ac 100644
--- a/drivers/iommu/intel/iommu.h
+++ b/drivers/iommu/intel/iommu.h
@@ -721,7 +721,7 @@ struct intel_iommu {
 	/* rb tree for all probed devices */
 	struct rb_root device_rbtree;
 	/* protect the device_rbtree */
-	spinlock_t device_rbtree_lock;
+	raw_spinlock_t device_rbtree_lock;
 
 #ifdef CONFIG_IRQ_REMAP
 	struct ir_table *ir_table;	/* Interrupt remapping info */
-- 
2.53.0

