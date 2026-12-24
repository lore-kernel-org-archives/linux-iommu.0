Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110910;
	b=d2wKGNbA+ctcVymnKIrjWpPUWQoSLZgIbjMyWtWI9XKRUXpWbisAlvWg4jT0VEAv4/y5
	 stH/VKdH8ZrVpt29dewBVe2zPDLNrNbvIug3CbjIAo2wJr10JxfteZM4VxmHGq2vyarwh
	 NO6ULW3s3wMmRBSoSUpTouACbEZOD9E71ZwohHeTttZdKzNHHId9dvC0dxOrojty5g3sw
	 wPmsZ6T/5bKQpLUMoyUrUR2uM+OS3ET79zjBgDF13jDt6UA6q7YmPgczr5f1bT0PtFcmB
	 oNzEgFdSYixzvBnNX7IJlgrb56tm7r1y2VBPtmki9dMcCBMvtu34q36PCWvm+tmGJWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110910;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=2Qe3B2A5NbA/td1nP0LAChpE0RxRfpX3eLaMIdptQy8=;
	b=B67YF/rt36SMiTsXszZkgDgGgGt/IZC54ISmilnKtaA85EfyWnrZ9KK/kWfX6HQhistC
	 RFUfNIDUZ1lirg1BP10Q1kbjrXS+y+0Q6wnl/Gr8CgZ9iaGQqn1XnNnxIbkvsIOX4Wz6J
	 hePK/RMpsdSBwF7etjn2Ejds2ANH3VJOoQbAWwI/vhA6i8J7XwG3xv9cF1afo4wFdOVfW
	 zlspUyS7DYSmvCu8C92cusMxTdlpgmPcYXTyrdeL1/lmyP04KbQ6egOtdMpUp2fHUwHkz
	 Vej9FvFPs5xVRA6lSXLwza/7O+ws4eQQhN2TNa+IQm7hrI3c8vwcxsh+HyHf7MC/nSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=U6ImJDEc;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 9FC0D606A31F
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 11:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FC0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=U6ImJDEc
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] swiotlb: handle an unset high_memory in swiotlb_init_remap()
Date: Thu, 24 Dec 2026 19:14:55 +0800
Message-ID: <20261224111455.1715-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc12.internal.baidu.com (172.31.51.12) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798110905;
	bh=2Qe3B2A5NbA/td1nP0LAChpE0RxRfpX3eLaMIdptQy8=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=U6ImJDEcvAq6LMf8IV2HcE7HqilOgU/2nV2fMhcszKuAh4U9unbmX911wUx90dKU8
	 Hx6ZU2+Jhgk0JEWzQR4dVwMb/axKbae24PvRjZDWVh5TB1bzUJQFGyFSdP3ChGDj8P
	 jZZMNBg2u0bqQgWf3FQs9q8ZD7TrBsGljsmEHwlrYQpOoKeYbbdZOdBrS0xSEZVmIx
	 OIo/0eXSICuUJyt6vrfPAy0A0eW/B3qH/HkW3OXFT0j/JIPueFBSQr20BKoE/Pu2sp
	 m+HI55ON3oEbF1Oq9FzHbFM6BYfq382rr7ds/xuCHmXPUk6zN2JYw7+yDCFFgwVQzY
	 957WxAwgYnr+w==

From: Li RongQing <lirongqing@baidu.com>

swiotlb_init_remap() computes phys_limit for the SWIOTLB_ANY case from
high_memory, but high_memory is a derived value that is only valid after
free_area_init() has run; set_high_memory() is the generic place that
initializes it.  The function must not dereference high_memory
unconditionally.

If swiotlb_init_remap() is reached before high_memory has been set,
high_memory - 1 underflows and virt_to_phys() stores a bogus phys_limit.
That limit is used by alloc_dma_pages() to reject memory which cannot be
addressed and by default_swiotlb_limit(), which Xen uses to implement
dma_supported(); a corrupted value defeats the first check and makes the
latter reject otherwise supported DMA masks.

Fall back to the end of DRAM from memblock when high_memory is not
available yet.  memblock is populated as soon as memory is registered,
well before any swiotlb initialization, and on the 64-bit systems that
request SWIOTLB_ANY the two limits are identical.

Fixes: ad96ce3252db ("swiotlb: determine potential physical address limit")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 kernel/dma/swiotlb.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index dbf2abd..338816b 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -560,9 +560,14 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
 #ifdef CONFIG_SWIOTLB_DYNAMIC
 	if (!remap)
 		io_tlb_default_mem.can_grow = true;
-	if (flags & SWIOTLB_ANY)
-		io_tlb_default_mem.phys_limit = virt_to_phys(high_memory - 1);
-	else
+	if (flags & SWIOTLB_ANY) {
+		if (high_memory)
+			io_tlb_default_mem.phys_limit =
+				virt_to_phys(high_memory - 1);
+		else
+			io_tlb_default_mem.phys_limit =
+				memblock_end_of_DRAM() - 1;
+	} else
 		io_tlb_default_mem.phys_limit = ARCH_LOW_ADDRESS_LIMIT;
 #endif
 
-- 
2.9.4

