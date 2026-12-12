Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048797;
	b=fhi5HozHG0326o4m+PKS0En31sTRY2HimOUvvD6NLP3laK/SvrHmUW9odxU11/o7EB7F
	 VkNGcoEUUlsiClIW3/a4OHErBi8E1tsBIttD7DAbA2X5RQ3eoeX2PSw2hczqRmtOmy7sx
	 u3dOg+ierfEPD80joDqF3XxMOZJKO0kcPovkpB3OZf6KzpCo46Nj48QjMNdZ1+P13NRxe
	 G0DmyY8c0oIH7mwnt4yHoUML50p9CiM4LH7m+gI80+BD/2A04fe/ah8q9bz+yLwslCIWj
	 t0dtrJphr2Ce6dWytAM7xozX+v4F6n+JUqna4fh2NIh2iCyuBItH9iTPjc/zrZDkQZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048797;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=et56OaOwiHIodnZfUaaL+Oz4sm8dr9DTW0S0eXZU7Bo=;
	b=rk1TCs1AvZ0xH8WcQZj6AwUOP8wACS4qQUBXL/eESarwpQjitBQp6a2B5UyR3PYfj3Xu
	 FS+7ghR4Fjy0NfwJFTqCgFNL32ASimJxi2gcHFAzK9CvcXqHCLvUCVb4FBv/UYaGXJbaO
	 Gy6tHxZV5n1LCTCyk6d6h5ca60gsVVnwWgt4PjeFc7cZDMxV1z9PByxubLTsgLljQXoBB
	 pP4kN6KTLpEB+wbyeKFlxw0j76sYMjb7DWQetKWuQxzdqkJbbqBJ+UBlf284OwVhYzVhb
	 S6t1dgnoFMOqCcMWKrw1CniJltWco1ArlUPP1bA4GV988t9l11UDQlRP0RySE5OgnVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kOpVmnS9;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F159606A327;
	Sat, 12 Dec 2026 04:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F159606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kOpVmnS9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797048796; x=1828584796;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=et56OaOwiHIodnZfUaaL+Oz4sm8dr9DTW0S0eXZU7Bo=;
  b=kOpVmnS9YjU4oIWT7MywAzw4lk+vQ6yWj5mXW0ly6XCKLNskq0wGtPPu
   vLg5x+7See7MLWN8sEGQUId1R5F5gvTSNsQxnb896P4ybb9GIGd7ulUNP
   GqjUqqWTMytScLuNwSGceXe2xeH/S6G/w65MtLNIW4A8T7GQt/Nkxgt4p
   LIaSqG5M6r3GZatGbjPMmKf20qviaWGkMRRKU9XTh6NmJaf6t8bx7fC7w
   uEyHbhx07JANspulfMeDdrSfDLffViPCfm/+z9PlNeJ3kIXrqrGS+JaPx
   Npp9Ur/5itsR9j0pOq52qLS+WmwsCYKWrKQnsJpq5F/wyWs0yYVHxT/Os
   A==;
X-CSE-ConnectionGUID: Qsgcmg3LQDSK5Y/FSrvxcA==
X-CSE-MsgGUID: yUvKMWg1Q6C3eGCVk+DXyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6053139"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6053139"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:13:15 -0800
X-CSE-ConnectionGUID: VEBv8T7OR1O8UBvwbYdQVA==
X-CSE-MsgGUID: t7lMXh0bRvi1dAUdeuSxrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16164226"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 20:13:09 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: iommu@lists.linux.dev,
	x86@kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	yilun.xu@linux.intel.com,
	xiaoyao.li@intel.com,
	Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: [PATCH v4 2/6] iommu/vt-d: Block GCMD and ECMD writes while acquired for TDX mode
Date: Sat, 12 Dec 2026 11:59:36 +0800
Message-ID: <20261212035940.504658-3-baolu.lu@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212035940.504658-1-baolu.lu@linux.intel.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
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

Once an IOMMU is in TDX mode, hardware ignores host writes to GCMD and
ECMD, so waiting for command completion would hang. Block GCMD and ECMD
writes while an IOMMU is acquired for TDX mode.

Use register_lock to serialize GCMD/ECMD writes with tdx_acquired state
changes, blocking GCMD writes whenever tdx_acquired is set:

