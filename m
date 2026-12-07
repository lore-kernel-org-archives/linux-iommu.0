Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626064;
	b=AI7T36vKWm25D9e+loTpxxS67tc/iq2MMD15XL90I53LiWz/JrHVfh8SUeNNwNu2A9Vf
	 5zMofakmB8SiA4/Nl/9rakCWUHB+Os7z4xv/wB/QEMry7xGDOpeKQ4Ed5072kNBKBJAOk
	 iNMJGDg0X9yNE/oBbR3hQs3rBqXYbxcdYmldRuHC7AkPGl5IceMxmt+YtRKet4PsBMja/
	 egBOOo1J2Sa62CTKHj3O+bTz/DxWedeVD1XhVaMnprf8S/FRhDYgD/HGLxM3frEUO7ew2
	 9OeRLCwzI4ZwE72HdnijZlKkdkKV+3JneFtfLspAv87Dc1G58CeIow3v/0NO+Wl23zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626064;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QN/UrLuJP3iXDB573GWhWxUJ8v/vgc5FBYWIMjWsq1Q=;
	b=CY/B5NKWkIz0tpg+zhaldVZ2ymvtudp/VDt4b/y160WG3Xyafc7PSC4aD2DuYvD/MdNW
	 LZO4KBc/oO6TTblsOsJf0z21qlry4ML4hWDcMVB5xgHs/E3n+IHX142QBv77bkp1yoAoI
	 IhS2T8e/IU88p4nbZQ5mLx13TYN9AuLoToNxDAlVgd/SiquvdL+/Zd0EqQit7zjkDZ9SC
	 BWOw/mGbuisDzeARgKkF4L0zEMg/KjYhgpA4pVsk+2IvsAgis7shb7CKkM23kPdcB34QL
	 Mw2cCuIiK4tZZd+93QWxUu5DU+fb02HSu3rqJpHHJ3b3K854HpB68DJmamB+I29/FFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IuJam9pY;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA6E606A69B
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 06:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AA6E606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IuJam9pY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626064; x=1828162064;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QN/UrLuJP3iXDB573GWhWxUJ8v/vgc5FBYWIMjWsq1Q=;
  b=IuJam9pY/uturaoix23KYwYHuGxY1Ktda3jp4Urc8ROKQd+qF0tgrJl6
   VniwyI+ncSYOOntP32rd7/kuJCvqbI+uf8CKCgCfRJen6ZKRHnhMqgAtT
   BPSiRIyTbiJtyCOfdCoySuL5IgeYXl/qw219+pTYl6yq60JvB/2Fl58Mm
   /1i+scs3RAP2mI61hRQDC8dRW/FVwDh3Z+ZZrBsgRIDUCi4fHu/2ux9sb
   2mAAcYddanByG8OK00fCCNDi3zebt3e4fgy7y9QWuW2BgdyKSGKe3F0iD
   DnWQUIY3n3dPQ1m3hWNiC+1JVGFWvY4f2UWpmFODRQxoa6Q4TBJlvICpA
   Q==;
X-CSE-ConnectionGUID: ZnL+j71bQZSOIoMA0iZh9Q==
X-CSE-MsgGUID: Ggoji2ZPSKaYohAyLyopyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5415277"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5415277"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:47:44 -0800
X-CSE-ConnectionGUID: EAKZbqhcQnCsg+3I3NObnw==
X-CSE-MsgGUID: 1d/c3IXQTcejnFzuv4ng+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14641711"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 22:47:43 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Elkin Cruz <elkin@google.com>,
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/7] iommu/vt-d: Block translation before removing IOPF in blocking attach
Date: Mon,  7 Dec 2026 14:34:17 +0800
Message-ID: <20261207063418.2193300-7-baolu.lu@linux.intel.com>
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

blocking_domain_attach_dev() drops the old domain's IOPF reference before
it calls device_block_translation(). When that is the last reference,
intel_iommu_disable_iopf() calls iopf_queue_remove_device() while the RID
still translates through the old domain and its page requests are still
being reported. This is wrong in two ways:

 - iopf_queue_remove_device() requires that no iommu_report_device_fault()
   is still running for the device. A report can have linked its group
   into the pending list without having called the iopf_handler yet;
   iopf_queue_remove_device() then responds to and frees that group, and
   the reporter hands the freed group to the handler.

 - With iopf_refcount already zero, the drain in
   device_block_translation() -> intel_pasid_tear_down_entry() ->
   intel_iommu_drain_pasid_prq() returns early, so the PRQ for the RID is
   never drained on this path at all.

The removal was placed first by commit 17fce9d2336d ("iommu/vt-d: Put
iopf enablement in domain attach path") because the old domain was then
taken from info->domain, which device_block_translation() clears.
Commit 91b55eb171cb ("iommu/vt-d: Use old domain parameter when attaching
the blocking domain") switched to the @old parameter, so the order can now
be swapped. Backports need that commit as well.

Fixes: 17fce9d2336d ("iommu/vt-d: Put iopf enablement in domain attach path")
Cc: stable@vger.kernel.org
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/iommu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 2a6f932f7f98..1a44c438603c 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -2897,8 +2897,8 @@ static int blocking_domain_attach_dev(struct iommu_domain *domain,
 				      struct device *dev,
 				      struct iommu_domain *old)
 {
-	iopf_for_domain_remove(old, dev);
 	device_block_translation(dev);
+	iopf_for_domain_remove(old, dev);
 	return 0;
 }
 
-- 
2.53.0

