Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048192;
	b=rvSTt2p4dhbZHVMa6wC3OFM6Y5QnGJCsRIu4HX65iazhw7fzjXWEQD9ecoc7qThIGIbE
	 3ev8/b2j7sF3AyFJ17gzYfJAg/ZVcWZRII09EhkstsfalWMq1DRRqGlQGAlRuLoRWfeUL
	 reixlmFC1VkaqIwgbiHW644UhdorZ8uht6L/WlKl//MKEmZ/UaBW61T9zqWJhDfYrrDAS
	 paWouAvIgO3sy0Qr2p4PHRaq5nOwGoqjhJ8kyrzSP3WiXC1UPapoZDwJcQ/Y70NHN80jm
	 kUxLDnyub8bwwYwL8bnTD8aPoqu4tpwBSj8y8mLVIRXwCx5vfAPATCZtSASA1l/pKnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048192;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8/n4JK4vwHfHFmXDe1L+7MMRWEu7m4jAz8d3ULCDnJY=;
	b=u9nLAJW4G3MeSunzmrZoL08rTnMraftYYSGIhpi4EEhpdljRPh/cTNea3i/3yvUhTnI6
	 r/Vtg4jmWnfjNu9k0VRpKH7BzhfpZpA+Gfkmux86VJUKgyYKSsV4HxPsm9RZQ4r+JzkGx
	 qAWF8p4dD6xaI6NqMzXf5Kvh1uAz+WyoqJC/2GJSgebmTUSPRspP+l15F2YoNsz9XFJaB
	 ibinIYsGFCf+HwI1XALWSj0ZClNFWZmeTknpif/XQK0AdzcNU6eNEbIjIojgn/Z8rZuyC
	 6oF5okQqk6ycEr4VUa858J/K7Y1y/Hj0gIIc4ebnFdjrf8QQQdicSnDRnHl9uZyDhTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lOBKloMt;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7136606A325
	for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 04:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7136606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lOBKloMt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8/
	n4JK4vwHfHFmXDe1L+7MMRWEu7m4jAz8d3ULCDnJY=; b=lOBKloMtj6MDHgWfy/
	nVVgZ/efyPs2LRkhg1rk9RgtO/EGuWiempiJq7Dt7kiczCWdqKki8lwX2hxW5uyK
	pJJUPH+pfAd9AMfIVbjnv2U2J4L3ZBKwvUZaAfG4Ya4zGhWTCSNC7FB893WHsagZ
	IrawkEXs6EeDnFGmV4cyTDM6I=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBHsYdhxxxr3816LQ--.59S2;
	Sat, 12 Dec 2026 12:02:42 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Yong Wu <yong.wu@mediatek.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iommu/mediatek-v1: clear m4u_dom before freeing domain
Date: Sat, 12 Dec 2026 12:02:40 +0800
Message-ID: <20261212040240.44448-1-junlin_0118@163.com>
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
X-CM-TRANSID:PygvCgBHsYdhxxxr3816LQ--.59S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw1rJw4kXFykXFy5try7KFg_yoWrZr4kpF
	WUGrsIvrWUtr18AF4DCr17u34FgFZ2yFy7Ww15Kws3Wry3KryDCanrXFyrGF9ayrWxCw47
	Ars0kr9rur4jyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jAHUDUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2wLrf2scx2KFAgAA3Y

mtk_iommu_v1_domain_free() frees the page table and domain without
clearing data->m4u_dom or synchronizing with mtk_iommu_v1_isr(), leaving
a dangling pointer for fault interrupts. It also dereferences dom->data
for domains that were never finalized.

Attach publishes data->m4u_dom before finalisation succeeds, and resume
dereferences it unconditionally.

Publish m4u_dom only after finalisation, clear it and synchronize the IRQ
before freeing the domain, and add NULL checks in the free, ISR, and
resume paths.

LLM assistance was used for code review.
Compile-tested on x86_64; runtime testing was not performed due to lack
of the required hardware.