- Write-buffer flushing is the only GCMD write on the runtime DMA map
  path, and only old hardware needs it. Reject acquisition in
  dmar_tdx_acquire() when write-buffer flushing is needed instead of
  checking on the runtime map path.

- intel_iommu_shutdown() is an exception: normal shutdown and kexec exit
  TDX mode earlier via syscore_shutdown() and TDX shutdown, so clear
  tdx_acquired there to let translation shut down.

- TDX disables S3 after syscore suspend runs, so iommu_suspend() can
  still be reached; return -EBUSY early if any IOMMU is acquired so
  syscore_suspend() aborts before touching hardware.

- Other GCMD writes only occur during init or hotplug, neither of which
  can run while an IOMMU is acquired. Guard those paths with
  WARN_ON_ONCE().

The IOMMU PMU is the only ECMD user and issues enhanced commands from
perf callbacks that cannot fail. Simply rejecting ECMD calls once TDX
mode is active could leave active events stuck or unstoppable. Instead,
dmar_tdx_acquire() unregisters and frees the PMU before
TDH.IOMMU.SETUP (detaching any live events), and ecmd_submit_sync()
guards against unexpected calls with WARN_ON_ONCE() and -EBUSY.

Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/iommu.h         |  3 +++
 drivers/iommu/intel/dmar.c          | 29 +++++++++++++++++++++---
 drivers/iommu/intel/iommu.c         | 34 ++++++++++++++++++++++++++---
 drivers/iommu/intel/irq_remapping.c | 10 +++++++++
 4 files changed, 70 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/intel/iommu.h b/drivers/iommu/intel/iommu.h
index d9aed1b1d67f..9fbb4bd60dee 100644
--- a/drivers/iommu/intel/iommu.h
+++ b/drivers/iommu/intel/iommu.h
@@ -1354,6 +1354,9 @@ static inline bool intel_domain_is_ss_paging(struct dmar_domain *domain)
 }
 
 extern int intel_iommu_sm;
+extern int rwbf_quirk;
+
+#define rwbf_required(iommu)	(rwbf_quirk || cap_rwbf((iommu)->cap))
 int iommu_calculate_agaw(struct intel_iommu *iommu);
 int iommu_calculate_max_sagaw(struct intel_iommu *iommu);
 int ecmd_submit_sync(struct intel_iommu *iommu, u8 ecmd, u64 oa, u64 ob);
diff --git a/drivers/iommu/intel/dmar.c b/drivers/iommu/intel/dmar.c
index 2b6d5fe9dee1..9be3596d4c11 100644
--- a/drivers/iommu/intel/dmar.c
+++ b/drivers/iommu/intel/dmar.c
@@ -1737,6 +1737,9 @@ void dmar_disable_qi(struct intel_iommu *iommu)
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flags);
 
+	if (WARN_ON_ONCE(iommu->tdx_acquired))
+		goto end;
+
 	sts =  readl(iommu->reg + DMAR_GSTS_REG);
 	if (!(sts & DMA_GSTS_QIES))
 		goto end;
@@ -1768,9 +1771,6 @@ static void __dmar_enable_qi(struct intel_iommu *iommu)
 	struct q_inval *qi = iommu->qi;
 	u64 val = virt_to_phys(qi->desc);
 
-	qi->free_head = qi->free_tail = 0;
-	qi->free_cnt = QI_LENGTH;
-
 	/*
 	 * Set DW=1 and QS=1 in IQA_REG when Scalable Mode capability
 	 * is present.
@@ -1780,6 +1780,13 @@ static void __dmar_enable_qi(struct intel_iommu *iommu)
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flags);
 
+	if (WARN_ON_ONCE(iommu->tdx_acquired))
+		goto out;
+
+	qi->free_head = 0;
+	qi->free_tail = 0;
+	qi->free_cnt = QI_LENGTH;
+
 	/* write zero to the tail reg */
 	writel(0, iommu->reg + DMAR_IQT_REG);
 
@@ -1791,6 +1798,7 @@ static void __dmar_enable_qi(struct intel_iommu *iommu)
 	/* Make sure hardware complete it */
 	IOMMU_WAIT_OP(iommu, DMAR_GSTS_REG, readl, (sts & DMA_GSTS_QIES), sts);
 
