Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408523;
	b=cov0AobEwC+nlPAPY3/h2snyvWc4CcBEna+Ni/NV9yc5a+rVAW9xjOFKrv8Z+KydZw3L
	 0ldYsvqq0xz0cYOWU2fcleyJ2ag+SJo6rzmRzNCQoKMCn/zfCVIiMHRevRdMKVmxpZKH0
	 TpdJS92DuwbpAMgCRd8fUJjnZcTUDtotg2B/SpkOzgkD+2QtpYWHsIYE2A0Zzc3zizqvc
	 XKocUHCczaFjE80sXNIT/lmPcDSQpXwHN1ODpB5o92IDdKbofdIkniuNORJAW3SVnv4v7
	 fxXbzZU86stQg176+6aG34I+/xvl7i739N2NQETSsl9o/FTE2FXXTA+dVp6Hgq3zHWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408523;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F1ww5m58dzAw8AQVqf2FXMhvhE4wO0WziC1vR0nuH+o=;
	b=Z+cYAJ6/qrsggFPQbDgDc2wNzhryEj2Mkk1ClibMMOT9KtRNhgFbvqxRXzkRTaBBmLrT
	 77Saacd603UjXet+yiSVQvAZIe/geFPGN7p1xGBaw7Wh3jSxrlxXrkgXsgX9cFJOumBTx
	 0emioUG3LDo61CoL0vsljV5jeF1yZJtT8Sgb9Efksalk/uX8dvy3l4A5qwf4h+tZLkPcc
	 XWfl1cJdLts/0vaxiauRdQDxL/IX4ZZtNAu+OUz21ITR6HSfuPnd1vRS6lfOiShtnaJlf
	 oaX/8vcL2FsgseagZ+w3qe4YxyXTM4hep5lADb0LBILvjMlBUjqOerv2SX9hBi2BwWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AdWnMxH2;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C55606A329
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 08:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C55606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AdWnMxH2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797408522; x=1828944522;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=F1ww5m58dzAw8AQVqf2FXMhvhE4wO0WziC1vR0nuH+o=;
  b=AdWnMxH2U98JPkcnDN41zu5M9aUQ8KcGImiBn3KIojWqtSNjTwb2TUcA
   jqBv3xo2gtkRE85UVjyBrYTSeySkQ9iVUQCyYQeJQT0SCh2ebXqKJDlXP
   FH2PlrevkpsXG4jfPDhfdPUTqXUhrQ23824Xja0QnGDA4jX8qqAParCHg
   BTyp0+TLynCXozUTsPS5dkGUaNewi04BORV2wTKEj6mChM4cN1gb49oaM
   lWwN+ec7fxUVMjhFEDc0SZS6I5ZFC0fSil81+CRU9LhYz3Y5/eB8Oyh0/
   +zOjxYusmhhFyURFDJyjRTA/T4mLcdRG4978uyVgI1QchpXlm1AbnhhRp
   Q==;
X-CSE-ConnectionGUID: qtF5t0wDS0yW4BzrTaCkyg==
X-CSE-MsgGUID: rRBcKR2gRu+NA1H1div+8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6440718"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6440718"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:08:38 -0800
X-CSE-ConnectionGUID: 2ckIY5B/TIKSvhnlkH18Ew==
X-CSE-MsgGUID: UuY1k94aTMOC8rHzt9GAFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17178649"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa003.jf.intel.com with ESMTP; 16 Dec 2026 00:08:37 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Peter Nouza <pe3cek@gmail.com>,
	Tobias Laas <tobias.laas@posteo.de>,
	Laurence Oberman <loberman@redhat.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] iommu/vt-d: Share RMRRs among functions of a root-bus PCI device
Date: Wed, 16 Dec 2026 15:55:22 +0800
Message-ID: <20261216075524.2117895-3-baolu.lu@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216075524.2117895-1-baolu.lu@linux.intel.com>
References: <20261216075524.2117895-1-baolu.lu@linux.intel.com>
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

On an HP ProLiant MicroServer Gen8, slot 00:1f is a multi-function
device on the root bus with only two functions, both conventional PCI
functions without a PCIe or ACS capability:

  pci 0000:00:1f.0: [8086:1c54] type 00 class 0x060100 conventional PCI endpoint
  pci 0000:00:1f.2: [8086:1c02] type 00 class 0x010601 conventional PCI endpoint
  pci 0000:00:1f.0: Adding to iommu group 10
  pci 0000:00:1f.2: Adding to iommu group 10

