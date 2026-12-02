Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225619;
	b=VOQ1RskUsO+7mmSByM0UDTGgL80PACFwBCA+VT9125/kbLvDi7LnG9UHP7afdB7UGDaK
	 LGQ9DbFp7LTSNMZBIPZ3v1sFFMNpvXC3+njFZWqX8X4Ibs5DSBGqT2G59t/LahPpVk4db
	 jWF0t1fwD9EhPkbUm7UgQbZ4w0XG5jYGZATJ+KEuO8b9mDnXf8D5Rv9+Ux945noIgpltY
	 EI8ljIBdSGNqBPGpPfhdJhi1iR9ZHqadvw7kriUrZ3hdh5jBm0lEzBeowRv14tRRS+kt9
	 s54Zws9WUQ0xh6UUYaLJnVTzlpV1yx/Hhc27OmpxNzBzYVXMeUuiU+XMFPMVBCiKCTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sxdNkw0hlWFrhPBFZNxpTCoPqqqTDLS4aG3WapohKrk=;
	b=c99TZaXLJ8aMi07XgAo9Y0kja+PR4EW/IMFL5BlOyv3mArWVoOjuVw0qbQRt4SQZwDo2
	 s25NUkS523YSLiCx86i8A4Xz0IKDoegr5d3A1zjj2VhX6K+OoUNn5Wnni7K/mbHRhNbe5
	 G0KqYlxxagDEJNRiGp5V+geZpxLswb5azNzt/3l6tWiBGOrMgQYaFosHYYXVURG+F/+ds
	 UgdcFrkBoY+dKkM/XxOz1s8esvKhsgDG8/304N9zKjQkCAyYpp1tHuuooSoQ0uyRDzi45
	 xsOUSjxfHrDUoY7KXLVHiOnYx0taWOcmeXrgefjFO+vFIvxZ/IVpXsmnC6N9IaLrBQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KBka6jzK;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AE2606A337
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 15:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AE2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KBka6jzK
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f03920c477so109458425ad.2
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 07:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796225618; x=1796830418; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sxdNkw0hlWFrhPBFZNxpTCoPqqqTDLS4aG3WapohKrk=;
        b=KBka6jzKBaDZJ9S6vQrczgqFiB2cDODCr9FRfvJljtzJU5td5qV3nsC4mmo8lIObzc
         mdJbg9YTDHFbDEi+KQF0EQ3fy9YpLfB+oDplfB7oyG8DxSHQkcNvD2ngOTmR0pKd9Ajr
         xtBR2/iMFPWU5+XGstDbdRysqf1LXqSmS8sOzm7J6cVr6QvQnnlParqAYsysHo4uWmY6
         nK5gqpzXhg1XNlD2zfnoozZcITtgdb29dxviJHxKsqVxmQon0HyBw6hBsOEZxQrTa2yt
         6k13Y0rQXeOOCoRIlOBKnVg+G7As/uOOVNKe3W7UW14ZupVpLKCOBK39z/1mfgvoaC8S
         FV3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225618; x=1796830418;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sxdNkw0hlWFrhPBFZNxpTCoPqqqTDLS4aG3WapohKrk=;
        b=w1GkcPMOWk1dmcus8whaYn74q3RQM7YeMkK81bQJN0V/1tBiG2/4fYOUCIgIZbytJd
         9pwi3LKeYwPZkSiX3aED2ChoPftvGs/jEcclCfPwdbxgmEFITFy9347ImTdKBnCMPNWk
         5gQ0jSrIzPf+muWSEbtAAAkpMDIZegeyrWgbv2xRZn9ARYiPvRVrUYOaOYS7NY91Q2EB
         z02gkFuRk6kucTGRVYy+CDH94rvxIBilMSEmdckiEw/KIQOZxPWTtyAZgEjOwlUs07c0
         8oF3VgRIsfFlwmJ9zWzkjZh3aiFz7fOx1bFAvRneYsLhPEOH0tYvFU+rOY+Pw86deMTW
         os7w==
X-Forwarded-Encrypted: i=1; AL+hErEAh6AjUHrXNsVBeDsqm4LIElfrye2W+9QCrJhxF5wW27e94QvJdIOKKJCB2aShMw/diulisQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+vxoRMBetFjD6nv69iHErvU9wH13PJwn1uSv/iZ1xzBEFoqz2X
	Zb2IGL4p8OjTLYvl8L72CJX1VBx1jLUM99aMju3AaL33Q1WPACi7IWTXwzsoZ09r5Oo=