+out:
 	raw_spin_unlock_irqrestore(&iommu->register_lock, flags);
 }
 
@@ -2627,10 +2635,21 @@ int dmar_tdx_acquire(const struct dmar_tdx_params *params)
 	if (!(iommu->gcmd & DMA_GCMD_TE) || !iommu->qi || !sm_supported(iommu))
 		return -EINVAL;
 
+	/* WBF is incompatible with TDX mode; only old hardware needs it. */
+	if (rwbf_required(iommu))
+		return -EOPNOTSUPP;
+
 	ret = dmar_tdx_reserve_did(iommu);
 	if (ret)
 		return ret;
 
+	/*
+	 * Perf issues enhanced commands from callbacks that can't fail, and
+	 * TDX mode blocks them.
+	 */
+	iommu_pmu_unregister(iommu);
+	free_iommu_pmu(iommu);
+
 	dmar_tdx_set_acquired(iommu, true);
 
 	return 0;
@@ -2655,5 +2674,9 @@ void dmar_tdx_release(const struct dmar_tdx_params *params)
 
 	dmar_tdx_set_acquired(iommu, false);
 	dmar_tdx_unreserve_did(iommu);
+
+	/* Restore the PMU removed by dmar_tdx_acquire(). */
+	if (!alloc_iommu_pmu(iommu))
+		iommu_pmu_register(iommu);
 }
 EXPORT_SYMBOL_FOR_MODULES(dmar_tdx_release, "tdx-host");
diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index e921d5670af3..07e446e91c95 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -46,9 +46,7 @@
 static void __init check_tylersburg_isoch(void);
 static int intel_iommu_set_dirty_tracking(struct iommu_domain *domain,
 					  bool enable);
-static int rwbf_quirk;
-
-#define rwbf_required(iommu)	(rwbf_quirk || cap_rwbf((iommu)->cap))
+int rwbf_quirk;
 
 /*
  * Skip forcing iommu on and avoid tboot-related kernel panics during
@@ -699,6 +697,10 @@ static void iommu_set_root_entry(struct intel_iommu *iommu)
 		addr |= DMA_RTADDR_SMT;
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flag);
+	if (WARN_ON_ONCE(iommu->tdx_acquired)) {
+		raw_spin_unlock_irqrestore(&iommu->register_lock, flag);
+		return;
+	}
 	writeq(addr, iommu->reg + DMAR_RTADDR_REG);
 
 	writel(iommu->gcmd | DMA_GCMD_SRTP, iommu->reg + DMAR_GCMD_REG);
@@ -731,12 +733,15 @@ void iommu_flush_write_buffer(struct intel_iommu *iommu)
 		return;
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flag);
+	if (WARN_ON_ONCE(iommu->tdx_acquired))
+		goto out;
 	writel(iommu->gcmd | DMA_GCMD_WBF, iommu->reg + DMAR_GCMD_REG);
 
 	/* Make sure hardware complete it */
 	IOMMU_WAIT_OP(iommu, DMAR_GSTS_REG,
 		      readl, (!(val & DMA_GSTS_WBFS)), val);
 
+out:
 	raw_spin_unlock_irqrestore(&iommu->register_lock, flag);
 }
 
@@ -956,6 +961,8 @@ static void iommu_enable_translation(struct intel_iommu *iommu)
 	unsigned long flags;
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flags);
+	if (WARN_ON_ONCE(iommu->tdx_acquired))
+		goto out;
 	iommu->gcmd |= DMA_GCMD_TE;
 	writel(iommu->gcmd, iommu->reg + DMAR_GCMD_REG);
 
@@ -963,6 +970,7 @@ static void iommu_enable_translation(struct intel_iommu *iommu)
 	IOMMU_WAIT_OP(iommu, DMAR_GSTS_REG,
 		      readl, (sts & DMA_GSTS_TES), sts);
 
+out:
 	raw_spin_unlock_irqrestore(&iommu->register_lock, flags);
 }
 