The ISA bridge (00:1f.0) and the AHCI controller (00:1f.2) are therefore
not isolated from each other and share IOMMU group 10 and its default
DMA domain. The firmware declares an RMRR (0xf1f7e000-0xf1f94fff) whose
device scope lists only 00:1f.2.

The default DMA domain is initialized by iommu_dma_init_domain() for
the first device of the group, 00:1f.0, and only that device's reserved
regions are carved out of the IOVA space. As a result, the RMRR range
stays allocatable although it is identity mapped in the domain. AHCI
then gets IOVAs inside the RMRR, which shows up as

  DMAR: ERROR: DMA PTE for vPFN 0xf1f80 already set (to f1f80003 not 167119001)

on older kernels, and as failed FPDMA commands with "Emask 0x40
(internal error)" on newer ones, with silent data corruption under
write load in both cases.

intel_iommu_get_resv_regions() already reports RMRRs for every device
downstream of a PCI bridge. Do the same for the functions of a
multi-function device on the root bus that share an IOMMU group, and
hence the default domain, so that whichever function initializes the
domain reserves the RMRR. Compare the IOMMU groups rather than test
ACS as pci_device_group() does, since ACS quirks may sleep and the RMRR
scopes are walked under rcu_read_lock().

This covers devices present at boot, where bus_iommu_probe() adds all
group members before setting up the default domain. Handling
late-joining devices dynamically attaching to an already initialized
domain will be addressed separately in the core.

Fixes: c588072bba6b ("iommu/vt-d: Convert intel iommu driver to the iommu ops")
Cc: stable@vger.kernel.org
Reported-by: Peter Nouza <pe3cek@gmail.com>
Closes: https://lore.kernel.org/r/CAGvcwsDdKSZe0reeuT0eQabaSbM6+KAfwFimxiqhvKrjD2nQeg@mail.gmail.com
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221713
Tested-by: Peter Nouza <pe3cek@gmail.com>
Suggested-by: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/iommu.c | 33 ++++++++++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 46c468254756..86525d0f2052 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -410,6 +410,29 @@ is_downstream_to_pci_bridge(struct device *dev, struct device *bridge)
 	return false;
 }
 
+static bool is_root_bus_func_sibling(struct device *dev, struct device *rmrr_dev)
+{
+	struct pci_dev *pdev, *rmrr_pdev;
+
+	if (!dev_is_pci(dev) || !dev_is_pci(rmrr_dev))
+		return false;
+
+	pdev = to_pci_dev(dev);
+	rmrr_pdev = to_pci_dev(rmrr_dev);
+
+	if (!pci_is_root_bus(pdev->bus) || pdev->bus != rmrr_pdev->bus ||
+	    PCI_SLOT(pdev->devfn) != PCI_SLOT(rmrr_pdev->devfn))
+		return false;
+
+	/*
+	 * Compare groups rather than test ACS, as ACS quirks may sleep under
+	 * rcu_read_lock(). At boot, all group members are probed before the
+	 * default domain is set up.
+	 */
+	return dev->iommu_group &&
+	       dev->iommu_group == READ_ONCE(rmrr_dev->iommu_group);
+}
+
 static bool quirk_ioat_snb_local_iommu(struct pci_dev *pdev)
 {
 	struct dmar_drhd_unit *drhd;
@@ -3534,17 +3557,21 @@ static void intel_iommu_get_resv_regions(struct device *device,
 	for_each_rmrr_units(rmrr) {
 		for_each_active_dev_scope(rmrr->devices, rmrr->devices_cnt,
 					  i, i_dev) {
+			struct device *type_dev = device;
 			struct iommu_resv_region *resv;
 			enum iommu_resv_type type;
 			size_t length;
 
 			if (i_dev != device &&
-			    !is_downstream_to_pci_bridge(device, i_dev))
-				continue;
+			    !is_downstream_to_pci_bridge(device, i_dev)) {
+				if (!is_root_bus_func_sibling(device, i_dev))
+					continue;
+				type_dev = i_dev;
+			}
 
 			length = rmrr->end_address - rmrr->base_address + 1;
 
-			type = device_rmrr_is_relaxable(device) ?
+			type = device_rmrr_is_relaxable(type_dev) ?
 				IOMMU_RESV_DIRECT_RELAXABLE : IOMMU_RESV_DIRECT;
 
 			resv = iommu_alloc_resv_region(rmrr->base_address,
-- 
2.53.0

