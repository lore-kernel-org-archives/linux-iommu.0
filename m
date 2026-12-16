Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408522;
	b=JQfLASWvLK8G89SOHkSnYbVW7m9oQnIAO3rwzVdmF+Sd+gXgJFK1q6OSCsEAYzy0/Oaa
	 6+jmy1oUFqy4+yUwKy9hSAqTCZOVnPRDVQKoi0zQYQXzO6B3ZHC00GQVjt6VEH7TB+83y
	 EXD+A28agUuatxg2X2Lbb/k8RuLtIQ2iNhAW+MGyWycHBf9NO7pnoMyvQVhiycs2F1XQR
	 0xk5vk0VUjJ+pdMrlUsWb8ZgYouoXyq/8imEZSbIOy/cW+VtMcYkG4sxFm951pPz1CL6x
	 qTvccsRw/XmQBpoZnaHke7mjF5EeT/CQ//00x+v/3WMtKDYA3JuZt0pJpHrVEB/I+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=N55cR16dm8kailfZXltn3MQ4q2O5fP/xhgpMAszk+Bo=;
	b=bzZD3WsthBv5JlAhFIWaH/Cg3gq6xHncsDTlv6eV/3R/pZ/CnUnoIqDLIrmrSjmDClQv
	 3YMEukjBRxBaQHI5z/2yZ4DSpVQEW3JfmRo1/2kw8qwhPgBJV4lrKGUD1yCHMBGMOhJlj
	 Dz0wkiNMxS5ZDLc+V9Xwl/GaCNISGCdUuOy0aVYZmiCMamdEQFZuKNUfpavd2/v6l1Sxw
	 kcuUADdBa0qetQZNETM+eHFhwTF/MTTm8v8mAThpFCZBipDD0gfYUUdV0zZ+YbDMPztIV
	 gWjC1vRRpBMwsXkUtRb8Ss88zEPbtJzdAEjUfaFbMM7cDlg148X9QN+waq6+iXdOmew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gEt2G8SG;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E5B606A31D
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 08:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gEt2G8SG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797408521; x=1828944521;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=N55cR16dm8kailfZXltn3MQ4q2O5fP/xhgpMAszk+Bo=;
  b=gEt2G8SGxZ6ZSIRyzWT7lrIN+qvdNEW+OH37KWVSB9FgCcVv4ieWKf5m
   aVWnw0NpYND+9W0IoIawkNrmRIeMACRIkwU1+NyUd2veSnTT+tajSsLdS
   74UvK95g5i6IB/WBtbi5SW0B09JOiyTJ7HHkqLrv0TqtOKovb/YDfS28R
   NB4O77lxfGGXN1pWGo7g7VcP/c9l2cb2rmzGcptHfpmGR5ursVK9iOXk/
   G2x9QQdgOFKC31OSXY5Q6fkOTP4fn+WURjp0BU6qi2AnPUl1xaXmmO805
   cVRfEyxEaRIOBtL4H2SPl6ag6Ur5AUzFaECX+NbplozzdfLfS506/FDS6
   A==;
X-CSE-ConnectionGUID: 6PWg+xcfTKujrSsdTKc1qg==
X-CSE-MsgGUID: +j0ani1bSmmwDFM/F+HbGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6440707"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6440707"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:08:37 -0800
X-CSE-ConnectionGUID: AFqprb/VRe69URzH7pNsKA==
X-CSE-MsgGUID: cs0093LnTNC58UO0sZz/tA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17178646"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa003.jf.intel.com with ESMTP; 16 Dec 2026 00:08:35 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Peter Nouza <pe3cek@gmail.com>,
	Tobias Laas <tobias.laas@posteo.de>,
	Laurence Oberman <loberman@redhat.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] iommu/vt-d: Disable superpages on Haswell when integrated graphics is enabled
Date: Wed, 16 Dec 2026 15:55:21 +0800
Message-ID: <20261216075524.2117895-2-baolu.lu@linux.intel.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tobias Laas <tobias.laas@posteo.de>

Intel Haswell client processors have two DMAR units, one for the
integrated graphics (dmar0) and one for all other devices (dmar1). While
the latter supports superpages, they must be disabled when the integrated
graphics is enabled to avoid DMAR faults. According to section 3.1 of
volume 1 of the Intel Haswell client datasheets (328897-010, 328901-006
and 329001-007), the BIOS is required to disable superpages in this case,
but unfortunately some implementations fail to do so.

This can result in DMAR faults such as:
DMAR: DRHD: handling fault status reg 3
DMAR: [DMA: Write NO_PASID] Request device [0000:00:1f.2] fault addr
0xff400000 [fault reason 0x0c] non-zero reserved fields in PTE

Before v6.13-rc1, the superpage level used was the smallest common
denominator across all DMAR units. Since the Haswell graphics DMAR unit
reports SLLPS = 0, superpages were not used when the integrated graphics
was enabled. In this case, the BIOS exposes two DMAR units; it only
exposes one DMAR unit when integrated graphics is disabled.

Commit c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
changed this by determining the supported superpage level independently
for each DMAR unit. So the non-graphics DMAR unit can now use superpage
mappings even though the graphics DMAR unit does not support them,
resulting in the faults described above.

Various non-graphics devices can trigger these when intel_iommu=on,
including an NVIDIA GeForce GTX 970 passed through to a QEMU/KVM guest,
an AMD Radeon RX 5500 XT, and the Intel AHCI controller (device 1f.2).

