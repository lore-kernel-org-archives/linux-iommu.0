Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576504;
	b=qBI+kf6VKW7RqBHM69eVD+bfpOOF2s/NfzBYRKyNfsi7cjuDdeEBYif4sueVy0fh5x7y
	 BKhEFQB8irFmB9wPV+GhUSrWo6OO+gcDa8vBD16vCHKPqoRSTvr4uo82tCz/illCtJXK/
	 oHEk+RNFd819RBL7YsO6owy20TUoguUdN2vb0Y2I0NpTisEH7LmJnxH/h784b2EreuXhz
	 i6gM0uDkDJ4CsQWh7B6/BuKgHUyr68wgE2Hem8/r/RYebuO3DiPmVOMl05hfBJM4uz2ea
	 U+XrbFqIliWiP9azXNGBPNjCA8iV+BH1a0P5LqHvMqUgBe2tjUieoDs2Zq25HHYJVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576504;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HuKtRVPM0lf/dC2NfDZx0aDEGTcSZAo3k+KkBogeuis=;
	b=g96iDhBoBIXThCfPmlDqJ+uU6w1Pf7l1pKqNJEMo0wsZEEG7dG1tiuNS5xuk2q2fXAwL
	 6lDCPbSa6mlIPPaaz0+bqDFVVCLqL7dREft/dLfslnZ1S0jsDlKvSXjiDIiez7ASvf+tG
	 /dmGx7rPSsBTmcXdSqHemK3EZsdjANmJkGl6IWvjmSGzW9fANvWV87wKOVxU3udrKbwzU
	 ryMaVc+zy/hRM3MiaNdJw33nkAcS7zUEMAWAvTssi9nVBavnIBJL2S4/kWdyYUpFpQU2f
	 2URUrZlLmleZnRgZDrEIo5prKydrYoRtALhrfeLcS6cFCdezzyvm5O59K9hvkfi9iSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=7owmO51K;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=hHkP1apx;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5C6606A335
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 20:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5C6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=7owmO51K;
	dkim=pass (2048-bit key) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=hHkP1apx
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798576474; bh=HuKtRVPM0lf/dC2NfDZx0aD
	EGTcSZAo3k+KkBogeuis=; b=7owmO51KkQpSDicsRw8oKS3IZHTJKM7fyKj0YSKq0SAeQ2qBb/
	ijsiP8wgdNa2o3XmoHtye0iSpiwPzsIuYQCQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798576474; bh=HuKtRVPM0lf/dC2NfDZx0aD
	EGTcSZAo3k+KkBogeuis=; b=hHkP1apxgi11aQIkS90hA+ihIlFvO4Op5xzkNdY6CeAFqP3JBt
	MRjy+IZMERi7sqrTEubLL9h84zLGcvRmn3kWbtahK2j9zkrVQbkw8kFdPesKZLgzlmEmtHfDqkx
	OkZmy3vWNW5mSU4k/1NXDMAEDjhaMHpXyLlfK8Kd2NTgFegdyKga90spfaaO926LEqszCll9XLT
	cO3LMUWbDBYBy7GSYlzvAw0dLajK/5Pd5h3HmBxsyRGK6Ux8VZWFDVXwaFAeVv9q2mwUe70qe9q
	zIWPFvpLcbvp8DLFqlSI6+X7sg4hTDPJs5I/9RGi/cSNWmZzGOKimFs8zwfb6lEBEcg==;
Message-Instance: m=1; h=sha256:DkOKviafAze3JkPp6ztHmtHez0ADB02xq53govmD
	KWs=:a0Q97X34pn9/IdIIv5/I9a6jwv3kW7idVmtN7BQv3og=;
