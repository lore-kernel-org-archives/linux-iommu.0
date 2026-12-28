Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424652;
	b=g3OFONuLvF0ObN5kR70Vk4Vio9UQO3SxFkjTzwVBBETYBj4CQNmkHwibWLX8lIpVYCGm
	 JRKR58aRguEKIT3GthDzd59vJFMp0Cn6FlTyYF7umLAKci3WcktG4pxowxg1N/uFmCbC1
	 D5icZyeeAk9BkILmrn9DQGJTL5ie82RptzcUVXiXBGEpL1cPtPhfaw4So6UCU/DCT9Olw
	 53e/EhMuZs5IGKxLjfe8PjANpyHLPM415WpOzOXQJjGGc1li17FRQlB12q6iOxkQl/o+B
	 2od67vf+P7M7Jm5PeJjI3KbKrhMYnJzGQQ8iUHxrx1D1zLgvXs1Qay1OrW8btJaT/yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424652;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sKUZQxZavMd3GCDMo4jiGBNT5G5o7gvyc4a6ldRgyDU=;
	b=BqrrEWTLAGEu0ASrj+Bvqnju2cEZta0X5SZGr5fgx8uZ0hue5DiagwSM20/WoPlrI1VG
	 3yvoUahnH89a47vkSna6So6eH+QM5o12adk1uOlqglb0dp6C0r41auTl5YX8vSp/xagFk
	 /pcNjwbTP/NdiFwFhTQBSsBrBKnVFye8Jzlcpfy74AsPrbl06oA7jga138YfpKNFeimtB
	 nwjw6R7GmkKBIEuCvkuWHknhZYXeDn065wXiQIcCX5yAcSiv4iHiXfaH6jJKfUIVU5PQL
	 hB7QDPU7116e1WNfLUuJ0wz1iWqOL7iuTTdspkneCVv2TPYnu1twnGFpnlXx2KSYLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KPSdrFOi;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE82606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 02:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KPSdrFOi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798424652; x=1829960652;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=sKUZQxZavMd3GCDMo4jiGBNT5G5o7gvyc4a6ldRgyDU=;
  b=KPSdrFOileRRmUqRZJ+MLPjlrTw/l05dt44xRsn6ribBsyfjfsbiTAfz
   YkF8HjHRkVHSmgxUYVjVM9D2/zLdndz4jUCioxgRhYSY4WqLg84X+EaX5
   t7tuaIBmkE3Kepsxq8oMETipqGWuZXQeUnXAwVrJb2ugmrS530XhPwwdN
   K3ZdUY+sbPFQubw6JTUlxYJWGbCwcFy4XGYF1jgnlfsvc3q1hS1HR36Q5
   SjDe1U+cRA8fYhkXyxq9NvCaw+vwf/cQfbDzhWZmV6vlNfA63hbe2U83a
   DFqavHx3Ajn9HUaHBXYt5QFIXeGvFhmCqheGVB6krtc4JeCMGX5di9pxI
   g==;
X-CSE-ConnectionGUID: ktMlgEiuQbCiGvltb7RGHQ==
X-CSE-MsgGUID: Y/iXTgQxRNW17IY6ymaVCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7248607"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7248607"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 18:24:11 -0800
X-CSE-ConnectionGUID: L1fcNUu/TkaWnBml2CMusw==
X-CSE-MsgGUID: IOsnE3igSXeeGM4hN7tbKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20214706"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa002.jf.intel.com with ESMTP; 27 Dec 2026 18:24:09 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Lu Baolu <baolu.lu@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/1] iommu/vt-d: Register syscore ops under CONFIG_PM_SLEEP
Date: Mon, 28 Dec 2026 10:11:00 +0800
Message-ID: <20261228021100.3457923-1-baolu.lu@linux.intel.com>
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

The syscore suspend/resume callbacks, iommu_suspend() and
iommu_resume(), are built and registered only with CONFIG_SUSPEND.
syscore_suspend() and syscore_resume() are built with CONFIG_PM_SLEEP,
which is also enabled by CONFIG_HIBERNATION alone, and are called from
hibernation and kexec jump (CONFIG_KEXEC_JUMP, which depends on
CONFIG_HIBERNATION) as well as suspend-to-RAM.

With CONFIG_SUSPEND=n and CONFIG_HIBERNATION=y, these flows run the
other syscore callbacks but skip the IOMMU ones. Translation is not
quiesced before the transition, and when the image kernel resumes or
the kexec jump returns, its root table, translation enable and fault
event registers are not restored.

Guard the callbacks with CONFIG_PM_SLEEP to match drivers/base/syscore.c,
and correct the stale CONFIG_PM comment on the closing #endif.

Fixes: f59c7b69bcba ("Intel IOMMU Suspend/Resume Support - DMAR")
Cc: stable@vger.kernel.org
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/iommu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index e4bfa1a4ad36..2ba088f878fe 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -1936,7 +1936,7 @@ static void __init init_no_remapping_devices(void)
 	}
 }
 
-#ifdef CONFIG_SUSPEND
+#ifdef CONFIG_PM_SLEEP
 static int init_iommu_hw(void)
 {
 	struct dmar_drhd_unit *drhd;
@@ -2058,7 +2058,7 @@ static void __init init_iommu_pm_ops(void)
 
 #else
 static inline void init_iommu_pm_ops(void) {}
-#endif	/* CONFIG_PM */
+#endif	/* CONFIG_PM_SLEEP */
 
 static int __init rmrr_sanity_check(struct acpi_dmar_reserved_memory *rmrr)
 {
-- 
2.53.0

