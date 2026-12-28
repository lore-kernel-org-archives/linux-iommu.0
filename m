Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463270;
	b=0d4aYrqjnFpGMiYxJEJt7tOcs9H/79XNyPbRLFhcrT20Q2XGiC52Axg/LLukmNLBCGqL
	 hSVsGka9zFv1LOEQmunZ2nkiF3yVqwpmtaSSvOQBdR7jh38n5AHu4+HHuL4l5zpkSpISH
	 DqlOKkPIN68iWYt//oUrs6qt/Rw5xqE7huUZ87QjNcrldJb5+ldvBAT3Bs56VkWSIh1YY
	 QpdU99QB7YI6l81phxCIE9f2pSZLYaJhfH/3H/wKW/6BojjXEhIgzRSA5Aq8DiNdrewtu
	 ysUMYZLtzkJ1a/RoW4hTXNpSR5rfoADFqhI3qAiSddleFbZ36sYSoXA0xS6KcMs4qog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463270;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xcIRwyjDxjtBFYzzNyEES5n89ODlhBCMGUo0pS8nZ1w=;
	b=Fuu1DyMQN3Gp8a7ON3y5kLYEQOopO9ofW7HqW/3k6nID1Uh+3HKPTxUbKGXYG8QtjS4C
	 H/zDptCXk8tuVz1O7xkWMZBAkfdYolNsn1oeRUZCxeuTVJtwY8RLqy1pxUgXjYu+XWqb8
	 E6N2xo4ptoez0StD+bdzLRVlu2ZVi5Q/uDwLOm5lT9xhQ7e976Y3+P3WcSwExNNRZwUwn
	 sRpogw6X0tqsadxnKlsfvP7YlB06uzmbrjLT0Ci6jtE+RVDOD2T3ZkENU18+6iC9eUyT4
	 BHU6oLUGAA59HoQ3IPGbuqVR9EHHJKLR+ZiACzbxXJ7EZsq7dxqOAzz8H+xYq49Y+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DASG2k3F;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2029A606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 13:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2029A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DASG2k3F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798463269; x=1829999269;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xcIRwyjDxjtBFYzzNyEES5n89ODlhBCMGUo0pS8nZ1w=;
  b=DASG2k3FCzk4Ul4Vyr2X4pU37N04o+qui3wvjMjQGKdZzIuagy0Cpo9l
   xh9JuRMGcris1y38EQxSAs7eC0FKBIqCBt4xbwQxNU1gsewxJLQ8xSWBX
   sISR2J1mRN8pwFCPU+e8q5Su9Aneqgo2KuLD+1cBdf915MyOXh3s1hDTG
   WdOuRPxRFwz+DMvZ/Mxwe5xLHpS7P6rUuigY6LDmtqKl0tEXUccELNG9X
   jk2tS68/JKu0zN+YIJe/21C2YiwcJTjfHqHdl8/Xe0Y8X6ex6vKDN1Swt
   6t9At6D5xMT5KXV4l7R71e6Ion66vsumTg0UHHPU+uDtZ4pf+LZwQcWHK
   Q==;
X-CSE-ConnectionGUID: GzzD3p5nTguRphXLmjqYbw==
X-CSE-MsgGUID: zxMAQaRyQXOY2VgD289BTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7417012"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7417012"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 05:07:48 -0800
X-CSE-ConnectionGUID: DH+aEN7/REabltLuU5qZKg==
X-CSE-MsgGUID: sz+jPOxSSg+fBKZlbcmOOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="21874257"
Received: from gklab-096-123.igk.intel.com ([10.91.96.123])
  by fmviesa012.fm.intel.com with ESMTP; 28 Dec 2026 05:07:44 -0800
From: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
To: Lu Baolu <baolu.lu@linux.intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	baoli.zhang@intel.com,
	paul.mei@intel.com,
	kris.pan@intel.com,
	periyakaruppan.kumaran.kalaiyappan@intel.com
