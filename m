Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265483;
	b=wDfIvPSzMx/b5vbWDtK+RtvaAiuZpraJdTnEi8RjG9K1Me5rrpuTCI6SKuCgugvOakoh
	 RnMS6/uVJmUHaCRDwWRVN/J4D+0n8rO1vcTacKuO4QITxz00msoZ2wWgJL7GA38RrlsAF
	 TKHAuYTFy8CSClsuvf4uXQsk8FdE3PJr8PjiMNfaq7fiLFvunuH7r+xtxnPK/2QJnmE1+
	 iY9y6U0tGvPSuzgLA5bX504UuiAbxKg5LINRulixtqogWNuWlc3T1UvHNGsymSxxBdRec
	 5CyCClwsqxWt0Z1Z1tVlgvg0zHuHU2zzwTWkXd8QglFPJzQVT+5W7HojPE4ZNrZojgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265483;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/buyQf7DLUD7LG9jU2ut/NMXd4UM8jo9r37avJo51is=;
	b=1r496a9HcT6ijEp6me0OW+BxaPdRMLww+B3oJkep/+N2g9FHxXIPEf0UKN/z+mFppAR/
	 yGP3roiZmUKe29n+XHd0KKSgP0fkdKFiyLhO6h4c19knAGONAaPq4MSw69qX3W/nbD1hn
	 r/gEOz50jEIfJkoM+OZdR8e2L279FzZLySwUWt8scpkeH4hmhiQZKD2E1KRCh72YwPxGx
	 4X5qgigZM89Bi9/DOdK6OZcjxAumVSs7OvAa/GaLj6nb7IVeoJTc8AaEtqQ+w+/Q4N4ke
	 9Xi0UKzri890wW/oxGbPGPTj/XN/9oSlSOqIyXUK0afg8rhi8hRKGLwL+TYtZJibL/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgtNnCXp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BA8606A330;
	Thu,  3 Dec 2026 02:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgtNnCXp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796265483;
	b=vrG3kqHHUqLMQKZSWz1lbrSorYQTH0kFw5oUIm4Wi6JzGfT3nb2MhpWYsndJ1omoABlY
	 t6NEOTX6TlBEjioPy6qPXsqq/K3XytHIe1T8ActDo52RoTY8hmc7ZFUv8ltx7GxbjrjKN
	 XwBsqSbwnLPjsKSiGu2v5/mzALlZD25XVT89T7TIa8NCFZW698S4ihSB8VE8RR63ITkv9
	 ouIdO86y3RczumvhhdigHnBc7j4gUM13Wg0dIgZ7Ff1/ONCsLsj4WskH6I5RjxnS//p3T
	 sLuMQ6RszNfijM04voVrs5jh8KM2W5HScLdTKyhWzCGA68khCastGfBNrfyQYOv/Gbg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796265483;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/buyQf7DLUD7LG9jU2ut/NMXd4UM8jo9r37avJo51is=;
	b=p/vepuYbe+Q5azIVzp9ihymB8NUVTeEuxJpemICkJrD+vFSZK7oJ3jv2zy/LTSdg9M9l
	 M8AAEP7WYD5s8R5mPqY3QYjDk2hZ7uVp7Q47QHGgWGUX+EHInJzL6vv6N1oUHcJLoDsuF
	 t0NJEFMDNIOWoCkTo8F7xeZM9tXOU15vNM3as3IqjJN3YPZQsw5Z6VNwjoAH/e50xmJGF
	 pWzsxPwsecalKLjDT4aVIviAi8N/u2Kpcwpeoc55TRuvBv88bC0f2nPOFQVrlY7NYo8TC
	 3CQIFqq7r5/JsTsplMu4BE4XKoSgCBB1wDZn4/2oJECNNlrrHmRuty6uQuj8F0lRfDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 10BD01F00898;
	Thu,  3 Dec 2026 02:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796265483;
	bh=/buyQf7DLUD7LG9jU2ut/NMXd4UM8jo9r37avJo51is=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GgtNnCXpigVTvD6sqWtFe+Q9oyFWjyzG3l0X776KFc1lkdGGpn+FYeiAq2ECjv3me
	 NRXJcBLkc6yNkdoPS+xpQB6fkMep5F1VydO30dKySR5xXqS26Xz4NNhlNuGRevVN1H
	 fyB69G/eKv/K0fTkrPS/1mvK/94EcdmFzBIn+9qju/KkhA4eZr4EM71q1g9YPsWJzP
	 EtzZ9wcrK1j1/EvLM9MOxQZHjl2EHgjCj7o93vp8xNfUcK/rapb+DSKPAaKw1nmOTz
	 wi/9N3T6lQoR65aoMZPAz9E0GYI3XI+Ei+ddVHzplhXaVVqvdZmf3VRWzYuIKyytuz
	 m/xQhgsJEYCtw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C6554F778;
	Thu,  3 Dec 2026 02:38:01 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 02:38:02 +0000
Subject: [PATCH v2 2/3] iommu/rockchip: Fix the poll period and timeout of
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
Message-Id: <20261203-iommu-rockchip-faults-v2-2-40e11e3132ef@gmail.com>
References: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
In-Reply-To: <20261203-iommu-rockchip-faults-v2-0-40e11e3132ef@gmail.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796265480; l=1162;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Eir+xKSXf/1V7vrpxTRUFX+BQ9KwhboUp0ME+ssaoME=;
 b=MkST9KikDlI2EhqEXNVaqcr9ETLV0MPHcmNLwP75bmFt51Aqw9C7eu5tF+u7NwTJsIWMT/uhl
 relOEe21MjsBzI2iKuEQ/BE/4fHB7sJZIZSB86xmaE06Rt9R3aJHhod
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
index 1509b4527be9..103e1f957260 100644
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


