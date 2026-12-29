Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514540;
	b=072BJn4mb6xBMWX4mK4hSI5dnkcCiVZehPmo0kvwueNL+m2OiVUWeB8XCYCjA7xVKumg
	 JJjzX5Njb67PHydqNy3lq/h/AMCog8NPf5Jl52AUE6khNLIUd+oVzo+sfZ2K8/hh92pfb
	 nafrLnsHB9o496OEnU8jJCCgtGuVZM/e+xFjgzLcMnEkAxhHNanf/+lWW+buqk8lqRgy4
	 P0x40UxqQb2hdaFlQlLyv7Zisy2oZYVPIaQORTAMGv14Oht/QZxWek0zsYmVRewI9lZmK
	 Lw2LlNnJW1XLzpXrEIDXqzVJIH+fnwrVRP2csGqCVtr85VLmdGDqz0kcsIPFkhjFvJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514540;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:DKIM-Signature;
	bh=4uzNhxQo5PLvwFqaIHa++W7OHbm2GVh0A233RhlkKkQ=;
	b=0vdR79sOAKmlYgFrDVNExm6+fKCasXrKzUivjo4A0Yn0KUTKiXkHiN0cGfiFjQ/lT43d
	 KARij9E7mTXRPuDlEgjCEtA7OP+YVCKNQOrWynAU3ISWrLV5/Oru142CyODphEBYhcmTT
	 GFy6ubaIDf5YJuRE/Blvo5Mks9WnH1NuqL7pIBZyPyAiigDLs+ZzEJJq5kPkelcbYtG/Z
	 PYW+o3Mpv0XtD05T1ajwJ37G00hIdAQJvx48/gd+imnMSvHGpBBmZb8/uyuMGyvA5LhGo
	 kuCTGsNgP5nOLuynk5mR19yryl5vrqPvvg8gT3rYhy18mdXvBpOHtNZvwFJhbiDpkEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=XxbIdYGq;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id B040A606A31F
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 03:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B040A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=XxbIdYGq
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH 2/2] swiotlb: tolerate dynamic pool allocation failures quietly
Date: Tue, 29 Dec 2026 11:22:03 +0800
Message-ID: <20261229032203.2391-3-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261229032203.2391-1-lirongqing@baidu.com>
References: <20261229032203.2391-1-lirongqing@baidu.com>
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
X-ClientProxiedBy: bjhj-exc5.internal.baidu.com (172.31.3.15) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798514536;
	bh=4uzNhxQo5PLvwFqaIHa++W7OHbm2GVh0A233RhlkKkQ=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=XxbIdYGq+B7+l4F6inG0eUTt283SkrCOPrpFl9xOV0rMwl7jrOot4M34b80gGOs4Z
	 FxxlaHbt3LPuAOkw54lVdSQRDqREiJ6Krf0F1hvoRkxGQd3UP0S3b23PbeRDo8sNi7
	 tz4nSh29Vlicepvzihw1tUo00VCgBVEua3Kp/VoH88CJwrBUB37LEkgyJb94vY8t5A
	 Tb2gDibqgvVu5t5rUTVmXNEJiqK5Ur4KKEL3UzeVuPvhtC/sPPnufB/99UK7cunQOx
	 RXwghQ+DtJxexASAyp4dktqU45+Q8m2k3UKNtnHmpMJjeJradLVVoiw9na0GcI9pVy
	 yLzvau0ArAwWQ==

From: Li RongQing <lirongqing@baidu.com>

The dynamic pool allocator exists for the case when the existing pools
run out: swiotlb_dyn_alloc() grows the pools in a workqueue when all
of them are full, and swiotlb_find_slots() creates a transient pool
with GFP_NOWAIT when a mapping does not fit anywhere.  Both handle
allocation failure -- the worker retries smaller sizes and is
rescheduled on the next demand, the transient path fails the mapping
-- yet every failed attempt makes the page allocator print a full
warn_alloc() report.

Pass __GFP_NOWARN to the worker.  The transient path needs no change:
GFP_NOWAIT already includes __GFP_NOWARN since
commit 16f5dfbc851b ("gfp: include __GFP_NOWARN in GFP_NOWAIT").

Also pass __GFP_RETRY_MAYFAIL to the worker.  The OOM killer can never
help the high-order TLB allocation (it is skipped for order >
PAGE_ALLOC_COSTLY_ORDER), but the small pool structure and slot array
allocations can still reach it, and killing a task for bounce buffer
metadata is disproportionate.  __GFP_NORETRY is not an alternative:
for costly orders it makes the allocator skip direct reclaim and
compaction entirely, so the pool could not grow under memory
fragmentation.  __GFP_RETRY_MAYFAIL keeps those rounds running while
still avoiding the OOM killer, and a failed worker is simply
rescheduled on the next demand.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 kernel/dma/swiotlb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 3dab89b..e49f116 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -1011,7 +1011,9 @@ static void swiotlb_dyn_alloc(struct work_struct *work)
 	struct io_tlb_pool *pool;
 
 	pool = swiotlb_alloc_pool(NULL, mem, IO_TLB_MIN_SLABS, default_nslabs,
-				  default_nareas, mem->phys_limit, GFP_KERNEL);
+				  default_nareas, mem->phys_limit,
+				  GFP_KERNEL | __GFP_NOWARN |
+				  __GFP_RETRY_MAYFAIL);
 	if (!pool) {
 		pr_warn_ratelimited("Failed to allocate new pool");
 		return;
-- 
2.9.4