DKIM2-Signature: i=1; m=1; t=1798576474; d=mainlining.org; mf=PHNldG90YXVA
	bWFpbmxpbmluZy5vcmc+; rt=PGpvcm9AOGJ5dGVzLm9yZz4=,PHJvYmluLm11cnBoeUBhcm0u
	Y29tPg==,PHdpbGxAa2VybmVsLm9yZz4=,PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFk
	ZWFkLm9yZz4=,PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=,PHNldG90YXVAbWFpbmxpbmluZy5v
	cmc+,PHJvYmluLmNsYXJrQG9zcy5xdWFsY29tbS5jb20+,PGpyb2VkZWxAc3VzZS5kZT4=,PGxp
	bnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==; s=v2-ed25519-20261206:
	ed25519-sha256:Q5Xu1j58iF0Nv5aGyqzLJyLzkx13weXlxXGpI4INWiB2T/Ug+OuhflWNM8Ds
	Ou31FSi5fAl4XDnzbyXj2vrwAA==|v2-mldsa44-20261206:mldsa44:eCY0AFCFtMkYUTN1
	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|v2-rsa-20261206:rsa-sha256:
	flMU5rZOxDT+4khOJVqFIz/wf+GefEfWpPq5C9Ij/y1Pd32cDTKeHZuYpvNupWhEEZzjVDSe
	Trnmc7QZygEga1VQ+iPFSUHhtZjGWPJ0mHWz3RevP0k6W6+8VFvMxivPk9iJdY4VMkVGFhCM
	zcCj69ncRJDw62IV/aIYjDJl3lU46jURkmkQBst7wt7pFQbfcqLch5n1ufNDEKeP1AKtbP70
	3r28QjiVb0v61i4dK7I92ez7jf4JH1TJ+Gnw4Sz6hG8WjvL3wwMQeCmsMZ/mctsEK3O0Ohuu
	bY5W1i5X9ZPJJFVMChebaBXSvIFiHE4A8BbG/H0gc1YTuRIPLMyOjg==;
From: Nickolay Goppen <setotau@mainlining.org>
Date: Tue, 29 Dec 2026 23:34:31 +0300
Subject: [PATCH v3 2/2] iommu/qcom: Group devices that share context banks
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-qcom-iommu-dma-for-ipa2-v3-2-69a0a96a7818@mainlining.org>
References: <20261229-qcom-iommu-dma-for-ipa2-v3-0-69a0a96a7818@mainlining.org>
In-Reply-To: <20261229-qcom-iommu-dma-for-ipa2-v3-0-69a0a96a7818@mainlining.org>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Joerg Roedel <jroedel@suse.de>
Cc: Nickolay Goppen <setotau@mainlining.org>, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798576472; l=20142;
 i=setotau@mainlining.org; s=20250815; h=from:subject:message-id;
 bh=a0Q97X34pn9/IdIIv5/I9a6jwv3kW7idVmtN7BQv3og=;
 b=5ap3UpbHIsqxHo6PZmYHhm7YLTwr7tgRVXebz+9iFy3TWXv7H6vQQ6JqraghdW1N6eqj7KlHK
 0pgPg7q9g+qAHy3qsrAXdibZX84ZHVTn7cC4OLmwzgywx3wOU6qZx7c
X-Developer-Key: i=setotau@mainlining.org; a=ed25519;
 pk=Og7YO6LfW+M2QfcJfjaUaXc8oOr5zoK8+4AtX5ICr4o=

generic_device_group() would give every device its own group, and
thus its own default domain.  That is wrong when two masters are
routed through the same context bank: the page-table base register
and ASID are per-context-bank, so the last domain attached would
overwrite the other's, and every DMA mapping made through the
overwritten domain would fault as a translation error.

