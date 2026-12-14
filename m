Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211029;
	b=EASbanXeY7uqC0damEW1QQeqsHanm2dAeqcGFlKZslVIKt9kYjVXLKBabFIHEhs7C9Rv
	 q5FMF1vDo78R+DLG64ZVTNGUplyimZ2Yy+jlX6ZqUZvY4iw7cbdmoh162maJnkHaEiDK/
	 RRmXLwDupDrQEJI5Iu8/XtoDpO7XVL3y0VbI9gmKQ8D7aTKtO3JL3ts5Fy+xOtliglCGJ
	 D0upDRnPWHanSPBTUQpAm/76+89srWYm9Nv15yebFmfJHMZpV/RRMdk1usR2FFFBZx9fD
	 60fvSEK82cu5cnCSK2d1RSoFXXNnfDyT3jZ0L6XYHuJNg46ai/0wPBh8tdRi23GWU7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=heTHCaarTKlDEPCpIvGlrOvjYsWYNN4Ijtg8CewT8lY=;
	b=FdiR3zqlKcNLH98AuoG0PJdTgXqnaqrBHvmTUOLANNXToeZ52TJy8F8NVsqcrowTy8SB
	 0Ot9TAE8ZGpiIAG6VYoqgS8b/KDV7m7yMCgr2sLCZyNH1cfMuCiNIoOIxbIv0/V3vYPgk
	 bs/9R1p1G79bg4Y3aEM/7/GlavMmNrNaCUPSDK+FxmC4awNngBxwJbIEkZUSkvICJc64S
	 UCtrxcLf2pDaTpgB6J8fdQzwugYXEIeIxvR4uU1AsR0eFiIVoFFxEUWQyz38nnwXVfMKn
	 ENe1OTvgmyhI+9gvmZ0IYir/WxYsAB58dZWfV1+8ThxvtlMd4rMHB3cN5GDdYPrIgag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="k/QgBpU2";
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC5A606B64A
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC5A606B64A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k/QgBpU2
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4ab90cdf747so2755186fac.1
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211028; x=1797815828; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=heTHCaarTKlDEPCpIvGlrOvjYsWYNN4Ijtg8CewT8lY=;
        b=k/QgBpU2rzddNEuwWSX5qm5/G4LIV/L9D9XKCf50i5nfE5Gld0PrBd1OdseQGsVSm2
         wEoL3DGCvx+riLb4nXg8ss9lI/2sWFgkzQG1axIhaCe++fEzZPe0jmThOdXIzwOktm6R
         PRQF+24lZw5HaGqESYtHXnusapOgLNFdSLYXAvkGKX4PBnNJIdtomEsQxFq49d7PvtTV
         XFUjzoncdAp3Q4rGezBls+E/YbZCqqTCoDdFpqQFgBDa1raUZqXe+Gf5dGGGWYZfndhJ
         bnYOEVnerFlvIOwGmghpami0NXGHXBaXN6xUDL8gh27amrXZdhx+Dq+MmtpYsP1LuPN0
         KE4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211028; x=1797815828;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=heTHCaarTKlDEPCpIvGlrOvjYsWYNN4Ijtg8CewT8lY=;
        b=1QOnDm0GCk40nPeS0Uuf6+Cu2N+aoiV5CE+FqneB5qYp2Ddnuo8UtL1f6W/eKUZmS0
         7W20eDncFmrzrRDiP3v5YMM/cLO0KzXdgioOrZ6e88jSfhETO73VpY5ZgE/PIbYSi0jF
         R7i2+jVBvCIQRTubpYJqaEtgffs7AzaUj3GtYFmE82s2onuL0dqDQZSKKcfxwRwVkC1U
         kwYFg72CYB0W6yzjaHvt57Vj+giVldddYkpbtR/I/Izg6C/8Mcm5DGzGd2r8QrS7FD9s
         ZeBxOPAXVJrGsNNpX60u9VptUQL0WdLeioGWCkw2pTiGxgMhM7ihCy1W/7ye2IA3iANF
         K1AA==
X-Forwarded-Encrypted: i=1; AL+hErEbEeoCl7/3G4QYMPAJtiS1RJ205m8udcukYC1wpjJ2rWEDrOEkN0vpAnor+YN6YnqiFBquHQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+WIeA3S4UCZJKWvG+w5j9AYQnI4alsyxf2mEFmBB+3YbZll1Nn
	SNhniks3JQU9ALZsoQvp/CcTg+X6681bNlQOhCigfEVKTVndvFVxXDu0vxhd88cWl+NB0ow7FDU
	lSdV2DBeKNm5UOA==
