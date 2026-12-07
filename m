Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626063;
	b=qI6PcHSb/3qM5eW/GjuIADer+XWMiZX65MqtL7bl35w24rfxwPhTdIFSBWcKb9Jjfjj8
	 OgsNZi8nci3yxXnTGzAL9x5AF7mjNMH6vf4j1/SSfqRnq9eQAwx/ojhAnZ/tiUf3fDRtt
	 eWlnxxsuqAws9s/lqnXF4AdihcRDCy1PpKdBxLJccmJfOFaRZ7o3/QKiLuf69j2MVI20H
	 huynAFnEgJTeKajPAyfCeM/FKj13r7cxXdr6WThrMCwYxAeOQ6fCoNTjou1YII7U8wOv7
	 K10M9UwzFXyMbd52NnE6uxTsSEaDKf4HmMHETJ7WX2rTj4/NB9tgXK3J4glH+HpHqJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626063;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BEWhK4W+9SLmzBDCkPXwyPqzwVyGOvdRt1yZwVRwgPc=;
	b=OqzfppH88LxzWRPXb50c26FiRp0PCN2k0D2fxENBdHhcnFzrxi2L2xlfO2gKJQkIE4U4
	 Gb/sh06FxNEJ0DuCkMkm29iJ4Gyp9VmdoGKVWYpJqDM5BhDpQl3OSShITdojKCQk+pDf3
	 lcEOJUF0VDU+ibE9agb+l2CcTSJepHOiZU3PdnO7V5r3pgO1VXVZglFP3HjkeeDBtBCcu
	 b5Oj7hBO9p0zCwJccokLccFRBqZehOjR5bJBil2XUTKtT4fEQ1DOUe6303fABFVU6WNSG
	 uX4e8jCGJU+yh+AJ4KPTrmp55LSZiyuhoo8CD1/iQbFyQPKPjDwv+v/0zOc+k5C2XfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hMoyNDeJ;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88690606A695
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 06:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88690606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hMoyNDeJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626062; x=1828162062;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=BEWhK4W+9SLmzBDCkPXwyPqzwVyGOvdRt1yZwVRwgPc=;
  b=hMoyNDeJA4KfZq+tRIJ9IRrR/Z4f62jFZvx3ubjdNPTdiZIoDbtnD3zA
   lDYyiElXpDxwQGpdR//s/TgB/UwC0AHDU6UjmsiEzBMocEgQpXl9GhISk
   cDg6+EpnJKNoEJ0BqDrfkRTax1FW/xKz0B8QXsX16I4QZfwmX9lCxOUou
   gDq1DWkcziJXn+e8N7gKk/05vEpei+Y8XLnynFUM2NYbK7bZ6Juzcr2GV
   m8/HzQxjA4/B7plS+mYIhO1e8up66zXSMt585PeO4xS7ONkACxd/SzDS5
   ky1qh+sVNnJeVSuyYH12O6uy8tJlWWLFxKX2kO/5hciR2gMfRtt+FOZnR
   Q==;
X-CSE-ConnectionGUID: P3Lv4x3rS0y73i2QiaHMHw==
X-CSE-MsgGUID: WgeahznzRkSd2p9DiScvEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5415262"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5415262"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:47:42 -0800
X-CSE-ConnectionGUID: cV9dgZFsS4iirp2Aq7Z9SA==
X-CSE-MsgGUID: jmiQcV2cQYWCrSNpshkSKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14641694"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 22:47:41 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Elkin Cruz <elkin@google.com>,
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/7] iommu/vt-d: Avoid relying on pci_ats_supported() for rbtree removal
Date: Mon,  7 Dec 2026 14:34:16 +0800
Message-ID: <20261207063418.2193300-6-baolu.lu@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
References: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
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

Commit 89436f4f5412 ("iommu/vt-d: Fix WARN_ON in iommu probe path") made
the device rbtree insertion in intel_iommu_probe_device() conditional on
pci_ats_supported(). To match, intel_iommu_release_device() only removes
the device from the rbtree if pci_ats_supported() is still true.

That relies on pci_ats_supported() returning the same result at release
as it did at probe. If it changes in between, the rbtree can retain an
entry after its device_domain_info has been freed, resulting in a
use-after-free during a later lookup.

Checking RB_EMPTY_NODE() to track rbtree membership is common in the
iommu subsystem. Since device_rbtree_remove() safely handles an empty
node, call it unconditionally in the release path. This makes removal
depend on the device's actual rbtree membership.

Fixes: 89436f4f5412 ("iommu/vt-d: Fix WARN_ON in iommu probe path")
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
---
 drivers/iommu/intel/iommu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 02d2c97da86b..2a6f932f7f98 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -3393,6 +3393,7 @@ static struct iommu_device *intel_iommu_probe_device(struct device *dev)
 
 	info->dev = dev;
 	info->iommu = iommu;
+	/* An empty node marks the device as not in the rbtree. */
 	RB_CLEAR_NODE(&info->node);
 	if (dev_is_pci(dev)) {
 		if (ecap_dev_iotlb_support(iommu->ecap) &&
@@ -3508,8 +3509,7 @@ static void intel_iommu_release_device(struct device *dev)
 	}
 
 	mutex_lock(&iommu->iopf_lock);
-	if (dev_is_pci(dev) && pci_ats_supported(to_pci_dev(dev)))
-		device_rbtree_remove(info);
+	device_rbtree_remove(info);
 	mutex_unlock(&iommu->iopf_lock);
 
 	if (sm_supported(iommu) && !dev_is_real_dma_subdevice(dev) &&
-- 
2.53.0

