Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330581;
	b=3MnRUQP441B9Srj9tU/2lRnolkmEbwyzjRkAam2SsTqOoqgWJZ37CELBImuZbrJCedpU
	 unRhQEy0GDzO7QDx7ILK8v5phiZpSX5BOxsb75DfwHDNVwmKvKQzaU6C55j6w0QgmYwsy
	 WD41Jlo2t2yF0Yr4jGG5zWtHZOT15IzqNVpotWm9oKiXx8z9neHW+aRIgDr+/BDTkaAtP
	 ShFooSkR9QRieZbZP2LERxRq2vqHci+Dd6eH/sNIF3ebXXJYjzAIwPMyMIxZQ1xgpWYNR
	 Z9Wgn1lIiZ88EXY9k8agxFLrxA7DJQ9u3WTlVkM1MDd4+ngacEf9wAsL1pJ5o8+i0yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330581;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=3AREp5cbgqTkxc+eDo5NVZWgG9+hO1lr8rV4fu3+vLc=;
	b=ZhkJW3S2/3W+vVVXsM/AU33D0tlF9dTqhrK736mZsj/39gxQ4dqzA0HRHwn6wpKS9E+F
	 j489Jub7+3QmoInyUrssW1BMMGsBGMgBIjIlFIXY7VwIFd41zocW1VEzuulqja4cre1jT
	 v+RblBPOL9rd+bQmgWdgAR4GrqeemE/BCEqyYlosCC3lRiKPu5zoBCko3/Qd4/EAJIZ1A
	 0V/zCq7Dgs7Is55CBmIAfheX8IHsk1vAV8ZcssAeQZi427QsuaIjjlnGECUHEXCQ3Geri
	 dBvljOD6B7aKY1mUGcVWgxmxbfq+Px5CJFrlO28AsRBtOO4S8dbn33+/c79Ex+3Kd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c70k48nQ;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB86606A31D
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 10:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c70k48nQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797330580; x=1828866580;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=3AREp5cbgqTkxc+eDo5NVZWgG9+hO1lr8rV4fu3+vLc=;
  b=c70k48nQtf8BKUQfSWnpRVf1cOO/QdUfPwN2J4oGT3HxfcFc2ze7DBhX
   H9yWSVfgoLaHClHDdF/ro4fqKsW8jiHqFqgt3tU0H8D4NBl5G+l0SIV5g
   KmkritBzoAEyiGdQ9xWjMyBmMtqKS415pevb+qEYy3cUtje6sr2VpU2Ep
   yYWe6Eg3UsWMIpOXSP/fj1S5GoYU2bKJsQ/clp36qZ+vlLY4lnvSLy/ss
   0TKRzLzzMMaDVpUxk9W1l2YYaNBi7e9JrawR4MC6GCX2k1MEoMcjZOHkr
   w7sB6plCn4LTrc28inHya+l7vqXFAQxrOnALO6zEkqnAzEiek2O8BXbJm
   A==;
X-CSE-ConnectionGUID: CCDE7zkIT3eOg+JpCnUpVQ==
X-CSE-MsgGUID: 9U+GuY70R7q8DEc85eU80w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6276317"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6276317"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:29:39 -0800
X-CSE-ConnectionGUID: 5n0QbUqLSWO6jUDKi4uZfw==
X-CSE-MsgGUID: tIsEK1bSSWKbta3wmySBNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17452554"
Received: from gklab-096-123.igk.intel.com ([10.91.96.123])
  by fmviesa006.fm.intel.com with ESMTP; 15 Dec 2026 02:29:34 -0800
From: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
To: baolu.lu@linux.intel.com
Cc: Ning Sun <ning.sun@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	x86@kernel.org,
	iommu@lists.linux.dev,
	tboot-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Mateusz Mowka <mateusz.mowka@intel.com>,
	Adam Pawlicki <adamx.pawlicki@intel.com>,
	Pawel Randzio <pawel.randzio@intel.com>,
	Ranjan Dutta <ranjan.dutta@intel.com>,
	Periyakaruppan Kumaran Kalaiyappan <periyakaruppan.kumaran.kalaiyappan@intel.com>,
	Tian Teck Chong <tian.teck.chong@intel.com>,
	Lili Li <lili.li@intel.com>,
	Chun Yee Kong <chun.yee.kong@intel.com>,
	Stanislaw Remizowicz <stanislaw.remizowicz@intel.com>,
	Prabu Renganathan <prabu.renganathan@intel.com>,
	Ramanan Ganesan <ramanan.ganesan@intel.com>,
	Paul Mei <paul.mei@intel.com>,
	Baoli Zhang <baoli.zhang@intel.com>,
	Mirza S S Ilias <mirza.s.s.ilias@intel.com>,
	Rabindra Paikaray <rabindra.paikaray@intel.com>
Subject: Re: [PATCH v8 2/2] iommu/vt-d: Disable TXT TPRs before enabling queued invalidation
Date: Tue, 15 Dec 2026 11:25:28 +0100
Message-ID: <20261215102528.672366-1-michal.camacho.romero@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5c1bbc21-d148-4d56-b540-28ff32d67035@linux.intel.com>
References: <20261029134149.3498677-1-michal.camacho.romero@intel.com> <c7c6a9e88e0ce6ef0e4bf868b87e1f388b04bc9e.1793357321.git.michal.camacho.romero@linux.intel.com> <5c1bbc21-d148-4d56-b540-28ff32d67035@linux.intel.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Baolu,

Thank you for reviewing "iommu/vt-d: Disable TXT TPRs before enabling
queued invalidation" [1].

