Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211025;
	b=aq8LYW+WXD/ADR+jTFXjlwcyu7+1G9tvQxIF0YRGPCaXg0yyDZcckBEgnqwVUmuLUdJL
	 qgHTL4Up2k0SZsru5Nefhs6xCUFpi0EUr0U7Bga4ey7L2MK8DepLWtwMkS7JjEoStF/x/
	 BJ/1XpXZMvkpm48D0/XiJPaDSKfEKsrmM/EDScAxN8hAEMk5Z4emdU779G2Wod3EmtW1y
	 rsD5kaT6HI78RC2A+0NMCYIe4F7QVQOWtE07S08LP1trsolcMEJF2aHM2/P7W0T+WT4Ir
	 oYRt2ZFmEZYCJoJ0A20EsUg9aGvFxcporX0TaTn/++aHRZhDPzsD5gLSgrRPdiB0JyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gQ/QcR6qje6y5s7Lbpp1nWkH+9A7brd3Su/0uaDefdI=;
	b=rFubY2rpF/ST7cRG/o4++6vzNbBGFx+wRdUGqVhFgqff7iHoCS2ZOVpT5Wtf4iWOUukM
	 zQYmnM4MBkRQVRCKwW8Gz1WqZn3q7M2Uq9uPZgb/rf8u4WbDYMqc8pGRb6SguVyaXaesd
	 o0wLE0NWhgg9wmgiCP9GtDAJH7+2zFyoBJV0OEkyuLruM+kxZldE3s8ELXw2x6CldR3DZ
	 3i0BQkNc24JcbpyllNNPRRqJtG6lqovuS9aTHRLstia0SDkUFvaDMiKxtC7DYOzMjIeJF
	 Mbjs30k8tOj25b39VfJEIRHxWIPxNCnftDcd5YlF6seQMDgyvKDO8teJIwK4ctdCsjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UySniE58;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4320A607071B
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4320A607071B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UySniE58
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8615cc92488so3519515a34.2
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211024; x=1797815824; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQ/QcR6qje6y5s7Lbpp1nWkH+9A7brd3Su/0uaDefdI=;
        b=UySniE58Msx/1TbEcrz2uVXxMCopT0gXjxkmR2SyKHIltV4/j2oo8bGqVjBqNYBBKE
         GgynxQ2kdRG4fshZRL5O+RGI+bI/NHxCKOVM4v33i2nDbfoErPq5GIL7qsiW8jtHxh4T
         Z7ueQYBevxaO1lc/r6n2GK7txKan6SFD1zBvIj2f87XlcWvrInVYv4waMWSvfgp8anqq
         6qLHfhsAEkHPmQNTV0QwPclykcKCez/LGg9a0RSnJ8gHYls2vBWv+y03t/jkRYyqofcs
         m/TQJu9mymIY8rI7XSsgAGRose/34nBRCjQz5LPbhH+7UWigVjUcc5NjaFz/xmnmY4LY
         0yQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211024; x=1797815824;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQ/QcR6qje6y5s7Lbpp1nWkH+9A7brd3Su/0uaDefdI=;
        b=YGnof5Mczioec989uyoPen2diwOsgxQ6F9k7KQUugaZqKzZTqDV0lKUP9qR6x6U1cH
         BGG+5XxSSX5fMO/lx8KDTB0gqSrTzTo5vDGDp6l3fSAJQfBmjtDVYOPb7oEmSR7KUdAh
         +ifgUp3sBLVSBnEoA0R92tNj2YJpeCwT65t0reBuUJahybPE8aBhkcauqYURavIM+ivd
         29Hq6a/WGcwvFrh96YAGvAg//QqRV0807YhAHwG8T9w8BznpnDkGR739CXfpiijALtfl
         Zs4PNdW4RMBZDU4uAaoR3ieT0vKBuNLg8ETKkLaQUXFcRW/GkRexClW9dV99P+PSANuW
         pWNA==
X-Forwarded-Encrypted: i=1; AL+hErHBs9nKyY6uHrhLoYW5WruDOKfYdSlGS/0XbtnvEpu3qwCbH1hjazA+z0abRvTdZKylGAxmYA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+5+lWLUgsqmNRQNyvNV4qPgCmT02iw4X81sD9K5XjAUELA9wXU
	HWgdDt+rUZG8Q2Z5U13/p5WAqXp6oUZHhfN41b6qmNb9zkGJYnF2wL9U3I1+FRwS+SOgCqkD3PC
	z+MiRcjkgKJrK6A==