Cc: Michal Camacho Romero <michal.camacho.romero@intel.com>,
	x86@kernel.org,
	iommu@lists.linux.dev,
	tboot-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Mateusz Mowka <mateusz.mowka@intel.com>,
	Adam Pawlicki <adamx.pawlicki@intel.com>,
	Pawel Randzio <pawel.randzio@intel.com>,
	Stanislaw Remizowicz <stanislaw.remizowicz@intel.com>,
	prabu.renganathan@intel.com,
	ranjan.dutta@intel.com,
	lili.li@intel.com,
	tian.teck.chong@intel.com,
	chun.yee.kong@intel.com
Subject: [PATCH] iommu/vt-d: Add abort-dma mode support
Date: Mon, 28 Dec 2026 14:02:22 +0100
Message-ID: <20261228130222.1659354-1-michal.camacho.romero@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

Abort-dma mode
==============
Abort-dma mode is an optional translation table mode of the remapping
hardware, defined in the VT-d specification (Rev. 5.20, Section 3.4.4).
Support is reported by ECAP_REG.ADMS (bit 52) and the mode is selected
by programming RTADDR_REG.TTM to 11b with a Set Root Table Pointer
(SRTP) command.

In this mode the hardware behaves as if no root table is present. With
DMA remapping enabled it aborts all DMA, without a root table having to
be set up with every entry marked not-present. No structure in memory
is referenced, so entering the mode takes register writes only and
needs no memory that is already protected from DMA.

The specification describes the mode as most useful while DMA remapping
based protection is being enabled. The recommended sequence is to
program abort-dma mode with SRTP, enable DMA remapping, set up the
translation tables and then switch to legacy or scalable mode with
another SRTP. It also tells new software not to use the Protected
Memory Regions (PMRs), which are planned for deprecation and to protect
memory during DMA remapping initialization with abort-dma mode instead
(Section 11.4.8).

Implementation
==============
Add intel_iommu_enable_abort_dma(), which puts all DMAR units into
abort-dma mode with DMA remapping enabled. It can be called as soon as
the DMAR table is parsed, long before init_dmars(). It has no caller
yet. The intended first user is the handoff of the DMA protection from
the Intel TXT Protection Regions (TPRs), which have to be disabled
before queued invalidation is enabled and so long before the
translation tables exist.

A unit switched this way is marked VTD_FLAG_ABORT_DMA and handled as
follows:

 - init_dmars() does not treat its enabled translation as a leftover
   of a previous kernel and does not install its root table, so the
   unit keeps aborting DMA while the translation structures are built.
 - At the end of intel_iommu_init(), once DMA translation is enabled,
   the real root table is installed, which takes the unit out of
   abort-dma mode.
 - If DMA remapping ends up not being used, intel_iommu_init()
   disables translation on the unit again, so DMA is not blocked
   forever.

