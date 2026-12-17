Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542694;
	b=h5MXyrosdV56BzeKmV1yO1bVJ8l+BK/XDBsU/X7fnX18a3VDLvc2Tc45oBxRoDNw+d3s
	 vUVyYQMTzzhrOvV2YYIj6LUZX7WXTQUnVEfBxNOlcKETmtz1Z2OWvppEV7Iqb/sNBGwgg
	 ab+qZXKYCS4N75fasmwCzAsp6swYpCqXA7Tm1hb4k3KviIID1ReagvTeoM6v1dZDtLvZX
	 nrpHgufXCe7lZsj2T5X8oEaq8L2/4Rmox2KdXUPu+AkOM6BBUNHCSj1tuKBYVtHrFJE4k
	 D7gDgGIh015X0+FJdZJ7TQAR3xPVprcofIqcRRaQu7kesktiURIoR12lj2SHZUDrDpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x0vNHaQwc5k2baOc5whgZJUfPt9RcNRr8ZtW9SMbAXE=;
	b=OY0tpH6HX07tGnZoncH/9EHCww5ljm0oBJL9YfSvGmZ3lIMc9zlRHRpxUTafCppE9DlO
	 i07KXVS/pnpdcLoNApwRRw/s9mOsoCkhonnT3N/P8ppeWYYkRDI4e4spD2Xi96Ai/H7rF
	 DET6NW7iDa+voBmS5OoQkk0CGNsVhqgHROhmKjxzQp8wUaUf13xwLx8jE6lSgd1q1AyJs
	 sAJDBICLR6LAc664cMSrYqiuc1tnjuN19gJfclBCrgrsbRMAeQQX34kztHzUgKCCuicZy
	 IvDF5rAroe6DjWzHj9sI0mBRltV1Et8g4l5P/ldfrOBgaFvrOqteVMVo+kkCSyutOhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTgImmUk;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A36606A323
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 21:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97A36606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NTgImmUk
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ecbcb9b17fso484032f8f.0
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 13:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542692; x=1798147492; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x0vNHaQwc5k2baOc5whgZJUfPt9RcNRr8ZtW9SMbAXE=;
        b=NTgImmUkWr0d6RxdE1U+O89MlM4YF7yOPcEJsb45x6q25hhV6Q2Y0LeaL4jJ2kOf3k
         Rkxh3yIDc2nasbLwvEymFm1HuW8FxGXQi+AdDN/L8pDJ0u6d7W/360a6Jvj857TAEzxM
         CfpfK0/x1mmyny+rrqHUGx4Ah+QyFz1UlFZ/CR41jI3sJKkOGxFkVmJN+EU1Q7sGNSvZ
         1nr5MwUx4gNUDsKbkvve46PbVvIxQmlTs2d+5MrXvdeTH4HEY3nA6EafIeJdiy/5tk/R
         l9Xqf+CGt5rYvbcImNF0Vkk9xx51ZPdyyn9pIUErRKg/cFoG+hHhHDfG0JdzGWJTa6aY
         6owA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542692; x=1798147492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0vNHaQwc5k2baOc5whgZJUfPt9RcNRr8ZtW9SMbAXE=;
        b=0C+M0mWLf0TS6ZGnJxzPp+jhq3iNuFFGINMc6gdVpuSg/PsZ/YXefy4Fb7gXJp8Y+B
         YsT2vPtVKFUyqF3JT+3Un9537ZCMJ95rGK7QPB1Zq8Bp3xCBw2Rt/MBG5Rd96ERjzpev
         531bT58nfge6TERCqDfDyFdCriCylrfEt2Rr6rH0b78YbiT/L5/nT3YQU4M9itiPop8N
         fDo3MOXiYjiRwsXbUVa/YyGPMeOOMzpZcMvyFrxyyQcb6eJqZ4CnkRLZD0RqzbBSiS0d
         a5OIVcRULoezHEFMAstkjdRz34U3Jtsr80pS0Byb3tALLI6H4h3/h/5V1MDaGoSpT3Sp
         i83Q==
X-Forwarded-Encrypted: i=1; AL+hErEjP9fLIoIt/yStXrgP0Rg2cB9Lg3+QuVZwEmyeNGGVYtLuorBZug35hdFBNoGihswxV4XUpg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHHh20te8aJCyvmMx8L0eI9ciwmzcKuHBGmOMfdG6EfBU8ozj1l
	/UuEou055EdKYVljgSijwgJAAXBhs/gM9NfyAUiJJPY8dZznlyw0ggNd
