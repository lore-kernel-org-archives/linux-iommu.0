Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265484;
	b=0bzICyzTJWXlYvs27uuATEEX/Poxd4DlRMR1x9UsSPh71hlcias5GNaIUHBdBL9gRCzg
	 jvwDFa+ezYh+7un7Kq91NE7mXVLhkFV4upuFvBWUujPia13zlYCTyOVp+1uPUjTP0nM/G
	 d4MiG4Is+HCj/EerYFEaZIGjhWGr7WjnNS8wwLQ4//PYr2bvfusXoXiYmhUwDKYuPg9TU
	 fz6b46bqvvtsfy7LUoNLdDptIqEQeIwIkP/yn5I2AasLbiRluo9xpmakpxcxuuQ0c2bj2
	 T4thkwlNN3NkEgO6C6GQBEArTxOPlQeHx+ThvV9DY4xYFVqTRdZMJtYgCoNcroo4COQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265484;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qxHAG4680E4Cch9wc3Xy0tt5kMBVcgazxRY1ULRmEm8=;
	b=t6dcaiDUedUOEmkf0AVMRE6EqWaz+myMJdyhFZI64a8dQitwNy1OBtbHjTdiWnGf2YM9
	 Ds8WUIV2GuLO8zBqyxM1L2+MDWkd0ozH9DbCDZRExFap5/AKc2tiQ2qgB9ge1CXKpLVEO
	 cRTaM9OiTjtI1P9a4YEl3gllDDCD5Svv3GU+WhxPArpMG/TO7X1MtIBKiwaWRKqACJnDI
	 78iNnDZG/fMjVrPUgilWhfn/N5juh2HcALLDszt9E/qKnLzTJY2LnE8+8ZOEbaP68oxes
	 JVg3fr9Pu+L28xtirO0dzaHBrg584YNt2gy41HpIIB8vOiWDZk4ATMsQtw1GE1sbgmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqLJ4tKX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1690606A33D;
	Thu,  3 Dec 2026 02:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqLJ4tKX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796265483;
	b=EDbFKJrkF6ZPJ+EbOGMgC36h5hKmVTeQazrQgjn9abyeBfeemuKq7EWygOWPQ6IT9V2Y
	 +R2lpefmOD/7Bgdhuvh4RfkpQXd2BSkzxUKBDspbX5CQb0OdRpJUCj8/RzaeBAaz5TmUB
	 idoblBb7B8I5VvPNYBXUUx9T4taeDRTvherQMBzzLt0SMG0Lrr2bLuGLYc6V8kFjCUmHp
	 aMadVwxotBeNE3iRqU5ldn8oNIgj2yBPhn+PBv0Y5312lRkDKagmsU9RFT3PKP2zuSIbx
	 vVA3nEDu5w+4NR0BmfNzGLFtGepESOwrlP5LPlQN0igQwoInQ8O5IOZ2NLBLbZX9nYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796265483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qxHAG4680E4Cch9wc3Xy0tt5kMBVcgazxRY1ULRmEm8=;
	b=gEBjQJArIbOuUGs8ARllNn6T1bK0zqRmWiQ+a7QJmskDHQe44vc4uJ1GQpMjIvchkJE8
	 xj+DZb69CK9x2sA0lpI7FnWTw/h233AsjfvKN6vzAi1q07TRxExXI0/k4I6551/jb5n2u
	 PUoXDTNeY5GSp4o6bBHjAEcUcM0fgyoNYbn3rXjn7/4cGijGq01hRJBJEpDbbfpgzftqO
	 Q85+q0vxCZxJVYCPJ80MD3nJ904v9Wf1HjoTbyFgizcF0dRcUEyP1b8pGQOeDWTlzfNWH
	 YBPnabo+UFV8Qz6vNdHxdmVgscFchxjtMv6tEU53A5dALTFeWg6fIBtbzsg5kk+QerA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 395931F0089A;
	Thu,  3 Dec 2026 02:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796265483;
	bh=qxHAG4680E4Cch9wc3Xy0tt5kMBVcgazxRY1ULRmEm8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mqLJ4tKX0emSWSzdHkELBpr+fDo/EZcdW8oPtSbQxvhYm22QX/KSujRIvtqltDkij
	 3VMUsY0Fzi4j3WDFL6OyNJr1v9u5jwXZM1KGqoFVEOt6NXabyBUAZ6hPpko0uWFoGf
	 1o+ncp9F2csykHiIOePl7w/4UwZSx0a9fyVzCZnSMehunqRHf8DakcurB8JhOH1KH9
	 euBAlGcGnCNt2nz7yQ55+fyNI1tIipcjnDzdRccMbp+9/kMQsZZ6XpjIxYkMw4Dm5l
	 ufA/9k3NpYLWKYEsEdL7cr9lpFiPRSyFEYq7d1wQA/3Sep8RK85e1XxTiMY6NXdaaO
	 5jzZOV6Mnhs5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B3EF54F77C;
	Thu,  3 Dec 2026 02:38:01 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 02:38:03 +0000