This happens with IPA v2.x, where the IPA core and its BAM DMA
controller share a stream ID (e.g. 0x18 on msm8953): the BAM
controller fetches descriptors from memory allocated through the
IPA device's domain, and the IPA core walks buffers mapped through
the same domain.  They must therefore end up in one group and one
domain, exactly like devices sharing a stream ID under arm-smmu's
arm_smmu_device_group().

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 390 ++++++++++++++++++++++++++------
 1 file changed, 323 insertions(+), 67 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..895a0e5efc47 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -52,6 +52,10 @@ struct qcom_iommu_dev {
 	void __iomem		*local_base;
 	u32			 sec_id;
 	u8			 max_asid;
+	/* Protects the per-context-bank group assignments */
+	struct mutex		 group_mutex;
+	/* Serializes ctxs[]/ctx->domain against TLB invalidation */
+	spinlock_t			 ctx_lock;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
 
@@ -62,6 +66,12 @@ struct qcom_iommu_ctx {
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	struct iommu_domain	*domain;
+	/*
+	 * Group of the device(s) claiming this context bank, set by
+	 * qcom_iommu_device_group(); see the comment there.
+	 */
+	struct iommu_group	*group;
+	unsigned int		 group_users;
 };
 
 struct qcom_iommu_domain {
@@ -70,7 +80,11 @@ struct qcom_iommu_domain {
 	struct mutex		 init_mutex; /* Protects iommu pointer */
 	struct iommu_domain	 domain;
 	struct qcom_iommu_dev	*iommu;
-	struct iommu_fwspec	*fwspec;
+	struct io_pgtable_cfg	 pgtbl_cfg;
+	/* Bitmap (by asid) of contexts attached to this domain,
+	 * guarded by iommu->ctx_lock; allocated lazily.
+	 */
+	unsigned long		*ctx_mask;
 };
 
 static struct qcom_iommu_domain *to_qcom_iommu_domain(struct iommu_domain *dom)
@@ -80,12 +94,21 @@ static struct qcom_iommu_domain *to_qcom_iommu_domain(struct iommu_domain *dom)
 
 static const struct iommu_ops qcom_iommu_ops;
 
-static struct qcom_iommu_ctx * to_ctx(struct qcom_iommu_domain *d, unsigned asid)
+static unsigned int ctx_mask_words(unsigned int max_asid)
 {
-	struct qcom_iommu_dev *qcom_iommu = d->iommu;
-	if (!qcom_iommu)
-		return NULL;
-	return qcom_iommu->ctxs[asid];
+	return max_asid / 64 + 1;
+}
+
+static void ctx_mask_set(struct qcom_iommu_domain *d, unsigned int asid)
+{
+	if (d->ctx_mask)
+		d->ctx_mask[asid / 64] |= 1ULL << (asid % 64);
+}
+
+static void ctx_mask_clear(struct qcom_iommu_domain *d, unsigned int asid)
+{
+	if (d->ctx_mask)
+		d->ctx_mask[asid / 64] &= ~(1ULL << (asid % 64));
 }
 
 static inline void
@@ -115,32 +138,59 @@ iommu_readq(struct qcom_iommu_ctx *ctx, unsigned reg)
 static void qcom_iommu_tlb_sync(void *cookie)
 {
 	struct qcom_iommu_domain *qcom_domain = cookie;
-	struct iommu_fwspec *fwspec = qcom_domain->fwspec;
-	unsigned i;
+	struct qcom_iommu_dev *qcom_iommu = qcom_domain->iommu;
+	unsigned long flags;
+	unsigned int w, asid;
+	unsigned long mask;
 
-	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
-		unsigned int val, ret;
+	if (!qcom_iommu || !qcom_domain->ctx_mask)
+		return;
 
-		iommu_writel(ctx, ARM_SMMU_CB_TLBSYNC, 0);
+	spin_lock_irqsave(&qcom_iommu->ctx_lock, flags);
+	for (w = 0; w < ctx_mask_words(qcom_iommu->max_asid); w++) {
+		for (mask = qcom_domain->ctx_mask[w]; mask; mask &= mask - 1) {
+			asid = w * 64 + __builtin_ctzll(mask);
+			struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[asid];
+			unsigned int val, ret;
 
-		ret = readl_poll_timeout(ctx->base + ARM_SMMU_CB_TLBSTATUS, val,
-					 (val & 0x1) == 0, 0, 5000000);
-		if (ret)
-			dev_err(ctx->dev, "timeout waiting for TLB SYNC\n");
+			if (!ctx || ctx->domain != &qcom_domain->domain)
+				continue;
+
+			iommu_writel(ctx, ARM_SMMU_CB_TLBSYNC, 0);
+
+			ret = readl_poll_timeout(ctx->base + ARM_SMMU_CB_TLBSTATUS, val,
+					(val & 0x1) == 0, 0, 5000000);
+			if (ret)
+				dev_err(ctx->dev, "timeout waiting for TLB SYNC\n");
+		}
 	}
+	spin_unlock_irqrestore(&qcom_iommu->ctx_lock, flags);
 }
 
 static void qcom_iommu_tlb_inv_context(void *cookie)
 {
 	struct qcom_iommu_domain *qcom_domain = cookie;
-	struct iommu_fwspec *fwspec = qcom_domain->fwspec;
-	unsigned i;
+	struct qcom_iommu_dev *qcom_iommu = qcom_domain->iommu;
+	unsigned long flags;
+	unsigned int w, asid;
+	unsigned long mask;
 
-	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
-		iommu_writel(ctx, ARM_SMMU_CB_S1_TLBIASID, ctx->asid);
+	if (!qcom_iommu || !qcom_domain->ctx_mask)
+		return;
+
+	spin_lock_irqsave(&qcom_iommu->ctx_lock, flags);
+	for (w = 0; w < ctx_mask_words(qcom_iommu->max_asid); w++) {
+		for (mask = qcom_domain->ctx_mask[w]; mask; mask &= mask - 1) {
+			asid = w * 64 + __builtin_ctzll(mask);
+			struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[asid];
+
+			if (!ctx || ctx->domain != &qcom_domain->domain)
+				continue;
+
+			iommu_writel(ctx, ARM_SMMU_CB_S1_TLBIASID, ctx->asid);
+		}
 	}
+	spin_unlock_irqrestore(&qcom_iommu->ctx_lock, flags);
 
 	qcom_iommu_tlb_sync(cookie);
 }
@@ -149,23 +199,35 @@ static void qcom_iommu_tlb_inv_range_nosync(unsigned long iova, size_t size,
 					    size_t granule, bool leaf, void *cookie)
 {
 	struct qcom_iommu_domain *qcom_domain = cookie;
-	struct iommu_fwspec *fwspec = qcom_domain->fwspec;
-	unsigned i, reg;
+	struct qcom_iommu_dev *qcom_iommu = qcom_domain->iommu;
+	unsigned int w, asid, reg;
+	unsigned long flags, mask;
 
-	reg = leaf ? ARM_SMMU_CB_S1_TLBIVAL : ARM_SMMU_CB_S1_TLBIVA;
+	if (!qcom_iommu || !qcom_domain->ctx_mask)
+		return;
 
-	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
-		size_t s = size;
-		unsigned long addr;
+	reg = leaf ? ARM_SMMU_CB_S1_TLBIVAL : ARM_SMMU_CB_S1_TLBIVA;
 
-		addr = (iova >> 12) << 12;
-		addr |= ctx->asid;
-		do {
-			iommu_writel(ctx, reg, addr);
-			addr += granule;
-		} while (s -= granule);
+	spin_lock_irqsave(&qcom_iommu->ctx_lock, flags);
+	for (w = 0; w < ctx_mask_words(qcom_iommu->max_asid); w++) {
+		for (mask = qcom_domain->ctx_mask[w]; mask; mask &= mask - 1) {
+			asid = w * 64 + __builtin_ctzll(mask);
+			struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[asid];
+			unsigned long addr = iova;
+			size_t s = size;
+
+			if (!ctx || ctx->domain != &qcom_domain->domain)
+				continue;
+
+			addr = (addr >> 12) << 12;
+			addr |= ctx->asid;
+			do {
+				iommu_writel(ctx, reg, addr);
+				addr += granule;
+			} while (s -= granule);
+		}
 	}
+	spin_unlock_irqrestore(&qcom_iommu->ctx_lock, flags);
 }
 
 static void qcom_iommu_tlb_flush_walk(unsigned long iova, size_t size,
@@ -217,7 +279,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
-				  struct device *dev)
+				  struct device *dev,
+				  struct iommu_domain *old)
 {
 	struct qcom_iommu_domain *qcom_domain = to_qcom_iommu_domain(domain);
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
@@ -226,49 +289,97 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	int i, ret = 0;
 	u32 reg;
 
+	if (!fwspec)
+		return -ENODEV;
+
 	mutex_lock(&qcom_domain->init_mutex);
-	if (qcom_domain->iommu)
+	guard(mutex)(&qcom_iommu->group_mutex);
+	if (qcom_domain->iommu && qcom_domain->iommu != qcom_iommu) {
+		ret = -EINVAL;
 		goto out_unlock;
+	}
 
-	pgtbl_cfg = (struct io_pgtable_cfg) {
-		.pgsize_bitmap	= domain->pgsize_bitmap,
-		.ias		= 32,
-		.oas		= 40,
-		.tlb		= &qcom_flush_ops,
-		.iommu_dev	= qcom_iommu->dev,
-	};
-
-	qcom_domain->iommu = qcom_iommu;
-	qcom_domain->fwspec = fwspec;
-
-	pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1, &pgtbl_cfg, qcom_domain);
+	pgtbl_ops = qcom_domain->pgtbl_ops;
 	if (!pgtbl_ops) {
-		dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
-		ret = -ENOMEM;
-		goto out_clear_iommu;
+		qcom_domain->pgtbl_cfg = (struct io_pgtable_cfg) {
+			.pgsize_bitmap	= domain->pgsize_bitmap,
+			.ias		= 32,
+			.oas		= 40,
+			.tlb		= &qcom_flush_ops,
+			.iommu_dev	= qcom_iommu->dev,
+		};
+
+		pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1,
+						 &qcom_domain->pgtbl_cfg, qcom_domain);
+		if (!pgtbl_ops) {
+			dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
+			ret = -ENOMEM;
+			goto out_unlock;
+		}
+	}
+	pgtbl_cfg = qcom_domain->pgtbl_cfg;
+
+	if (!qcom_domain->ctx_mask) {
+		qcom_domain->ctx_mask = kcalloc(ctx_mask_words(qcom_iommu->max_asid),
+					    sizeof(unsigned long), GFP_KERNEL);
+		if (!qcom_domain->ctx_mask) {
+			ret = -ENOMEM;
+			goto out_free_ops;
+		}
 	}
 
 	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
 	domain->geometry.force_aperture = true;
 
