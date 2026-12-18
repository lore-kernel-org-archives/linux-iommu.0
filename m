Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630426;
	b=cp4i2merb7tN+v8RkdHwhuWVlWYZrJUFmRQyeksq5TTUOpK05kYUoka8tqYWfdiEfGJU
	 ThXNxnnbNBT+P9a6DDLIA8orlyZYXlej0P7HzuTqirqYhzsXPsXvKxls4JB4IyLUPJvlS
	 e1DA8KRX+Gi5BjpqbF5JdEoj3GEHfyFuheEej2SU62s8XaPaRbFCEz3qJM04rY0FigMRY
	 4yHcI5G3DbWkHLh0n0uTgTeSnsaY+RE+rwL2DL0W/N6KJD3i2Qy9eg/R2qHGVpZa2GLzg
	 RGnY4tYvOTzDCjoGMMeRCyFU1YgOdet0hJ/PhgzXjCTg8uQIduB06UW5lAC+1n3RhSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630426;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/erlNZ5XRb9/xiLEsGOFyCopORfSTQI7I16p/CDkB6Y=;
	b=GZ4D37p6NLknlIK+mYPhuotWLuKbzT72/oU8jw9cMzC13egdEyFfqWTdvIhr6hRCSt4k
	 L9i1FuRZOoldVfIYMDYI2dUBADGSxk9A4HM/OeXXi6OWQNhFcQTHsvKGtoB4lI3qXre2t
	 bFrwedpQtCc4BeTmmCD7qXJPgjTyruhfWlbtkrLqylwBZoubeoc4H4hoj960VREu76C95
	 LKxxXM/LxXPGLOIyoaFUIGUNKXZrG+FroknVGDJyB53LRrTX/nngzbNhU9Lv9kgkhXiM1
	 V/5tDB2Fvnl9xi/iuNuqY4w8EqSWc3S3MvuO/xK1HrVUYldsXj5XKa7jQTuJwAS5q4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f6JZ3SDA;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1943606A338
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 21:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1943606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f6JZ3SDA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797630425; x=1829166425;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/erlNZ5XRb9/xiLEsGOFyCopORfSTQI7I16p/CDkB6Y=;
  b=f6JZ3SDA/oeh9lzKNfjTFBBZyzBThwbMl+P17NXu8RDRH1IeOBKQ+OZh
   vHFtmBd+rG2U8DpX5aw7c8rCCssFoChLiOxESikj9hEPhuRmPhhc+ys2n
   ZwFZH8eZrIAC5S7oJTA+XkDVx7vdFwjEleK6XmZSjxeNNEoriL+mUxNxL
   1nUN2sXlz8/V3I687PfoZVikDaRoNS+C3twrFQD6ewvYom5e2nY87DnkX
   Ngd0yzoq/6Gpk8YU4a4rDhuBFP5sinDFjQMC4zsFjJ2XnjQK3jSy9buY4
   LLPb5NyPfMhmrvzfvcbqQDgprrYN3pfO897NsD8beocX2S0yLiyn8xNDq
   Q==;
X-CSE-ConnectionGUID: zq8gehTmSXy3eTtW5FhDbg==
X-CSE-MsgGUID: quivGRzURXia7ctL5vUHOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6670376"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6670376"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:04 -0800
X-CSE-ConnectionGUID: Yvv7tohTQjm1aWoKgCzKEg==
X-CSE-MsgGUID: 5AVTe/qOT9SD9gKX/jYa8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18029606"
Received: from unknown (HELO DUT4463ARLHx.fm.intel.com) ([10.105.10.112])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:47:04 -0800
From: Stuart Summers <stuart.summers@intel.com>
To: 
Cc: intel-xe@lists.freedesktop.org,
	linux-pci@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	alan.previn.teres.alexis@intel.com,
	fei.yang@intel.com,
	anoop.c.vijay@intel.com,
	riana.tauro@intel.com,
	matthew.d.roper@intel.com,
	matthew.brost@intel.com,
	leonro@nvidia.com,
	logang@deltatee.com,
	jgg@ziepe.ca,
	lukas@wunner.de,
	m.szyprowski@samsung.com,
	robin.murphy@arm.com,
	Stuart Summers <stuart.summers@intel.com>
Subject: [PATCH 2/4] drm/xe: Clear xe_tt->sg when unmapping a dma-buf in xe_bo_move_dmabuf()
Date: Fri, 18 Dec 2026 21:47:03 +0000
Message-ID: <20261218214701.316110-8-stuart.summers@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218214701.316110-6-stuart.summers@intel.com>
References: <20261218214701.316110-6-stuart.summers@intel.com>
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

xe_bo_move_dmabuf() unmaps the old attachment and clears ttm_bo->sg but
leaves xe_tt->sg pointing at the freed table. If the following map fails,
xe_bo_sg() returns the stale pointer and xe_bo_dma_unmap_pinned(), seeing
ttm_bo->sg NULL, unmaps and frees it again.

Clear both together, as the other dma-buf unmap paths already do.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Stuart Summers <stuart.summers@intel.com>
---
 drivers/gpu/drm/xe/xe_bo.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
index c89b39b503fe..6ce04e409298 100644
--- a/drivers/gpu/drm/xe/xe_bo.c
+++ b/drivers/gpu/drm/xe/xe_bo.c
@@ -874,6 +874,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 				      false, MAX_SCHEDULE_TIMEOUT);
 		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
 		ttm_bo->sg = NULL;
+		xe_tt->sg = NULL;
 	}
 
 	if (new_res->mem_type == XE_PL_SYSTEM)
@@ -882,6 +883,7 @@ static int xe_bo_move_dmabuf(struct ttm_buffer_object *ttm_bo,
 	if (ttm_bo->sg) {
 		dma_buf_unmap_sgt(attach, ttm_bo->sg, DMA_BIDIRECTIONAL);
 		ttm_bo->sg = NULL;
+		xe_tt->sg = NULL;
 	}
 
 	sg = dma_buf_map_sgt(attach, DMA_BIDIRECTIONAL);
-- 
2.43.0

