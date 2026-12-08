Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722577;
	b=Nprvo+32BUfNzVtmrk7DKVCSGt7KtOwriqynIIE/5LOMGz5Fgj/C5gIIQYOoPD0Z7UeC
	 stSG9mrN4pzTP8vIJCw6t314N82lAWCRjdX0WK8j7XFJ0VIjbRJzkfe2WfXXmWS8Ep5K+
	 zGbVwJYd2us0e7xteva6aalKOXAhdfF1LpXcS8MqxaRIGCiVexsEYAC+b9AKNuyY6igHi
	 gtHRxd9sH7ZMgpT0P7sitg7MYJwBZCSrQJgm+hzr/3Lio1iYq5NIRR459cYF0pN9+Ru5J
	 DHGGjxPqXYuzhelZ11RThNyJfpoSiASYlt4yoGkWtzEFpxwwXHuzx++fQk3ktTl5SBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722577;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dPTRTvwwbtLmPpIL7iVD/22wRUVRGMh1/WRjDEJ0VwU=;
	b=WdheTAUvOtiwG6owf0N5hh/vdBHUJG5fBcUlXRG6gNsW5y5LBEvu0VRypTRGDTatYG2W
	 f25VsTF5eIzBiv9SxzLcYJxPBBDRuktEI4gt6+eauHyeL17JbbunembT+MdoZWhbbu/uR
	 jdg4a1EY7GTAFjuRYWVaNBHhjfJX3LRdqlEpJtGLMu65J4YId2lx77TEhtpbxW7qb8WJ0
	 LzMznfHje00D/jNrfF549AX2/MrdAS3sTnqWiJfs8XUcUqLtPx/t6T2MZMNvy3twQDzTo
	 IY+Yyr1gfc0eS/48bemWOvp1vyLEv6IjvpW9K37WB9mDCHLxS4cysStmNPFuCG+sYHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=U+prsuuD;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5163606A334
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 09:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5163606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=U+prsuuD
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796722569; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=dPTRTvwwbtLmPpIL7iVD/22wRUVRGMh1/WRjDEJ0VwU=;
	b=U+prsuuDZOhFCDmlJ400FU4W8uEc3j3uDzQRcTSRXztk4ErPyPu3EM6k6gQ/Xoz5DGZCL13faas2nCCFDmgSXMhiRjqbLrOWG4MUVIvcYU+1+q7rH3ni5EPINoXwto0oY2rpIQaGKu2UznuLySTWoX3yWjmYhLj2A4maUb7T4M4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R391e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=kanie@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XGi27DD_1796722568;
Received: from localhost(mailfrom:kanie@linux.alibaba.com fp:SMTPD_---0XGi27DD_1796722568 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 17:36:08 +0800
From: Guixin Liu <kanie@linux.alibaba.com>
To: Joerg Roedel <joro@8bytes.org>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev
Subject: [PATCH 0/2] iommu/amd: Fix the level-1 table leak and the page accounting of GCR3 tables
Date: Tue,  8 Dec 2026 17:36:01 +0800
Message-ID: <20261208093603.488200-1-kanie@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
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

The GCR3 table of a device that supports more than 2^18 PASIDs has three
levels, and the lower two are allocated on demand. Tearing such a table
down goes wrong in two places. The level-1 tables are never freed, so
each detach leaks 4 KiB for every level-1 table that had been allocated.
The lower levels are also allocated with get_zeroed_page() and freed with
iommu_free_pages(), which drops them from nr_iommu_pages although they
were never added to it.

The first patch moves the allocation to iommu_alloc_pages_sz(). The
second frees the level-1 tables with iommu_free_pages().

Note for stable: the two patches have to be backported together. Patch 2
depends on the allocation change of patch 1. On its own, on a tree where
the lower levels are still allocated with get_zeroed_page(), it makes
iommu_free_pages() subtract the level-1 tables from nr_iommu_pages
although nothing added them. The Fixes: tag of patch 2 is much older than
that of patch 1, so the stable scripts may pick patch 2 alone for kernels
that never get patch 1. Please take both or neither.

Guixin Liu (2):
  iommu/amd: Account the lower-level GCR3 table pages in nr_iommu_pages
  iommu/amd: Free the level-1 tables when freeing a GCR3 table

 drivers/iommu/amd/iommu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

-- 
2.43.7