+	/* Validate all context banks before changing any of them. */
 	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
 
-		if (!ctx->secure_init) {
-			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
-			if (ret) {
-				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
-			}
-			ctx->secure_init = true;
+		if (!ctx) {
+			ret = -ENODEV;
+			goto out_free_ops;
+		}
+		if (ctx->domain && ctx->domain != domain && ctx->domain != old) {
+			ret = -EINVAL;
+			goto out_free_ops;
+		}
+	}
+
+	/* Restore secure configuration before programming any context. */
+	for (i = 0; i < fwspec->num_ids; i++) {
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (ctx->domain == domain || ctx->secure_init)
+			continue;
+
+		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
+		if (ret) {
+			dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
+			goto out_free_ops;
 		}
+		ctx->secure_init = true;
+	}
+
+	spin_lock(&qcom_iommu->ctx_lock);
+	for (i = 0; i < fwspec->num_ids; i++) {
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (ctx->domain == domain)
+			continue;
 
 		/* Secured QSMMU-500/QSMMU-v2 contexts cannot be programmed */
 		if (ctx->secured_ctx) {
 			ctx->domain = domain;
+			ctx_mask_set(qcom_domain, ctx->asid);
 			continue;
 		}
 
+		/* Publish first: TLB helpers serialise on ctx_lock, and
+		 * seeing this context before SCTLR is enabled is harmless.
+		 */
+		ctx->domain = domain;
+		ctx_mask_set(qcom_domain, ctx->asid);
+
 		/* Disable context bank before programming */
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
@@ -307,16 +418,18 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 
 		ctx->domain = domain;
 	}
