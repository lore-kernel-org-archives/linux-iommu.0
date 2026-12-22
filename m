Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948576;
	b=sy3WjJo/wTiCju8yrwTesaPnNyjMD15ahXUNZkY+1iAnHyE6EwOlpHh3Z5uKeTRVr9Tk
	 N95PZxi4K5XYm2q5qGANuj3PdnH2a+ltPAw3UcrFR1vlvUiirCkZbDaS2OTon4H1MLejA
	 fY2R9Nv+yeyiGSMUaJ5g1nSR+1KnEwTpiGF/StTwE6A0Imz6UM5JCD+uhfoXbAMt46ilx
	 /kgmap5O0sVssVL/GP/U1f1mkMdOhlMfP8Z0sSvmyvVKuFQahNofdT8dkltoxNUGA79iC
	 Y8c7FgphMBImw8QZQvSo2NuhXS5PDFHMhvaI35PVMFWOMlQhtFWxgYqsY5HwtneaUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948576;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gl2XhyMgSVmfkB5AxFHYr5vzd3efd/LpYkDGERFtOXk=;
	b=PyJ33h9MYmQxxa2FURc1jNHOVxii7O31VtnqL0QOUrhU7stQvMzuAHSOwUnILMlhLxNF
	 o+pVZtSfL6vvMVmCHdYS+Gs0uTdRTYYBXCyUl6nD5KWxKyE/NWS8vC7H5hycggQ8EvCdn
	 gANiPEQFFtk1xIglBj2KfNSN+imuFGn9P+AmiIB6IqsTANwTf6lPVxuw7P6+Qm6n3Va7v
	 f8KtJ7EA5i30aqfMZzFVL6qCzkKI9ZQP5a4whVdPOcLpx5yxew0j//sgiCiSbTRVBQtv4
	 PtTXlcU/+qT20Z0OO+pFD31tlXQzk4s5ZIWKMWzMPMdvYzoWkNEJ/8NpEfmU4RtP2Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="h/SMuygZ";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E52606A333
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 14:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E52606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h/SMuygZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797948576; x=1829484576;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=gl2XhyMgSVmfkB5AxFHYr5vzd3efd/LpYkDGERFtOXk=;
  b=h/SMuygZjOVNEDkJeokslSw9dLa5TiBJ3Oqkpz+xqX9XrcFVC17wKO6/
   mANZ0OcWcPS+ithWsDTLbXdDhd72fNfmzzq/48N8pFG8jPjZqnlUv6WCA
   IP3jmAUnNbw0b8Oz3mPqY/0nskDAkVvaa4f6POKEynAwx1mMT4FYE4DaD
   tDndWWb4NJcb6/Kv4IDD589ycbTEtyhmlLPuZ3MSL1N9eZR+NrpqV1M6s
   vGervlHx0X7bmHmoIvRZRkq8+X9P3c9D1b9sTWlPBF5Rs+Zfifo8oyumf
   h3HWPQxhU6Ux+7u/BwcjjoxQYEixEmlEHMUAMGqD+smj910qlEhfbt4Pm
   g==;
X-CSE-ConnectionGUID: hHH3sopTRhyh7ih/Dqfd1A==
X-CSE-MsgGUID: R64PDFKuRQSFf7NwMWfLuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6940329"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6940329"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:09:35 -0800
X-CSE-ConnectionGUID: qeK7H/dRS/WjW1Gn9pLDyQ==
X-CSE-MsgGUID: qKyBVu1jSUW+65ZECPb7nQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19374975"
Received: from gklab-096-123.igk.intel.com ([10.91.96.123])
  by fmviesa007.fm.intel.com with ESMTP; 22 Dec 2026 06:09:32 -0800
From: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
To: Baolu Lu <baolu.lu@linux.intel.com>,
	Ning Sun <ning.sun@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>
Cc: Michal Camacho Romero <michal.camacho.romero@intel.com>,
	x86@kernel.org,
	iommu@lists.linux.dev,
	tboot-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Mateusz Mowka <mateusz.mowka@intel.com>,
	Adam Pawlicki <adamx.pawlicki@intel.com>,
	Pawel Randzio <pawel.randzio@intel.com>,
	Stanislaw Remizowicz <stanislaw.remizowicz@intel.com>
Subject: [PATCH v11 2/2] iommu/vt-d: Disable TXT TPRs before enabling queued invalidation
Date: Tue, 22 Dec 2026 15:05:33 +0100
Message-ID: <20261222140533.1443424-1-michal.camacho.romero@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217140430.700075-1-michal.camacho.romero@linux.intel.com>
References: <20261217140430.700075-1-michal.camacho.romero@linux.intel.com>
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