X-Gm-Gg: AZFdTZc3g1q1AWQiBAG5KmUb5sLNsncMDbJwtZq5zRSxITvgkU0A0DMRT/zYzvHE1ab
	OYTVYMhM3G4TZ8TDUPF3YT6yuFizo39NfWNpuYXOQJft2FFOlFvhuc1gKmjwm/SAe2WL5IxtKZ0
	Ge9lls0u9b4g52xk3i9c9Iv0pUkmxuaRUJeeaiTckKSwLUJHrCO7F5ZgSQ/JGOWuQpmesAryiDD
	qP1KcCYN1fjmzc1aaQeB9ELVNpMSv4cku2hlRLa3cE9cbTUc02ozaHEvZ+DFiek1ft2+SK55mFl
	YdlIU27cHjEyn/PqnESvj+vNvbP3QZfPMAzj+ceAaz5hPAHSeJbjqvJj4N4N6mUE5DIVbrlNNir
	wyLYd0ojIDbMUWZ0NxkeUPmHUfcsCIBvQiZ4WA++1XjAwsLcs7Ss9IRT+lL+ZKjkbpQhcCBSB/c
	KB3Epi2Dz4b9RjnTKhglsXblrbhNECm0cyLa5jmIGkss+/Ywj5+AULvfB5koi3jaGx+TRjIi8Ao
	hqlyY6bSF61v+TxfoJH8FLPFRphY3+SSmFlE/KxcD7Qupph2OSEZnIF98iwjcfQArc/thYu0IWe
	TZvl1KGRwxghz3g57BOT39r8RTm5nBo35kIgX0cA9LZos8eQ/zQfTHsasHf9ugq7L8wLJPtUxCP
	PiK2L
X-Received: by 2002:a05:6000:144b:b0:4ed:43d3:56df with SMTP id ffacd0b85a97d-4ed43d357f4mr442288f8f.20.1797542691433;
        Thu, 17 Dec 2026 13:24:51 -0800 (PST)
Received: from roman (213-225-8-27.nat.highway.a1.net. [213.225.8.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm6981316f8f.5.2026.12.17.13.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:24:51 -0800 (PST)
From: Roman Stingler <roman.stingler@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	iommu@lists.linux.dev
Cc: Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>
Subject: [PATCH] iommu/dma: honor lazy TLB invalidation in dma_iova_destroy()
Date: Thu, 17 Dec 2026 22:24:41 +0100
Message-ID: <20261217212441.12268-1-roman.stingler@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The dma_iova_state API always does a synchronous iommu_iotlb_sync() in
dma_iova_unlink(), even when the domain is using DMA-FQ (lazy)
invalidation.  Unlike __iommu_dma_unmap(), which sets
iotlb_gather.queued from cookie->fq_domain and hands the range and its
freelist to queue_iova(), the dma_iova_state path never reaches the
flush queue.

Every dma_iova_destroy() on a DMA-FQ domain therefore still pays a
synchronous TLBI.  On arm-smmu-v3 with a slow CMD_SYNC this is
measurable: a 128 KiB NVMe read at QD1 spent ~170 us per I/O in the
completion handler, in dma_iova_destroy() -> arm_smmu_iotlb_sync() ->
arm_smmu_cmdq_issue_cmdlist(), limiting throughput to ~480 MiB/s while
the same device reaches ~4.4 GiB/s once the invalidation is deferred.

Make dma_iova_destroy() use the same path as __iommu_dma_unmap() when
the domain is DMA-FQ: set iotlb_gather.queued, skip the synchronous
sync, and pass the gather into iommu_dma_free_iova() so queue_iova()
defers the invalidation, the IOVA reuse and the freed page-table pages
together.  Standalone dma_iova_unlink() stays synchronous because the
IOVA remains owned by the caller and cannot be queued there.

Strict-mode behaviour is unchanged.

Tested on a Snapdragon X2 Elite laptop (arm-smmu-v3, PCIe Gen5 NVMe):
128 KiB QD1 read 478 -> 4352 MiB/s, clat median 194 -> 20 us, and a
full kernel compile stays AER-clean in DMA-FQ mode.

Signed-off-by: Roman Stingler <roman.stingler@gmail.com>
---
 drivers/iommu/dma-iommu.c | 51 ++++++++++++++++++++++++++++++---------
 1 file changed, 39 insertions(+), 12 deletions(-)

diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 78742aeba932..c86d9e7dc79c 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -1869,7 +1869,8 @@ EXPORT_SYMBOL_GPL(dma_iova_try_alloc);
  * which unlinks all ranges and frees the IOVA space in a single efficient
  * operation.
  */
-void dma_iova_free(struct device *dev, struct dma_iova_state *state)
+static void __dma_iova_free(struct device *dev, struct dma_iova_state *state,
+		struct iommu_iotlb_gather *gather)
 {
 	struct iommu_domain *domain = iommu_get_dma_domain(dev);
 	struct iommu_dma_cookie *cookie = domain->iova_cookie;
@@ -1878,7 +1879,12 @@ void dma_iova_free(struct device *dev, struct dma_iova_state *state)
 	size_t size = dma_iova_size(state);
 
 	iommu_dma_free_iova(domain, state->addr - iova_start_pad,
-			iova_align(iovad, size + iova_start_pad), NULL);
+			iova_align(iovad, size + iova_start_pad), gather);
+}
+
+void dma_iova_free(struct device *dev, struct dma_iova_state *state)
+{
+	__dma_iova_free(dev, state, NULL);
 }
 EXPORT_SYMBOL_GPL(dma_iova_free);
 
@@ -2108,16 +2114,16 @@ static void iommu_dma_iova_unlink_range_slow(struct device *dev,
  *
  * Unlink a range of IOVA space for the given IOVA state.
  */
-void dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
+static void __dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
 		size_t offset, size_t size, enum dma_data_direction dir,
-		unsigned long attrs)
+		unsigned long attrs, bool defer,
+		struct iommu_iotlb_gather *iotlb_gather)
 {
 	struct iommu_domain *domain = iommu_get_dma_domain(dev);
 	struct iommu_dma_cookie *cookie = domain->iova_cookie;
 	struct iova_domain *iovad = &cookie->iovad;
 	dma_addr_t addr = state->addr + offset;
 	size_t iova_start_pad = iova_offset(iovad, addr);
-	struct iommu_iotlb_gather iotlb_gather;
 	size_t unmapped;
 
 	if ((state->__size & DMA_IOVA_USE_SWIOTLB) ||
@@ -2125,14 +2131,27 @@ void dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
 	     !(attrs & (DMA_ATTR_SKIP_CPU_SYNC | DMA_ATTR_MMIO))))
 		iommu_dma_iova_unlink_range_slow(dev, addr, size, dir, attrs);
 
