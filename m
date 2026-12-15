Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374571;
	b=z86sqyTCLABwbVBeVVoziPpcGR7Nnxn5gmz0IwFl3Q+4psohbkyWSRvOF1fjhdEpTP0c
	 N6XMl+lfEztvQrIs+T37Wgd1fTwL1sko6MlxdI7d8oOqIUdB3GosbafG9TM7KR21TlMrK
	 t6/bh4+9ktwNaH1ahoLxF7Z3t2kZCXUwmlJqeb6JxkvQUIgiYzWZhRFmntjNBGYf7iEZC
	 Mv0Wy9oNS3Fh70Fw51pTi2FGQogZKQL6bTNSJJ+/4Vytz95iigF67atPZG5R4TjbYmiaP
	 VtbELrEHDNRKwgoUCMFxTcw5CXXfvemu0g2+YhNcu4g/aO6qvJXo3886X+FdaAPNeiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374571;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=Waf20n7l6Ft8oRmgFqE0tPuP/2+Xs99zBpIGYk+Nnfo=;
	b=qLFKNUigq0Mmn2PfBU6c9qBGBqwcS/5WLrlujIZrDZM8Ag+nh/mlV0BwLx2z0bc0y5bT
	 Kn/bGWvO0FC/2Bh5abrN2TjZvPbsk+7d7LjuskS0qFZklh8/7WhLn2i1sKdUIsd4WX36W
	 6/6uyNma+mpgSosi+KSQ/gMpMigYwNNv5lW4+sxGILWRrpmNkiAOKUa56aFz9TnygAnKN
	 5Iz4Bx6NxHkvqKbxJTnlpEMRQsZ06i7lpPH+r2oddTsdXQ0KnWUT1+yix/NUEF8HKQTvN
	 ZwUof3TRogYuAzmzTqtZ5+3g++v9nby3bzGewAWyb2KNqhpa8wBjJX8XgWvF4SDhxUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=RQb2rOLf;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858F7606A31D
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 22:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=RQb2rOLf
Received: from abreu (ip-095-090-245-083.vkd79.pools.vodafone-ip.de [95.90.245.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id A92004C5E4F282;
	Tue, 15 Dec 2026 23:41:32 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Robin Murphy <robin.murphy@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ajay Kumar <ajaykumar.rs1989@gmail.com>,
	iommu@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [RFC PATCH 1/2] media: s5p-mfc: Put the firmware right above the reserved IOVAs
Date: Tue, 15 Dec 2026 23:41:19 +0100
Message-ID: <af8891db7a59507fc71b94b4a954de82f3a98b7a.1797372665.git.pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797370235.git.pmenzel@molgen.mpg.de>
References: <cover.1797370235.git.pmenzel@molgen.mpg.de>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797374494; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=Waf20n7l6Ft8oRmgFqE0tPuP/2+Xs99zBpIGYk+Nnfo=; 
	b=RQb2rOLfAjA1gAlDjVTmcM94Y68bczjVEwRixBd9LToK+EBA8oKlU3qOi70U4HVLRHKE83ywpL9q
	TQkWn0C+CgnVpjo+6DiQS5DygUfxoJvJ2KxwHmmGjUUT/3ikLbm9e+oMz6i+EQBhZMZEuZtw7emQRZ
	jHgjOrmvHIN5Re5qkKfYbO3Iwg+AcKzROW43fvzalhcVaGGCN6Ci68EVcMzrs8lU1aLwincQGlxfEz
	e3KAHY55c/EZi+uQ27b9FR51B2Vvxq3PLDeEOkqppT2SJm2F8cXecXOs6uUiZXy/kkAYTRlFWuyYFX
	Y9yFByZwZjtdlunSv0JJDMg8HRGOioLQ==

The MFC firmware rejects buffers below its own base address. With the
ARM DMA-IOMMU glue code, the first allocation of the device, the block
for the firmware and the context buffers, got the lowest IOVA, so every
later buffer was above it. The generic IOMMU-DMA code, used on arm64,
allocates IOVAs from the top downwards, so the firmware block gets the
highest IOVA and every buffer lies below it. On the Exynos7885 (MFC
v11), the firmware then fails parsing the first stream header with error
0x37 (the firmware image contains the string "Illegal address"):

    s5p_mfc_set_dec_stream_buffer_v6:594: inst_no: 0, buf_addr: 0xfbfc0000,
    buf_size: 0x000029f3 (10739)
    s5p_mfc_init_decode_v6:1759: InstNo: 0/3
    s5p_mfc_init_decode_v6:1761: BUFs: fbfc0000 fbfc0000 fbfc0000
    s5p_mfc_cmd_host2risc_v6:19: Issue the command: 3
    s5p_mfc_irq:672: Int reason: 32 (err: 00000037)

(the firmware block was at 0xfc000000). Putting the block at the bottom
through a small coherent DMA mask alone does not help: the allocator
goes on downwards from its last allocation, and the next buffer lands
right below the block (the first line is a debug print):

    s5p-mfc 12c30000.codec: TEST iova mode 1: 64 MiB firmware block at 0x0000000004000000
    s5p_mfc_set_dec_stream_buffer_v6:601: inst_no: 0, buf_addr: 0x03e00000,
    s5p_mfc_irq:681: Int reason: 32 (err: 00000037)

DMA_ATTR_LOW_ADDRESS, proposed in 2020 and 2022 [1][2], was rejected,
as a driver with such constraints should not rely on the order of a
generic allocator. The vendor kernel gives the MFC the IOVAs from
0x10000000 up and puts the firmware there.

Let the device tree reserve the IOVAs below the firmware with
iommu-addresses, which the IOMMU-DMA code never hands out, and allocate
the firmware block with a coherent DMA mask ending right above the
reservation, so it lands at its end, and every other buffer above it.
Without such a reservation nothing changes.

Tested on a Samsung Galaxy Tab A 10.1 (SM-T510, Exynos7885, MFC v11.2,
firmware 2019-02-08) with ffmpeg 9.1 (v4l2m2m): the firmware block is at
0x10000000, all buffers are below 0x80000000, and H.264, HEVC, VP8 and
VP9 decode bit-exact with the software decoders; encoding works.

Link: https://lore.kernel.org/all/20200925141218.13550-9-m.szyprowski@samsung.com/ [1]
Link: https://lore.kernel.org/all/20220511121544.5998-1-ajaykumar.rs@samsung.com/ [2]
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Written with an LLM (Claude Code, claude-opus-5-5), see the cover
    letter.

 .../media/platform/samsung/s5p-mfc/s5p_mfc.c  | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
index bdd32fb81505e..6d63853da7586 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c
@@ -10,6 +10,7 @@
 #include <linux/delay.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/iommu.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/sched.h>
@@ -1227,10 +1228,41 @@ static void s5p_mfc_unconfigure_2port_memory(struct s5p_mfc_dev *mfc_dev)
 	vb2_dma_contig_clear_max_seg_size(mfc_dev->mem_dev[BANK_R_CTX]);
 }
 
+/*
+ * The firmware rejects buffers below its base address. If the IOVAs from 0
+ * up are reserved for the device, return where the reservation ends, so the
+ * firmware can go there and every other buffer comes above it.
+ */
+static dma_addr_t s5p_mfc_iova_base(struct device *dev)
+{
+	struct iommu_resv_region *region;
+	LIST_HEAD(resv_regions);
+	dma_addr_t base = 0;
+	bool grown;
+
+	iommu_get_resv_regions(dev, &resv_regions);
+	do {
+		grown = false;
+		list_for_each_entry(region, &resv_regions, list) {
+			if (region->type != IOMMU_RESV_RESERVED ||
+			    region->start > base ||
+			    region->start + region->length <= base)
+				continue;
+			base = region->start + region->length;
+			grown = true;
+		}
+	} while (grown);
+	iommu_put_resv_regions(dev, &resv_regions);
+
+	return base;
+}
+
 static int s5p_mfc_configure_common_memory(struct s5p_mfc_dev *mfc_dev)
 {
 	struct device *dev = &mfc_dev->plat_dev->dev;
 	unsigned long mem_size = SZ_4M;
+	dma_addr_t iova_base = 0;
+	u64 mask;
 
 	if (IS_ENABLED(CONFIG_DMA_CMA) || exynos_is_iommu_available(dev))
 		mem_size = SZ_8M;
@@ -1242,8 +1274,15 @@ static int s5p_mfc_configure_common_memory(struct s5p_mfc_dev *mfc_dev)
 	if (!mfc_dev->mem_bitmap)
 		return -ENOMEM;
 
+	/* Limit the firmware block to the IOVAs right above the reservation */
+	mask = dev->coherent_dma_mask;
+	if (exynos_is_iommu_available(dev))
+		iova_base = s5p_mfc_iova_base(dev);
+	if (iova_base)
+		dma_set_coherent_mask(dev, iova_base + mem_size - 1);
 	mfc_dev->mem_virt = dma_alloc_coherent(dev, mem_size,
 					       &mfc_dev->mem_base, GFP_KERNEL);
+	dma_set_coherent_mask(dev, mask);
 	if (!mfc_dev->mem_virt) {
 		bitmap_free(mfc_dev->mem_bitmap);
 		dev_err(dev, "failed to preallocate %ld MiB for the firmware and context buffers\n",
-- 
2.56.1