When the SINIT ACM sets up TXT Protection Regions (TPRs), they block all
inbound DMA to their protected range, including the IOMMU's own queued
invalidation (QI) ring. If the TPRs are still active when QI is first
enabled, the first invalidation faults with an Invalidation Queue Error
and the boot hangs. With interrupt remapping enabled, this happens in
intel_setup_irq_remapping() -> dmar_enable_qi(), well before
init_dmars().

When the MLE requests TPR-based protection, SINIT ignores the VT-d
Protected Memory Region (PMR) settings, so the TPRs are the only DMA
protection. Unlike the PMRs, which do not apply to the remapping
hardware's own accesses to its structures and invalidation queue, the
TPRs also block the IOMMU itself. So they cannot be kept until
intel_iommu_init() enables DMA translation, as is done with the PMRs,
but disabling them before QI is enabled would leave the memory
unprotected until then.

Close this gap by handing the protection over to the remapping hardware,
as the VT-d specification recommends in place of the PMRs. After a
successful parse_dmar_table(), every DMAR unit is put into abort-dma
mode (RTADDR_REG.TTM = 11b) with DMA remapping enabled, and only then
are the TPRs disabled. In this mode, the hardware aborts all DMA without
referencing any structure in memory. This requires:
- abort-dma mode support (ECAP.ADMS),
- enhanced SRTP support (CAP.ESRTPS), since only then RTADDR_REG.TTM
  may be changed while DMA remapping is enabled,
- scalable mode support (ECAP.SMTS), since only then the driver uses
  the 256-bit invalidation descriptors that abort-dma mode requires.

The init_dmars() function neither treats the enabled translation as
leftover from a previous kernel nor installs the root table of these
units. Once DMA translation is enabled, intel_iommu_init() installs the
real root table, which takes the units out of abort-dma mode. If DMA
remapping ends up not being used, it disables translation again, so DMA
is not blocked forever.

Abort-dma mode would also block devices using RMRRs, so the handoff is
not done when the DMAR table reports any. In that case, or when a unit
lacks a required capability, parse_dmar_table() returns -EOPNOTSUPP.
A TPR teardown failure is returned as well. dmar_table_init() then fails
before QI is enabled and a forced TBOOT launch panics in
intel_iommu_init() instead of hanging. With intel_iommu=tboot_noforce,
the TPRs are disabled without the handoff.

Link: https://uefi.org/sites/default/files/resources/633933_Intel_TXT_DMA_Protection_Ranges_rev_0p73.pdf
Link: https://cdrdv2-public.intel.com/315168/315168_TXT_MLE_DG_rev_017_7.pdf
Signed-off-by: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
---
Changes since v10:
- Pass intel_iommu_tboot_noforce to tboot_disable_tprs(), following the
  interface change in patch 1.
- Document that, with intel_iommu=tboot_noforce, TPRs of unknown status
  do not fail dmar_take_over_tpr_protection().

 drivers/iommu/intel/dmar.c  | 113 ++++++++++++++++++++++++++++++++++++
 drivers/iommu/intel/iommu.c |  32 +++++++++-
 drivers/iommu/intel/iommu.h |   4 ++
 3 files changed, 148 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/intel/dmar.c b/drivers/iommu/intel/dmar.c
index 6377ba97a9ea6..bf559942e91d9 100644
--- a/drivers/iommu/intel/dmar.c
+++ b/drivers/iommu/intel/dmar.c
@@ -628,6 +628,99 @@ static inline int dmar_walk_dmar_table(struct acpi_table_dmar *dmar,
 			dmar->header.length - sizeof(*dmar), cb);
 }
 
