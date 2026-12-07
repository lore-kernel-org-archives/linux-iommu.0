Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626056;
	b=qS4IRMg1TeuelVBLEakb0Hz/lCcUh+OgteYP3NexBJTylecyxUKISECRRlW5lLob6R22
	 5Wsj0OMgoueTTR6IlYG5NRnNlgleigLaeLhqiLqh3i+xRiUUVkLNnCqTPZX8a03a+Bobh
	 oCanm50qWJMFMSYSX0/R7ii79WTpESf76la0NkoUnmfv2AVusBlbRiDZQS8kyOuQap74d
	 dIPHMnhHFeQ2CUHU/YjfrPo9xa6PKz5SJ46I0uTw9LOtPY2KHyKNy2aTBjvM1XDHStwu8
	 MnL37H5y/CKlnNC/FYtK5VT+dtIRn/R62qERpyNYLUJSGvEESmywax5/p8SBWsTxJCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626056;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bKUFw6c5iDGRmxtgTETTk/eze6Jw2BvDTcdn9G22ih8=;
	b=325bb2er4v+eXLe7s2ERs6fPR3rNQAqFJqvCaC3NYpa8ONvGtkL0cXxos/SsRgEeYqWk
	 HV9r+UVpaUsXB2zQCil3k9neOzysUtVVW7f94f1/iw1Q86q016/kDoWwvSJ5lVmSoeKiy
	 Z53ppqc6aHfFfwgDN/GuzkJv+GzZzwPH3FJ5J0c5g+8RnoNgZEumGKOhoXBpGuxo4mFXN
	 PKDw5PB5Wa6NhUCe9nGv+Knp/ezH7mmU4EMGFbP37XxPq0xLG/LuB1BgXRrDILJO/RkBi
	 othOumIFEuBG7vbXJFaxI3aEQsXn9+I62aG4sqkcT+l/W6LTuZqUL0SlzeSPP1UCCgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hX+cpQMS;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31DF606A321
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 06:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31DF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hX+cpQMS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626056; x=1828162056;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bKUFw6c5iDGRmxtgTETTk/eze6Jw2BvDTcdn9G22ih8=;
  b=hX+cpQMSi0S7WNyIGKU97n6Y86hJUCVwN6aRgFj5CZA6j2qKOZqb345c
   MH5Bcu3F+p0LR/Jy/7ZdpdtAbhr8MOsmx1dg4QkweGEO8Zdcdsy0oVrcu
   izZBU6BVj0/4B52UYk53hdWNhwFUJl7lOtbyXO6nlU6BiSXUOvGG+YfcH
   JK2hYz7Row/A2aPq/g5RPOrsUdquxTtG5tnPBmSC25hYA62Af8zoQW3Em
   Ga82IIVDSIyg9yhQBJy/huaMK8D4VGhS3tqKvbkF/JncwySG97rP6q0Ui
   ypg90ZkNUdtsNr77WKxtBRuzSpJv+q/++gFkEBVmvFB0ANrFBsuKWbysy
   g==;
X-CSE-ConnectionGUID: 9WmXMB02REi0gO3UgI8tWA==
X-CSE-MsgGUID: jeZD65ANRf6AuZWqpwwZGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5415198"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5415198"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:47:35 -0800
X-CSE-ConnectionGUID: msl8a8PRSIuE3XNSPggCMQ==
X-CSE-MsgGUID: VW4RaDXPSl2pinlDRr3Czw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14641623"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 22:47:34 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Elkin Cruz <elkin@google.com>,
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/7] iommu/vt-d: Release IRQ vector after request failure
Date: Mon,  7 Dec 2026 14:34:12 +0800
Message-ID: <20261207063418.2193300-2-baolu.lu@linux.intel.com>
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

From: Runyu Xiao <runyu.xiao@seu.edu.cn>

When request_irq() fails, iommu->irq remains set, so later teardown
attempts to free an IRQ that was never registered.

Release the reserved vector and clear iommu->irq on the failure path.

The failure path was reproduced with an x86_64 kernel under QEMU using a
q35 machine and an Intel IOMMU with interrupt remapping enabled. A
test-only failure injection makes request_irq() return -EBUSY after
dmar_alloc_hwirq() assigns a vector, then attempts to allocate the same
vector again.

On the unfixed kernel, the failed request leaves iommu->irq set and the
second allocation returns -EEXIST. With this change, iommu->irq is cleared
and the second allocation reuses the vector. The failure is deliberately
injected to exercise this error path and is not expected during normal
QEMU operation.

Fixes: 3460a6d9cef9 ("Intel IOMMU: DMAR fault handling support")
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/dmar.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/intel/dmar.c b/drivers/iommu/intel/dmar.c
index 6377ba97a9ea..12abe7ded4f8 100644
--- a/drivers/iommu/intel/dmar.c
+++ b/drivers/iommu/intel/dmar.c
@@ -2148,8 +2148,12 @@ int dmar_set_interrupt(struct intel_iommu *iommu)
 	}
 
 	ret = request_irq(irq, dmar_fault, IRQF_NO_THREAD, iommu->name, iommu);
-	if (ret)
+	if (ret) {
 		pr_err("Can't request irq\n");
+		dmar_free_hwirq(iommu->irq);
+		iommu->irq = 0;
+	}
+
 	return ret;
 }
 
-- 
2.53.0

