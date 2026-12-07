Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644673;
	b=QqAFA8laRb/cH/eb0TwR6ska4NYcavfvrp6BYtleK2zn7C+qQLjew6w/ffcQojftsQT3
	 wBF3OJbE/ISgT/hjqRmvehws0MpTXOO+H8c14pWS2tBk1a/Z8CLsTJaIQjUzBytfK1bcY
	 NWfuNPzaVZKvbJe+4WjqFLi7PaCpd/Imi9diciKxaCTNwC0gds/jmMy6AoReDSPPIujPE
	 0eVXSycj6sMp0Qh2qgNZ+yaNIded9JO69xRjmnMAlKcQjzc+9TswANwRk315i5jGT+lgM
	 Rhjp5dVnSzPuGcrO5LkHHVsYfe0wwvOykKuaJqqbYADIXHaqarSyZHMBp8GiaNkz+TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644673;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AJDQK4N4ley8YgTGEvftObxjYGjDeNm4sH7zdrfl2Ns=;
	b=dEhIHGM7Tte7zX6vbjdxmyaOfFKIm3bfkFAZAxT30682oXVH37TAe7gHyYVC8Fqu4uXT
	 GVsTmITMktuBoFsVZ59cGmyXl7ROu1rjpo1UPLqsRes/e4lTVj7v9YR8DwjBXohx144hn
	 r4aFDvoNr6Jcb5V+G9ao0JaBadUcJAZJ6NNvxwPAVg/QqoO7aDo2Skh4bDQT3nHYlaa4H
	 F1/hWLaXbLCdgCNTT4y4iihVDFIR0r18Rk/24hYzP1L2JNrN/ynDdq8NQuhXIMwM5uHFK
	 vP9QYn9Gp5zeXwq0SG2pzVmxbqpYsxrum1sK+vCnxhgN80YQLMaHRg45HG2j8+tD2aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dNvRLTMc;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B139560A380D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B139560A380D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=dNvRLTMc
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644668; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=AJDQK4N4ley8YgTGEvftObxjYGjDeNm4sH7zdrfl2Ns=;
	b=dNvRLTMc/vKDBmc95Sq0uMMhcVd6igRINkU9QuZ/um92WsLZH2q0x0Ln1mj3FGiYGtbzS7rjgjvJ9iHavBzQBTU+NujBYwZ+B1c6NOle6eXtjGSoTXcQ+HfyekOpuLrM0n4KIt3yAZFc3GXfaVtI6JFfJsg93u5MX6l3tFh9+R4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R851e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpu5J_1796644664;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpu5J_1796644664 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:45 +0800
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
Subject: [PATCH v4 13/33] iommu/fsl_pamu: implement iova_to_phys_length
Date: Mon,  7 Dec 2026 19:56:31 +0800
Message-ID: <20261207115651.989223-14-guanghuifeng@linux.alibaba.com>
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

Implement iova_to_phys_length for FSL PAMU IOMMU driver, returning the
contiguous length from @iova within the current mapping entry.

The single PAACE mapping window performs an identity translation, so
the bytes starting at @iova are physically contiguous, report the
remaining bytes of the window, clamped to @last_iova, and a failed
translation returns PHYS_ADDR_MAX instead of 0.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/fsl_pamu_domain.c | 30 ++++++++++++++++++++++++++----
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/fsl_pamu_domain.c b/drivers/iommu/fsl_pamu_domain.c
index 9664ef9840d2..70b6765167cb 100644
--- a/drivers/iommu/fsl_pamu_domain.c
+++ b/drivers/iommu/fsl_pamu_domain.c
@@ -169,12 +169,34 @@ static void attach_device(struct fsl_dma_domain *dma_domain, int liodn, struct d
 	spin_unlock_irqrestore(&device_domain_lock, flags);
 }
 
-static phys_addr_t fsl_pamu_iova_to_phys(struct iommu_domain *domain,
-					 dma_addr_t iova)
+static phys_addr_t fsl_pamu_iova_to_phys_length(struct iommu_domain *domain,
+					   dma_addr_t iova,
+					   dma_addr_t last_iova,
+					   size_t *mapped_length)
 {
 	if (iova < domain->geometry.aperture_start ||
 	    iova > domain->geometry.aperture_end)
-		return 0;
+		return PHYS_ADDR_MAX;
+
+	/*
+	 * PAMU configures exactly one Primary PAACE entry per LIODN with the
+	 * Multi-Window (MW) bit cleared and ATM = PAACE_ATM_WINDOW_XLATE,
+	 * WBAL/TWBAL = 0. That is, every LIODN is backed by a single hardware
+	 * mapping window of fixed size (1ULL << 36, i.e. 64GB, see
+	 * pamu_config_ppaace()) performing an identity translation. The driver
+	 * does not split this window into SPAACE sub-windows, so the entire
+	 * aperture is one PAACE "PTE" entry. The mapping is an identity
+	 * mapping, so the bytes starting at @iova are physically contiguous,
+	 * report the remaining bytes of the window, clamped to @last_iova.
+	 */
+	if (mapped_length) {
+		u64 remain = min_t(u64,
+				   domain->geometry.aperture_end - iova + 1,
+				   last_iova - iova + 1);
+
+		*mapped_length = (size_t)min_t(u64, remain, (u64)SIZE_MAX);
+	}
+
 	return iova;
 }
 
@@ -435,7 +457,7 @@ static const struct iommu_ops fsl_pamu_ops = {
 	.device_group   = fsl_pamu_device_group,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= fsl_pamu_attach_device,
-		.iova_to_phys	= fsl_pamu_iova_to_phys,
+		.iova_to_phys_length	= fsl_pamu_iova_to_phys_length,
 		.free		= fsl_pamu_domain_free,
 	}
 };
-- 
2.43.7

