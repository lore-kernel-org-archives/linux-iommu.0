Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383898;
	b=tKpt2Ce+V8khOQsnKIRn/mvyLLxUZFMEq2aelNNuWBrFzP3HQMvLFIZ8Vxenn7qEzsPt
	 FRJtxlErKAWqObILOQGvfzDzXXb33ijLF73cNpq/YUqBCx4V9bN15gBa+c7Nuelnxoopu
	 sqJzx+olSSU2DUdqx/WRp5wQotYB0FObXcu5hCwOd2xyQpLSI2rw0guvFdaNGmQ/ttQyH
	 5uIcjrvpMLsabkn7wOPDf2yIYTlAXBbJS9JW7+mgiOcGF/92UbZzrncqn2fKTuwas9iKp
	 LSVatXN29mTLHYXe6ui81Zd83h3lKmlS5fsR0+XKV4vywLB5f1+3XisOpcPYeg4Aw9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383898;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QFX+y5RBAqR55UGJD6z1IwjlJm9V+WOzSFKeUDvMZ3o=;
	b=Lop158WijM8wHzRyVqLQgKD6O2ycxrY594FYta/rbKNsLXx84dr/5ldulZMbFXfaRMxt
	 zizyTSvQJKYxagh1Ox6uQYfa46qgIVqvA5gIHn9nhqEJTZHVA5BP4YP4wxzqjp2dI/ZKp
	 slqe5g6ntiyB07YjLllSFDzBUpo7WB62kfRt57b1hYu2NPIB+rQmRJ9sCOOek+6GcLnaA
	 iU1xN5+dBZBBs72nTnRqJTH/tAJqPY3HxiWDIAhX3oxb8tHZOEks6RJxIm6P4X+D9ZCA6
	 /vX6ML0aCcRxl1Z7s8OIZa8d/0um0HUscjCO6+SFJIOXrvVhOQT5RkgTNOrpMnhhqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ElXExi82;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C48606A6BC
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 11:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C48606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ElXExi82
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=QF
	X+y5RBAqR55UGJD6z1IwjlJm9V+WOzSFKeUDvMZ3o=; b=ElXExi82+7OpEKDogb
	BHnzmhMa15zU9zETCxz2lTdd6uL0XeXr3LV9QDNvjmYa3T4KSTJy/F+C4oknENES
	hXHH7MMWeu/u4Iu+Gxc6prj8Nh764Kc0T5r/imVY8XJOGXxV50DRyWusXlvO4Wdn
	BBAUGS/4mTsjVobeGYvgkPs3M=
Received: from CATOIPAN-MC2.tencent.com (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCXbj1kpBJrNgroJw--.18416S2;
	Fri, 04 Dec 2026 19:30:44 +0800 (CST)
From: catoipan <catoipan@163.com>
To: David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	catoipan <catoipan@tencent.com>
Subject: [PATCH] iommu/vt-d: Add refcount for context entry
Date: Fri,  4 Dec 2026 19:30:35 +0800
Message-ID: <20261204113040.11660-1-catoipan@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:PigvCgCXbj1kpBJrNgroJw--.18416S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF48ury5GFyUurWUCr13XFb_yoWfWF4xpF
	47GFyfA3y5JF1fuF1qya10vryY9w4kX3W8Gas8Gws8AF9rJryDKF1UAFyjyryDZr4rGr1a
	ya1UtFWUCF1jyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bnnY7UUUUU=
X-CM-SenderInfo: 5fdw0xxsdqqiywtou0bp/xtbC0AWht2sSpGUgxQAA3e

From: catoipan <catoipan@tencent.com>

domain_context_clear() clears the context entries of every
DMA alias of a device, so when unplugging one device, the
remaining device with same DMA alias will hit translation
faults for DMA request:

  1) enable DMA remapping for intel-iommu
  2) unplug a device behind a PCIe-to-PCI bridge
  3) the remaining device issues a DMA request -> DMAR fault

Add a refcount for each context entry. An entry is only cleared
when its refcount drops to zero. The refcount is taken in
domain_context_mapping_one() and context_setup_pass_through()
before the context_present() check, and dropped in
domain_context_clear_one().

A present entry is no longer reused blindly: when its translation
type or domain ID differs from what is being programmed, it is
rewritten. Without this, switching a group of alias-sharing devices
between two domains would leave the shared entry pointing at the
old domain, which becomes a use-after-free once that domain is freed.

This only affects the legacy (non-scalable) mode; in scalable mode
the RID translation is programmed in the PASID table instead.

