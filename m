Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644681;
	b=EnqNKY/vyXuNCs3JRAyohjqhIoPrIeCV3Cb1GRhwDhiB9zwNyjQgtCvM5crv2MPuvNNi
	 y3txDp5nTw+k4h48Us/me/Iy8Kf2T3efYH7ef0VAgP9x3JyWzQAVGVBdbe2vtXSnzyH/t
	 YtEwsgsaH7dDN3k5IgRStBNFBhZc1t/dZygiZIC/rpVxhYkPiRNozfLApctQIEPyrQTmY
	 OE+xYTVyBmicIdIh5IyqYClu9VsNgQO/Kgtzab7vq9BD5Cpd6VjN2vUNsqu7K8+6rmiC5
	 Hy3U2+Smilnl85n7/LjGEaOh5UstMze8658maoa5/uQW5801CQBkmcGaEVtFvPomErA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644681;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9YhmJSb1tzPhamIMIJ6Ug3L+PVqJbVQNi27mw0gSBKI=;
	b=qbcPIxICaoZ4Tgxwl5QR/0eHbU9gxWVsyCU78AvwdbKzlUf0qZWXf4ABtfJ+AxgwiSJm
	 Y3p7JwrNDVYmCwvlpx9fJtsa0AtNz4nbR+Z3qbHFZk23+ZOMDa/87CBpeQzO0IuExvRr2
	 xDjkUaNmxRcTcmoc0ukKBQhN3a2nL1gLCRiQvUKOhF5Wd/yeKqTnMDXGAssBA/Yoc5FMK
	 qiraGAxeWOb+sqTseQB7ZqpAXg6/xn5E0ZDDcnAACctfy94r+udg2ElliS/XbnpoUrzjz
	 F6qJkdGxnCfyM5U6+i2PD7oGMUwgKmnhul4LndEKbbSsN9BuHt/epcCgBad+D6GpSIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=n1jgotL2;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE94606A6AF
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 11:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BE94606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=n1jgotL2
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796644678; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=9YhmJSb1tzPhamIMIJ6Ug3L+PVqJbVQNi27mw0gSBKI=;
	b=n1jgotL2XvUC/50UL/4enIF2Y3wS6glFpA+XFm3/pa2cFeBzKSnQgWGIB0pnzQk4V96F6HC0ksGXJWFO5Amy8y5aVVOlQ+2FLO6Cz/Ou5CeozBtud/QZIGXEiEH16tvOzgeD6V6vNglXXFFScUGfRN1F53jV4MzmIDtESTCr5R4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R481e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=29;SR=0;TI=SMTPD_---0XGVpuHj_1796644675;
Received: from VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XGVpuHj_1796644675 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:57:56 +0800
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
Subject: [PATCH v4 24/33] vfio: use iova_to_phys_length for efficient unmap and replay
Date: Mon,  7 Dec 2026 19:56:42 +0800
Message-ID: <20261207115651.989223-25-guanghuifeng@linux.alibaba.com>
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

Use iommu_iova_to_phys_length() to retrieve both the physical address
and the length of the largest physically contiguous chunk starting at
each iova, bounded by the end of the dma range, in a single page table
walk. vfio_unmap_unpin() uses that length directly to size its
iommu_unmap() calls instead of open coding the merging of the following
pages with repeated per-page translations.

vfio_iommu_replay() had two more instances of the same open coded
per-page merging loop: the lookup of already mapped ranges when
replaying them into a new domain, and the unwind path that unmaps and
unpins the partially replayed ranges on failure. Convert both to
iommu_iova_to_phys_length() as well. In the unwind path a translation
failure is the normal way the loop steps over the region it has just
unmapped, so it keeps advancing without a warning, while the unexpected
failures in the unmap and the mapped replay paths use WARN_ON_ONCE() to
avoid flooding the log when a whole range fails to translate.

The core code accumulates the contiguous length up to the first
physical discontiguity on behalf of the caller, so each loop iteration
only performs one translation and the result is the same maximal
contiguous chunk the open coded loop used to compute.

The length is kept page aligned, as VFIO requires, and a bogus length
report is clamped to at least PAGE_SIZE so the loop cannot spin.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/vfio/vfio_iommu_type1.c | 109 ++++++++++++++++++++------------
 1 file changed, 67 insertions(+), 42 deletions(-)

