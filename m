Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626067;
	b=m0AHfYqX1qJ9nIkFFi7WeiJuze3Q2BUjXZ7BZAECPgKER00KFhkBA4gFHJkuICmJY7Js
	 ne42ggix0wjzai0yEoundS30GudqAZ1Ohgt1VNOlpsgXZGHZeysuVqe6vrqflJ3N8CyvY
	 9N4pEC0gXq1/umJp7LhFh1RaoJxPDBM83tZVW/HeY63QkbqqmS3jcdmylyqVZoJ5aZJyc
	 Y4eudzRdqiWU37JSPEULyFEFoLHOBr7nnWcPFTGxnMb06B06oz+bBRlDb7D/9RIvAAgS/
	 L62We3rKjE+uY9ExjszyjNNC7avyNF6k4XyF+N2YCvZabFDqAPmRG5IN1fP28w7HUsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626067;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hSoc1kdcWiiBf95VawMHweAeeb90aukfddpPDIBVUsU=;
	b=ap6VDC2ltK8BkxQfwc3ChLJ2355wJYeEuRbKeKZRHqHWT2FL2f3Cn3jlo7KsK+TB2VI7
	 PiMyd8m43Z22NcoT8wpTtq/0psglZQ84iAimFNmpnxCMjKixHpx1HFo2+XEB/C8MtHIaB
	 ohZbgSJHFgOn5MQiTR31s3zb+NIRrpfGuLB318tDIYqIPY8lZ/03EZtI+QsSBJq3kz14O
	 ZiytFalvJAlMfM4sMsK03Gu38m072Xkknw2Pec57tIJCuAZHVe6YqqZ50IrkRHxwNiCPR
	 rrnCOBhb3kHmt6+OSdYGDcbOxQ3/lnoiSk44VVzWVJG6/bMkMNu4cZDnexDrC5FHxXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lVB82cNd;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D1C606A31F
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 06:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lVB82cNd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626067; x=1828162067;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hSoc1kdcWiiBf95VawMHweAeeb90aukfddpPDIBVUsU=;
  b=lVB82cNdD4jsnMUHzsSMvqNW8cgNs4N66s/Z6ASBW+5sxrLTieRoTghn
   u9xKtRGQmum1M4vhNMK8wfAEPWYuSB7LKQd4L4Yb4TgwAwLhceDzsjP18
   boJAeCAAR1yk9F6TOUibiJSFzqzfK0soXBJ6zkt6CaBeb8GX82l0ImnDN
   bEWG8Lkkv/mpTV2jO+zZfwboFHFGpdLb2Vylu0+AbummUh7aXGk1WIv0X
   xdm2/DWo3qJEIoUDir9mndXoSPb5hToKzFJ3x+gcwPYWDOTE3b7emLQpy
   c0pX52he/aXQed98s6gqtAh/U4upllSqWhIaXybVOJhnU1Eqg5jgdP0QC
   A==;
X-CSE-ConnectionGUID: mefhl3AjSkuKvZAvvHV92A==
X-CSE-MsgGUID: Nlxq2rhnSVGaD1ooU9zeng==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5415296"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5415296"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:47:45 -0800
X-CSE-ConnectionGUID: wam489SeSY2+JTOxTgnZ5Q==
X-CSE-MsgGUID: +cWpAdOGQAyhA88ULIldDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14641721"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 22:47:44 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Elkin Cruz <elkin@google.com>,
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7/7] iommu/vt-d: Initialize prq_complete before requesting PRQ IRQ
Date: Mon,  7 Dec 2026 14:34:18 +0800
Message-ID: <20261207063418.2193300-8-baolu.lu@linux.intel.com>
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

From: Elkin Cruz <elkin@google.com>

In intel_iommu_enable_prq(), request_threaded_irq() is called before
init_completion(&iommu->prq_complete). The interrupt thread
prq_event_thread() invokes complete(&iommu->prq_complete) upon receiving
events. If an interrupt fires immediately upon registration or after
enabling PRQ in DMAR_PQA_REG, the thread can access an uninitialized
completion structure.

Move init_completion(&iommu->prq_complete) before requesting the IRQ.

Fixes: 66ac4db36f4c ("iommu/vt-d: Add page request draining support")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/prq.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/intel/prq.c b/drivers/iommu/intel/prq.c
index dddd3b51b657..7bf22ce7978d 100644
--- a/drivers/iommu/intel/prq.c
+++ b/drivers/iommu/intel/prq.c
@@ -318,6 +318,8 @@ int intel_iommu_enable_prq(struct intel_iommu *iommu)
 
 	snprintf(iommu->prq_name, sizeof(iommu->prq_name), "dmar%d-prq", iommu->seq_id);
 
+	init_completion(&iommu->prq_complete);
+
 	ret = request_threaded_irq(irq, NULL, prq_event_thread, IRQF_ONESHOT,
 				   iommu->prq_name, iommu);
 	if (ret) {
@@ -329,8 +331,6 @@ int intel_iommu_enable_prq(struct intel_iommu *iommu)
 	writeq(0ULL, iommu->reg + DMAR_PQT_REG);
 	writeq(virt_to_phys(iommu->prq) | PRQ_ORDER, iommu->reg + DMAR_PQA_REG);
 
-	init_completion(&iommu->prq_complete);
-
 	return 0;
 
 free_iopfq:
-- 
2.53.0