@@ -976,6 +984,8 @@ static void iommu_disable_translation(struct intel_iommu *iommu)
 		return;
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flag);
+	if (WARN_ON_ONCE(iommu->tdx_acquired))
+		goto out;
 	iommu->gcmd &= ~DMA_GCMD_TE;
 	writel(iommu->gcmd, iommu->reg + DMAR_GCMD_REG);
 
@@ -983,6 +993,7 @@ static void iommu_disable_translation(struct intel_iommu *iommu)
 	IOMMU_WAIT_OP(iommu, DMAR_GSTS_REG,
 		      readl, (!(sts & DMA_GSTS_TES)), sts);
 
+out:
 	raw_spin_unlock_irqrestore(&iommu->register_lock, flag);
 }
 
@@ -1966,6 +1977,11 @@ static int iommu_suspend(void *data)
 	struct intel_iommu *iommu = NULL;
 	unsigned long flag;
 
+	/* Acquired IOMMUs are in TDX mode, and TDX fails S3 anyway. */
+	for_each_active_iommu(iommu, drhd)
+		if (iommu->tdx_acquired)
+			return -EBUSY;
+
 	iommu_flush_all();
 
 	for_each_active_iommu(iommu, drhd) {
@@ -2513,6 +2529,12 @@ void intel_iommu_shutdown(void)
 		/* Disable PMRs explicitly here. */
 		iommu_disable_protect_mem_regions(iommu);
 
+		/*
+		 * Only reached via machine_shutdown(), after syscore_shutdown()
+		 * ran TDH.SYS.DISABLE and took the IOMMU out of TDX mode.
+		 */
+		iommu->tdx_acquired = false;
+
 		/* Make sure the IOMMUs are switched off */
 		iommu_disable_translation(iommu);
 	}
@@ -4337,6 +4359,12 @@ int ecmd_submit_sync(struct intel_iommu *iommu, u8 ecmd, u64 oa, u64 ob)
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flags);
 
+	/* Perf, the only caller, is removed before an IOMMU enters TDX mode. */
+	if (WARN_ON_ONCE(iommu->tdx_acquired)) {
+		ret = -EBUSY;
+		goto err;
+	}
+
 	res = readq(iommu->reg + DMAR_ECRSP_REG);
 	if (res & DMA_ECMD_ECRSP_IP) {
 		ret = -EBUSY;
diff --git a/drivers/iommu/intel/irq_remapping.c b/drivers/iommu/intel/irq_remapping.c
index 25c26f706984..0d3895ad79d2 100644
--- a/drivers/iommu/intel/irq_remapping.c
+++ b/drivers/iommu/intel/irq_remapping.c
@@ -464,6 +464,10 @@ static void iommu_set_irq_remapping(struct intel_iommu *iommu, int mode)
 	addr = virt_to_phys((void *)iommu->ir_table->base);
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flags);
+	if (WARN_ON_ONCE(iommu->tdx_acquired)) {
+		raw_spin_unlock_irqrestore(&iommu->register_lock, flags);
+		return;
+	}
 
 	writeq((addr) | IR_X2APIC_MODE(mode) | INTR_REMAP_TABLE_REG_SIZE,
 	       iommu->reg + DMAR_IRTA_REG);
@@ -489,6 +493,8 @@ static void iommu_enable_irq_remapping(struct intel_iommu *iommu)
 	u32 sts;
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flags);
+	if (WARN_ON_ONCE(iommu->tdx_acquired))
+		goto out;
 
 	/* Enable interrupt-remapping */
 	iommu->gcmd |= DMA_GCMD_IRE;
@@ -514,6 +520,7 @@ static void iommu_enable_irq_remapping(struct intel_iommu *iommu)
 			"Compatibility-format IRQs enabled despite intr remapping;\n"
 			"you are vulnerable to IRQ injection.\n");
 
+out:
 	raw_spin_unlock_irqrestore(&iommu->register_lock, flags);
 }
 
@@ -658,6 +665,9 @@ static void iommu_disable_irq_remapping(struct intel_iommu *iommu)
 
 	raw_spin_lock_irqsave(&iommu->register_lock, flags);
 
+	if (WARN_ON_ONCE(iommu->tdx_acquired))
+		goto end;
+
 	sts = readl(iommu->reg + DMAR_GSTS_REG);
 	if (!(sts & DMA_GSTS_IRES))
 		goto end;
-- 
2.53.0

