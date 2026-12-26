Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285721;
	b=hXorEOwgewDsZAyGFQmWQL7NPVKZSAI93rwb1wscovF3npUwlqaIln5BTwpZNl4CuNLh
	 2yzNNIWorYYqG1H0unuyxC5KKFAKMbGRN2lgmQQ9f+ViByFXMcW2shsBf8cUCEau+Ch1U
	 bl/rtV8JukovRWiDV3yy/+WivE1pSeiQdOsONaXpgJlpghKDJbMzdgbaUEF5GCg4uX9ix
	 WUV0RVwSdyNjP85b9n+Cn1Zqk4OWXE7sIa5v/FsItMhsA8+jOZOcz9tkCG4dcE02IfwAl
	 ffJF+uUPEkQv+U1aVoQxTRlZdC7twZUBx8CFiMJtduKBncd1j6mD4FQZ8p+yU0iaNvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285721;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i7vb1OSexKcCXNKFu9ficvKTdg4dZyMItlwnXnlgNP8=;
	b=h0G6tlx+Coc8yBGaOzT3st5A/ervLEsYTeIUmhHCUWpY99gf2bBmj+4Nd2srBvIeHNIH
	 N6P0s2x1UPO9Hb7d/ASazn30LxT+sBPZFRW3eKcsEXRyhVfP/WtpxnhOXDYRUt9OMZ/+9
	 zh+Sw5ccszk7RjxYDx7nbQfgRc71Ps/u3qt7PlRMdy48b3CEpk3BO8vQ2jUyDrCyt4l0T
	 HRcn0RyQ+RRGaCYS8ydWAe1Z7D7/+4sQD0S/gg6Ow9DP+fDKMN6v1O4T0Y/3KukQlocfG
	 BgHwo1xkh53R7j7c1SKMkMz7rsTmTSeOv1x0crnaHKD/Uj79rsnWf8YIkI6kYZjAXTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEZw8Tfh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C080D606A323;
	Sat, 26 Dec 2026 11:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEZw8Tfh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285721;
	b=h/DyqpwWvsN3rLCGLW+Ghr6PR9FWuFMxUledvbhCBj00ZjY7RdgHrXK7R3TSylBK86YU
	 d0fNUAz7j8BTTO9CRfUVN++Atq78vCsHwTo1YPt0zDiyXKfJ2XrAJEdfoeEzNh2ow5j0r
	 ecFkxAjeCKcxdiCWi4uf7B0jhbBCSur7ctpnuda2N2HPAfjhisftBOqT1RCttRE3lQEJl
	 s8Tbu4voaiIRhABnSI+uN+GsbFh6pVXyOX1w2lse5NWaWNrxkOgH/ho1l9FNLASLMFV5+
	 hHfzVxEn4b7rwSZSPsWnkCbWvHlhEDFitMbmZV2OvR7JaK3ktWF42bYLwyBsaoMk14A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285721;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=i7vb1OSexKcCXNKFu9ficvKTdg4dZyMItlwnXnlgNP8=;
	b=0cwkRZ5a0y7mKxErZysAC6x4resjVYw0ezYuj41UTLqAw6x7/DMWwMltMEurHxocOnUH
	 eufIrGW//JS73ru6nHKewRLORiJ6NowC92nNeLljiCOnQ+cZLZQDh0LfcEG2ZJNrZTyRg
	 Cg7PFJKOvqxOSmjfG9H9oMphdvY8TYvqnHZjPr8U4AgcqiIFAM7X5H176E7cMoO7O9cqf
	 mYYfVZnPoVlQei0IfQEP2JybQ4wv+EFWscBPFQ2WhKqO0hc2gA5wap54zhBk5EDrSwBsc
	 68Gp44YA5RO4NEdGsM2HTP7PVhcfOBAoQaIW0ctdx2ixnwYiOM//+mfxjGHMlXd56CA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DBEB21F000DA;
	Sat, 26 Dec 2026 11:48:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285721;
	bh=i7vb1OSexKcCXNKFu9ficvKTdg4dZyMItlwnXnlgNP8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fEZw8TfhjkEocNzgOkwy5oQ+XUtn0M/j2aho6WrgyTeAkuYJQov9KwnOIiLG0NWEC
	 GPysdNj+XsGN7HAiq+ca4uoFoIDlZ6miigA6RObTNNVSMzABliIGAN99QVyUovJ+Ih
	 7Cp2Mws2MkP2EqXtE4YrwcXsL1542ljQ+H8wDm3Zc8PyYfJGTeZHlAuubOJKZiXXbi
	 u1vv063p+d4NI1TKOc54xXDe7DPRhzXvLcqGR1iXQtP/0SJlIYPWHDoSTQY3SuUOW4
	 qITkWh0XTbU3c51E/d7RbO8GBCTY9xnrb6BeZp+M3NZabqyLte1oAP0Wws14VHf9kS
	 ZJFhjx0/Ft/CQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6954B57C44;
	Sat, 26 Dec 2026 11:48:40 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:39 +0000