-	iommu_iotlb_gather_init(&iotlb_gather);
+	iommu_iotlb_gather_init(iotlb_gather);
+	if (defer)
+		iotlb_gather->queued = READ_ONCE(cookie->fq_domain);
 
 	size = iova_align(iovad, size + iova_start_pad);
 	addr -= iova_start_pad;
-	unmapped = iommu_unmap_fast(domain, addr, size, &iotlb_gather);
+	unmapped = iommu_unmap_fast(domain, addr, size, iotlb_gather);
 	WARN_ON(unmapped != size);
 
-	iommu_iotlb_sync(domain, &iotlb_gather);
+	if (!iotlb_gather->queued)
+		iommu_iotlb_sync(domain, iotlb_gather);
+}
+
+void dma_iova_unlink(struct device *dev, struct dma_iova_state *state,
+		size_t offset, size_t size, enum dma_data_direction dir,
+		unsigned long attrs)
+{
+	struct iommu_iotlb_gather iotlb_gather;
+
+	__dma_iova_unlink(dev, state, offset, size, dir, attrs, false,
+			  &iotlb_gather);
 }
 EXPORT_SYMBOL_GPL(dma_iova_unlink);
 
@@ -2152,14 +2171,22 @@ void dma_iova_destroy(struct device *dev, struct dma_iova_state *state,
 		size_t mapped_len, enum dma_data_direction dir,
 		unsigned long attrs)
 {
+	struct iommu_iotlb_gather iotlb_gather;
+
 	if (mapped_len)
-		dma_iova_unlink(dev, state, 0, mapped_len, dir, attrs);
+		__dma_iova_unlink(dev, state, 0, mapped_len, dir, attrs, true,
+				  &iotlb_gather);
+	else
+		iommu_iotlb_gather_init(&iotlb_gather);
 
 	/*
-	 * We can be here if the first call to dma_iova_link() failed and
-	 * there is nothing to unlink, so let's be more clear.
+	 * With DMA-FQ (lazy) invalidation the unmapped range, the freed page
+	 * table pages in @iotlb_gather.freelist and the IOVA range itself are
+	 * handed to the flush queue, so none of them can be reused before the
+	 * deferred invalidation is flushed.  In strict mode @queued is false
+	 * and the IOVA is freed immediately.
 	 */
-	dma_iova_free(dev, state);
+	__dma_iova_free(dev, state, &iotlb_gather);
 }
 EXPORT_SYMBOL_GPL(dma_iova_destroy);
 
-- 
2.56.1