diff --git a/drivers/vfio/vfio_iommu_type1.c b/drivers/vfio/vfio_iommu_type1.c
index f7addfbe1aab..454465d2bac1 100644
--- a/drivers/vfio/vfio_iommu_type1.c
+++ b/drivers/vfio/vfio_iommu_type1.c
@@ -1181,26 +1181,36 @@ static long vfio_unmap_unpin(struct vfio_iommu *iommu, struct vfio_dma *dma,
 
 	iommu_iotlb_gather_init(&iotlb_gather);
 	while (pos < dma->size) {
-		size_t unmapped, len;
-		phys_addr_t phys, next;
+		size_t unmapped, len = 0;
+		phys_addr_t phys;
 		dma_addr_t iova = dma->iova + pos;
 
-		phys = iommu_iova_to_phys(domain->domain, iova);
-		if (WARN_ON(!phys)) {
-			pos += PAGE_SIZE;
-			continue;
-		}
-
 		/*
 		 * To optimize for fewer iommu_unmap() calls, each of which
 		 * may require hardware cache flushing, try to find the
-		 * largest contiguous physical memory chunk to unmap.
+		 * largest contiguous physical memory chunk to unmap.  The
+		 * core reports both the physical address and the length of
+		 * the largest physically contiguous chunk starting at iova,
+		 * bounded by the end of the dma range, in a single page
+		 * table walk, so there is no need to open code the merging
+		 * of following pages here.
 		 */
-		for (len = PAGE_SIZE; pos + len < dma->size; len += PAGE_SIZE) {
-			next = iommu_iova_to_phys(domain->domain, iova + len);
-			if (next != phys + len)
-				break;
+		phys = iommu_iova_to_phys_length(domain->domain, iova,
+						 dma->iova + dma->size - 1,
+						 &len);
+		if (WARN_ON_ONCE(phys == PHYS_ADDR_MAX)) {
+			/* Skip the failed page and keep cleaning the rest. */
+			pos += PAGE_SIZE;
+			continue;
 		}
+		/*
+		 * Keep the unmap length page aligned, as VFIO requires,
+		 * and never let a bogus length make the loop spin.
+		 */
+		if (WARN_ON_ONCE(!len || len < PAGE_SIZE))
+			len = PAGE_SIZE;
+		else
+			len &= PAGE_MASK;
 
 		/*
 		 * First, try to use fast unmap/unpin. In case of failure,
@@ -1834,30 +1844,37 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 			size_t size;
 
 			if (dma->iommu_mapped) {
-				phys_addr_t p;
-				dma_addr_t i;
+				dma_addr_t last = dma->iova + dma->size - 1;
 
 				if (WARN_ON(!d)) { /* mapped w/o a domain?! */
 					ret = -EINVAL;
 					goto unwind;
 				}
 
-				phys = iommu_iova_to_phys(d->domain, iova);
-
-				if (WARN_ON(!phys)) {
+				/*
+				 * The core reports both the physical address
+				 * and the length of the largest physically
+				 * contiguous chunk starting at iova, bounded
+				 * by the end of the dma range, in a single
+				 * page table walk, so there is no need to
+				 * open code the merging of following pages
+				 * with repeated per-page translations here.
+				 */
+				phys = iommu_iova_to_phys_length(d->domain,
+								 iova, last,
+								 &size);
+				if (WARN_ON_ONCE(phys == PHYS_ADDR_MAX)) {
 					pos += PAGE_SIZE;
 					continue;
 				}
-
-				size = PAGE_SIZE;
-				p = phys + size;
-				i = iova + size;
-				while (pos + size < dma->size &&
-				       p == iommu_iova_to_phys(d->domain, i)) {
-					size += PAGE_SIZE;
-					p += PAGE_SIZE;
-					i += PAGE_SIZE;
-				}
+				/*
+				 * Keep the map length page aligned and never
+				 * let a bogus length make the loop spin.
+				 */
+				if (!size || size < PAGE_SIZE)
+					size = PAGE_SIZE;
+				else
+					size &= PAGE_MASK;
 			} else {
 				unsigned long pfn;
 				unsigned long vaddr = dma->vaddr + pos;
@@ -1918,25 +1935,33 @@ static int vfio_iommu_replay(struct vfio_iommu *iommu,
 
 		while (pos < dma->size) {
 			dma_addr_t iova = dma->iova + pos;
-			phys_addr_t phys, p;
+			dma_addr_t last = dma->iova + dma->size - 1;
+			phys_addr_t phys;
 			size_t size;
-			dma_addr_t i;
 
-			phys = iommu_iova_to_phys(domain->domain, iova);
-			if (!phys) {
+			/*
+			 * Resolve the physical address and the length of the
+			 * largest physically contiguous chunk starting at
+			 * iova, bounded by the end of the dma range, in a
+			 * single page table walk instead of open coding the
+			 * merging of following pages. An already unwound iova
+			 * translates to PHYS_ADDR_MAX, which is how the loop
+			 * steps over the region it has just unmapped.
+			 */
+			phys = iommu_iova_to_phys_length(domain->domain, iova,
+							 last, &size);
+			if (phys == PHYS_ADDR_MAX) {
 				pos += PAGE_SIZE;
 				continue;
 			}
-
-			size = PAGE_SIZE;
-			p = phys + size;
-			i = iova + size;
-			while (pos + size < dma->size &&
-			       p == iommu_iova_to_phys(domain->domain, i)) {
-				size += PAGE_SIZE;
-				p += PAGE_SIZE;
-				i += PAGE_SIZE;
-			}
+			/*
+			 * Keep the unmap length page aligned and never let a
+			 * bogus length make the loop spin.
+			 */
+			if (!size || size < PAGE_SIZE)
+				size = PAGE_SIZE;
+			else
+				size &= PAGE_MASK;
 
 			iommu_unmap(domain->domain, iova, size);
 			vfio_unpin_pages_remote(dma, iova, phys >> PAGE_SHIFT,
-- 
2.43.7

