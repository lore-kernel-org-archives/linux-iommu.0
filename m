Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285725;
	b=OGvZHhgahohEXGXLWaaapucg2lgqh5f9gIEhSjDJSfBWzy4RNCw6+usBmItBQw4xVswL
	 9Q9UzGtydWzTwvgV6FsmEWW3k0vYc+lnG3qemPwttHCYq4Q0x8322X3PkFFTlxHsbj3KJ
	 o7N0cVVDz8hwMRZ4xmwgGxdersP26OK4H1QPZBzBTVtopBqmqz2AQpU26o3Fftk04ZZCl
	 N69Hmkzv7Qfpcpkbp0R7Kdr73tWZS3iY5SGtvFisZy8hYi8B+xIi/3dy6A6IFNRhEubkp
	 3nj9RtEqwFIeyjn1GX8PiFVlN7/smnX//aiKztj4Yt2p1MrKLrImnJ233MZWaKxbhQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285725;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qatp2gLODH5VlJNDXv8UGSQZwgnIdI/sF7c7is3GvrM=;
	b=JopOIaF4KtHusUzT230C1Cvh5WIGPqTiDyg/T2vw8+97tMvY8w+fuFTE3xgxNB+WK/FE
	 iJ+a42equNdeWyUkQWoC6xSMjr3JMFEg28xt6X8ptD1XpQt92FR7eUAyAVmglxUO9JHBo
	 RVmOyR8kmTC7xLXGz8sIO4wGiZs3/n/JMzeIXaKSZCXyxOr5u13+k/VfAuwkEb2crHA/j
	 53wiv71KcfUeJ8UJZmNGyQU8UO63QqSjJ076Zh3Q6gcNYCvEgonT+JvCP+Yqiq/ZKqybI
	 54BTvUPDUX/zHtyqPV/fMdNA4gkwNsxZnPtQvKvpA5vtDW7ETmDYAygG9YdFMEBMTeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRMk1GDE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1C4606A339;
	Sat, 26 Dec 2026 11:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRMk1GDE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285724;
	b=gqaYxv0szbwSbIULs3+ILIrzWq/rh1vaQbSr7DObPZPdtRnSL0RiUruGGSL3Un2a0J6n
	 bUdDmCy1qT0VrQ398Z/2xOoAcfPJKB2iR5ESBYwsH18/GX0rQEWCO9Im2EjV7v4BoNWlK
	 5n4KkLu8xXe3lkQx+PRBimKoVd8yTxlazOn84T/9iXao97OCTDoEOVWIwlDs2wAju1Q4X
	 J2uWTm6g2FPX21kyb9Drou1VyTiVsUZ0T5Kl+6hszOpgjmn0jKQIQ57TuynNWihkeCpBa
	 3EWpUd+1TR/G2cIH/DDZxZqvzUrVGSEA/An+LoF0E+azXNbCJ/yTILi3eZj0OGN3C8g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285724;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qatp2gLODH5VlJNDXv8UGSQZwgnIdI/sF7c7is3GvrM=;
	b=znRlf8zGfQeb3F9m2NKLMEl0ew/s/Pv8oS+Ug573bH35m2P+QEomMN2Q06T9Arttx7rg
	 6XiIYAuITJyAr79vdB6BSjgo1PzOIi4iYoOFHwG/LGz9OQv0LLeecejcUg30sIlcl8U95
	 oAjEp1C8L1CEGKaMPtUMzBeTePzbzXneEMUTw+arJSgCJfJFp1tfFk+FYGZpK5URECFTb
	 rHURaO1oyRCfZZP7WkJh0gL62Sz3SB3PmwApj1ltM8vBuYlzPgRD1V0d4YkVc8+7bmjyA
	 Mzdv0r9eTtAPoHJSwW+XhBuBooMrNq2TonK02NOOLe4Jo1I0mocOyHgCYB5xqQfmiyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69C2F1F008B4;
	Sat, 26 Dec 2026 11:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285724;
	bh=Qatp2gLODH5VlJNDXv8UGSQZwgnIdI/sF7c7is3GvrM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RRMk1GDEaP6naajXGdsdbtq/3DuNV1A5etseAu+APY04Uri7/4S07HSmXlbdR2b05
	 ei1POXQMVthF/4GvkcSuktB6XOSVNSUKf/efG4bLZ8cnSZ8Pji4m3cLqyJgidtxNDv
	 HKulqrKhxBNLaEzmRzNl01D8SrySXaIMSLOsOgdr75t02nyVTlqgeg7qFD36Z0B6g/
	 TnstlK0Ipzm6RmHnYx81CgSAVWRyE78AfU7Af5DqA4X+Cv4cG8fEFRfChXsxpt8p3F
	 PBOsoNLraSZjElEqplupB6gaTjE1K2McEmnYRmsS/lM4xDbTLfP6jyKALECuZRPz4d
	 B3BBL1hEGbmkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9E5657C4A;
	Sat, 26 Dec 2026 11:48:40 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:41 +0000
