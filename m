Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313779;
	b=Vxp8l6uZVpZ2c8xORU8VngIuSbGtUCbUYQ9pfDj+EoWG2LM5KwEjUWFyLIzphyI2CXuz
	 xMhKBsKX1ZYhamhyyhSngN/7GiYz1ST9QbWu7oWdRKdeLHMuJTFSg/q/Q2VLB3SnyQB42
	 ZSGM7J1OQi6WXqw1D/jBjSq0rNI7hDyGtRl9BtuaZkXWdA7jU5mRQcPsin4E64svWjyDH
	 MnAeTmyFz8Qlmc8Eg9DRyGwoufrUfz2nKABSCXzWnQ9r7yL3abuvvJVwX4dS0g6mkZM53
	 8BYThjK5pKiYzBEqGMQmrDBBFjGbalNcFZWZdsAl14D3VScIeFmwjeLKK8Zzy3Si2ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DizuDRffC0nLVylGSHyU+1DZ7D6X0wn/78kMBLbVZMI=;
	b=5EVKU81Yd14QNJGhInIavmGrMcZM2qm76tZapjoaJt2NW9mktowNKbCpDKU/bWTgRuw5
	 DC/roSz/cZAYgcozk0oFNoKy1XKhLk9+OZxOaXWfYX5lQqKQ+73ZKnxVoWWsVwiEHMN2G
	 uWwiIsdA7c0TLz23UaHSs4q3f5wFSGJ4qQVx3uPno4u1JMeItTLd6/zUXyVEl2oKmDq2a
	 Tstd7cq4I4uXP+VdClEv/9KoY5d7SDd31JJh30jJ6QEGuhD1ko9050/1my5WSXZlwc8u0
	 0pL9IY9OVN3B8g+6KnCFNBwQdAsef/ESxqqW6c3s7DMM+bm6nX2cz8ZHfjeTApUFoYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="SI4EGm/h";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622DA606A329
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 05:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622DA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SI4EGm/h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797313778; x=1828849778;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=DizuDRffC0nLVylGSHyU+1DZ7D6X0wn/78kMBLbVZMI=;
  b=SI4EGm/hluNQYe36AuoAga1znHR27wHEn/F/oXT0iBB3hrEO3m7FSyiI
   nONpYjJTVzMvUipcktjU7MiD6LWiB8x0AP5MttZ96iSONQgHtiDwyN+Oj
   1Ysu7HFsLiXbLSZRzX1Lst5ZGgAGS56pIMLwQW0ng0tUqaz4nDP11kEQT
   7S33nXYo6WCjERJIHaSHPsO9woqqTVoDbP4T5NQbGZ/0TEWjhid5IlHsB
   n2IYdlRYz1Arpr2oUiQKKho2pJY0JFo53pkdDDBWVzXSfvSh5naHiQkCI
   5FX3dphwA5Cm0Jj6m/t3OqfQCz3lQaKTYlPtkR0k+wpST2HISldJYww2Z
   g==;
X-CSE-ConnectionGUID: oLFvtysIQO2jwXM1pZw1GQ==
X-CSE-MsgGUID: lT1mNvG3QKuaDaTEO/x6vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6353742"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6353742"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 21:49:37 -0800
X-CSE-ConnectionGUID: 5muH8MLzQjGUGTSw6lQ/Gw==
X-CSE-MsgGUID: uHchPUUxQiSUp1ZaO5qMLA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16966068"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by fmviesa005.fm.intel.com with ESMTP; 14 Dec 2026 21:49:36 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: iommu@lists.linux.dev
Cc: Kevin Tian <kevin.tian@intel.com>,
	Peter Nouza <pe3cek@gmail.com>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-kernel@vger.kernel.org,
	Lu Baolu <baolu.lu@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/1] iommu/vt-d: Share RMRRs among functions of a root-bus PCI device
Date: Tue, 15 Dec 2026 13:36:23 +0800
Message-ID: <20261215053623.1221286-1-baolu.lu@linux.intel.com>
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
Suggested-by: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/iommu.c | 33 ++++++++++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 5a2e705a2f2e..058f2108688d 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -409,6 +409,29 @@ is_downstream_to_pci_bridge(struct device *dev, struct device *bridge)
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
@@ -3533,17 +3556,21 @@ static void intel_iommu_get_resv_regions(struct device *device,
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