+	spin_unlock(&qcom_iommu->ctx_lock);
 
 	/* Publish page table ops for map/unmap */
+	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->pgtbl_ops = pgtbl_ops;
 
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
-out_clear_iommu:
-	free_io_pgtable_ops(pgtbl_ops);
-	qcom_domain->iommu = NULL;
+out_free_ops:
+	if (!qcom_domain->iommu)
+		free_io_pgtable_ops(pgtbl_ops);
 out_unlock:
 	mutex_unlock(&qcom_domain->init_mutex);
 	return ret;
@@ -342,6 +455,31 @@ static struct iommu_domain *qcom_iommu_domain_alloc_paging(struct device *dev)
 	return &qcom_domain->domain;
 }
 
+static void qcom_iommu_detach_domain_ctx(struct qcom_iommu_domain *qcom_domain,
+						  struct iommu_domain *domain)
+{
+	unsigned int w, asid;
+	unsigned long mask;
+
+	if (!qcom_domain->ctx_mask || !qcom_domain->iommu)
+		return;
+
+	spin_lock(&qcom_domain->iommu->ctx_lock);
+	for (w = 0; w < ctx_mask_words(qcom_domain->iommu->max_asid); w++) {
+		for (mask = qcom_domain->ctx_mask[w]; mask; mask &= mask - 1) {
+			asid = w * 64 + __builtin_ctzll(mask);
+			struct qcom_iommu_ctx *ctx = qcom_domain->iommu->ctxs[asid];
+
+			if (ctx && ctx->domain == domain) {
+				if (!ctx->secured_ctx)
+					iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+				ctx->domain = NULL;
+			}
+		}
+	}
+	spin_unlock(&qcom_domain->iommu->ctx_lock);
+}
+
 static void qcom_iommu_domain_free(struct iommu_domain *domain)
 {
 	struct qcom_iommu_domain *qcom_domain = to_qcom_iommu_domain(domain);
@@ -354,10 +492,13 @@ static void qcom_iommu_domain_free(struct iommu_domain *domain)
 		 * is on to avoid unclocked accesses in the TLB inv path:
 		 */
 		pm_runtime_get_sync(qcom_domain->iommu->dev);
+		guard(mutex)(&qcom_domain->iommu->group_mutex);
 		free_io_pgtable_ops(qcom_domain->pgtbl_ops);
+		qcom_iommu_detach_domain_ctx(qcom_domain, domain);
 		pm_runtime_put_sync(qcom_domain->iommu->dev);
 	}
 