Signed-off-by: catoipan <catoipan@tencent.com>
---
 drivers/iommu/intel/iommu.c | 95 ++++++++++++++++++++++++++++++++-----
 drivers/iommu/intel/iommu.h |  6 +++
 2 files changed, 90 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 5a2e705a2f2e..3424b3b816a6 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -382,6 +382,25 @@ struct context_entry *iommu_context_addr(struct intel_iommu *iommu, u8 bus,
 	return &context[devfn];
 }
 
+static long *iommu_context_ref_addr(struct intel_iommu *iommu, u8 bus,
+				    u8 devfn, int alloc)
+{
+	long *root = iommu->context_ref[bus];
+
+	if (!root) {
+		if (!alloc)
+			return NULL;
+
+		iommu->context_ref[bus] =
+			iommu_alloc_pages_node_sz(iommu->node, GFP_ATOMIC, SZ_4K);
+		root = iommu->context_ref[bus];
+		if (!root)
+			return NULL;
+	}
+
+	return &root[devfn];
+}
+
 /**
  * is_downstream_to_pci_bridge - test if a device belongs to the PCI
  *				 sub-hierarchy of a candidate PCI-PCI bridge
@@ -529,6 +548,7 @@ static struct intel_iommu *device_lookup_iommu(struct device *dev, u8 *bus, u8 *
 static void free_context_table(struct intel_iommu *iommu)
 {
 	struct context_entry *context;
+	long *context_entry_ref;
 	int i;
 
 	if (!iommu->root_entry)
@@ -538,6 +558,9 @@ static void free_context_table(struct intel_iommu *iommu)
 		context = iommu_context_addr(iommu, i, 0, 0);
 		if (context)
 			iommu_free_pages(context);
+		context_entry_ref = iommu_context_ref_addr(iommu, i, 0, 0);
+		if (context_entry_ref)
+			iommu_free_pages(context_entry_ref);
 
 		if (!sm_supported(iommu))
 			continue;
@@ -548,7 +571,9 @@ static void free_context_table(struct intel_iommu *iommu)
 	}
 
 	iommu_free_pages(iommu->root_entry);
+	iommu_free_pages(iommu->context_ref);
 	iommu->root_entry = NULL;
+	iommu->context_ref = NULL;
 }
 
 #ifdef CONFIG_DMAR_DEBUG
@@ -674,6 +699,7 @@ void dmar_fault_dump_ptes(struct intel_iommu *iommu, u16 source_id,
 static int iommu_alloc_root_entry(struct intel_iommu *iommu)
 {
 	struct root_entry *root;
+	long **context_ref;
 
 	root = iommu_alloc_pages_node_sz(iommu->node, GFP_ATOMIC, SZ_4K);
 	if (!root) {
@@ -682,8 +708,17 @@ static int iommu_alloc_root_entry(struct intel_iommu *iommu)
 		return -ENOMEM;
 	}
 
+	context_ref = iommu_alloc_pages_node_sz(iommu->node, GFP_ATOMIC, SZ_4K);
+	if (!context_ref) {
+		iommu_free_pages(root);
+		pr_err("Allocating context entry refcount for %s failed\n",
+			iommu->name);
+		return -ENOMEM;
+	}
+
 	__iommu_flush_cache(iommu, root, ROOT_SIZE);
 	iommu->root_entry = root;
+	iommu->context_ref = context_ref;
 
 	return 0;
 }
@@ -1161,6 +1196,7 @@ static int domain_context_mapping_one(struct dmar_domain *domain,
 	int translation = CONTEXT_TT_MULTI_LEVEL;
 	struct pt_iommu_vtdss_hw_info pt_info;
 	struct context_entry *context;
+	long *context_entry_ref;
 	int ret;
 
 	if (WARN_ON(!intel_domain_is_ss_paging(domain)))
@@ -1177,19 +1213,28 @@ static int domain_context_mapping_one(struct dmar_domain *domain,
 	if (!context)
 		goto out_unlock;
 
-	ret = 0;
-	if (context_present(context) && !context_copied(iommu, bus, devfn))
+	context_entry_ref = iommu_context_ref_addr(iommu, bus, devfn, 1);
+	if (!context_entry_ref)
 		goto out_unlock;
 
-	copied_context_tear_down(iommu, context, bus, devfn);
-	context_clear_entry(context);
-	context_set_domain_id(context, did);
+	(*context_entry_ref)++;
+	ret = 0;
 
 	if (info && info->ats_supported)
 		translation = CONTEXT_TT_DEV_IOTLB;
 	else
 		translation = CONTEXT_TT_MULTI_LEVEL;
 
+	if (context_present(context) && !context_copied(iommu, bus, devfn)) {
+		if (context_translation_type(context) == translation &&
+		    context_domain_id(context) == did)
+			goto out_unlock;
+	}
+
+	copied_context_tear_down(iommu, context, bus, devfn);
+	context_clear_entry(context);
+	context_set_domain_id(context, did);
+
 	context_set_address_root(context, pt_info.ssptptr);
 	context_set_address_width(context, pt_info.aw);
 	context_set_translation_type(context, translation);
@@ -1242,6 +1287,7 @@ static void domain_context_clear_one(struct device_domain_info *info, u8 bus, u8
 {
 	struct intel_iommu *iommu = info->iommu;
 	struct context_entry *context;
+	long *context_entry_ref;
 	u16 did;
 
 	spin_lock(&iommu->lock);
@@ -1251,6 +1297,24 @@ static void domain_context_clear_one(struct device_domain_info *info, u8 bus, u8
 		return;
 	}
 
+	context_entry_ref = iommu_context_ref_addr(iommu, bus, devfn, 0);
+	if (!context_entry_ref) {
+		spin_unlock(&iommu->lock);
+		return;
+	}
+
+	/*
+	 * The refcount may have dropped to zero even though an entry still
+	 * exists: when two devices share a DMA alias and one of them failed
+	 * to map it, only the other device's reference has been taken.  Clear
+	 * the entry in that case as well.
+	 */
+	if (--(*context_entry_ref) > 0) {
+		spin_unlock(&iommu->lock);
+		return;
+	}
+	*context_entry_ref = 0;
+
 	did = context_domain_id(context);
 	context_clear_present(context);
 	__iommu_flush_cache(iommu, context, sizeof(*context));
