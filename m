Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536661;
	b=mdgR+N3G05+S+G+sXl+uZ3ZZLdtC5isqQHCv3naY6h/LIZpXFQ2ae2fk9Puv2lXhpgtV
	 uMyqJMCyOSN0R1XlkL/mOq0II6d5impVbT1xN2Mh6KysZ/laPJNVxth0rK44qcmE92Az1
	 I0O1qLAy++cov1JOBhH5lIsov8ucyM9t7qnvrraEGKYKL/qurTHGwHIl6BES5fmrLTrRC
	 UMpVjHKPUkc4ELEkdc7MiXFNN5WbgakM0LcmV34sr2FdfxyMpFZWN/6j62mmS4O3ggSI+
	 nTcNrbo/ImqjGOp9FzMaXXsRfWxO4v5ve+l0W/Hu0FWqHYR2LeZ/jfgJX97j3icPITA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536661;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mXW1wewczGT/BPFwqoIqLmcYwudOKcPA0BnU2Yj5JTw=;
	b=l9QDX18Fewc+hHvcZiRQB0zPTv2c8TiCKTQD++po8BNAldFDF5QcV1uAmwuSm12zJn04
	 PQiSuuNyJiGdUcyykOSsSpPwSJC5ki64OxbTmE1zWX+6g/O8eVC1AgoViwU1Ak5RDspen
	 CCrV2UAJgpkAkAMIvhpFxNkseCAq/XecnuTfF2Lu7LgOLta0dlHSKif+TO5IyUYnkOEhu
	 GK/cx/ee+r+dGd9ch9D7b2HVRcCzsNPg3IwSievq33xZQm4BEYzlVXZxnlZci1Sbke6kz
	 CCMcBtJ0abEWh7QgHBcUdT+z7iekE4/SipZvql3ek2tMtz+wiPg2AjIRfjnQDdRgB9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dg7QJyPe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC4D60A2623;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dg7QJyPe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536660;
	b=nuA/ClHN7eLd96+w7aCdvryobNvD0Kzt5E9o9ussc1dNj6uoqkWTEzs2rjh8s3+VLsPs
	 4b8nkZtEEiakTnFle0MNB+pSAIPaQsymPFHhE3q8K6ACjtrUgqF2tE15qzjqTBnTiZitY
	 RgQfc5pneWR3m5LgeY2JAHXjwl5QtnacHgBEaB4PZkM2ac5/TmKt+DsHUJi/txDj8xWY5
	 nf1TGjtV5l4yUd2zHgczKVv9Vo79Crj+ct8qCjHTsvrxtwDnQX++lT15ah2cbgsI3CVyR
	 mLcH1pO4mifSdaONjHPj62rPAQ917E1BusfqafpbxcOVLoWMdrgns4vZP/JIDFXTW+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mXW1wewczGT/BPFwqoIqLmcYwudOKcPA0BnU2Yj5JTw=;
	b=0+R+Ax8Dnu9cjdEFqhV64UqZdwmU2X8wrICcoiwH/uVK6QMETavzkBszwMn3Y+nV0g1t
	 OJQ/zgGwJoLxT93OXSOIgy9UKdrfqFSRZBsbNAzQU0hOL1a/RcuuHToFcYZVfLtMtHyLC
	 sMPXpScRxsE1HEKiBUxn0coeGP5+SzX6hTMQX3s6Q1BzvnuRusTnhBVOgmZEkPuP7gxqF
	 zyGERwlhxOrfWIE/go5N8BygC6l9IqgSNtidjsdJA3j1OO8A4ZA7aa6za3HBbUy6ooNRk
	 WHgoWy7EnX1pblTyF0MIbJ/hONsHVdRm2oNHqp2+GLbppC/FAkQ47rxkBfWtJ3rWQow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1D591F00A17;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536660;
	bh=mXW1wewczGT/BPFwqoIqLmcYwudOKcPA0BnU2Yj5JTw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dg7QJyPe4Bjkn8AqSRqi8xLhvXkqRoSLdsKHG1/fGpd8bjHr10ffWRxMQhILNc8gO
	 eGEbo3KBn/R11O6zmJjOEx36mWwvgOzubz/OqRlykBxBXlhAQVftIkd8hz7UivPQpx
	 n6MHfPo1xKVqeJtrgu33OArPTIiyJ0Q6UomO6V8iESb4uB2O0/zs5tiVTC/GQepSws
	 HaXYRbEn9z+7lvKD39QqGwJE2iVztf2BDD10ruP1RhR07GBbtdJ8+0rAZfOQdYgBnm
	 TQ0dniZ+6QDjFgqalQqbJevmdrOTKSeoCjq3n9XzUJyqlRwzifvyhFxnfYJyxErza4
	 rR0EERZIvTXvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C66C950620;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:40 +0000