The iommu_disable_translation() function skips disabling translation
on graphics dedicated units of some integrated graphics devices, which
can fail to drain in-flight DMA after a power state transition. See
commit b1012ca8dc4f ("iommu/vt-d: Skip TE disabling on quirky gfx
dedicated iommu"). The quirk does not apply to a unit in abort-dma
mode, as leaving it enabled would block all DMA of the graphics
device. Such a unit is only disabled during boot, shortly after it was
switched to abort-dma mode.

Requirements
============
intel_iommu_enable_abort_dma() switches either all units or none. It
returns -EOPNOTSUPP without touching the hardware unless all of the
following hold. The capability bits are checked on every unit of the
DMAR table, including units the driver ignores.

 - CAP_REG.ESRTPS (bit 63), Enhanced Set Root Table Pointer Support:
   needed on entry and on exit. On entry, the hardware invalidates its
   translation caches as part of the Set Root Table Pointer operation,
   so the mode can be entered before queued invalidation is set up.
   On exit, RTADDR_REG.TTM is changed, while DMA remapping is enabled,
   which is allowed only with enhanced SRTP.

 - ECAP_REG.ADMS (bit 52), Abort DMA Mode Support: the unit implements
   abort-dma mode.

 - ECAP_REG.SMTS (bit 43), Scalable Mode Translation Support: in
   abort-dma mode 128-bit invalidation descriptors are treated as
   invalid (Section 6.5.2) and the driver sets up the invalidation
   queue with 256-bit descriptors only if this capability is reported.
   The capability is checked, not whether scalable mode is in use.

 - No RMRR in the DMAR table: abort-dma mode blocks all DMA through a
   unit, including DMA to the RMRR ranges that firmware-owned devices
   rely on. The specification rules the mode out only while such
   devices are active (Section 3.4.4). Checking the table is simpler
   and stricter.

Limits
======
Abort-dma mode blocks all DMA through a unit. No device can do DMA
between the call of intel_iommu_enable_abort_dma() and the end of
intel_iommu_init().

A unit that the driver ignores gets its translation disabled by
init_dmars(), as before this patch and does not block DMA after that.

Tool use
========
An AI coding assistant (GitHub Copilot) was used to analyze the Intel
IOMMU driver, to propose abort-dma mode for this purpose and to draft
the code and this changelog. The author reviewed the result.

Link: https://lore.kernel.org/all/204fc4d1-2f45-4af9-8717-d6c7a5b657d6@linux.intel.com/
Signed-off-by: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
---
This was split out of v11 2/2 of "x86/tboot: Add Intel TXT Protection
Regions (TPR) support" [1], as suggested by Baolu [2], and supersedes
the abort-dma part of it. It has no TBOOT dependency. The TPR handoff
that uses intel_iommu_enable_abort_dma() will be sent once this is
merged.

Baolu, in your review of v8 2/2 [2] you asked for the Intel IOMMU
abort-dma mode support to be separated from the TXT changes. This
patch is that separate part.

I am not familiar with Intel IOMMU driver development. As you maintain
the driver, could you take over the implementation of the abort-dma
mode support? Feel free to rework this patch or replace it with your
own implementation. The TPR handoff only needs a way to put all DMAR
units into abort-dma mode, with DMA remapping enabled, before the TPRs
are disabled and before queued invalidation is enabled.

Changes since v11 2/2:
- Only the abort-dma mode support, without the TPR handoff.
- The capability and RMRR checks and the switch to abort-dma mode moved
  from dmar.c into intel_iommu_enable_abort_dma() in iommu.c, so
  dmar_has_rmrr() is no longer needed.
- Rebased onto iommu/next.
- iommu_disable_translation() no longer skips a unit in abort-dma mode
  because of the gfx TE-disable quirk, which would have left the
  graphics device without DMA.

[1] https://lore.kernel.org/all/20261222140533.1443424-1-michal.camacho.romero@linux.intel.com/
[2] https://lore.kernel.org/all/204fc4d1-2f45-4af9-8717-d6c7a5b657d6@linux.intel.com/

 drivers/iommu/intel/iommu.c | 100 +++++++++++++++++++++++++++++++++++-
 drivers/iommu/intel/iommu.h |   4 ++
 2 files changed, 102 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index e4bfa1a4ad36..21370298c8b2 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -230,7 +230,13 @@ static void init_translation_status(struct intel_iommu *iommu)
 	u32 gsts;
 
 	gsts = readl(iommu->reg + DMAR_GSTS_REG);
-	if (gsts & DMA_GSTS_TES)
+
+	/*
+	 * Translation enabled by intel_iommu_enable_abort_dma() is not a
+	 * leftover of a previous kernel. There are no tables to copy and it
+	 * has to stay enabled until the real root table is installed.
+	 */
+	if ((gsts & DMA_GSTS_TES) && !(iommu->flags & VTD_FLAG_ABORT_DMA))
 		iommu->flags |= VTD_FLAG_TRANS_PRE_ENABLED;
 }
 