X-Received: from jabbv23.prod.google.com ([2002:a05:6638:4497:b0:622:cefb:6bd5])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4d02:b0:71b:5ec8:ce32 with SMTP id 006d021491bc7-71c5fbd43b2mr4969557eaf.65.1797211024084;
 Sun, 13 Dec 2026 17:17:04 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:41 +0000
In-Reply-To: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214011648.1324877-12-skhawaja@google.com>
Subject: [PATCH v9 11/18] iommu/vt-d: Restore IOMMU state and reclaim domain IDs
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Samiullah Khawaja <skhawaja@google.com>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

During boot fetch the preserved state of IOMMU unit and if found then
restore the state.

- Reuse the root_table that was preserved in the previous kernel.
- Reclaim the domain IDs of the preserved domains for each preserved
  device so these are not acquired by another domain.

The preserved devices keep doing DMA through the preserved translation
tables, so the IOMMU can't be turned off and its state must be restored.
Panic if the hardware doesn't match the preserved state or if the restore
fails. Also panic if an IOMMU with preserved state is disabled, ignored,
fails to register, is released or is hot-added, as a preserved IOMMU must
be restored during boot.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
---
 drivers/iommu/intel/iommu.c      |  65 +++++++++---
 drivers/iommu/intel/iommu.h      |  48 +++++++++
 drivers/iommu/intel/liveupdate.c | 174 +++++++++++++++++++++++++++++++
 3 files changed, 273 insertions(+), 14 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index d7bbf21059a1..42361326ee1a 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -987,6 +987,8 @@ static void iommu_disable_translation(struct intel_iommu *iommu)
 
 static void release_dmar_iommu(struct intel_iommu *iommu)
 {
+	intel_iommu_assert_not_restored(iommu);
+
 	/*
 	 * All iommu domains must have been detached from the devices,
 	 * hence there should be no domain IDs in use.
@@ -1452,7 +1454,7 @@ static void intel_iommu_init_qi(struct intel_iommu *iommu)
  * Returns 0 when the ID is reserved, was already reserved, or cannot be
  * re-assigned, and a negative errno for a genuine allocation failure.
  */
-static int reserve_domain_id(struct intel_iommu *iommu, int did)
+int reserve_domain_id(struct intel_iommu *iommu, int did)
 {
 	int ret;
 
@@ -1743,16 +1745,20 @@ static int copy_translation_tables(struct intel_iommu *iommu)
 
 static int __init init_dmars(void)
 {
+	struct iommu_hw_ser *iommu_ser;
 	struct dmar_drhd_unit *drhd;
 	struct intel_iommu *iommu;
 	int ret;
 
 	for_each_iommu(iommu, drhd) {
 		if (drhd->ignored) {
+			intel_iommu_assert_not_restored(iommu);
 			iommu_disable_translation(iommu);
 			continue;
 		}
 
+		iommu_ser = intel_iommu_liveupdate_restore(iommu);
+
 		/*
 		 * Find the max pasid size of all IOMMU's in the system.
 		 * We need to ensure the system pasid table is no bigger
@@ -1766,7 +1772,9 @@ static int __init init_dmars(void)
 		}
 
 		intel_iommu_init_qi(iommu);
-		init_translation_status(iommu);
+
+		if (!iommu_ser)
+			init_translation_status(iommu);
 
 		if (translation_pre_enabled(iommu) && !is_kdump_kernel()) {
 			iommu_disable_translation(iommu);
@@ -1775,14 +1783,18 @@ static int __init init_dmars(void)
 				iommu->name);
 		}
 
-		/*
-		 * TBD:
-		 * we could share the same root & context tables
-		 * among all IOMMU's. Need to Split it later.
-		 */
-		ret = iommu_alloc_root_entry(iommu);
-		if (ret)
-			goto free_iommu;
+		if (iommu_ser) {
+			intel_iommu_liveupdate_restore_root_table(iommu);
+		} else {
+			/*
+			 * TBD:
+			 * we could share the same root & context tables
+			 * among all IOMMU's. Need to Split it later.
+			 */
+			ret = iommu_alloc_root_entry(iommu);
+			if (ret)
+				goto free_iommu;
+		}
 
 		if (translation_pre_enabled(iommu)) {
 			pr_info("Translation already enabled - trying to copy translation structures\n");
@@ -1818,7 +1830,9 @@ static int __init init_dmars(void)
 	 */
 	for_each_active_iommu(iommu, drhd) {
 		iommu_flush_write_buffer(iommu);
-		iommu_set_root_entry(iommu);
+
+		if (!intel_iommu_restored_state(iommu))
+			iommu_set_root_entry(iommu);
 	}
 
 	check_tylersburg_isoch();
@@ -2247,6 +2261,13 @@ static int intel_iommu_add(struct dmar_drhd_unit *dmaru)
 	struct intel_iommu *iommu = dmaru->iommu;
 	int ret;
 
+	/*
+	 * Hot-add of an IOMMU with preserved state is not supported. A
+	 * preserved IOMMU is restored during boot, so it should never get
+	 * here.
+	 */
+	intel_iommu_assert_not_restored(iommu);
+
 	/*
 	 * Disable translation if already enabled prior to OS handover.
 	 */
@@ -2488,8 +2509,10 @@ static void intel_disable_iommus(void)
 	struct intel_iommu *iommu = NULL;
 	struct dmar_drhd_unit *drhd;
 
-	for_each_iommu(iommu, drhd)
+	for_each_iommu(iommu, drhd) {
+		intel_iommu_assert_not_restored(iommu);
 		iommu_disable_translation(iommu);
+	}
 }
 
 void intel_iommu_shutdown(void)
@@ -2797,7 +2820,8 @@ int __init intel_iommu_init(void)
 		 * to avoid unnecessary lock order splat.
 		 */
 		up_read(&dmar_global_lock);
-		iommu_device_register(&iommu->iommu, &intel_iommu_ops, NULL);
+		if (iommu_device_register(&iommu->iommu, &intel_iommu_ops, NULL))
+			intel_iommu_assert_not_restored(iommu);
 		down_read(&dmar_global_lock);
 
 		iommu_pmu_register(iommu);
@@ -2808,10 +2832,18 @@ int __init intel_iommu_init(void)
 
 	/* Finally, we enable the DMA remapping hardware. */
 	for_each_iommu(iommu, drhd) {
-		if (!drhd->ignored && !translation_pre_enabled(iommu))
+		/*
+		 * The translation of a restored IOMMU was never disabled, so
+		 * don't touch its GCMD register.
+		 */
+		if (!drhd->ignored && !translation_pre_enabled(iommu) &&
+		    !intel_iommu_restored_state(iommu))
 			iommu_enable_translation(iommu);
 
 		iommu_disable_protect_mem_regions(iommu);
+
+		/* The restored state is only needed during init. */
+		intel_iommu_clear_restored_state(iommu);
 	}
 	up_read(&dmar_global_lock);
 
@@ -2822,6 +2854,11 @@ int __init intel_iommu_init(void)
 	return 0;
 
 out_free_dmar:
+	/*
+	 * A preserved IOMMU that was not restored keeps translating through
+	 * the preserved tables, and a late initcall asserts that every
+	 * preserved IOMMU was restored.
+	 */
 	intel_iommu_free_dmars();
 	up_write(&dmar_global_lock);
 	return ret;
diff --git a/drivers/iommu/intel/iommu.h b/drivers/iommu/intel/iommu.h
index 92697346c44b..76b1421dfa6d 100644
--- a/drivers/iommu/intel/iommu.h
+++ b/drivers/iommu/intel/iommu.h
@@ -737,6 +737,10 @@ struct intel_iommu {
 	void *perf_statistic;
 
 	struct iommu_pmu *pmu;
+#ifdef CONFIG_IOMMU_LIVEUPDATE
+	/* State preserved by the previous kernel, only set during init */
+	struct iommu_hw_ser *restored_state;
+#endif
 };
 
 /* PCI domain-device relationship */
@@ -1307,6 +1311,8 @@ static inline int iopf_for_domain_replace(struct iommu_domain *new,
 	return 0;
 }
 
+int reserve_domain_id(struct intel_iommu *iommu, int did);
+
 #ifdef CONFIG_IOMMU_LIVEUPDATE
 int intel_iommu_preserve_device(struct device *dev,
 				struct iommu_device_ser *device_ser);
@@ -1317,10 +1323,52 @@ int intel_iommu_preserve(struct iommu_device *iommu,
 void intel_iommu_unpreserve(struct iommu_device *iommu,
 			    struct iommu_hw_ser *iommu_ser);
 void intel_iommu_shutdown_preserved(struct dmar_drhd_unit *drhd);
+struct iommu_hw_ser *intel_iommu_liveupdate_restore(struct intel_iommu *iommu);
+void intel_iommu_liveupdate_restore_root_table(struct intel_iommu *iommu);
+void intel_iommu_assert_not_restored(struct intel_iommu *iommu);
+
+/*
+ * The restored state of an IOMMU is only kept during intel_iommu_init(), and
+ * cleared once the init is done.
+ */
+static inline struct iommu_hw_ser *
+intel_iommu_restored_state(struct intel_iommu *iommu)
+{
+	return iommu->restored_state;
+}
+
+static inline void intel_iommu_clear_restored_state(struct intel_iommu *iommu)
+{
+	iommu->restored_state = NULL;
+}
 #else
 static inline void intel_iommu_shutdown_preserved(struct dmar_drhd_unit *drhd)
 {
 }
+
+static inline struct iommu_hw_ser *
+intel_iommu_liveupdate_restore(struct intel_iommu *iommu)
+{
+	return NULL;
+}
+
+static inline void intel_iommu_liveupdate_restore_root_table(struct intel_iommu *iommu)
+{
+}
+
+static inline void intel_iommu_assert_not_restored(struct intel_iommu *iommu)
+{
+}
+
+static inline struct iommu_hw_ser *
+intel_iommu_restored_state(struct intel_iommu *iommu)
+{
+	return NULL;
+}
+
+static inline void intel_iommu_clear_restored_state(struct intel_iommu *iommu)
+{
+}
 #endif
 
 #ifdef CONFIG_INTEL_IOMMU_SVM
diff --git a/drivers/iommu/intel/liveupdate.c b/drivers/iommu/intel/liveupdate.c
index aa6b516e6dff..dc25062a0542 100644
--- a/drivers/iommu/intel/liveupdate.c
+++ b/drivers/iommu/intel/liveupdate.c
@@ -315,6 +315,180 @@ static int preserve_iommu_context_tables(struct device_domain_info *info)
 	return 0;
 }
 
+static int restore_context_table(struct intel_iommu *iommu,
+				 struct iommu_hw_ser *ser,
+				 u8 bus, u8 devfn, u64 root_val)
+{
+	bool present = root_val & 1;
+
+	/*
+	 * The root entries of unpreserved context tables are cleared during
+	 * shutdown, so the preserved bitmap must match the present bits.
+	 */
+	if (is_context_table_preserved(iommu, ser, bus, devfn) != present)
+		return -EINVAL;
+
+	if (present)
+		iommu_restore_pages(root_val & VTD_PAGE_MASK);
+
+	return 0;
+}
+
+static int restore_iommu_context(struct intel_iommu *iommu,
+				 struct iommu_hw_ser *ser)
+{
+	struct root_entry *root;
+	int ret;
+	int i;
+
+	for (i = 0; i < ROOT_ENTRY_NR; i++) {
+		root = &iommu->root_entry[i];
+
+		ret = restore_context_table(iommu, ser, i, 0, root->lo);
+		if (ret)
+			return ret;
+
+		if (!sm_supported(iommu))
+			continue;
+
+		ret = restore_context_table(iommu, ser, i, 0x80, root->hi);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
+static int restore_used_domain_ids(struct iommu_device_ser *ser, void *arg)
+{
+	u64 id = ser->attachment.attachment_id;
+	struct iommu_hw_ser *iommu_hw_ser;
+	struct intel_iommu *iommu = arg;
+
+	if (WARN_ON(!ser->iommu_phys))
+		return -EINVAL;
+
+	iommu_hw_ser = phys_to_virt(ser->iommu_phys);
+	if (iommu_hw_ser->type != IOMMU_SER_TYPE_INTEL)
+		return 0;
+
+	/* Only allocate domain ID from associated IOMMU HW unit */
+	if (iommu_hw_ser->intel.phys_addr != iommu->reg_phys)
+		return 0;
+
+	/* An out of range domain ID means the preserved state is corrupt. */
+	if (id >= iommu->max_domain_id)
+		return -EINVAL;
+
+	return reserve_domain_id(iommu, id);
+}
+
+/**
+ * intel_iommu_liveupdate_restore() - Look up and check the restored IOMMU state
+ * @iommu: Target IOMMU
+ *
+ * Looks up the state preserved by the previous kernel for @iommu, checks that
+ * it matches the hardware, and reclaims all domain IDs previously allocated to
+ * preserved devices so they are not reused. The restored state is kept in
+ * @iommu until intel_iommu_init() is done.
+ *
+ * The preserved devices keep doing DMA through the preserved translation
+ * tables, so a failure to restore them is fatal.
+ *
+ * Return: Restored state of @iommu, or NULL if it was not preserved.
+ */
+struct iommu_hw_ser *intel_iommu_liveupdate_restore(struct intel_iommu *iommu)
+{
+	struct iommu_hw_ser *iommu_ser;
+	u64 rtaddr;
+	u32 gsts;
+	int ret;
+
+	iommu_ser = iommu_get_restored_state(iommu->reg_phys,
+					     IOMMU_SER_TYPE_INTEL);
+	if (!iommu_ser)
+		return NULL;
+
+	if (iommu_ser->hdr.size <
+	    offsetofend(struct iommu_hw_ser, intel.context_tables_bitmap))
+		panic("%s: preserved state is too small (size %u)\n",
+		      iommu->name, iommu_ser->hdr.size);
+
+	/* No Intel specific features are defined yet */
+	if (iommu_ser->intel.features)
+		panic("%s: unsupported preserved state features 0x%x\n",
+		      iommu->name, iommu_ser->intel.features);
+
+	/*
+	 * The kernel command line might have changed across kexec, e.g.
+	 * intel_iommu=sm_off, so make sure the preserved tables are in the
+	 * format this kernel is going to use.
+	 */
+	if (iommu_ser->intel.sm_enabled != sm_supported(iommu))
+		panic("%s: preserved scalable mode %u does not match current %u\n",
+		      iommu->name, iommu_ser->intel.sm_enabled,
+		      sm_supported(iommu));
+
+	/*
+	 * The preserved devices are still translated by the hardware, so it
+	 * must be using the preserved root table.
+	 */
+	gsts = readl(iommu->reg + DMAR_GSTS_REG);
+	rtaddr = readq(iommu->reg + DMAR_RTADDR_REG);
+	if (!(gsts & DMA_GSTS_TES) ||
+	    (rtaddr & VTD_PAGE_MASK) != iommu_ser->intel.root_table ||
+	    !!(rtaddr & DMA_RTADDR_SMT) != !!iommu_ser->intel.sm_enabled)
+		panic("%s: hardware state does not match preserved state (GSTS 0x%x, RTADDR 0x%llx)\n",
+		      iommu->name, gsts, rtaddr);
+
+	ret = iommu_for_each_restored_device(restore_used_domain_ids, iommu);
+	if (ret)
+		panic("%s: failed to reclaim preserved domain IDs: %d\n",
+		      iommu->name, ret);
+
+	iommu->restored_state = iommu_ser;
+	return iommu_ser;
+}
+
+/**
+ * intel_iommu_liveupdate_restore_root_table() - Restore root and context tables
+ * @iommu: Target IOMMU
+ *
+ * Restores the preserved root table and context tables for the IOMMU hardware
+ * instance across Live Update.
+ *
+ * The preserved devices keep doing DMA through the preserved translation
+ * tables, so a failure to restore them is fatal.
+ */
+void intel_iommu_liveupdate_restore_root_table(struct intel_iommu *iommu)
+{
+	struct iommu_hw_ser *iommu_ser = iommu->restored_state;
+	int ret;
+
+	iommu_restore_pages(iommu_ser->intel.root_table);
+	iommu->root_entry = phys_to_virt(iommu_ser->intel.root_table);
+
+	ret = restore_iommu_context(iommu, iommu_ser);
+	if (ret)
+		panic("%s: failed to restore preserved context tables\n",
+		      iommu->name);
+}
+
+/**
+ * intel_iommu_assert_not_restored() - Panic if an IOMMU has unrestored state
+ * @iommu: Target IOMMU
+ *
+ * The devices preserved by the previous kernel keep doing DMA through the
+ * restored translation tables, so an IOMMU with restored state can't be
+ * disabled, released, left unregistered or hot-added.
+ */
+void intel_iommu_assert_not_restored(struct intel_iommu *iommu)
+{
+	if (iommu_get_restored_state(iommu->reg_phys, IOMMU_SER_TYPE_INTEL))
+		panic("%s: IOMMU has preserved state for live update\n",
+		      iommu->name);
+}
+
 /**
  * intel_iommu_preserve_device() - Intel IOMMU callback to preserve device state
  * @dev: Target device
-- 
2.56.1.987.g2ec0ab4260-goog