+/*
+ * Program the remapping hardware into abort-dma mode and enable DMA
+ * remapping. The hardware then blocks all DMA without referencing any
+ * structure in memory, so this needs register writes only.
+ */
+static void __init iommu_enable_abort_dma(struct intel_iommu *iommu)
+{
+	unsigned long flags;
+	u32 sts;
+
+	raw_spin_lock_irqsave(&iommu->register_lock, flags);
+
+	writeq(DMA_RTADDR_ABORT_DMA, iommu->reg + DMAR_RTADDR_REG);
+	writel(iommu->gcmd | DMA_GCMD_SRTP, iommu->reg + DMAR_GCMD_REG);
+	IOMMU_WAIT_OP(iommu, DMAR_GSTS_REG, readl, (sts & DMA_GSTS_RTPS), sts);
+
+	iommu->gcmd |= DMA_GCMD_TE;
+	writel(iommu->gcmd, iommu->reg + DMAR_GCMD_REG);
+	IOMMU_WAIT_OP(iommu, DMAR_GSTS_REG, readl, (sts & DMA_GSTS_TES), sts);
+
+	iommu->flags |= VTD_FLAG_ABORT_DMA;
+
+	raw_spin_unlock_irqrestore(&iommu->register_lock, flags);
+}
+
+/**
+ * dmar_take_over_tpr_protection - Take over DMA protection from the TXT TPRs
+ *
+ * The TXT Protection Regions (TPRs) set up by the SINIT ACM block all DMA
+ * to the protected memory, including the accesses of the remapping hardware
+ * to its invalidation queue. They have to be disabled before queued
+ * invalidation is used, which is long before the translation structures are
+ * set up.
+ *
+ * To not leave the memory unprotected in between, put all remapping hardware
+ * units into abort-dma mode with DMA remapping enabled first and disable the
+ * TPRs after that. The units leave abort-dma mode at the end of
+ * intel_iommu_init(), after DMA translation is enabled, when the real root
+ * table is installed. If DMA remapping ends up not being used,
+ * intel_iommu_init() disables it again.
+ *
+ * Return: 0 if no TPR is enabled anymore, negative errno otherwise. With
+ * intel_iommu=tboot_noforce, TPRs of unknown status only cause a warning.
+ */
+static int __init dmar_take_over_tpr_protection(void)
+{
+	struct dmar_drhd_unit *drhd;
+	struct intel_iommu *iommu;
+
+	if (!tboot_tpr_active())
+		return 0;
+
+	/* Abort-dma mode would block devices using the RMRRs (VT-d spec 3.4.4). */
+	if (dmar_has_rmrr()) {
+		if (intel_iommu_tboot_noforce) {
+			pr_warn("RMRRs present, disabling TXT TPRs without DMA protection\n");
+			return tboot_disable_tprs(intel_iommu_tboot_noforce);
+		}
+
+		pr_err("RMRRs present, cannot use abort-dma mode to take over DMA protection from TXT TPRs\n");
+		return -EOPNOTSUPP;
+	}
+
+	/*
+	 * The translation table mode can be changed with DMA remapping
+	 * enabled only if the hardware supports enhanced SRTP. Abort-dma mode
+	 * needs 256-bit invalidation descriptors, which are only set up for
+	 * scalable mode capable hardware.
+	 */
+	for_each_iommu(iommu, drhd) {
+		if (ecap_adms(iommu->ecap) && cap_esrtps(iommu->cap) &&
+		    ecap_smts(iommu->ecap))
+			continue;
+
+		if (intel_iommu_tboot_noforce) {
+			pr_warn("%s: No abort-dma mode, disabling TXT TPRs without DMA protection\n",
+				iommu->name);
+			return tboot_disable_tprs(intel_iommu_tboot_noforce);
+		}
+
+		pr_err("%s: No abort-dma mode to take over DMA protection from TXT TPRs\n",
+		       iommu->name);
+		return -EOPNOTSUPP;
+	}
+
+	for_each_iommu(iommu, drhd)
+		iommu_enable_abort_dma(iommu);
+
+	pr_info("DMA protection taken over from TXT TPRs, all units in abort-dma mode\n");
+
+	return tboot_disable_tprs(intel_iommu_tboot_noforce);
+}
+
 /**
  * parse_dmar_table - parses the DMA reporting table
  */
@@ -675,6 +768,26 @@ parse_dmar_table(void)
 	if (ret == 0 && drhd_count == 0)
 		pr_warn(FW_BUG "No DRHD structure found in DMAR table\n");
 
+	/*
+	 * Only on a successful DMAR parse: if SINIT programmed TXT TPRs for DMA
+	 * protection, take the protection over and disable them here, before
+	 * any queued invalidation (QI) is used. TPRs block all inbound DMA to
+	 * their protected range, including the IOMMU's own QI ring, so leaving
+	 * them active makes the first queued invalidation fault (Invalidation
+	 * Queue Error) and hangs the boot on any system with interrupt
+	 * remapping enabled.
+	 *
+	 * If parsing or the handoff fails, dmar_table_init() propagates the
+	 * error and both the IOMMU and IRQ remapping preparation are aborted
+	 * before QI is enabled. A forced tboot launch then panics in
+	 * intel_iommu_init().
+	 */
+	if (ret == 0) {
+		ret = dmar_take_over_tpr_protection();
+		if (ret)
+			pr_err("tboot: Failed to take over DMA protection from TPRs\n");
+	}
+
 	return ret;
 }
 
diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 5a2e705a2f2e0..a24841eaca6ef 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -193,6 +193,11 @@ static LIST_HEAD(dmar_satc_units);
 #define for_each_rmrr_units(rmrr) \
 	list_for_each_entry(rmrr, &dmar_rmrr_units, list)
 