X-Gm-Gg: AZFdTZfD69SYJMYDGX8Udd2+KyWZNT35aNMmRW8k1iqUCnU9IT8mLn2Z5o1UMxfOC3g
	tw26zPWRYWiutYgW49ZtT8eEaVPqAjXuBb8WV214PKpn9yJxV0Ew8FUc0kUy5cQoXYVaLkoyd0y
	CjdC+K2ncurBx9FMBdLR8xG364nXYPJu4w7QBvhNebsuK8bKCUE0NIyL6OCq90rrRqzBH0sr8p3
	6P9dhelJlieEElou5W4WeDETTYHuV0ISzMxRDHqXc5NAHupESGa/LvMqJqZSZhV1gPM/m4YmZmD
	2AoyzX8yAp7EDNKFy3V2qlP8kMuvjRYQpnY/reDq8jCndXV4dL21XSqXkGPIZ+12sjKgtnq4t+K
	09xPD0D/tIqCxHDi6SlV+zxQzdX5DPhhDrzeB0Ua6CeS/dHrUpzeWjkYi5TXenIjTFALMFXk8cQ
	HudHS9vGDoAp3/BKVv0z69hU2GW1tpxGJYc7DQdWsk4q687BT07XM4QMcAJOiUPK0xwXCWMloXL
	aDrNnCQFGx8TQBPUuhVtsn1tvLy8OmSm2b1GcC6QWmTh9rw7/iJ8PARye3U+Zu7KMk7qhPG29js
	gwp0EEoNXFjNXwyh0QXrn3U+GIY8PAcvZwNrgjbQj6I=
X-Received: by 2002:a17:903:1a68:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f03f0fdad2mr450224415ad.16.1796225618098;
        Wed, 02 Dec 2026 07:33:38 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:58::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a69sm198761275ad.18.2026.12.02.07.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:33:37 -0800 (PST)
From: Joe Damato <joe@dama.to>
To: Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Joe Damato <joe@dama.to>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] iommu/dma: Skip iova_to_phys() on unmap when unneeded
Date: Wed,  2 Dec 2026 07:33:24 -0800
Message-ID: <20261202153325.2819538-1-joe@dama.to>
X-Mailer: git-send-email 2.53.1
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

iommu_dma_unmap_phys() looks up the physical address of every mapping
with iommu_iova_to_phys() before unmapping it.

This is unneeded for a coherent device that does not use a swiotlb.
Skipping this saves a page table walk.

iommu_dma_sync_single_for_cpu() already skips the walk for these
devices, so do the same in iommu_dma_unmap_phys().

For these devices the WARN_ON(!phys) is no longer reached, so unmapping
an IOVA that is not mapped no longer warns there. CONFIG_DMA_API_DEBUG
still catches this class of driver bug.

Signed-off-by: Joe Damato <joe@dama.to>
---
v2:
  - Squash into one patch and drop the helper; open-code the condition
    as Robin suggested.
  - Rebase on iommu/core.

v1: https://lore.kernel.org/20261106175745.3362057-1-joe@dama.to/

Measured on prod hosts serving TX heavy network traffic, which unmaps TX
buffers on completion:

  - Intel Xeon Gold 6138 (Skylake), VT-d: iova_to_phys() on unmap was
    119-143 ns per TX packet (~0.5% of busy CPU) before, 0 after.
  - AMD EPYC 9334 (Genoa), AMD IOMMU: ~10 ns per TX packet (~0.1% of busy
    CPU) before, 0 after.

 drivers/iommu/dma-iommu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 7c5abb77f4d6..80448fe533bf 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -1256,7 +1256,8 @@ void iommu_dma_unmap_phys(struct device *dev, dma_addr_t dma_handle,
 {
 	phys_addr_t phys;
 
-	if (attrs & (DMA_ATTR_MMIO | DMA_ATTR_REQUIRE_COHERENT)) {
+	if ((attrs & (DMA_ATTR_MMIO | DMA_ATTR_REQUIRE_COHERENT)) ||
+	    (dev_is_dma_coherent(dev) && !dev_use_swiotlb(dev, size, dir))) {
 		__iommu_dma_unmap(dev, dma_handle, size);
 		return;
 	}

base-commit: a0aa8306adbb522f3f2a26393cc1e12a1836f084
-- 
2.53.1-Meta