+	kfree(qcom_domain->ctx_mask);
 	kfree(qcom_domain);
 }
 
@@ -375,7 +516,7 @@ static int qcom_iommu_attach_dev(struct iommu_domain *domain,
 
 	/* Ensure that the domain is finalized */
 	pm_runtime_get_sync(qcom_iommu->dev);
-	ret = qcom_iommu_init_domain(domain, qcom_iommu, dev);
+	ret = qcom_iommu_init_domain(domain, qcom_iommu, dev, old);
 	pm_runtime_put_sync(qcom_iommu->dev);
 	if (ret < 0)
 		return ret;
@@ -402,19 +543,30 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 	if (old == identity_domain || !old)
 		return 0;
 
+	if (!fwspec || !qcom_iommu)
+		return -EINVAL;
+
 	qcom_domain = to_qcom_iommu_domain(old);
 	if (WARN_ON(!qcom_domain->iommu))
 		return -EINVAL;
 
 	pm_runtime_get_sync(qcom_iommu->dev);
+	guard(mutex)(&qcom_iommu->group_mutex);
+	spin_lock(&qcom_iommu->ctx_lock);
 	for (i = 0; i < fwspec->num_ids; i++) {
-		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (!ctx || ctx->domain != old)
+			continue;
 
 		/* Disable the context bank: */
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		if (!ctx->secured_ctx)
+			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
+		ctx_mask_clear(qcom_domain, ctx->asid);
 		ctx->domain = NULL;
 	}
+	spin_unlock(&qcom_iommu->ctx_lock);
 	pm_runtime_put_sync(qcom_iommu->dev);
 	return 0;
 }
