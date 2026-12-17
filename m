Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516499;
	b=ACstanzlO/Q46QMdV1MQ+0r1Vs0f3ITRzQ4jqZBvFrg0+ZbnhbTw42hH7waSDUdE7DDl
	 plFrNvPrUslFPMxLALcxfC+DccFIKKvSw0kFto2MOXASBJ1Dno+494ZGOPU9lfXUKA/hj
	 HW0wvi5wf6JU1/wdUkyfL4rwogbsm74ulbdabA/b2hpRXELR9yS9poVySNbnnS/HuASo+
	 +2hUQBsybdRW7cvZdWAnJH1uy6IrybLjjZT37dw8xtOtRXGxgMfS+zRZJ5tosUrpNjd1l
	 jP/reQCJJGXYSjBmwUR4KHkAe2ABETwHwKhurLFSu8IiZ84pGSwekoOCle78Dm+lrYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516499;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=0X72EfbvBzhQ1Z5kP2b/S0bpAbm0fghDcnC8/OfLGoA=;
	b=MVDyZD0ZcZxqIdNCoAz+jiBr5n7Np1pCG6A4vB2gjPsr56cdPriUBLrjR4VrXIV8iy+/
	 0k1Ro2dMLSnVBVhNis78cA0ahVLugQv2I4dlWyeuMKrGuafNHQR6lWBwCktOGUVWXDptF
	 awqz78VIYTAt3SgR8sGR/a1hHNRIdkFfCSwOLhR4w9QiESIgw0gdF3Ifm6800eBwEKExD
	 Z6iAgk8Iiqstg/tQ2x8TPckAiL4D9gbavAmGSTDbzohf9Cv1Gt9GDpRK4GwFxEL/ecZrp
	 E8CTFKQApdDsY/QGngqYMJNkCwkdmYrlmuQBAk2xMQmpc6jT9d+PdcUg1Gng5eC+ZmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JD7Mctci;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C35606A323
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 14:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C35606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JD7Mctci
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261217140816euoutp029ad67fe80072d62926747987e545e270~yD7rJscmP2978629786euoutp02L
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 14:08:16 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261217140816euoutp029ad67fe80072d62926747987e545e270~yD7rJscmP2978629786euoutp02L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797516496;
	bh=0X72EfbvBzhQ1Z5kP2b/S0bpAbm0fghDcnC8/OfLGoA=;
	h=From:To:Cc:Subject:Date:References:From;
	b=JD7MctciTgdP2JVunlA3jo/BZKCrfXSm9v3HgoehIv4xMk8Z2Nggb9NcUp5WgyBrh
	 5gAXVLvicPdtlMJOBgQxlbiEHSexCqqwnaX6YFIh5jS2HtsDECTDwYRxQChsfwCvlE
	 b3vl9nu5nHIR5qD5Iouo4iudIn8G5XNuqRmmVabI=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a~yD7q1y3cY3107831078eucas1p2y;
	Thu, 17 Dec 2026 14:08:15 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217140815eusmtip150153c9b554fb013bfa7315fc3e63d57~yD7qZ7iHO0800608006eusmtip1O;
	Thu, 17 Dec 2026 14:08:15 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: iommu@lists.linux.dev, linux-samsung-soc@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, "Joerg Roedel (AMD)"
	<joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin
	<peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>
Subject: [PATCH] iommu/exynos: Limit domain aperture to the 32-bit IOVA
 space
Date: Thu, 17 Dec 2026 15:08:08 +0100
Message-ID: <20261217140809.2272447-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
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
X-CMS-MailID: 20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a
X-EPHeader: CA
X-CMS-RootMailID: 20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a
References: <CGME20261217140815eucas1p27a72b1bf03ede0347600b4f5fa35bc7a@eucas1p2.samsung.com>

exynos_iommu_domain_alloc_paging() sets geometry.aperture_end to ~0UL,
which on 64-bit systems allows IOVAs at or above 4 GiB to reach a driver
whose page tables only address 32 bits (sysmmu_iova_t is u32). Because
aperture_end is ULONG_MAX, iopt_table_add_domain() also skips reserving
the addresses above 4 GiB for iommufd domains.

Such an IOVA is truncated to sysmmu_iova_t in exynos_iommu_map(),
exynos_iommu_unmap() and exynos_iommu_iova_to_phys_length(), so it
silently wraps modulo 4 GiB and aliases entries in the lower 32 bits of
the same domain. This can unmap unrelated entries, corrupt translations
or fail with -EADDRINUSE and kernel warnings.

Limit aperture_end to the maximum value representable by sysmmu_iova_t.

Fixes: 3177bb76a8c5 ("iommu/exynos: Implement DOMAIN_ATTR_GEOMETRY attribute")
Closes: https://sashiko.dev/#/bug/linux-84920b6a-a6ab-42b3-b89b-e31bf39418f8
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/iommu/exynos-iommu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 18a5360081ad..5c2b38082ec9 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -962,7 +962,7 @@ static struct iommu_domain *exynos_iommu_domain_alloc_paging(struct device *dev)
 	domain->domain.pgsize_bitmap = SECT_SIZE | LPAGE_SIZE | SPAGE_SIZE;
 
 	domain->domain.geometry.aperture_start = 0;
-	domain->domain.geometry.aperture_end   = ~0UL;
+	domain->domain.geometry.aperture_end   = (sysmmu_iova_t)~0;
 	domain->domain.geometry.force_aperture = true;
 
 	return &domain->domain;
-- 
2.43.0