X-Received: from iong16.prod.google.com ([2002:a5d:8c90:0:b0:9b6:e72f:c47b])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1394:b0:6d3:abd1:9b87 with SMTP id 006d021491bc7-71c5b4db547mr5276629eaf.45.1797211027495;
 Sun, 13 Dec 2026 17:17:07 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:44 +0000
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
Message-ID: <20261214011648.1324877-15-skhawaja@google.com>
Subject: [PATCH v9 14/18] iommu/vt-d: Handle reattach of the restored domain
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

Reattach the restored domain to the preserved device using restored
domain ID. While reattaching do not setup the context and PASID entries
as those are preserved during liveupdate.

Note that in this phase nothing clears IOMMU_SER_FLAG_INCOMING of the
restored domain or the restored state of the device, so the restored
domain cannot be replaced yet. Replacing it is left to a later phase.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
---
 drivers/iommu/intel/iommu.c      |  45 ++++++++-
 drivers/iommu/intel/iommu.h      |  20 ++++
 drivers/iommu/intel/liveupdate.c | 165 +++++++++++++++++++++++++++++++
 3 files changed, 227 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 04011c472b82..60768c575391 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -3151,6 +3151,25 @@ intel_iommu_domain_alloc_second_stage(struct device *dev,
 	return &dmar_domain->domain;
 }
 
+/*
+ * A restored device translates through the preserved page table, so use the
+ * stage of its preserved RID_PASID entry. The stage allocators reject flags
+ * that the stage doesn't support.
+ */
+static struct iommu_domain *
+intel_iommu_domain_alloc_restored(struct device *dev, struct intel_iommu *iommu,
+				  u32 flags)
+{
+	switch (intel_iommu_restored_pgtt(dev)) {
+	case PASID_ENTRY_PGTT_FL_ONLY:
+		return intel_iommu_domain_alloc_first_stage(dev, iommu, flags);
+	case PASID_ENTRY_PGTT_SL_ONLY:
+		return intel_iommu_domain_alloc_second_stage(dev, iommu, flags);
+	default:
+		return ERR_PTR(-EINVAL);
+	}
+}
+
 static struct iommu_domain *
 intel_iommu_domain_alloc_paging_flags(struct device *dev, u32 flags,
 				      const struct iommu_user_data *user_data)