Subject: [PATCH v2 3/3] iommu/rockchip: Don't skip a bank whose state
 differs from the others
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
Message-Id: <20261203-iommu-rockchip-faults-v2-3-40e11e3132ef@gmail.com>
References: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
In-Reply-To: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796265480; l=3948;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=sVERqGwgpyyFlaFw6yeJg7OGRaQxzNpLKRD+RcGqsJE=;
 b=xttwZxAIgyCWHPLQ9o+xz9Un8M86FqXaOg+AJCZ6D9u90wMApm5WXknUdwU2/9IiGymMAJX27
 ksBHgU4Yr+8DlrWfmG+TM+qCv1hH9+lXWVev/U6JjvXCJLSCbesnFq2
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The state helpers AND the status of all banks, and the callers skip a
command when the banks disagree: no DISABLE_PAGING unless every bank
pages, no ENABLE_STALL when one bank is in bypass, no DISABLE_STALL
unless every bank is stalled.

The two banks of an RK3588 decoder IOMMU were read back as paging
(STATUS 0x11) and bypass (STATUS 0x18) after a FORCE_RESET that timed
out; rk_iommu_disable() then sent neither DISABLE_PAGING nor
ENABLE_STALL.

Decide per bank. Nothing changes when the banks agree.

Fixes: cd6438c5f844 ("iommu/rockchip: Reconstruct to support multi slaves")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 55 +++++++++++++++++++++++++++++++-----------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 103e1f957260..99dd84d1f763 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -374,16 +374,46 @@ static void rk_iommu_zap_lines(struct rk_iommu *iommu, dma_addr_t iova_start,
 	}
 }
 
+/* Every bank that translates is stalled (a bank in bypass cannot stall). */
 static bool rk_iommu_is_stall_active(struct rk_iommu *iommu)
 {
-	bool active = true;
+	u32 status;
+	int i;
+
+	for (i = 0; i < iommu->num_mmu; i++) {
+		status = rk_iommu_read(iommu->bases[i], RK_MMU_STATUS);
+		if ((status & RK_MMU_STATUS_PAGING_ENABLED) &&
+		    !(status & RK_MMU_STATUS_STALL_ACTIVE))
+			return false;
+	}
+
+	return true;
+}
+
+/* No bank is stalled. */
+static bool rk_iommu_is_stall_inactive(struct rk_iommu *iommu)
+{
+	int i;
+
+	for (i = 0; i < iommu->num_mmu; i++)
+		if (rk_iommu_read(iommu->bases[i], RK_MMU_STATUS) &
+		    RK_MMU_STATUS_STALL_ACTIVE)
+			return false;
+
+	return true;
+}
+
+/* No bank translates. */
+static bool rk_iommu_is_paging_disabled(struct rk_iommu *iommu)
+{
 	int i;
 
 	for (i = 0; i < iommu->num_mmu; i++)
-		active &= !!(rk_iommu_read(iommu->bases[i], RK_MMU_STATUS) &
-					   RK_MMU_STATUS_STALL_ACTIVE);
+		if (rk_iommu_read(iommu->bases[i], RK_MMU_STATUS) &
+		    RK_MMU_STATUS_PAGING_ENABLED)
+			return false;
 
-	return active;
+	return true;
 }
 
 static bool rk_iommu_is_paging_enabled(struct rk_iommu *iommu)
@@ -414,13 +444,10 @@ static int rk_iommu_enable_stall(struct rk_iommu *iommu)
 	int ret, i;
 	bool val;
 
+	/* Stall can only be enabled on the banks that translate */
 	if (rk_iommu_is_stall_active(iommu))
 		return 0;
 
-	/* Stall can only be enabled if paging is enabled */
-	if (!rk_iommu_is_paging_enabled(iommu))
-		return 0;
-
 	/*
 	 * Boot firmware can leave a bank in PAGE_FAULT_ACTIVE with no handler
 	 * (PAGE_FAULT_ACTIVE & !STALL_ACTIVE & IDLE).  Such a bank ignores
@@ -452,13 +479,13 @@ static int rk_iommu_disable_stall(struct rk_iommu *iommu)
 	int ret, i;
 	bool val;
 
-	if (!rk_iommu_is_stall_active(iommu))
+	if (rk_iommu_is_stall_inactive(iommu))
 		return 0;
 
 	rk_iommu_command(iommu, RK_MMU_CMD_DISABLE_STALL);
 
-	ret = readx_poll_timeout(rk_iommu_is_stall_active, iommu, val,
-				 !val, RK_MMU_POLL_PERIOD_US,
+	ret = readx_poll_timeout(rk_iommu_is_stall_inactive, iommu, val,
+				 val, RK_MMU_POLL_PERIOD_US,
 				 RK_MMU_POLL_TIMEOUT_US);
 	if (ret)
 		for (i = 0; i < iommu->num_mmu; i++)
@@ -494,13 +521,13 @@ static int rk_iommu_disable_paging(struct rk_iommu *iommu)
 	int ret, i;
 	bool val;
 
-	if (!rk_iommu_is_paging_enabled(iommu))
+	if (rk_iommu_is_paging_disabled(iommu))
 		return 0;
 
 	rk_iommu_command(iommu, RK_MMU_CMD_DISABLE_PAGING);
 
-	ret = readx_poll_timeout(rk_iommu_is_paging_enabled, iommu, val,
-				 !val, RK_MMU_POLL_PERIOD_US,
+	ret = readx_poll_timeout(rk_iommu_is_paging_disabled, iommu, val,
+				 val, RK_MMU_POLL_PERIOD_US,
 				 RK_MMU_POLL_TIMEOUT_US);
 	if (ret)
 		for (i = 0; i < iommu->num_mmu; i++)

-- 
2.55.0