Subject: [PATCH v4 05/18] media: verisilicon: Don't hold the VPU in reset
 after remove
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
Message-Id: <20261206-hantro-robust-v4-5-b99d33a5ec6d@gmail.com>
References: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
In-Reply-To: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-media@vger.kernel.org, iommu@lists.linux.dev, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sergei Khomenkov <shomenkow@gmail.com>, 
 Tharit Tangkijwanichakul <tharitt97@gmail.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Arun Iyengar <aiyengar1990@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=2111;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=vw61HNLr/JIDPjihzl5fPdOMCuOqD7r+QCdrFifNkw0=;
 b=EOabO5iDK64wrbrmyujXoWHSKMhbIbgSTdA+aeSoFnsoTxw0DydHCDlhuQ/Dt8n+KYqtIG89f
 AH0YeAaVYiQCgeYjtMFRHwAFpPJgMeJ83Su1n81JKWSeASMJlFbwmLf
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

On the RK3588 the AV1 decoder resets include its bus interface resets,
which also reset its IOMMU. On unbind, hantro_remove() asserts them while
the IOMMU is runtime active; when it autosuspends, vsi_iommu_suspend()
writes its registers in reset and the SError panics the system. Hit when
reloading the module.

A runtime suspended VPU has its resets deasserted and its clocks off.
Leave it so on remove and on probe failure instead of asserting the
resets.

Fixes: ea71631b7129 ("media: hantro: add support for reset lines")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 40ff60dd098a..a5d0c09a3534 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -1224,7 +1224,7 @@ static int hantro_probe(struct platform_device *pdev)
 	ret = clk_bulk_prepare(vpu->variant->num_clocks, vpu->clocks);
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to prepare clocks\n");
-		goto err_pm_disable_assert_reset;
+		goto err_pm_disable;
 	}
 
 	ret = v4l2_device_register(&pdev->dev, &vpu->v4l2_dev);
@@ -1278,11 +1278,6 @@ static int hantro_probe(struct platform_device *pdev)
 	v4l2_device_unregister(&vpu->v4l2_dev);
 err_clk_unprepare:
 	clk_bulk_unprepare(vpu->variant->num_clocks, vpu->clocks);
-err_pm_disable_assert_reset:
-	pm_runtime_dont_use_autosuspend(vpu->dev);
-	pm_runtime_disable(vpu->dev);
-	reset_control_assert(vpu->resets);
-	return ret;
 err_pm_disable:
 	pm_runtime_dont_use_autosuspend(vpu->dev);
 	pm_runtime_disable(vpu->dev);
@@ -1318,7 +1313,6 @@ static void hantro_remove(struct platform_device *pdev)
 	}
 	v4l2_device_unregister(&vpu->v4l2_dev);
 	clk_bulk_unprepare(vpu->variant->num_clocks, vpu->clocks);
-	reset_control_assert(vpu->resets);
 }
 
 static int hantro_runtime_resume(struct device *dev)

-- 
2.55.0


