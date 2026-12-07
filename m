Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626057;
	b=wE+Ysa/xx/wGVPIXGMiKDoaSUfYlGsg2y8DIxrfqpGCdOKWG6mWV1RR+HNg+4PczuZFJ
	 /cxGVjShj0nOHvN9ObrcxJ8R4287MnHhPTLEwK584+KF21qI4h2yDaVhv1tKUMDiJEjjl
	 qifUOZeiKJ76K+X1r2k1WpfKkGMHIGB6evRkKaGh19XFARE9ltTomruN9SHFQNsD3zzrZ
	 WBQ2/KwPNMeq6gQlUu7wat2QoyM0I043LQ/DiW3c9CeiP9GgE8T5CaWMuqZO5moBB9Fvx
	 l2G5P4osi2mdGI0LRWRv8Ib73zsKNGYBowvIKXNr2T4XcwA8iB0vCjxSlgkSDYGtQsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626057;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EW+FY+4Lo5iLxYLBjZpIi4AqCUQdAe+/51yitd1lDhg=;
	b=y9uqQSDyK3JlSj1htuVNbIccj3eQXyIhlFk2Seq96P87b73eL+zN+/SS77meUIXSfp3K
	 2YeQ5CBF8KxTzV74q5I2SMVRrWMtL9VV0adlQZDkkMUmIGF9jecMM7N0Bzs8gYLQvxyiI
	 +rRjik0vbQeLb0JdnfHdHdubKhlp9ENz/a/rUOU4cFqAmnOiE9bJ2qrIdOKZ86iFT2kQ5
	 4elEMYcJllLBMNHLrX2w2+73qDnHSss0iM+l1pZT9WKOqfkUW5Zmv8B3SlnqcJlTUmAAt
	 7qlOBaAwLUtczqYCBCuPQzdZQcNqz4VuE6uM5qST9pNv/V/90HMerJpoHwjMlMfWIfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ool+Esp+;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63048606A334
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 06:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63048606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ool+Esp+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626057; x=1828162057;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=EW+FY+4Lo5iLxYLBjZpIi4AqCUQdAe+/51yitd1lDhg=;
  b=Ool+Esp+LG16PfThV3R5oAJvGyMDviz8oMD7DU0WroJWHLoqhRL4/rNp
   fd2dCX1RgpMj56xs6kqoHUfxVHkxKrrN+811MUuFvVLakN7DAeqMSqkjk
   rwbmQuSHeX/0shwhDfbLoxSCUPSyjJDG5k3XN951vH+4fPWtB5h6eqhji
   sYkn+uXnxw/yNQFD5gX/FbH0dOsBDW827YmFuRuZp3JBcqrjyDpAduwYT
   grVtxz4qztuVMxMLUwEIGrn03WGtfOfxHV3iCrFyT7IImMmw9J9aPdo3s
   FdM2imYTkBhKAS+iLnzZfyJPX7tnPk8hNXCCRu/Y3Ne5z9EqYXdxiwgd9
   Q==;
X-CSE-ConnectionGUID: Ksc37fW9TaSdSQAAn+bBqQ==
X-CSE-MsgGUID: hxmzPkVBQ7W4bN9YlxsZrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5415214"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5415214"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:47:37 -0800
X-CSE-ConnectionGUID: iFvvX9a+Q+uHDaloVZIapg==
X-CSE-MsgGUID: IhQOiPYvQkqBKpGkJdz/mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14641639"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 22:47:36 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Elkin Cruz <elkin@google.com>,
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/7] iommu/vt-d: Set up scalable mode context entries for DMA aliases
Date: Mon,  7 Dec 2026 14:34:13 +0800
Message-ID: <20261207063418.2193300-3-baolu.lu@linux.intel.com>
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

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

In scalable mode, devices behind a PCIe-to-PCI bridge can't do DMA at
all. Their requests carry the bridge's alias requester ID, and the
context entry for that ID is never written, so every request faults:

  DMAR: [DMA Read NO_PASID] Request device [0000:02:00.0]
    fault addr 0xfffff000 [fault reason 0x02]
    Present bit in context entry is clear

pci_pasid_table_setup() and pci_pasid_table_teardown() only act when
they are called for the device itself. pci_for_each_dma_alias() reports
an alias that comes from an upstream bridge with the bridge as @pdev,
so these aliases are skipped. An identity domain doesn't help either,
as the device still needs the context entry.

Legacy mode is fine, because domain_context_mapping_cb() and
domain_context_clear_one_cb() have no such check, and the same check
was already removed from the pass-through path in commit 64f792981e35
("iommu/vt-d: Remove device comparison in context_setup_pass_through_cb").

Drop it from both callbacks, so the alias context entry points to the
device's PASID table and is cleared again when the device is released.

Fixes: 301f1a80487f ("iommu/vt-d: Setup scalable mode context entry in probe path")
Fixes: 81e921fd3216 ("iommu/vt-d: Fix NULL domain on device release")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/pasid.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/iommu/intel/pasid.c b/drivers/iommu/intel/pasid.c
index e4f24d3f19a6..e72b6e972cfb 100644
--- a/drivers/iommu/intel/pasid.c
+++ b/drivers/iommu/intel/pasid.c
@@ -760,8 +760,7 @@ static int pci_pasid_table_teardown(struct pci_dev *pdev, u16 alias, void *data)
 {
 	struct device *dev = data;
 
-	if (dev == &pdev->dev)
-		device_pasid_table_teardown(dev, PCI_BUS_NUM(alias), alias & 0xff);
+	device_pasid_table_teardown(dev, PCI_BUS_NUM(alias), alias & 0xff);
 
 	return 0;
 }
@@ -897,9 +896,6 @@ static int pci_pasid_table_setup(struct pci_dev *pdev, u16 alias, void *data)
 {
 	struct device *dev = data;
 
-	if (dev != &pdev->dev)
-		return 0;
-
 	return device_pasid_table_setup(dev, PCI_BUS_NUM(alias), alias & 0xff);
 }
 
-- 
2.53.0