@@ -591,13 +743,17 @@ static int qcom_iommu_of_xlate(struct device *dev,
 	qcom_iommu = platform_get_drvdata(iommu_pdev);
 
 	put_device(&iommu_pdev->dev);
+	if (!qcom_iommu)
+		return -ENODEV;
 
 	/* make sure the asid specified in dt is valid, so we don't have
 	 * to sanity check this elsewhere:
 	 */
+	guard(mutex)(&qcom_iommu->group_mutex);
 	if (WARN_ON(asid > qcom_iommu->max_asid) ||
-	    WARN_ON(qcom_iommu->ctxs[asid] == NULL))
+	    WARN_ON(qcom_iommu->ctxs[asid] == NULL)) {
 		return -EINVAL;
+	}
 
 	if (!dev_iommu_priv_get(dev)) {
 		dev_iommu_priv_set(dev, qcom_iommu);
@@ -613,13 +769,98 @@ static int qcom_iommu_of_xlate(struct device *dev,
 	return iommu_fwspec_add_ids(dev, &asid, 1);
 }
 
+/*
+ * The first device to claim a context bank creates the group and
+ * records it in ctx->group; later devices claiming the same ASID get
+ * that group back.  A device whose streams span two already-grouped
+ * context banks is rejected, as in arm-smmu.
+ */
+static struct iommu_group *qcom_iommu_device_group(struct device *dev)
+{
+	struct qcom_iommu_dev *qcom_iommu = dev_iommu_priv_get(dev);
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
+	struct iommu_group *group = NULL;
+	struct qcom_iommu_ctx *ctx;
+	unsigned int i;
+
+	if (!qcom_iommu || !fwspec)
+		return ERR_PTR(-ENODEV);
+
+	guard(mutex)(&qcom_iommu->group_mutex);
+
+	for (i = 0; i < fwspec->num_ids; i++) {
+		ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+		if (!ctx)
+			return ERR_PTR(-ENODEV);
+
+		if (group && ctx->group && group != ctx->group) {
+			/* The device spans multiple existing groups */
+			return ERR_PTR(-EINVAL);
+		}
+
+		if (ctx->group)
+			group = ctx->group;
+	}
+
+	if (group)
+		group = iommu_group_ref_get(group);
+	else
+		group = generic_device_group(dev);
+
+	/* Remember the group for every context bank claimed by this device. */
+	if (!IS_ERR(group)) {
+		for (i = 0; i < fwspec->num_ids; i++) {
+			ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+			ctx->group = group;
+			ctx->group_users++;
+		}
+	}
+
+	return group;
+}
+
+static void qcom_iommu_release_device(struct device *dev)
+{
+	struct qcom_iommu_dev *qcom_iommu = dev_iommu_priv_get(dev);
+	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
+	struct iommu_group *group = dev->iommu_group;
+	unsigned int i;
+
+	if (!qcom_iommu || !fwspec || !group)
+		return;
+
+	pm_runtime_get_sync(qcom_iommu->dev);
+	guard(mutex)(&qcom_iommu->group_mutex);
+	spin_lock(&qcom_iommu->ctx_lock);
+	for (i = 0; i < fwspec->num_ids; i++) {
+		struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[fwspec->ids[i]];
+
+		if (!ctx || ctx->group != group)
+			continue;
+		if (WARN_ON(ctx->group_users == 0))
+			continue;
+		if (--ctx->group_users == 0) {
+			ctx->group = NULL;
+			if (ctx->domain) {
+				if (!ctx->secured_ctx)
+					iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+				ctx_mask_clear(to_qcom_iommu_domain(ctx->domain), ctx->asid);
+				ctx->domain = NULL;
+			}
+		}
+	}
+	spin_unlock(&qcom_iommu->ctx_lock);
+	pm_runtime_put_sync(qcom_iommu->dev);
+}
+
 static const struct iommu_ops qcom_iommu_ops = {
 	.identity_domain = &qcom_iommu_identity_domain,
 	.capable	= qcom_iommu_capable,
 	.domain_alloc_paging = qcom_iommu_domain_alloc_paging,
 	.probe_device	= qcom_iommu_probe_device,
 	.def_domain_type = qcom_iommu_def_domain_type,
-	.device_group	= generic_device_group,
+	.device_group	= qcom_iommu_device_group,
+	.release_device	= qcom_iommu_release_device,
 	.of_xlate	= qcom_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= qcom_iommu_attach_dev,
@@ -755,6 +996,7 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 
 	dev_dbg(dev, "found asid %u\n", ctx->asid);
 
+	guard(mutex)(&qcom_iommu->group_mutex);
 	qcom_iommu->ctxs[ctx->asid] = ctx;
 
 	return 0;
@@ -767,7 +1009,18 @@ static void qcom_iommu_ctx_remove(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, NULL);
 
+	pm_runtime_get_sync(pdev->dev.parent);
+	guard(mutex)(&qcom_iommu->group_mutex);
+	spin_lock(&qcom_iommu->ctx_lock);
+	if (ctx->domain) {
+		if (!ctx->secured_ctx)
+			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx_mask_clear(to_qcom_iommu_domain(ctx->domain), ctx->asid);
+		ctx->domain = NULL;
+	}
 	qcom_iommu->ctxs[ctx->asid] = NULL;
+	spin_unlock(&qcom_iommu->ctx_lock);
+	pm_runtime_put_sync(pdev->dev.parent);
 }
 
 static const struct of_device_id ctx_of_match[] = {
@@ -782,6 +1035,7 @@ static struct platform_driver qcom_iommu_ctx_driver = {
 	.driver	= {
 		.name		= "qcom-iommu-ctx",
 		.of_match_table	= ctx_of_match,
+		.suppress_bind_attrs	= true,
 	},
 	.probe	= qcom_iommu_ctx_probe,
 	.remove = qcom_iommu_ctx_remove,
@@ -818,6 +1072,8 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
 	qcom_iommu->dev = dev;
+	mutex_init(&qcom_iommu->group_mutex);
+	spin_lock_init(&qcom_iommu->ctx_lock);
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {

-- 
2.98.0

