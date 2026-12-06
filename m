Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796519873;
	b=X2bz6XH1Cxsj/vfAmQUwQz69dTwZaVRXisITFTnAWlgX/s7meX/TK1hOlP2moAeDz7zK
	 2vi9FVntssUxbs3z9lTjqNw6s5c21BVG150ZKl6h+9GeWiLDlS0fz3eCvud1EEJDL6W4m
	 m3z6JylEYaBK6mW6vbeUdmypZJdYSXzwE4cqLDEXH2hhSA4UrhaQAw0QJ/L8oZVBne4ED
	 DJnq5XrgjtvC8EqKD8t/SCSu+MeZWnUO6NfomvmRNA/UJ2A4z0RSsWr4RWtByE+TuX6ug
	 qSp5BcEIa2th1Ub4JF9PSyrWRgcYvbx0RSR45FaG3mATUOdv7bI45MMTLwWknuQ4APA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519873;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=arNsjnmcQV8fYR0rDaH4hpC4M8qcZqHsIYO8hYoGpLY=;
	b=NQ86lWK10az5H1uxT0aUgVIBVoN/YvHpeglsYM/HPWatH5kkzyOUHljXySn/EZv6Meht
	 BPc2ksxWeAAKtKK27gFehAqSHyrPTWoqUfaWpG9NyaE4aIXlImSXEvKcqzQCxEN/natqR
	 eELjT5wiIPnx2r7NG6EKOJFir9Oeh7/6Ju+4aiPE1YP4AOL8h9AJTTGr495bTsn4XHjWx
	 3NE3gA4ToOZcr2oNtbqikr11Se7GzHcxarWTYDEBaQM7THoCHybiPhjE0zS9iUxmn+4Oh
	 kOPvae/lwJ9wx1cxQsaFTi68dTziPOJBC8sA2R3550i4yZDpl6yzWhGhF88qLOo3ncA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inu9B01C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602BA606A33E;
	Sun,  6 Dec 2026 01:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inu9B01C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796519873;
	b=JkhR1K4Vgo1PNStCg9KxvrMucVqLjX8hE2+eKBZNSF8VrIkxi6iyA+oyjdaxTLDkPpsp
	 +EWdRiRYSqBMYWVAiwWkdNOMzLXcWovczaeOe2yHzCOhdSkSPSHrHSbQIWzELEoCzSfEr
	 9F/4F3INTVGFMgvgiqKl/0r4iv8l0JpPpwkv8z/ccLFAvtUk+Tjuk6RYGMqrgYLwDn3aa
	 ANPHkJM+KkMLcnVqlcTPRpD7nBIMJKxlubdHh2VKGoRnEk8/cLjM8rfOKJQJI/sS7fvSO
	 4m6B+Pk9htzRvofrNZn+ErS1DgmDxyy8MU0HN+U+KIhfDeejLsF/7ghzTYv9g7jUkEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796519873;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=arNsjnmcQV8fYR0rDaH4hpC4M8qcZqHsIYO8hYoGpLY=;
	b=twwBufiFiqYbOmUhj5B2TPmLUoTEtDB3DddXBIBU3Q40Hf3MVnYuN4XE0lnfG2qWWnFp
	 FJTW4bRce6SCAELxjpicaKfhgsg7G8jlyxc5eVf9K3mSOrJPPm4EJkFOF9/q9reN9hurm
	 GCwwWARG9BF8grpew63Qzf20xXaFyEN0w4nJydLodlhkqUR47S2rtDslDC9luU3ZRb/LA
	 TJmvXRRYwyyXDjdl+VvKkwzHftD8UN3yU/y3f94vBJokx5fuAPqGvOs0P8BhdYobag2sb
	 zLwiQ0tUU/5VGZG9vktyeFWqRMuXlNC0GoorCH3kuYrz0P36pGSfzB/8xfjxBkyghEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 97B461F00A13;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519873;
	bh=arNsjnmcQV8fYR0rDaH4hpC4M8qcZqHsIYO8hYoGpLY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=inu9B01CBv9eDBnleb9SODdlM0Y/IbL5397KkxQ89kwPctNz5k2VdyDnniyfG5z7r
	 5q4hFSqM+bw2au86IMScRcg8qZH8UB1U0V+fj0oMXrbE6kw1RvVf1rwhGGRI48wOrB
	 vztO+yf2AXJ8ISp7FrP+TEsbQ0xNmrf84CX02DrgbsS8UR3+gqCEhEb/Xg9wxAHZBM
	 0p+CnQ0De9oUmREyhzsWG8izDCSgcldAXlrQ3hW6cY5CU6qP7szLHh6KDWcohV57NP
	 AHFpPm77+ikt9pUCo7GyhhZtGNC0ICe7F02XKCMxQhmDI7FvMwQbgDwEuCdQ77iLkB
	 JByxzp6mpvq9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1EE9950550;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:17:54 +0000
Subject: [PATCH v3 4/4] iommu/rockchip: Don't skip a bank whose state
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
Message-Id: <20261206-iommu-rockchip-faults-v3-4-c74f38a3b6eb@gmail.com>
References: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
In-Reply-To: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796519871; l=4520;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=lIQVelHnwq4swsEAj4ZdAei6mC0GqKByLLXgPeNksFE=;
 b=7xdy+qX2GFYEuaQzXlJ2ErcO14DHTzz5cxlmF/CZgBNA3RFp7radkSVZIleomNYIIFjPs2S0J
 Rf6BxxaTjvoAAyxe3laSmI77uTDZQaVK/D63cRToEqnzXbW4WVEqVGz
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

rk_iommu_is_paging_enabled() and rk_iommu_is_stall_active() return true
only when every bank of the IOMMU is in that state, and their callers
skip the command otherwise. When the banks are in different states, a
bank that needs the command does not get it:

 - rk_iommu_disable_paging() sends no DISABLE_PAGING while one bank is
   in bypass, so a translating bank keeps translating after
   rk_iommu_disable(), although the driver considers it detached;
 - rk_iommu_enable_stall() does not stall a translating bank while
   another bank is in bypass;
 - rk_iommu_disable_stall() does not release a stalled bank while
   another bank is not stalled, so the master stays blocked.

The banks do get out of step on RK3588: after a FORCE_RESET timed out
on a busy video decoder, its IOMMU had bank 0 paging (STATUS 0x11) and
bank 1 in bypass (STATUS 0x18), and rk_iommu_disable() sent neither
DISABLE_PAGING nor ENABLE_STALL.

Check each bank instead: stall every translating bank, release the
stall while any bank is stalled, and disable paging while any bank
translates. Nothing changes when all banks are in the same state.

Fixes: cd6438c5f844 ("iommu/rockchip: Reconstruct to support multi slaves")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 53 +++++++++++++++++++++++++++++++-----------
 1 file changed, 39 insertions(+), 14 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index b54603d294b5..85c11b0699d6 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -374,16 +374,44 @@ static void rk_iommu_zap_lines(struct rk_iommu *iommu, dma_addr_t iova_start,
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
@@ -414,13 +442,10 @@ static int rk_iommu_enable_stall(struct rk_iommu *iommu)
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
@@ -452,13 +477,13 @@ static int rk_iommu_disable_stall(struct rk_iommu *iommu)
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
@@ -494,13 +519,13 @@ static int rk_iommu_disable_paging(struct rk_iommu *iommu)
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


