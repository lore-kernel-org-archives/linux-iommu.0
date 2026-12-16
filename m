Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458322;
	b=uibFfpm/R6KXhyd6zfQZ3ZmCLb+Q5AXBoDVJkqGmBdKIHuPHSh7bKXwyQwdevoZH+Eja
	 wtnCne59Gcnciome0B2iuIG2NWyJtKHAUBlaRgCFwxNGSR4m5LZHdsZHhuh3U4Cl/sDgT
	 C8LQMBu/7YAG18nrqf4V5b1ydEoG0O+LGWEe0hvxXQOqCJg8JJ6QDv9OCYeirKDXN2Wud
	 S71RLcbXwuDHaXRuw0cHz4MamoQQu8U/LFoSpFUfCO1qINllcU0LRYZJNqtH+xlJuKWMa
	 DRSVaagvZIaMBODrU+TbUdfQY2kcSGcsQBVpfEJDzCYQHxtgyjMhajxC7JukKbppMMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458322;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
	b=rdJ06oghF1uefeBnyo/16zVtHjeTnG5vFNPEunSc8n26YfmoUsiE2qb4f2NZEVt5JZdA
	 eRkbwcFTgCxir3LA4CStYHuAJBIn21VdGqIlV8khCcVteEqVbCFDRhjzwHkun6ztWlIof
	 WLZQGnjlqJyp8D7v1zOFyE/xYdEuxfDyWhM99Vo9L8vjGb3FAjl46NlmK96QcYmPwah4/
	 3hCC69UoUyPsIZdsGxvt2cEjiOVlJHb+Pu7bzgbQQvLzkHuEhdbM+dlhnBjJctSnM1kpq
	 VH6CMHVzVMTiezNJ49iupCjkSguiyPCPl5Nd6RdsnAvoJThYsPXXaeJHHGcSq/bh5dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CopEZmNC;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6339B606A331
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 21:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6339B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CopEZmNC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797458323; x=1828994323;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2berJ/9eO2GqCUJIbV4kcGb3XtxPVJczLBTqZXatbfo=;
  b=CopEZmNCdj1vuzlM9PLqM+ErfyN8OGR7GHvUYjXcnFiRRB97wt6mj6Uv
   ajk+Bl9P/J9hflZmjGgSKb+RR5qHjf1JId145EbxQPYW+3HRMHviTjqxo
   awISdk2BqeCqhlfJg+MqjfehkXbBFTcr2jXyycDZQ5JI3ye2qguNEzCA5
   GsKnROWuL5lOxbKo91rKfqhLjjqCT4XER9ztlD2SUAS85nbNxms0ywNgn
   YLQTbNOL1pJvuoD+6uPCpNpGH5l6+ab7yfuJg4eFsXCxJoBmGGzVNsLGz
   fj3VLJ/MLpelp6iqCnwwICUpFvKZeWZMnzgSldCejdDqM3wITXBf3h5+4
   Q==;
X-CSE-ConnectionGUID: DJknRZ7rTfWWprcrxANptg==
X-CSE-MsgGUID: OVXHNTxASV2HyxfUNdO7jg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6569630"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6569630"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
X-CSE-ConnectionGUID: x0S5ETvLQrCsoivM41p2+g==
X-CSE-MsgGUID: aiNOP4eFS/ms2OyBjCgW6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17236945"
Received: from dut4463arlhx.fm.intel.com ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:58:40 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com,
	anoop.c.vijay@intel.com,
	riana.tauro@intel.com,
	matthew.d.roper@intel.com,
	matthew.brost@intel.com,
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 1/3] drm/xe: Only set up media interrupts on the primary GT when media exists
Date: Wed, 16 Dec 2026 21:58:38 +0000
Message-ID: <20261216215837.89235-6-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216215837.89235-5-stuart.summers@intel.com>
References: <20261216215837.89235-5-stuart.summers@intel.com>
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

Media can be disabled with configfs which causes the media version
to show 0. This media version is checked when setting up the interrupts
for platforms that integrate the media into the primary GT.

Split the HECI/GSCFI (which sit on the primary GT) out and add an
explicit non-zero media GMDID check here.

Fixes: 3e29c149b3d8 ("drm/xe: Replace xe_gt_irq_postinstall with xe_irq_enable_hwe")
Signed-off-by: Stuart Summers <stuart.summers@intel.com>
Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
---
 drivers/gpu/drm/xe/xe_irq.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
index 187140965e93..5d7c98e2cf7a 100644
--- a/drivers/gpu/drm/xe/xe_irq.c
+++ b/drivers/gpu/drm/xe/xe_irq.c
@@ -211,7 +211,11 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 			xe_mmio_write32(mmio, CCS2_CCS3_INTR_MASK, val);
 	}
 
-	if (xe_gt_is_media_type(gt) || MEDIA_VER(xe) < 13) {
+	/*
+	 * Media engines are on the primary GT before Xe_LPM+.  MEDIA_VER is 0
+	 * when there is no media at all, including when it is disabled.
+	 */
+	if (xe_gt_is_media_type(gt) || (MEDIA_VER(xe) && MEDIA_VER(xe) < 13)) {
 		u32 vcs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_DECODE);
 		u32 vecs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_ENHANCE);
 		u32 other_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_OTHER);
@@ -247,16 +251,7 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 		if (other_fuse_mask) {
 			gsc_mask = common_mask | GSC_ER_COMPLETE;
 			heci_mask = GSC_IRQ_INTF(1);
-		} else if (xe->info.has_heci_gscfi) {
-			gsc_mask = GSC_IRQ_INTF(1);
-		}
-
-		if (gsc_mask) {
-			xe_mmio_write32(mmio, GUNIT_GSC_INTR_ENABLE, gsc_mask | heci_mask);
-			xe_mmio_write32(mmio, GUNIT_GSC_INTR_MASK, ~gsc_mask);
 		}
-		if (heci_mask)
-			xe_mmio_write32(mmio, HECI2_RSVD_INTR_MASK, ~(heci_mask << 16));
 
 		if (xe_pxp_is_supported(xe)) {
 			u32 kcr_mask = KCR_PXP_STATE_TERMINATED_INTERRUPT |
@@ -267,6 +262,17 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
 			xe_mmio_write32(mmio, CRYPTO_RSVD_INTR_MASK, ~(kcr_mask << 16));
 		}
 	}
+
+	/* HECI GSCFI is on the primary GT, even on platforms without media */
+	if (!gsc_mask && xe_gt_is_main_type(gt) && xe->info.has_heci_gscfi)
+		gsc_mask = GSC_IRQ_INTF(1);
+
+	if (gsc_mask) {
+		xe_mmio_write32(mmio, GUNIT_GSC_INTR_ENABLE, gsc_mask | heci_mask);
+		xe_mmio_write32(mmio, GUNIT_GSC_INTR_MASK, ~gsc_mask);
+	}
+	if (heci_mask)
+		xe_mmio_write32(mmio, HECI2_RSVD_INTR_MASK, ~(heci_mask << 16));
 }
 
 static u32
-- 
2.43.0

