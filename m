Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536663;
	b=ejbVKvNARMyd1CtGDwKyHDwqgVDxmX9QmFh4KGJISazXubmfYfOxraGn83O9z1G9xsRM
	 6kglQPBZwFOr7t2roLke8H6/Z7rp+W/Ah5P2H939wlFzy9av3NPOWwG3IOTLrefkW9hKW
	 ZLlyMxNget7dpJ+fbrYaAw4z9XDE2Hsgo5H1G46oz/y+Nh3zOkC+BF/NknS7tbyH4bAkC
	 omOJcUd8JJKYiCoEyfrsdH0+FeugWzpYeWUYXtn+HCmrdEkbRCllZOFxthf8I1yzbMthB
	 GDhLFSZmF/aKbNKJVUfeiL5SXICW3X5vhvARy/vY+JSR1jBHrBIiUXe8UhG7BmQChQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536663;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N5yU/ohYCQ/Z/zzv35dB2sDoKjEiNYE7q7v83BKvPbM=;
	b=spkYJmgPOeKD6ojN/zV7szRqRq/85HYpqWhKk4M1Xta2wmGMR0MXQqqW6XYC38L1OxH5
	 uJ67Tqzg0YPAkCIRJLEw7eWL+QKeLcpHVPotaALDjiHYJjQ0VmGjEDn8I3U6wGmCpSmfQ
	 9q827XxZcLjqCWeOBzdgc0XBiHxAEG3emrzZAE1AT11QWAnRXcmE/0TSIX6XQ67Mijl/G
	 vEOM1pp7aQMtFN+SM7mFMKkxC5LjTjDhm4xcvyF6/lixu8kLimqH7BfVokDskXdxDAOzP
	 e8zuQrLTJZMRlsFhkYeJ7Mmk6FHdhtL0qtOQMx4/tJuJaHYixyaYwDFe/41So/yJcag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwHDO05Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75754606A69C;
	Sun,  6 Dec 2026 05:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwHDO05Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536663;
	b=b+UdgY8UN/PZTI759NwdZXgerpCiJ05j23itJDAZ2iROPSItzOVaBgp85EDtbxWF9sK2
	 pfXNR/M8Ec/7zpzwqYKu3L5D9yqTWHFXKBlPCfnQzQP6OX7MJZWw10I6InWF62c2orEXs
	 xgHAZ84Wh3fqoGe30Kauesk4GjOfTMYjdfUy999KjiqzNUMR7FgTe4mgQxbxvawzk7tDD
	 uAWq4mR/4Na3OW2hC6qhUzRZqx8KYElWsYOQgiuaepllUz2pt1h6X8zZfHmjDE09Ozxar
	 4wVb/Lj+E+XNCG02MSjXcfvNlbtmZet5097U9lpWybdNXDsDwWSLUZyqtyXEZ/Rvbpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536663;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=N5yU/ohYCQ/Z/zzv35dB2sDoKjEiNYE7q7v83BKvPbM=;
	b=u5dpDtHImpeDs4J09cWH73UhmTxlwGEODlUUBE97R3w9MVgUkGdcp0ZYRhGBYX+OG1GA
	 4/EALVjuI6zAX9MQSR8pAHefveigk40kva4bYhkbzOySHGle4m315TkLOcEN2rVZHIA3v
	 wgriavJQech5nKbsyk4UP6oOeyVdzUh680B9Mj8WL/jjsBcOodH9eE7HxsLJHuCpgnnk3
	 wK37c46RDPfsWJfmPjY7O5o1Q+UKqINKCgoO7Qs3gT3WWDvoVYkuEzxTrCK6pAQuTskHn
	 Bzds2ENzbYHKABs6RetafhP33o4k2Y/HuQ68dCei7uBVaTC1o2WCN/0WLazZf/tH5fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69BAF1F00A11;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536663;
	bh=N5yU/ohYCQ/Z/zzv35dB2sDoKjEiNYE7q7v83BKvPbM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bwHDO05ZeAzYTw2PKftPg3TgDOhcv8XP1p3VlGpEjWD0LEfb5DWa4LYN8Tal6hV7B
	 yDxRydJxAXOiwc1Yi26qNLb0hsKN6wx0Ik2+gEL6GFYciQfMYodbiE3h0iSnq7hoXo
	 vM6HpRWXPOCjihkFLtnClbKJnSkn//MV0MSNT8Kq0VQNtxDjfe0sQ/HcCrAdmquhMK
	 qITTYznaO0sJ7mIWYzjkXCkWBKrHDIjpfd3l642joD8DkaaeCQtSW+CgcHoPF5jsI2
	 MckYM8WUATDbPoSeqZxuG8pmHNjqxFQA1m9GU5QhhM/Mqh32Jc9QBr6TWt4poO4aJw
	 xYsMSGSK/S96Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A76ED50632;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:45 +0000