@@ -3162,6 +3181,10 @@ intel_iommu_domain_alloc_paging_flags(struct device *dev, u32 flags,
 	if (user_data)
 		return ERR_PTR(-EOPNOTSUPP);
 
+	if (flags & IOMMU_ALLOC_LIVEUPDATE_RESTORE)
+		return intel_iommu_domain_alloc_restored(dev, iommu,
+				flags & ~IOMMU_ALLOC_LIVEUPDATE_RESTORE);
+
 	/* Prefer first stage if possible by default. */
 	domain = intel_iommu_domain_alloc_first_stage(dev, iommu, flags);
 	if (domain != ERR_PTR(-EOPNOTSUPP))
@@ -3302,6 +3325,9 @@ static int intel_iommu_attach_device(struct iommu_domain *domain,
 {
 	int ret;
 
+	if (dev_iommu_restored_state(dev) && iommu_domain_restored_state(domain))
+		return intel_iommu_attach_restored_device(domain, dev);
+
 	device_block_translation(dev);
 
 	ret = paging_domain_compatible(domain, dev);
@@ -3433,7 +3459,12 @@ static struct iommu_device *intel_iommu_probe_device(struct device *dev)
 	/* An empty node marks the device as not in the rbtree. */
 	RB_CLEAR_NODE(&info->node);
 	if (dev_is_pci(dev)) {
-		if (ecap_dev_iotlb_support(iommu->ecap) &&
+		/*
+		 * The preserved context entry of a restored device was set up
+		 * without ATS, so keep ATS off.
+		 */
+		if (!dev_iommu_restored_state(dev) &&
+		    ecap_dev_iotlb_support(iommu->ecap) &&
 		    pci_ats_supported(pdev) &&
 		    dmar_ats_supported(pdev, iommu)) {
 			info->ats_supported = 1;
@@ -3536,6 +3567,7 @@ static void intel_iommu_probe_finalize(struct device *dev)
 static void intel_iommu_release_device(struct device *dev)
 {
 	struct device_domain_info *info = dev_iommu_priv_get(dev);
+	bool restored = dev_iommu_restored_state(dev);
 	struct intel_iommu *iommu = info->iommu;
 
 	iommu_disable_pci_pri(info);
@@ -3546,15 +3578,22 @@ static void intel_iommu_release_device(struct device *dev)
 		info->pasid_enabled = 0;
 	}
 
+	if (restored)
+		intel_iommu_detach_restored_device(dev);
+
 	mutex_lock(&iommu->iopf_lock);
 	device_rbtree_remove(info);
 	mutex_unlock(&iommu->iopf_lock);
 
-	if (sm_supported(iommu) && !dev_is_real_dma_subdevice(dev) &&
+	if (!restored && sm_supported(iommu) &&
+	    !dev_is_real_dma_subdevice(dev) &&
 	    !context_copied(iommu, info->bus, info->devfn))
 		intel_pasid_teardown_sm_context(dev);
 
-	intel_pasid_free_table(dev);
+	if (!restored)
+		intel_pasid_free_table(dev);
+	else
+		kfree(info->pasid_table);
 	intel_iommu_debugfs_remove_dev(info);
 	kfree(info);
 }
diff --git a/drivers/iommu/intel/iommu.h b/drivers/iommu/intel/iommu.h
index 76b1421dfa6d..8921965916df 100644
--- a/drivers/iommu/intel/iommu.h
+++ b/drivers/iommu/intel/iommu.h
@@ -1326,6 +1326,10 @@ void intel_iommu_shutdown_preserved(struct dmar_drhd_unit *drhd);
 struct iommu_hw_ser *intel_iommu_liveupdate_restore(struct intel_iommu *iommu);
 void intel_iommu_liveupdate_restore_root_table(struct intel_iommu *iommu);
 void intel_iommu_assert_not_restored(struct intel_iommu *iommu);
+int intel_iommu_attach_restored_device(struct iommu_domain *domain,
+				       struct device *dev);
+int intel_iommu_detach_restored_device(struct device *dev);
+u16 intel_iommu_restored_pgtt(struct device *dev);
 
 /*
  * The restored state of an IOMMU is only kept during intel_iommu_init(), and
@@ -1369,6 +1373,22 @@ intel_iommu_restored_state(struct intel_iommu *iommu)
 static inline void intel_iommu_clear_restored_state(struct intel_iommu *iommu)
 {
 }
+
+static inline int intel_iommu_attach_restored_device(struct iommu_domain *domain,
+						     struct device *dev)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline int intel_iommu_detach_restored_device(struct device *dev)
+{
+	return -EOPNOTSUPP;
+}
+
+static inline u16 intel_iommu_restored_pgtt(struct device *dev)
+{
+	return 0;
+}
 #endif
 
 #ifdef CONFIG_INTEL_IOMMU_SVM
diff --git a/drivers/iommu/intel/liveupdate.c b/drivers/iommu/intel/liveupdate.c
index 14e74303d844..02dad098e936 100644
--- a/drivers/iommu/intel/liveupdate.c
+++ b/drivers/iommu/intel/liveupdate.c
@@ -490,6 +490,171 @@ void intel_iommu_assert_not_restored(struct intel_iommu *iommu)
 		      iommu->name);
 }
 
+static void domain_detach_restored_iommu(struct dmar_domain *domain,
+					 struct intel_iommu *iommu)
+{
+	struct iommu_domain_info *info;
+
+	/*
+	 * Unlike domain_detach_iommu(), the restored domain ID is not freed
+	 * here. A restored device can be removed and probed again while its
+	 * preserved context and PASID entries still use this domain ID, so it
+	 * stays reserved. Once iommufd reclaims the restored domain, the
+	 * normal detach path frees it.
+	 */
+	guard(mutex)(&iommu->did_lock);
+	info = xa_load(&domain->iommu_array, iommu->seq_id);
+	if (--info->refcnt == 0) {
+		xa_erase(&domain->iommu_array, iommu->seq_id);
+		kfree(info);
+	}
+}
+
+static int domain_attach_restored_iommu(struct dmar_domain *domain,
+					struct intel_iommu *iommu,
+					struct iommu_device_ser *device_ser)
+{
+	struct iommu_domain_info *info, *curr;
+	struct iommu_domain_ser *domain_ser;
+	struct iommu_hw_ser *iommu_hw_ser;
+	int restored_did;
+
+	if (!iommu_domain_restored_state(&domain->domain))
+		return -EINVAL;
+
+	if (!device_ser->attachment.domain_phys ||
+	    !device_ser->iommu_phys)
+		return -EINVAL;
+
+	domain_ser = phys_to_virt(device_ser->attachment.domain_phys);
+	if (domain_ser->restored_domain != &domain->domain)
+		return -EINVAL;
+
+	iommu_hw_ser = phys_to_virt(device_ser->iommu_phys);
+	if (iommu_hw_ser->type != IOMMU_SER_TYPE_INTEL ||
+	    iommu_hw_ser->intel.phys_addr != iommu->reg_phys)
+		return -EINVAL;
+
+	restored_did = device_ser->attachment.attachment_id;
+	if (!ida_exists(&iommu->domain_ida, restored_did))
+		return -EINVAL;
+
+	info = kzalloc_obj(*info);
+	if (!info)
+		return -ENOMEM;
+
+	guard(mutex)(&iommu->did_lock);
+	curr = xa_load(&domain->iommu_array, iommu->seq_id);
+	if (curr) {
+		kfree(info);
+		if (WARN_ON(curr->did != restored_did))
+			return -EINVAL;
+
+		curr->refcnt++;
+		return 0;
+	}
+
+	info->refcnt	= 1;
+	info->did	= restored_did;
+	info->iommu	= iommu;
+	curr = xa_cmpxchg(&domain->iommu_array, iommu->seq_id,
+			  NULL, info, GFP_KERNEL);
+	if (curr) {
+		kfree(info);
+		return xa_err(curr) ? : -EBUSY;
+	}
+
+	return 0;
+}
+
+/**
+ * intel_iommu_attach_restored_device() - Restore device domain attachment after live update
+ * @domain: Restored domain
+ * @dev: Restored device
+ *
+ * Return: 0 on success, or negative error code.
+ */
+int intel_iommu_attach_restored_device(struct iommu_domain *domain,
+				       struct device *dev)
+{
+	struct iommu_device_ser *device_ser = dev_iommu_restored_state(dev);
+	struct device_domain_info *info = dev_iommu_priv_get(dev);
+	struct dmar_domain *dmar_domain = to_dmar_domain(domain);
+	struct intel_iommu *iommu = info->iommu;
+	unsigned long flags;
+	int ret;
+
+	if (!device_ser)
+		return -EINVAL;
+
+	ret = domain_attach_restored_iommu(dmar_domain, iommu, device_ser);
+	if (ret)
+		return ret;
+
+	info->domain = dmar_domain;
+	info->domain_attached = true;
+	spin_lock_irqsave(&dmar_domain->lock, flags);
+	list_add(&info->link, &dmar_domain->devices);
+	spin_unlock_irqrestore(&dmar_domain->lock, flags);
+
+	return 0;
+}
+
+int intel_iommu_detach_restored_device(struct device *dev)
+{
+	struct device_domain_info *info = dev_iommu_priv_get(dev);
+	struct intel_iommu *iommu = info->iommu;
+	struct iommu_domain *domain;
+	unsigned long flags;
+
+	if (!info->domain_attached || !info->domain)
+		return -EINVAL;
+
+	domain = &info->domain->domain;
+	if (!iommu_domain_restored_state(domain))
+		return -EINVAL;
+
+	info->domain_attached = false;
+
+	spin_lock_irqsave(&info->domain->lock, flags);
+	list_del(&info->link);
+	spin_unlock_irqrestore(&info->domain->lock, flags);
+
+	domain_detach_restored_iommu(info->domain, iommu);
+	info->domain = NULL;
+
+	return 0;
+}
+
+/**
+ * intel_iommu_restored_pgtt() - Get the translation type of a restored device
+ * @dev: Restored device
+ *
+ * Return: PGTT of the preserved RID_PASID entry of @dev, or 0 if the entry is
+ * not present. The IOMMU in legacy mode only supports second stage, so
+ * PASID_ENTRY_PGTT_SL_ONLY is returned.
+ */
+u16 intel_iommu_restored_pgtt(struct device *dev)
+{
+	struct device_domain_info *info = dev_iommu_priv_get(dev);
+	struct pasid_entry *table, *pte;
+	struct pasid_dir_entry *dir;
+
+	if (!sm_supported(info->iommu))
+		return PASID_ENTRY_PGTT_SL_ONLY;
+
+	dir = info->pasid_table->table;
+	table = get_pasid_table_from_pde(&dir[IOMMU_NO_PASID >> PASID_PDE_SHIFT]);
+	if (!table)
+		return 0;
+
+	pte = &table[IOMMU_NO_PASID & PASID_PTE_MASK];
+	if (!pasid_pte_is_present(pte))
+		return 0;
+
+	return pasid_pte_get_pgtt(pte);
+}
+
 enum pasid_lu_op {
 	PASID_LU_OP_PRESERVE = 1,
 	PASID_LU_OP_UNPRESERVE,
-- 
2.56.1.987.g2ec0ab4260-goog