@@ -995,8 +1001,10 @@ static void iommu_disable_translation(struct intel_iommu *iommu)
 	u32 sts;
 	unsigned long flag;
 
+	/* Never leave a unit in abort-dma mode, it would block all DMA. */
 	if (iommu_skip_te_disable && iommu->drhd->gfx_dedicated &&
-	    (cap_read_drain(iommu->cap) || cap_write_drain(iommu->cap)))
+	    (cap_read_drain(iommu->cap) || cap_write_drain(iommu->cap)) &&
+	    !(iommu->flags & VTD_FLAG_ABORT_DMA))
 		return;
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flag);
@@ -1010,6 +1018,75 @@ static void iommu_disable_translation(struct intel_iommu *iommu)
 	raw_spin_unlock_irqrestore(&iommu->register_lock, flag);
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
+ * intel_iommu_enable_abort_dma - Put all remapping hardware into abort-dma mode
+ *
+ * Block all DMA before the translation structures exist. This can be done as
+ * soon as the DMAR table is parsed. The units leave abort-dma mode at the end
+ * of intel_iommu_init(), after DMA translation is enabled, when the real root
+ * table is installed. If DMA remapping ends up not being used,
+ * intel_iommu_init() disables it again.
+ *
+ * Return: 0 if all units are in abort-dma mode, -EOPNOTSUPP if no unit was
+ * switched because of an RMRR or a unit without the required capabilities.
+ */
+int __init intel_iommu_enable_abort_dma(void)
+{
+	struct dmar_drhd_unit *drhd;
+	struct intel_iommu *iommu;
+
+	/* Abort-dma mode would block devices using the RMRRs (VT-d spec 3.4.4). */
+	if (!list_empty(&dmar_rmrr_units)) {
+		pr_info("RMRRs present, not using abort-dma mode\n");
+		return -EOPNOTSUPP;
+	}
+
+	/*
+	 * Enhanced SRTP invalidates the translation caches in hardware and
+	 * allows changing the translation table mode with DMA remapping
+	 * enabled. Abort-dma mode needs 256-bit invalidation descriptors,
+	 * which are only set up for scalable mode capable hardware.
+	 */
+	for_each_iommu(iommu, drhd) {
+		if (ecap_adms(iommu->ecap) && cap_esrtps(iommu->cap) &&
+		    ecap_smts(iommu->ecap))
+			continue;
+
+		pr_info("%s: No abort-dma mode support\n", iommu->name);
+		return -EOPNOTSUPP;
+	}
+
+	for_each_iommu(iommu, drhd)
+		iommu_enable_abort_dma(iommu);
+
+	return 0;
+}
+
 static void disable_dmar_iommu(struct intel_iommu *iommu)
 {
 	/*
@@ -1846,6 +1923,10 @@ static int __init init_dmars(void)
 	 * flush_context function will loop forever and the boot hangs.
 	 */
 	for_each_active_iommu(iommu, drhd) {
+		/* Kept in abort-dma mode until translation is enabled. */
+		if (iommu->flags & VTD_FLAG_ABORT_DMA)
+			continue;
+
 		iommu_flush_write_buffer(iommu);
 		iommu_set_root_entry(iommu);
 	}
@@ -2835,6 +2916,11 @@ int __init intel_iommu_init(void)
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
@@ -2846,6 +2932,16 @@ int __init intel_iommu_init(void)
 	return 0;
 
 out_free_dmar:
+	/*
+	 * DMA remapping is not going to be used. Do not leave the units in
+	 * abort-dma mode, which blocks all DMA.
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
index 5b3d234ae265..5d38d8174138 100644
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
+int intel_iommu_enable_abort_dma(void);
 
 extern int intel_iommu_enabled;
 extern int intel_iommu_tboot_noforce;

base-commit: 3fa8ec2639bf27bab26120a2030f4bcd6073fd28
-- 
2.43.0

