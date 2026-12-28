Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425014;
	b=gtyVIkuZV93r0GYPAh5sQDqSffyuYZ97qLaV7wjebl12JH1B4LM+XhrtqTj19sDujjrz
	 kKipDDAWdm8ZL0egdgK8+BJ7WTU0QnpgF096jd0GFPtX6VqF8Z5gZoyodghClsDrhQrCx
	 8cWfNxqnypEJ3xxa9fpyW+Nn8q14goxKLPpxlcp8/3FQ5TWJLvmBrSyzDdF6Gzc+01glO
	 lwOxJxBM4M7gXARtgWGh6o689R0R1NZ1SNWld/j21N2MP1SB7cixWnAjABXAgEEqDFNtW
	 tSzpNF393ey9xE/H4efXNSVEUoms4EqCLJvA3lRmCbAOB2965VoSlFqi91g2V+eQjiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425014;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5tLXicASp0cjmWXo1eKRUvgSGxwl7Vpm3gHdExz8wKE=;
	b=vkbrBATicboL10vCzr2k3QXwYVmoYvT6k2rxz+z+XmYVm7kQ0pLlI3kMcULI3AJRvEno
	 /NjcXKQvl0607HBGup0/OfQ2VezJ/e17M2nH+LsGOP1ASNwV/fxLJSZT0/kBZoUvl4RwH
	 n7OwFk8iFI8ZrMIK83rTSE596C6B/36uCjYhRIohW+EN7f3vpFhcg00hoyhnMFDY4iyMk
	 i9wIFN6nfw141WvSUjv4MQDuH6I0SS1Rr8svGluF/2pNBL3tVDIfoncHqFerzv+6dfM3k
	 PVAwl7SsuHiA0P11/lanHthc3KaT/jx1BOdOEfyeQWIvaPuEaKkQWdI3WCyCNgAmVEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MwrKnB51;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D29606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 02:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MwrKnB51
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798425014; x=1829961014;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=5tLXicASp0cjmWXo1eKRUvgSGxwl7Vpm3gHdExz8wKE=;
  b=MwrKnB51hK5FvRPIlGFiUHKESqgic+a6Qao0XnS6wnHxqW6jJzw8BmKl
   k+ypd9VK/QQwpWqNBcxMpnNgrUz1iYo4pz67PV9E/IQLpM9e4vUS5j3hH
   1FJcu/8VNxcgOvfyKCZf37WNi81oqm4IXC6pfKXUL/29oBirJztVgDgLX
   5nlGjhxaRvQsD7V0HJmika4uya5JGFBeL31Cs+/TBXZugXZRZzKYgkMoX
   ZDpwnhdTTjfOcsb1UaPxkL56BA7/QZUe8yzJ3nPGXlAXaTQzSvQkIUSII
   4xWH+iv1yb58CEBvyjeTjvOlIJFKLRljw+9g+jq6bMtHqOjI3VqVloB0q
   g==;
X-CSE-ConnectionGUID: KStobFfISMyasn4qEMA5Kw==
X-CSE-MsgGUID: 9GBj/u/MQtyqR7pgZacz9w==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7253082"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7253082"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 18:30:14 -0800
X-CSE-ConnectionGUID: ANNOPCUvTleESdkPJWuHYA==
X-CSE-MsgGUID: 3AJMrpUwRq2+NB1nkykV3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="20215538"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa002.jf.intel.com with ESMTP; 27 Dec 2026 18:30:11 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: [PATCH 1/1] iommu/vt-d: Clear stale PMU overflow status on unregister
Date: Mon, 28 Dec 2026 10:17:01 +0800
Message-ID: <20261228021701.3458149-1-baolu.lu@linux.intel.com>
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

iommu_pmu_unregister() frees the overflow interrupt before
perf_pmu_unregister() stops the active events, so a counter can still
overflow after the interrupt has been torn down. This sets bits in the
Performance Monitoring Overflow Status Register (PERFOVFSTS_REG) and the
Pending Interrupt Status (PIS) bit in the Performance Monitoring
Interrupt Status Register (PERFINTRSTS_REG).

Both are Write-1-to-Clear, and nothing clears them once the interrupt is
gone, so the status stays latched in hardware. If a PMU is registered
on the same IOMMU later, for example when the same DMAR unit is hot-added
again after being hot-removed, the stale status raises an interrupt as
soon as the new handler is installed. The handler finds no event
assigned to the counter and warns.

Freeing the interrupt first is intentional: it mirrors the registration
order and keeps the handler from racing with the event teardown in
perf_pmu_unregister(). Instead, clear PERFOVFSTS_REG and PIS once
perf_pmu_unregister() has stopped all events, so that no new overflow
can be latched afterwards.

Fixes: 4a0d4265659b ("iommu/vt-d: Add IOMMU perfmon overflow handler support")
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/perfmon.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iommu/intel/perfmon.c b/drivers/iommu/intel/perfmon.c
index 949780e7218a..2698499de22e 100644
--- a/drivers/iommu/intel/perfmon.c
+++ b/drivers/iommu/intel/perfmon.c
@@ -792,4 +792,8 @@ void iommu_pmu_unregister(struct intel_iommu *iommu)
 
 	iommu_pmu_unset_interrupt(iommu);
 	perf_pmu_unregister(&iommu_pmu->pmu);
+
+	/* Drop overflows latched after the IRQ was freed. */
+	writeq(readq(iommu_pmu->overflow), iommu_pmu->overflow);
+	writel(DMA_PERFINTRSTS_PIS, iommu->reg + DMAR_PERFINTRSTS_REG);
 }
-- 
2.53.0

