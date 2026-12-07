Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644676;
	b=vbbpo6A/Ek447wYGyG0lVsCsu9n7WiFaJn3Oe2CttnnFMvi8FzHYiWifbkZ5fkwkU2+1
	 WtUlGzj1oLzoFOT2aFHjPk9FDlnrVeuuWF5lC/RC5foZ4miZZASWpItc0+mxi75MlbcXL
	 Y1gQdY+KMBDcUTcx6pUjvXyqLukRR/aUXeCbxZ2aRps8/JOZL43aAG4MMOKwbLwTeWTNX
	 WWjnATsf6ANrDMGBznJr1Ro3yzmsw13F0dpbyPKuUpjfBZU5wqh9YvF48bAvYM/n4G+wY
	 504siGpEJdvVJzbmsCselJfWoZ5AcsTvd8sOAu1HaYqUwi63FJphpxOOU7+3wTdVmxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644676;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rjl2UTK4FuKW0nZBUWy5/TGszGflIeJKREh4WAiATZY=;
	b=fOUIezI043MVTlzLJD2+iONs5AB4m4xoblInE9c2Vu8RW5Sw4pflFglXrb8e2fm+CtEq
	 5GkX6qkG50sYjgkSSL8z+xtfZYcpAkHfK1P1ARKlVjQd4O2bTLqsISf/Sj/MlpP6zdAd5
	 nwUo3Z7s4CDkSXrd+PHLj/fRBvP3Yb5omGhMxAjRDJL4iE0QLZBxBYTSPO8JlrC301Pbp
	 5yispSFtcC33a5uRqTo5CnSlxBWRYy0lqQzq7gYVcjDedhD9MkmeKvmoI8T2m/jtBI44l
	 0TqtR2oFSPT9o0C6U2tzHG+FQyff3cgASbgndPAsvzm4xtPsj6aJnp7GGuSgdCI9nnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=s3malXPE;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D63606A69C
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D63606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=s3malXPE
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644672; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=rjl2UTK4FuKW0nZBUWy5/TGszGflIeJKREh4WAiATZY=;
	b=s3malXPEbXBzOFSyGYaKBU5dTmUnVCcaQ21KbbcG2x1KCEYIyjIpK+9s+T3mdA73CqGTjBttZaWxTW0Pmoo5FcFTqYumZYFZkm9eNze32OzuxZVnCTIN82e8BGnPIAENeSXsK0Rb4hAEwufsn69AqZ5YdC+3ScGinBfctf11pfs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuBi_1796644669;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuBi_1796644669 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:50 +0800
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
Subject: [PATCH v4 18/33] iommu/s390: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:36 +0800
Message-ID: <20261207115651.989223-19-guanghuifeng@linux.alibaba.com>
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

Implement iova_to_phys_length for s390 IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.

The reported length is measured from @iova to the end of the page,
clamped to @last_iova, and a failed translation returns
PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/s390-iommu.c | 31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/iommu/s390-iommu.c b/drivers/iommu/s390-iommu.c
index a280ad4f63b7..2cc41e1faa0a 100644
--- a/drivers/iommu/s390-iommu.c
+++ b/drivers/iommu/s390-iommu.c
@@ -986,22 +986,24 @@ static unsigned long *get_rto_from_iova(struct s390_domain *domain,
 	}
 }
 
-static phys_addr_t s390_iommu_iova_to_phys(struct iommu_domain *domain,
-					   dma_addr_t iova)
+static phys_addr_t s390_iommu_iova_to_phys_length(struct iommu_domain *domain,
+						  dma_addr_t iova,
+						  dma_addr_t last_iova,
+						  size_t *mapped_length)
 {
 	struct s390_domain *s390_domain = to_s390_domain(domain);
 	unsigned long *rto, *sto, *pto;
 	unsigned long ste, pte, rte;
 	unsigned int rtx, sx, px;
-	phys_addr_t phys = 0;
+	phys_addr_t phys = PHYS_ADDR_MAX;
 
 	if (iova < domain->geometry.aperture_start ||
 	    iova > domain->geometry.aperture_end)
-		return 0;
+		return PHYS_ADDR_MAX;
 
 	rto = get_rto_from_iova(s390_domain, iova);
 	if (!rto)
-		return 0;
+		return PHYS_ADDR_MAX;
 
 	rtx = calc_rtx(iova);
 	sx = calc_sx(iova);
@@ -1014,8 +1016,21 @@ static phys_addr_t s390_iommu_iova_to_phys(struct iommu_domain *domain,
 		if (reg_entry_isvalid(ste)) {
 			pto = get_st_pto(ste);
 			pte = READ_ONCE(pto[px]);
-			if (pt_entry_isvalid(pte))
-				phys = pte & ZPCI_PTE_ADDR_MASK;
+			if (pt_entry_isvalid(pte)) {
+				phys = (pte & ZPCI_PTE_ADDR_MASK) |
+				       (iova & ~ZPCI_PTE_ADDR_MASK);
+
+				/*
+				 * The reported length is measured from
+				 * @iova to the end of the page, clamped
+				 * to @last_iova.
+				 */
+				if (mapped_length)
+					*mapped_length = min_t(size_t,
+							 SZ_4K -
+							 (iova & (SZ_4K - 1)),
+							 last_iova - iova + 1);
+			}
 		}
 	}
 
@@ -1183,7 +1198,7 @@ static struct iommu_domain blocking_domain = {
 		.flush_iotlb_all = s390_iommu_flush_iotlb_all, \
 		.iotlb_sync      = s390_iommu_iotlb_sync, \
 		.iotlb_sync_map  = s390_iommu_iotlb_sync_map, \
-		.iova_to_phys	= s390_iommu_iova_to_phys, \
+		.iova_to_phys_length	= s390_iommu_iova_to_phys_length, \
 		.free		= s390_domain_free, \
 	}
 
-- 
2.43.7