+bool __init dmar_has_rmrr(void)
+{
+	return !list_empty(&dmar_rmrr_units);
+}
+
 static void intel_iommu_domain_free(struct iommu_domain *domain);
 
 #ifdef CONFIG_INTEL_IOMMU_DEFAULT_ON
@@ -229,7 +234,13 @@ static void init_translation_status(struct intel_iommu *iommu)
 	u32 gsts;
 
 	gsts = readl(iommu->reg + DMAR_GSTS_REG);
-	if (gsts & DMA_GSTS_TES)
+
+	/*
+	 * Translation enabled in abort-dma mode by the TXT TPR handoff is not
+	 * a leftover of a previous kernel. There are no tables to copy and it
+	 * has to stay enabled until the real root table is installed.
+	 */
+	if ((gsts & DMA_GSTS_TES) && !(iommu->flags & VTD_FLAG_ABORT_DMA))
 		iommu->flags |= VTD_FLAG_TRANS_PRE_ENABLED;
 }
 
@@ -1822,6 +1833,10 @@ static int __init init_dmars(void)
 	 * flush_context function will loop forever and the boot hangs.
 	 */
 	for_each_active_iommu(iommu, drhd) {
+		/* Kept in abort DMA mode, until translation is enabled. */
+		if (iommu->flags & VTD_FLAG_ABORT_DMA)
+			continue;
+
 		iommu_flush_write_buffer(iommu);
 		iommu_set_root_entry(iommu);
 	}
@@ -2811,6 +2826,11 @@ int __init intel_iommu_init(void)
 		if (!drhd->ignored && !translation_pre_enabled(iommu))
 			iommu_enable_translation(iommu);
 
+		if (!drhd->ignored && (iommu->flags & VTD_FLAG_ABORT_DMA)) {
+			iommu_set_root_entry(iommu);
+			iommu->flags &= ~VTD_FLAG_ABORT_DMA;
+		}
+
 		iommu_disable_protect_mem_regions(iommu);
 	}
 	up_read(&dmar_global_lock);
@@ -2822,6 +2842,16 @@ int __init intel_iommu_init(void)
 	return 0;
 
 out_free_dmar:
+	/*
+	 * DMA remapping is not going to be used. Do not leave the units in
+	 * the abort-dma mode of the TXT TPR handoff, which blocks all DMA.
+	 */
+	for_each_iommu(iommu, drhd) {
+		if ((iommu->flags & VTD_FLAG_ABORT_DMA) &&
+		    (iommu->gcmd & DMA_GCMD_TE))
+			iommu_disable_translation(iommu);
+	}
+
 	intel_iommu_free_dmars();
 	up_write(&dmar_global_lock);
 	return ret;
diff --git a/drivers/iommu/intel/iommu.h b/drivers/iommu/intel/iommu.h
index 5b3d234ae2659..4754c0546f1b3 100644
--- a/drivers/iommu/intel/iommu.h
+++ b/drivers/iommu/intel/iommu.h
@@ -186,6 +186,7 @@
  * Extended Capability Register
  */
 
+#define ecap_adms(e)		(((e) >> 52) & 0x1)
 #define ecap_pms(e)		(((e) >> 51) & 0x1)
 #define ecap_rps(e)		(((e) >> 49) & 0x1)
 #define ecap_smpwc(e)		(((e) >> 48) & 0x1)
@@ -290,6 +291,7 @@
 
 /* DMA_RTADDR_REG */
 #define DMA_RTADDR_SMT (((u64)1) << 10)
+#define DMA_RTADDR_ABORT_DMA (((u64)3) << 10)
 
 /* CCMD_REG */
 #define DMA_CCMD_ICC (((u64)1) << 63)
@@ -527,6 +529,7 @@ enum {
 #define VTD_FLAG_TRANS_PRE_ENABLED	(1 << 0)
 #define VTD_FLAG_IRQ_REMAP_PRE_ENABLED	(1 << 1)
 #define VTD_FLAG_SVM_CAPABLE		(1 << 2)
+#define VTD_FLAG_ABORT_DMA		(1 << 3)
 
 #define sm_supported(iommu)	(intel_iommu_sm && ecap_smts((iommu)->ecap))
 #define pasid_supported(iommu)	(sm_supported(iommu) &&			\
@@ -1414,6 +1417,7 @@ static inline bool dmar_policy_force_on(void)
 }
 
 bool dmar_can_force_on(enum dmar_force_on force_on);
+bool dmar_has_rmrr(void);
 
 extern int intel_iommu_enabled;
 extern int intel_iommu_tboot_noforce;
-- 
2.43.0

