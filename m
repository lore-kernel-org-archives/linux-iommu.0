Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644677;
	b=ewn+Oq4wKSIvoQG5dc+QROeQ4Tj2QGGxig2yI2HyZhCcVjE/DObbWj1uszT4/aRypjvn
	 5MaFZF1TF7mLNH7ihOZFg8noaMumewb6tOp2W9O6eNl9t67ePrvxRBIOsy+guEpkjXz0x
	 1JwkcM0pm5INxWqu3ulHBQOw0y/Y4XX4r/1FC6U+G32MTe3ezrjJTggR+Jz45KqURBIku
	 NZBx9/Siznbw/KXDjdyOoxcg7wiPKuSUAW4Mqc8e2MFexjEpAL1bhgvWOWgNSY1LWFQ2V
	 ryGSHF4TJrxzklE0Meqc9xsmJ4zg9EkfsShrppLD6eHaq5VhC49hRrKEEOoEF3/4wsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644677;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bTPR6YzUx/2mAq93WAWre7FPWpKYeLublWXit1+X/uA=;
	b=Bpp7QgVraJaVKsrH0lUFdKZbSf3FvJGNMig/bxCPwxnPM722jXWRvXDKClEbLRbnHVME
	 YL6gwbW88ciQxyhyyU5wKDhBkw2hx2+gUKG/nGzvSX0xUAFJwFWp6q9LIY0xftpNIpJoM
	 OSoGrM5ikQpg1dFYHy8A/V+hPsl6f1pLqKaQV/4/JjhXLQCo0b+Jd+7WKopyr4X3pDPZB
	 L7kabqfQ9ei4+KgUXaywFoT3KMISGUj3ieVUe8K6th2C6lhCUnNjBJ77ye/JhZrt5PkqD
	 oynt+ZBL/qNUyzNNBXvN5hzxQjoXt3ocgGlbjfhCpYqfAEi/XFPzoWoesGXP/USC9EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cPrGAXYL;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CC060A5BFC
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71CC060A5BFC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cPrGAXYL
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644665; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=bTPR6YzUx/2mAq93WAWre7FPWpKYeLublWXit1+X/uA=;
	b=cPrGAXYLXPVH+FrRWlR2c9c67iTYu6muUqIagWDfeJZlp3YZ0xhFGwMUEbUDpx9RS+DBibGSjYKzQZ82/bTDiXmTsH7043v4hLsAIeySCx3ZTyVeIiDTsYkJ90b6W6J3OEudrmoj+uGz1kOruqCa+oLVyufijJlxPGxQgOTz/OA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R331e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpu1e_1796644660;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpu1e_1796644660 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:41 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: adrian.larumbe@collabora.com,
	airlied@gmail.com,
	alex@shazbot.org,
	alikernel-developer@linux.alibaba.com,
	baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com,
	dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org,
	iommu@lists.linux.dev,
	jgg@ziepe.ca,
	joro@8bytes.org,
	kevin.tian@intel.com,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	oliver.yang@linux.alibaba.com,
	robh@kernel.org,
	robin.murphy@arm.com,
	shiyu.zsq@linux.alibaba.com,
	steven.price@arm.com,
	suravee.suthikulpanit@amd.com,
	tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com,
	will@kernel.org,
	xlpang@linux.alibaba.com
Subject: [PATCH v4 09/33] iommu/apple-dart: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:27 +0800
Message-ID: <20261207115651.989223-10-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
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

Migrate Apple DART to implement iova_to_phys_length, passing through
mapped_length from io-pgtable.

Adapt to the new callback signature that takes the range end
@last_iova: the length reported by the io-pgtable layer is measured
from @iova to the end of the entry, clamped to @last_iova, and a
failed translation now returns PHYS_ADDR_MAX instead of 0. Both
@iova and @last_iova are masked to the DART iova space, matching the
existing translation behavior.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/apple-dart.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
index d8302128b465..3d1639e930d2 100644
--- a/drivers/iommu/apple-dart.c
+++ b/drivers/iommu/apple-dart.c
@@ -537,16 +537,30 @@ static int apple_dart_iotlb_sync_map(struct iommu_domain *domain,
 	return 0;
 }
 
-static phys_addr_t apple_dart_iova_to_phys(struct iommu_domain *domain,
-					   dma_addr_t iova)
+static phys_addr_t apple_dart_iova_to_phys_length(struct iommu_domain *domain,
+						   dma_addr_t iova,
+						   dma_addr_t last_iova,
+						   size_t *mapped_length)
 {
 	struct apple_dart_domain *dart_domain = to_dart_domain(domain);
 	struct io_pgtable_ops *ops = dart_domain->pgtbl_ops;
+	dma_addr_t masked_iova, masked_last;
 
 	if (!ops)
-		return 0;
+		return PHYS_ADDR_MAX;
 
-	return ops->iova_to_phys(ops, iova & dart_domain->mask);
+	masked_iova = iova & dart_domain->mask;
+	masked_last = last_iova & dart_domain->mask;
+
+	/*
+	 * Masking may fold the range if @iova and @last_iova fall in different
+	 * apertures; refuse to translate rather than report a bogus length.
+	 */
+	if (masked_last < masked_iova)
+		return PHYS_ADDR_MAX;
+
+	return ops->iova_to_phys_length(ops, masked_iova, masked_last,
+					mapped_length);
 }
 
 static int apple_dart_map_pages(struct iommu_domain *domain, unsigned long iova,
@@ -1074,7 +1088,7 @@ static const struct iommu_ops apple_dart_iommu_ops = {
 		.flush_iotlb_all = apple_dart_flush_iotlb_all,
 		.iotlb_sync	= apple_dart_iotlb_sync,
 		.iotlb_sync_map	= apple_dart_iotlb_sync_map,
-		.iova_to_phys	= apple_dart_iova_to_phys,
+		.iova_to_phys_length = apple_dart_iova_to_phys_length,
 		.free		= apple_dart_domain_free,
 	}
 };
-- 
2.43.7