I'm aware that memory wouldn't be protected from DMA attacks between the
TPR teardown in parse_dmar_table() and the point where intel_iommu_init()
enables DMA translation. Unfortunately, this gap can't be closed the way it is
for the PMRs. The PMRs never block the IOMMU itself: per the VT-d spec, it can
always reach its own remapping structures, even inside a protected region.
The TPRs have no such exception and block the IOMMU just like any other device.
If the TPRs are still active, the first QI submission in
intel_setup_irq_remapping() -> dmar_enable_qi() fails with an Invalidation
Queue Error and the boot hangs. We reproduced this on platforms that support
only Intel TPRs.

We looked for another way to keep memory protected from that point, until DMA
translation is enabled. Our team isn't familiar with the IOMMU driver internal
code, so we used an AI coding assistant to analyze the driver and propose a
potential solution. It suggested using abort DMA mode. The current VT-d spec
(Intel® Virtualization Technology for Directed I/O Architecture Specification
Revision 5.20, section 3.4.4) recommends this mode for protecting memory during
DMA remapping initialization and the spec names it as the replacement for the
PMRs. The v10 2/2 patch below implements the following features:

- dmar_take_over_tpr_protection() function, which puts every DMAR unit into
  abort DMA mode with DMA remapping enabled and only then disables the TPRs
  through tboot_disable_tprs(). It is called from parse_dmar_table(), after a
  successful parse. In this mode the hardware aborts all DMA requests without
  reading any structure in memory, so no translation tables are needed yet.

- iommu_enable_abort_dma() switches each IOMMU engine into abort DMA mode,
  following the flow recommended in VT-d spec section 3.4.4. It sets the Root
  Table Address Register to abort DMA mode (TTM = 11b), applies it with the Set
  Root Table Pointer command and then enables translation. From that moment the
  engine aborts every inbound DMA request.

- intel_iommu_init() now installs the real root table, after DMA translation is
  enabled, which takes the units out of abort DMA mode. If DMA remapping ends
  up not being used, it disables translation again, so DMA isn't blocked
  forever.

The handoff requires every IOMMU to support:
  - abort DMA mode (ECAP.ADMS);
  - enhanced SRTP (CAP.ESRTPS), so the driver can later leave
    abort DMA mode without turning translation off
  - scalable mode (ECAP.SMTS), since only then does the driver use the 256-bit
    invalidation descriptors that abort DMA mode requires.

The handoff is also not possible when the DMAR table reports RMRRs. Devices
that use them may still need DMA to their reserved memory during boot and
abort DMA mode would block it.

If the handoff can't be done, dmar_table_init() fails before QI is enabled.
A forced TBOOT launch then stops with a panic in intel_iommu_init(), rather
than hanging on the first QI submission. With intel_iommu=tboot_noforce, the
user has opted for weaker DMA protection, so the TPRs are disabled without the
handoff.

Could you please take a look and let me know whether this direction is
acceptable for the IOMMU driver? If you'd rather implement the handoff
differently on the IOMMU side, I'm glad to keep patch 1/2
(x86/tboot: Add support for parsing DTPR table and disabling TPRs) as the
TBOOT part, so that the IOMMU driver only needs to call its hooks at
the right point.


[1] https://lore.kernel.org/all/5c1bbc21-d148-4d56-b540-28ff32d67035@linux.intel.com/

Thanks,
Michal

-- >8 --
Subject: [PATCH v10 2/2] iommu/vt-d: Disable TXT TPRs before enabling queued invalidation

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
Changes since v9 (patch 2 was not reposted in v9, changes are against v8):
- Hand the DMA protection over to abort-dma mode before disabling the
  TPRs.
- Replace tboot_enabled() + tboot_check_tprs() + tboot_teardown_tprs()
  with tboot_tpr_active() and tboot_disable_tprs().
- Drop the tboot_unmap_txt_heap() calls. tboot_get_dmar_table() returns
  a pointer into the TXT heap (SinitMleData + SinitVtdDmarTableOffset,
  where SINIT stores its DMAR table copy) and the IOMMU driver keeps
  using it, so the heap has to stay mapped.
- Return handoff and TPR teardown failures from parse_dmar_table() and
  drop the unreachable tboot_is_tpr_protection_enabled() panic() from
  intel_iommu_init().
- Fix the "remmaping" typo in the parse_dmar_table() comment.

 drivers/iommu/intel/dmar.c  | 112 ++++++++++++++++++++++++++++++++++++
 drivers/iommu/intel/iommu.c |  32 ++++++++++-
 drivers/iommu/intel/iommu.h |   4 ++
 3 files changed, 147 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/intel/dmar.c b/drivers/iommu/intel/dmar.c
index 6377ba97a9ea..eb38f00ec3aa 100644
--- a/drivers/iommu/intel/dmar.c
+++ b/drivers/iommu/intel/dmar.c
@@ -628,6 +628,98 @@ static inline int dmar_walk_dmar_table(struct acpi_table_dmar *dmar,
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
+ * Return: 0 if no TPR is enabled anymore, negative errno otherwise.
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
+			return tboot_disable_tprs();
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
+			return tboot_disable_tprs();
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
+	return tboot_disable_tprs();
+}
+
 /**
  * parse_dmar_table - parses the DMA reporting table
  */
@@ -675,6 +767,26 @@ parse_dmar_table(void)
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
index 5a2e705a2f2e..a24841eaca6e 100644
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
index 5b3d234ae265..4754c0546f1b 100644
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