Fixes: b17336c55d89 ("iommu/mediatek: add support for mtk iommu generation one HW")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/iommu/mtk_iommu_v1.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/iommu/mtk_iommu_v1.c b/drivers/iommu/mtk_iommu_v1.c
index 66df5bb67..52572802e 100644
--- a/drivers/iommu/mtk_iommu_v1.c
+++ b/drivers/iommu/mtk_iommu_v1.c
@@ -204,7 +204,7 @@ static void mtk_iommu_v1_tlb_flush_range(struct mtk_iommu_v1_data *data,
 static irqreturn_t mtk_iommu_v1_isr(int irq, void *dev_id)
 {
 	struct mtk_iommu_v1_data *data = dev_id;
-	struct mtk_iommu_v1_domain *dom = data->m4u_dom;
+	struct mtk_iommu_v1_domain *dom = READ_ONCE(data->m4u_dom);
 	u32 int_state, regval, fault_iova, fault_pa;
 	unsigned int fault_larb, fault_port;
 
@@ -222,8 +222,8 @@ static irqreturn_t mtk_iommu_v1_isr(int irq, void *dev_id)
 	 * MTK v1 iommu HW could not determine whether the fault is read or
 	 * write fault, report as read fault.
 	 */
-	if (report_iommu_fault(&dom->domain, data->dev, fault_iova,
-			IOMMU_FAULT_READ))
+	if (!dom || report_iommu_fault(&dom->domain, data->dev, fault_iova,
+				       IOMMU_FAULT_READ))
 		dev_err_ratelimited(data->dev,
 			"fault type=0x%x iova=0x%x pa=0x%x larb=%d port=%d\n",
 			int_state, fault_iova, fault_pa,
@@ -262,10 +262,9 @@ static void mtk_iommu_v1_config(struct mtk_iommu_v1_data *data,
 	}
 }
 
-static int mtk_iommu_v1_domain_finalise(struct mtk_iommu_v1_data *data)
+static int mtk_iommu_v1_domain_finalise(struct mtk_iommu_v1_data *data,
+					struct mtk_iommu_v1_domain *dom)
 {
-	struct mtk_iommu_v1_domain *dom = data->m4u_dom;
-
 	spin_lock_init(&dom->pgtlock);
 
 	dom->pgt_va = dma_alloc_coherent(data->dev, M2701_IOMMU_PGT_SIZE,
@@ -298,9 +297,15 @@ static void mtk_iommu_v1_domain_free(struct iommu_domain *domain)
 	struct mtk_iommu_v1_domain *dom = to_mtk_domain(domain);
 	struct mtk_iommu_v1_data *data = dom->data;
 
-	dma_free_coherent(data->dev, M2701_IOMMU_PGT_SIZE,
-			dom->pgt_va, dom->pgt_pa);
-	kfree(to_mtk_domain(domain));
+	if (data) {
+		if (READ_ONCE(data->m4u_dom) == dom) {
+			WRITE_ONCE(data->m4u_dom, NULL);
+			synchronize_irq(data->irq);
+		}
+		dma_free_coherent(data->dev, M2701_IOMMU_PGT_SIZE,
+				  dom->pgt_va, dom->pgt_pa);
+	}
+	kfree(dom);
 }
 
 static int mtk_iommu_v1_attach_device(struct iommu_domain *domain,
@@ -318,12 +323,10 @@ static int mtk_iommu_v1_attach_device(struct iommu_domain *domain,
 		return 0;
 
 	if (!data->m4u_dom) {
-		data->m4u_dom = dom;
-		ret = mtk_iommu_v1_domain_finalise(data);
-		if (ret) {
-			data->m4u_dom = NULL;
+		ret = mtk_iommu_v1_domain_finalise(data, dom);
+		if (ret)
 			return ret;
-		}
+		WRITE_ONCE(data->m4u_dom, dom);
 	}
 
 	mtk_iommu_v1_config(data, dev, true);
@@ -748,10 +751,12 @@ static int __maybe_unused mtk_iommu_v1_suspend(struct device *dev)
 static int __maybe_unused mtk_iommu_v1_resume(struct device *dev)
 {
 	struct mtk_iommu_v1_data *data = dev_get_drvdata(dev);
+	struct mtk_iommu_v1_domain *dom = READ_ONCE(data->m4u_dom);
 	struct mtk_iommu_v1_suspend_reg *reg = &data->reg;
 	void __iomem *base = data->base;
 
-	writel_relaxed(data->m4u_dom->pgt_pa, base + REG_MMU_PT_BASE_ADDR);
+	if (dom)
+		writel_relaxed(dom->pgt_pa, base + REG_MMU_PT_BASE_ADDR);
 	writel_relaxed(reg->standard_axi_mode,
 		       base + REG_MMU_STANDARD_AXI_MODE);
 	writel_relaxed(reg->dcm_dis, base + REG_MMU_DCM);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

