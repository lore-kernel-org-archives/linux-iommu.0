Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796519873;
	b=GfEkPsiEAuaIBe7EkN+Lds7Uys3wzH5qncj/yESuGbV+8WEPhxre/bbCKsubs/qOQSdW
	 7lUoEUXAFjnugnHRsyJq9otxQnjLLvr1H7sXUmIoCljpmff0Ywmcw46RnKpPfNza4RbD5
	 GAj6WQde8Jh+tlD3f+YjuR7d8XSs06g9ZO3q6d6dgXkWh4I9D4+8ZQIxSsQmiSXfHuVtM
	 HlI87MnSaSBuKb0xBOHgOdZ4+VN/theBzcFCz3ggLEWjsoFWi9Hztg0oAEfIlxSWs6Rvm
	 YcjfVjO2Vf5HR/ZxTUZMBV7ygvu47ME4ZKzeHwtMekPSWBX33BUfKLYy62dCSEX2YrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519873;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mXuBvPqefWEodQyP3aXP9wk4qJ3K/LSrjiL9VG5GYGo=;
	b=X1+XM+qDrPbl03mv1pb9zUOZW6yKiWfGEJ5xAbx8OLpkXO8G1fHAZ2HDSrZJA/VLbcn7
	 End9SkEzQyAjjlje+/Apys5+Y2FnoReiAa1D1EwtganNTi/MhjKdBhhvKgTmtm+LfW8ou
	 gCofm+o/t4KJYXhAfSE0Y4reN3ag8IehmZ4R2rW6EzqVT2N2M40e/p0jsUMASseQXRaD/
	 5AbK2AAJLwbRKZL9YhH3WdVAKcqwylPUJSMAdkvrZWQhM0cGz7W5VIUFhrzf/xtz1ydhN
	 GQ7RarGdXJooue/CY0j6roC1xKRRIQzqvHJMVURvrPX3xbaR7/NiJ5OXssq2wnZvCcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt8+ZlRa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5144D606A33C;
	Sun,  6 Dec 2026 01:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gt8+ZlRa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796519872;
	b=Xy7E87gQxaWDINiXMMGn95GsxKpmM1TLNL9vvYaQP2mc/XAFkxIcDYOPrIv15IYNF2UZ
	 KJGMyoQgUz+9M4K/VdYyXb3jCepHU5VyLGg/iKPZl6Zn1zf8Ra9IMHpSVR1IKxyQHVDAn
	 HZwfItz/kk6fXmQXyLJ9aE0BsVzgdAsv0dP8Cu1wZoxw8YMljGpzz36xJdeGUaxORRBql
	 ZnL+k5rnXjf+nTENmWuCB7b2x6Gas3y/lP/U9Ty0PUzv/5G8jG2Sm7t0OYYY+//gzR2IJ
	 aHg7Nfi13ud81uTmRlIW8jNZY5m4X5r6fF5Dy56H0Tx1FmqOQ6drMkazmR5TFw0Kw/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796519872;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mXuBvPqefWEodQyP3aXP9wk4qJ3K/LSrjiL9VG5GYGo=;
	b=G7MBiJ8vYJj4wf3km/Ryudm1Y4dZSkZKo31oX49zu+blw1c4umzdPtRMpPz5BhajrGYw
	 yDoOvd36dIxDvcYQOArg305UAz5QSLRXJIhJtRVtJH14FU0E87SU86n4sAM76Z/2Jq8VX
	 fO6IXl1/k3u+bQ8C+UTTMyzwhHtdz8pAj8ifwEO1jbcDr9xs1jmTeUUAXviIyxPyk6k+s
	 lergQUo1w5zSf9FKZczHT0Apt4q0w9lKMXdHg/4SvijbCnLhoxpSZS1hYo2RGu4O3iLyK
	 2YaTJgFxp2EawPEl6rqEyXUs/4gIHeIHF9yl8Rc5U04zsMog/J/GwieGoCTkR9ofYSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 635E41F00A10;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519872;
	bh=mXuBvPqefWEodQyP3aXP9wk4qJ3K/LSrjiL9VG5GYGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gt8+ZlRaCL+FIKSXhzCca+WK1mj/8SrNnBZ55pJbg+NazobOXuKXUaG8VxS4v0Jjw
	 RmYYFkqZm1AdTNeJZ6ZHoXRgW+be3kIOOtrbUq8AJf17EUQ9XefMbeLrq5ameXAjLa
	 4D7regY2/dMvURlZIBFz6nZsG8QqjLxsq3Yuj9jFBqdk1wIzDoGFrVLjV0jv/uZ4ZC
	 /40YAe4fRp+Lmcjuim8tHr/6z68ZN+ZkzPo0wN+8ZoeQhbbm45tnRxI1MfaBDIuNiX
	 hpIkTxzb50GvQcSaCQk3bGXlMHZkTAMoZTQebw7U8ThIH0n2kaMXEkxRTs1lCS/Kz8
	 Wxs9qyCTlBlTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DEF505054C;
	Sun,  6 Dec 2026 01:17:51 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:17:53 +0000
Subject: [PATCH v3 3/4] iommu/rockchip: Fix the poll period and timeout of
 FORCE_RESET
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
Message-Id: <20261206-iommu-rockchip-faults-v3-3-c74f38a3b6eb@gmail.com>
References: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
In-Reply-To: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796519871; l=1162;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=izg6rAapDsHycd81j4IgMl9rWUUw69SA11tsZU+uC48=;
 b=foyEVcuoc1pqq8gKDj8uqTWaCL0Kcke2UhpxdTilwHgD7sN/j3jEGv6AbmFJdn2N33P4Nqf9Y
 btiKnA2ZDkzCVlXctJaNpZWqXnZR4Dpb3ehw4EU3btTuPCoyboy/TYW
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

rk_iommu_force_reset() passes the 100 ms timeout as the poll period and
the 1 ms poll timeout as the timeout. A reset that is not done at the
first read sleeps 25-100 ms, reads once more and gives up.

Poll every RK_MMU_POLL_PERIOD_US for up to RK_MMU_FORCE_RESET_TIMEOUT_US.

Fixes: 0416bf6479ac ("iommu/rockchip: Use iopoll helpers to wait for hardware")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1dc4fb8fb476..b54603d294b5 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -536,8 +536,8 @@ static int rk_iommu_force_reset(struct rk_iommu *iommu)
 	rk_iommu_command(iommu, RK_MMU_CMD_FORCE_RESET);
 
 	ret = readx_poll_timeout(rk_iommu_is_reset_done, iommu, val,
-				 val, RK_MMU_FORCE_RESET_TIMEOUT_US,
-				 RK_MMU_POLL_TIMEOUT_US);
+				 val, RK_MMU_POLL_PERIOD_US,
+				 RK_MMU_FORCE_RESET_TIMEOUT_US);
 	if (ret) {
 		dev_err(iommu->dev, "FORCE_RESET command timed out\n");
 		return ret;

-- 
2.55.0