@@ -2836,10 +2900,8 @@ static int domain_context_clear_one_cb(struct pci_dev *pdev, u16 alias, void *op
 }
 
 /*
- * NB - intel-iommu lacks any sort of reference counting for the users of
- * dependent devices.  If multiple endpoints have intersecting dependent
- * devices, unbinding the driver from any one of them will possibly leave
- * the others unable to operate.
+ * Context entries are shared by all devices with same DMA alias, so
+ * a context entry is only cleared once its refcount drops to zero.
  */
 static void domain_context_clear(struct device_domain_info *info)
 {
@@ -3914,6 +3976,7 @@ static int context_setup_pass_through(struct device *dev, u8 bus, u8 devfn)
 	struct device_domain_info *info = dev_iommu_priv_get(dev);
 	struct intel_iommu *iommu = info->iommu;
 	struct context_entry *context;
+	long *context_entry_ref;
 
 	spin_lock(&iommu->lock);
 	context = iommu_context_addr(iommu, bus, devfn, 1);
@@ -3922,9 +3985,19 @@ static int context_setup_pass_through(struct device *dev, u8 bus, u8 devfn)
 		return -ENOMEM;
 	}
 
-	if (context_present(context) && !context_copied(iommu, bus, devfn)) {
+	context_entry_ref = iommu_context_ref_addr(iommu, bus, devfn, 1);
+	if (!context_entry_ref) {
 		spin_unlock(&iommu->lock);
-		return 0;
+		return -ENOMEM;
+	}
+
+	(*context_entry_ref)++;
+	if (context_present(context) && !context_copied(iommu, bus, devfn)) {
+		if (context_translation_type(context) == CONTEXT_TT_PASS_THROUGH &&
+		    context_domain_id(context) == FLPT_DEFAULT_DID) {
+			spin_unlock(&iommu->lock);
+			return 0;
+		}
 	}
 
 	copied_context_tear_down(iommu, context, bus, devfn);
diff --git a/drivers/iommu/intel/iommu.h b/drivers/iommu/intel/iommu.h
index 5b3d234ae265..2c5ffa1e6950 100644
--- a/drivers/iommu/intel/iommu.h
+++ b/drivers/iommu/intel/iommu.h
@@ -704,6 +704,7 @@ struct intel_iommu {
 	unsigned long	*copied_tables; /* bitmap of copied tables */
 	spinlock_t	lock; /* protect context, domain ids */
 	struct root_entry *root_entry; /* virtual address */
+	long		 **context_ref; /* refcount for context entry */
 
 	struct iommu_flush flush;
 #endif
@@ -923,6 +924,11 @@ static inline void context_set_fault_enable(struct context_entry *context)
 	context->lo &= (((u64)-1) << 2) | 1;
 }
 
+static inline unsigned long context_translation_type(struct context_entry *context)
+{
+	return (context->lo >> 2) & 3;
+}
+
 static inline void context_set_translation_type(struct context_entry *context,
 						unsigned long value)
 {
-- 
2.43.5