The issue is more easily triggered with commit 9b8b84879d4a ("block:
Increase BLK_DEF_MAX_SECTORS_CAP") 6.17-rc1, which increased the default
max_sectors limit from 2560 to 8192. Since a superpage mapping can be used
for I/O requests when max_sectors >= 4089, this change uncovers the problem
on my system: the kernel fails to mount the rootfs (XFS) on a SATA SSD
connected to the Intel AHCI controller due to DMAR faults.

The issue can also be reproduced with the following commands:
echo 4096 > /sys/block/sda/queue/max_sectors_kb # Only needed before
                                                # v6.17-rc1
echo 64 > /proc/sys/vm/nr_hugepages
fio --name=sp --filename=/dev/sda --direct=1 --readonly \
    --rw=read --bs=2M --iomem=mmaphuge --iodepth=8 --ioengine=libaio \
    --runtime=30 --time_based

Since booting with intel_iommu=on,sp_off avoids the problem, disable
superpages early during boot with a PCI class fixup when a Haswell
integrated graphics device is present (using INTEL_HSW_IDS from
include/drm/intel/pciids.h ).

The issue appears to be limited to Haswell client processors: earlier
Intel Core generations do not support superpages in their IOMMUs, while
both DMAR units support superpages starting with Broadwell.

Tested on an ASRock H97M Pro4 mainboard (BIOS P2.30) with an Intel Core
i5-4590 CPU and a Samsung SSD 860 PRO 1TB (FW: RVM02B6Q).

Fixes: c376a3456d8b ("iommu/vt-d: Remove domain_update_iommu_cap()")
Reported-by: Johnathan Chan <johnathanc@novasilicon.dev>
Closes: https://lore.kernel.org/20260929151832.80069-1-johnathanc@novasilicon.dev
Reported-by: Šimon Pospíchal <70sp@protonmail.com>
Closes: https://lore.kernel.org/56ce85d5-e0b9-407c-9a86-708111a8a509@linux.intel.com
Reported-by: Aigeus <info@aigeus.net>
Closes: https://lore.kernel.org/4jYFZS1pGVz2ScQ9@mailsubfra1001.protonmail.ch
Reported-by: Tobias Laas <tobias.laas@posteo.de>
Closes: https://lore.kernel.org/5ad27a97aafbc08a8702d5b90d09cd59@posteo.de
Reported-by: Łukasz Sobala <lsobala1@gmail.com>
Closes: https://lore.kernel.org/CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Suggested-by: Laurence Oberman <loberman@redhat.com>
Suggested-by: Łukasz Sobala <lsobala1@gmail.com>
Suggested-by: Baolu Lu <baolu.lu@linux.intel.com>
Link: https://askubuntu.com/q/1565093
Link: https://bugzilla.kernel.org/show_bug.cgi?id=220693
Link: https://bugzilla.kernel.org/show_bug.cgi?id=221545
Link: https://bugs.debian.org/1112627
Link: https://github.com/omacom/omarchy/issues/12550
Link: https://github.com/omacom/omarchy/issues/14160
Link: https://lore.kernel.org/03b47c34-ba4b-e91a-21a9-086dffdf8dce@yawk.at
Signed-off-by: Tobias Laas <tobias.laas@posteo.de>
Co-developed-by: Johnathan Chan <johnathanc@novasilicon.dev>
Signed-off-by: Johnathan Chan <johnathanc@novasilicon.dev>
Co-developed-by: Šimon Pospíchal <70sp@protonmail.com>
Signed-off-by: Šimon Pospíchal <70sp@protonmail.com>
Reviewed-by: Laurence Oberman <loberman@redhat.com>
Tested-by: Łukasz Sobala <lsobala1@gmail.com>
Tested-by: Johnathan Chan <johnathanc@novasilicon.dev>
Cc: stable@vger.kernel.org
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/iommu.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 1a44c438603c..46c468254756 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -23,6 +23,7 @@
 #include <linux/syscore_ops.h>
 #include <linux/tboot.h>
 #include <uapi/linux/iommufd.h>
+#include <drm/intel/pciids.h>
 
 #include "iommu.h"
 #include "../dma-iommu.h"
@@ -4153,6 +4154,37 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e30, quirk_iommu_rwbf);
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_rwbf);
 DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_rwbf);
 
+#define INTEL_DEV_ID(_id, ...) (_id)
+static const unsigned short intel_haswell_igfx_dev_ids[] = {
+	INTEL_HSW_IDS(INTEL_DEV_ID)
+};
+
+static void quirk_iommu_no_superpage(struct pci_dev *dev)
+{
+	int i;
+
+	if (!iommu_detected || !intel_iommu_superpage)
+		return;
+	/*
+	 * Haswell requires superpages to be disabled when integrated
+	 * graphics is enabled
+	 */
+	for (i = 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
+		if (dev->device == intel_haswell_igfx_dev_ids[i]) {
+			if (risky_device(dev))
+				return;
+
+			pci_info(dev, "Disabling IOMMU superpages\n");
+			intel_iommu_superpage = 0;
+			break;
+		}
+	}
+}
+
+DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL, PCI_ANY_ID,
+			       PCI_BASE_CLASS_DISPLAY, 16,
+			       quirk_iommu_no_superpage);
+
 #define GGC 0x52
 #define GGC_MEMORY_SIZE_MASK	(0xf << 8)
 #define GGC_MEMORY_SIZE_NONE	(0x0 << 8)
-- 
2.53.0