Subject: [PATCH 1/5] iommu/exynos: Harden fault handler against NULL master
 and pgtable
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
Message-Id: <20261226-iommu-exynos-owner-lifetime-v1-1-d55d25fefc95@gmail.com>
References: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
In-Reply-To: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
To: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org, 
 m.szyprowski@samsung.com
Cc: iommu@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285718; l=3281;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=6Jbn71ysHQ9sEGdxdAH0FmwzXGkfQVI5oaF/YyPmMWs=;
 b=i4itvScTyXBmrY7fFRyLF0y6FQ4OwquIwizyo+7nak7CZq67Ta+S1y0zVjeb9zog4VmMKuhOd
 M/jYG0FZlkBBIZl+SrUu+mebBN2LTsTpiLxtfjPlYYe/THPXq5sVBH1
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

exynos_sysmmu_irq() checks data->active outside data->lock and passes
data->master unconditionally to show_fault_information() (which calls
dev_name() on it) and report_iommu_fault(), while
show_fault_information() calls phys_to_virt(data->pgtable) even if
data->pgtable is zero.

Move WARN_ON(!data->active) inside data->lock, snapshot data->master
while holding data->lock, fall back to "unknown master" when printing
fault information without a master, skip the page-table dump when
data->pgtable is zero, and guard report_iommu_fault() on both
data->domain and master.

This prepares the driver for safely clearing data->master during device
release.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/iommu/exynos-iommu.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 7c337ba..ff5c390 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -556,12 +556,13 @@ static void __sysmmu_get_version(struct sysmmu_drvdata *data)
 }
 
 static void show_fault_information(struct sysmmu_drvdata *data,
+				   struct device *master,
 				   const struct sysmmu_fault *fault)
 {
 	sysmmu_pte_t *ent;
 
 	dev_err(data->sysmmu, "%s: [%s] %s FAULT occurred at %#x\n",
-		dev_name(data->master),
+		master ? dev_name(master) : "unknown master",
 		fault->type == IOMMU_FAULT_READ ? "READ" : "WRITE",
 		fault->name, fault->addr);
 	/* AxID identifies the issuing port inside the master */
@@ -571,24 +572,26 @@ static void show_fault_information(struct sysmmu_drvdata *data,
 			FIELD_GET(FAULT_INFO_AXID, fault->info),
 			FIELD_GET(FAULT_INFO_AXLEN, fault->info));
 	dev_dbg(data->sysmmu, "Page table base: %pa\n", &data->pgtable);
-	ent = section_entry(phys_to_virt(data->pgtable), fault->addr);
-	dev_dbg(data->sysmmu, "\tLv1 entry: %#x\n", *ent);
-	if (lv1ent_page(ent)) {
-		ent = page_entry(ent, fault->addr);
-		dev_dbg(data->sysmmu, "\t Lv2 entry: %#x\n", *ent);
+	if (data->pgtable) {
+		ent = section_entry(phys_to_virt(data->pgtable), fault->addr);
+		dev_dbg(data->sysmmu, "\tLv1 entry: %#x\n", *ent);
+		if (lv1ent_page(ent)) {
+			ent = page_entry(ent, fault->addr);
+			dev_dbg(data->sysmmu, "\t Lv2 entry: %#x\n", *ent);
+		}
 	}
 }
 
 static irqreturn_t exynos_sysmmu_irq(int irq, void *dev_id)
 {
 	struct sysmmu_drvdata *data = dev_id;
+	struct device *master;
 	unsigned int itype;
 	struct sysmmu_fault fault;
 	int ret = -ENOSYS;
 
-	WARN_ON(!data->active);
-
 	spin_lock(&data->lock);
+	WARN_ON(!data->active);
 	clk_enable(data->clk_master);
 
 	itype = __ffs(readl(SYSMMU_REG(data, int_status)));
@@ -597,10 +600,11 @@ static irqreturn_t exynos_sysmmu_irq(int irq, void *dev_id)
 		dev_err(data->sysmmu, "Unhandled interrupt bit %u\n", itype);
 		goto out;
 	}
-	show_fault_information(data, &fault);
+	master = data->master;
+	show_fault_information(data, master, &fault);
 
-	if (data->domain) {
-		ret = report_iommu_fault(&data->domain->domain, data->master,
+	if (data->domain && master) {
+		ret = report_iommu_fault(&data->domain->domain, master,
 					 fault.addr, fault.type);
 	}
 	if (ret)

-- 
2.98.0