Subject: [PATCH v4 10/18] media: verisilicon: Acquire the reset lines only
 while using them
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
Message-Id: <20261206-hantro-robust-v4-10-b99d33a5ec6d@gmail.com>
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
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=4115;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=AkCo3ckq2+dbqN4M6A18cZ1nLD5OCg2UTlkQBcOI1/Y=;
 b=yJOB/ESQdPa9YVGA4nDSHi9VDhooyQ/steF4PGd281qCZvvFG+C5GNdK60dl2q5kYlfn5V5VO
 eeaA4lZxqf0ASoMquLysvLASdksiwTI0QgF2H6lp6YwiWAI9Mxau7QT
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The RK3588 AV1 IOMMU has no reset lines of its own: it shares the four
AV1 resets with the decoder. Get them as released exclusive controls and
acquire them only around their use, so that the IOMMU driver can
deassert them too.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c       | 10 ++++++++--
 drivers/media/platform/verisilicon/rockchip_vpu_hw.c  | 12 ++++++++++--
 drivers/media/platform/verisilicon/stm32mp25_vpu_hw.c |  4 ++++
 drivers/media/platform/verisilicon/sunxi_vpu_hw.c     |  4 ++++
 4 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index e268858269ff..26b273cd339d 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -1233,7 +1233,9 @@ static int hantro_probe(struct platform_device *pdev)
 			return PTR_ERR(vpu->clocks[0].clk);
 	}
 
-	vpu->resets = devm_reset_control_array_get_optional_exclusive(&pdev->dev);
+	/* Released: the IOMMU of a core can share its reset lines. */
+	vpu->resets = devm_reset_control_array_get(&pdev->dev,
+						   RESET_CONTROL_OPTIONAL_EXCLUSIVE_RELEASED);
 	if (IS_ERR(vpu->resets))
 		return PTR_ERR(vpu->resets);
 
@@ -1309,7 +1311,11 @@ static int hantro_probe(struct platform_device *pdev)
 	pm_runtime_use_autosuspend(vpu->dev);
 	pm_runtime_enable(vpu->dev);
 
-	ret = reset_control_deassert(vpu->resets);
+	ret = reset_control_acquire(vpu->resets);
+	if (!ret) {
+		ret = reset_control_deassert(vpu->resets);
+		reset_control_release(vpu->resets);
+	}
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to deassert resets\n");
 		goto err_pm_disable;
diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index 02fcd74e5ee0..f04d3cc0c1a8 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -482,10 +482,16 @@ static void rockchip_vpu_enc_hw_reset(struct hantro_dev *vpu)
 	if (!vpu->resets)
 		return;
 
+	ret = reset_control_acquire(vpu->resets);
+	if (ret) {
+		dev_warn(vpu->dev, "Failed to acquire resets: %d\n", ret);
+		return;
+	}
+
 	ret = reset_control_assert(vpu->resets);
 	if (ret) {
 		dev_warn(vpu->dev, "Failed to assert resets: %d\n", ret);
-		return;
+		goto release;
 	}
 
 	udelay(5);
@@ -493,10 +499,12 @@ static void rockchip_vpu_enc_hw_reset(struct hantro_dev *vpu)
 	ret = reset_control_deassert(vpu->resets);
 	if (ret) {
 		dev_err(vpu->dev, "Failed to deassert resets: %d\n", ret);
-		return;
+		goto release;
 	}
 
 	hantro_iommu_restore(vpu);
+release:
+	reset_control_release(vpu->resets);
 }
 
 static void rockchip_vpu1_enc_reset(struct hantro_ctx *ctx)
diff --git a/drivers/media/platform/verisilicon/stm32mp25_vpu_hw.c b/drivers/media/platform/verisilicon/stm32mp25_vpu_hw.c
index 833821120b20..a16c43bdeb24 100644
--- a/drivers/media/platform/verisilicon/stm32mp25_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/stm32mp25_vpu_hw.c
@@ -115,7 +115,11 @@ static void stm32mp25_venc_reset(struct hantro_ctx *ctx)
 {
 	struct hantro_dev *vpu = ctx->dev;
 
+	if (reset_control_acquire(vpu->resets))
+		return;
+
 	reset_control_reset(vpu->resets);
+	reset_control_release(vpu->resets);
 }
 
 /*
diff --git a/drivers/media/platform/verisilicon/sunxi_vpu_hw.c b/drivers/media/platform/verisilicon/sunxi_vpu_hw.c
index 02ce8b064a8f..f15ead62dc96 100644
--- a/drivers/media/platform/verisilicon/sunxi_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/sunxi_vpu_hw.c
@@ -91,7 +91,11 @@ static void sunxi_vpu_reset(struct hantro_ctx *ctx)
 {
 	struct hantro_dev *vpu = ctx->dev;
 
+	if (reset_control_acquire(vpu->resets))
+		return;
+
 	reset_control_reset(vpu->resets);
+	reset_control_release(vpu->resets);
 }
 
 static const struct hantro_codec_ops sunxi_vpu_codec_ops[] = {

-- 
2.55.0