Subject: [PATCH 3/5] iommu/exynos: Fix locking and PM handling in
 domain_free() fallback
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
Message-Id: <20261226-iommu-exynos-owner-lifetime-v1-3-d55d25fefc95@gmail.com>
References: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
In-Reply-To: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
To: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org, 
 m.szyprowski@samsung.com
Cc: iommu@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285718; l=2361;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=dMGU+3IyEEcJPDsvZa6Tss8+r6A5h+OjKLQ5WlZlrRU=;
 b=EO0+5Sr1vuYlqW7XnWLypSllKyN4ro9UCqRyKpPkxpQ3sbEPUqJR9cvVZVk2UUWk5u0s1u4Ub
 2nvtKaw6SmOBkQAx50C8wvrA0sQkkZwi1GmxEQ1N2kD0ytgpSMo5g3I
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The defensive cleanup loop in exynos_iommu_domain_free() holds
domain->lock (IRQs disabled) and data->lock while calling
__sysmmu_disable(data), which immediately re-acquires data->lock
(guaranteed self-deadlock), calls sleeping clk_disable_unprepare(), and
skips data->rpm_lock and data->active checks.

Drain domain->clients one controller at a time using
__sysmmu_detach_controller(). Because EXYNOS_IOMMU is built-in with
.suppress_bind_attrs = true and no .remove callback, data remains valid
after dropping domain->lock; __sysmmu_detach_controller() re-checks
data->domain == domain under data->rpm_lock and data->lock to handle
concurrent re-attachment cleanly.

In mainline v7.4-rc7, valid IOMMU core callers detach devices via
release_domain before freeing a domain, so this path is defensive
hardening found by inspection.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/iommu/exynos-iommu.c | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index a7485f7..43530da 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -1015,24 +1015,24 @@ static void __sysmmu_detach_controller(struct sysmmu_drvdata *data,
 static void exynos_iommu_domain_free(struct iommu_domain *iommu_domain)
 {
 	struct exynos_iommu_domain *domain = to_exynos_domain(iommu_domain);
-	struct sysmmu_drvdata *data, *next;
 	unsigned long flags;
 	int i;
 
 	WARN_ON(!list_empty(&domain->clients));
 
-	spin_lock_irqsave(&domain->lock, flags);
+	for (;;) {
+		struct sysmmu_drvdata *data;
 
-	list_for_each_entry_safe(data, next, &domain->clients, domain_node) {
-		spin_lock(&data->lock);
-		__sysmmu_disable(data);
-		data->pgtable = 0;
-		data->domain = NULL;
-		list_del_init(&data->domain_node);
-		spin_unlock(&data->lock);
-	}
+		spin_lock_irqsave(&domain->lock, flags);
+		data = list_first_entry_or_null(&domain->clients,
+						struct sysmmu_drvdata,
+						domain_node);
+		spin_unlock_irqrestore(&domain->lock, flags);
+		if (!data)
+			break;
 
-	spin_unlock_irqrestore(&domain->lock, flags);
+		__sysmmu_detach_controller(data, domain);
+	}
 
 	dma_unmap_single(dma_dev, virt_to_phys(domain->pgtable), LV1TABLE_SIZE,
 			 DMA_TO_DEVICE);

-- 
2.98.0


