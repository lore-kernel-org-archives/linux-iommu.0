Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536662;
	b=uOCsjCXW8oE7WJXTS43kLyzsSNR5ZOWsAdCf/7BozsszRWT4NFgxN0lyv1n39x6T63AI
	 EBYRPxakKz/Wu7nqY3MFyQPG98TpWkAnAc9WX8PVD1qjY3i9SmVSO9nOqjQnRCv3IMSjl
	 EEzgHoCz9L2fmvp6OwUwRTUZrUktwOwzRfNbR43ZvvbPdKSMr10xNA0XI/WNeugO3FKnX
	 F9O6gdmIDKx4wXd0nI/UCHPMtHvO0YHLRntHTQZ8MhkLxDWGmIo7Du2ny41L//iO3RBFc
	 YakjmLYHQxh5BN7GsAYAzaso5ftLskYTmDgr/5EGt1SaUD4K62gqyutQdknkfLZr0ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536662;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CjBFrzLoP9/qATcwwKRjTfjoIA8bkSzSbPHS2U5ymaE=;
	b=BfrcoJoaIetqDZZFHA/+hJclXpPwUaIu//ngpqxrgbMC5hnsnrGjnwun//vwL+Nat7wo
	 eL0fIHa/vVHQluPaG9xeef1+YX1+3lCOPXhK7RmrPd3Nwb104clxR2V4NIkyFZJidOlcK
	 hFiEkK1TJGucBtGIahcxX6WxKHSvOPpYQHU3hM+QhmvjvGW14q8LGW85/ibGpo2Kkw4/k
	 YjuqHLpZF+S6JbSUBTgqmX8MaIQPpH1kaaGvgGEl2GGXNdbd7PMZmqkUQ5FI6vauJ/GEo
	 hrDixjCF1E6EBni1SFZQobYZRb/eyIuBy24r2+AinFEojOOsjIuR+5vHX8vuGuJe6bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnS+Ufp4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FAA60A3816;
	Sun,  6 Dec 2026 05:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VnS+Ufp4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536662;
	b=Uue2Yn0DtP5/BzGGAVWNgCs/IIb+xjYHQGnA6eF2CykUJf+QToxRaO0fzY1HdCOhuS0Y
	 pw69k5ub4BNpQX2hpzzCf+CDnWW/Jg9bxKTDu2diLfH6YTrjQwvLYDQD2mkzKR8NO9Q7k
	 dWq/H9L6glLlyZYT6FMT81ajutQQdglHjEvGNxCuH1+jroC7KiQ04bPMVRQKiizM2oex4
	 rwpWWGE7NEN+Qp1WPjXShA9pcaXWXYqUrhig4RtNiQmLs1G4Q5kiAYWKpZX/QPhv0/izF
	 cdOBrMOHbyfD7mm3XWcMoLWpjGDa524AEca9+J/rv9QtjIJT5gGVrtjcC0L9NeYon/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536662;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CjBFrzLoP9/qATcwwKRjTfjoIA8bkSzSbPHS2U5ymaE=;
	b=mJqq48NdiqCiqyF6DP86hwGEblNpEYrC0RxX4UItAcwuV90UlzGD+a6yuStgRg78QyB+
	 sTKjte6GbzYa/fy3VW8q9L2XLVjmh6Ay5o2v/sgyxCHdI2aI0iRGN/vPUzalTBcEJlVhC
	 Hz2BqPqEfHnPq1o7hynOFgswiKhvz5LvIl/fxt+vJ42WWmucxo8mOtZwTxWvLVWhon3Tm
	 Ds4C9QbPvkjYCOkezOWf+5U/mgF4OiAzKChDfcPPEnsbFoaRaZjRa6huaKUA0Esg9VV6X
	 MJkdfpFOtYwasMjik66QKmp5DRqVTEJna/SIgx37XQtJsozDfVRqLgssDxZvMVLRnUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF4441F00A22;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536662;
	bh=CjBFrzLoP9/qATcwwKRjTfjoIA8bkSzSbPHS2U5ymaE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VnS+Ufp4DobetFsc2WB3DUK+G3xS6TSWLOWqbSE1DKYo5cYSSotDZd90qVvpDqhYF
	 1GCWsQ7Eur0wFwNMBIiYnX40JlCJRHLquCpsjObWA3NgknlOAC6hOh2aHgRJikmQ7X
	 FI8F0tZQ6tfQvKs75iJ2Tn6NK0Rte7trbgYqGgB7FPmU5cbxD9kAEUzdyniA1u0S8y
	 3pToF6UFZfBEdS7k2r4wFTNw4QezULW7g/ncxxAIPXng1v9UtwbpG5NqJT3Q0fAcuT
	 fyhDyW7IgO7+51/mHOuqejFk6/nsLNf8KNljVBJOSZMQBjPEc/J/WyeLEdcCg+7fbL
	 fut8V824tgVMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 51D145062C;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:43 +0000
Subject: [PATCH v4 08/18] media: verisilicon: Reset the Rockchip encoder
 cores on timeout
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
Message-Id: <20261206-hantro-robust-v4-8-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=2986;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=xL+dv2FUvSJNqxOsO/IpZW1f8bVt9ntnifyY6mU3QT4=;
 b=rMDIPRq8J5ShFBG5s7vzticDhz57+kv0WcA505mTcL2bZQy2HUqdP/o8lxYw5YKkl2GtXV4ac
 Q3NdWEdXRVyBrh6G7NSXu3plFDGvkr8d60NrmKKmJea+1oyBEsTxYmB
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

On a job timeout, the Rockchip VEPU1 and VEPU2 reset operations mask the
interrupt and clear the encode enable and AXI control registers. On
RK3588, when a VEPU121 core reads an IOVA that isn't mapped, the IOMMU
reports a page fault and the core never becomes idle again: its AXI
transactions stay outstanding, the IOMMU can't be stalled anymore
("Enable stall request timed out", then "Disable paging request timed
out" on runtime suspend), and every later job times out as well.

Pulse the optional reset lines in the encoder reset operations, after
stopping the core through its registers, as the Rockchip BSP MPP driver
does. The job that timed out still holds the clocks. Nothing changes
for device trees without the resets.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 .../media/platform/verisilicon/rockchip_vpu_hw.c   | 28 ++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
index d54ba36d4449..2ec25d6dac86 100644
--- a/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
+++ b/drivers/media/platform/verisilicon/rockchip_vpu_hw.c
@@ -7,6 +7,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/delay.h>
 
 #include "hantro.h"
 #include "hantro_av1.h"
@@ -469,6 +470,31 @@ static void rk3066_vpu_dec_reset(struct hantro_ctx *ctx)
 	vdpu_write(vpu, G1_REG_CONFIG_DEC_CLK_GATE_E, G1_REG_CONFIG);
 }
 
+/*
+ * A core stuck on the bus, e.g. after an IOMMU fault, can't be stopped
+ * through its registers and keeps the IOMMU from stalling. Pulse its reset
+ * lines, if any.
+ */
+static void rockchip_vpu_enc_hw_reset(struct hantro_dev *vpu)
+{
+	int ret;
+
+	if (!vpu->resets)
+		return;
+
+	ret = reset_control_assert(vpu->resets);
+	if (ret) {
+		dev_warn(vpu->dev, "Failed to assert resets: %d\n", ret);
+		return;
+	}
+
+	udelay(5);
+
+	ret = reset_control_deassert(vpu->resets);
+	if (ret)
+		dev_err(vpu->dev, "Failed to deassert resets: %d\n", ret);
+}
+
 static void rockchip_vpu1_enc_reset(struct hantro_ctx *ctx)
 {
 	struct hantro_dev *vpu = ctx->dev;
@@ -476,6 +502,7 @@ static void rockchip_vpu1_enc_reset(struct hantro_ctx *ctx)
 	vepu_write(vpu, H1_REG_INTERRUPT_DIS_BIT, H1_REG_INTERRUPT);
 	vepu_write(vpu, 0, H1_REG_ENC_CTRL);
 	vepu_write(vpu, 0, H1_REG_AXI_CTRL);
+	rockchip_vpu_enc_hw_reset(vpu);
 	/* Only the interrupt handler writes this register: enable the interrupt again. */
 	vepu_write(vpu, 0, H1_REG_INTERRUPT);
 }
@@ -496,6 +523,7 @@ static void rockchip_vpu2_enc_reset(struct hantro_ctx *ctx)
 	vepu_write(vpu, VEPU_REG_INTERRUPT_DIS_BIT, VEPU_REG_INTERRUPT);
 	vepu_write(vpu, 0, VEPU_REG_ENCODE_START);
 	vepu_write(vpu, 0, VEPU_REG_AXI_CTRL);
+	rockchip_vpu_enc_hw_reset(vpu);
 	/* Only the interrupt handler writes this register: enable the interrupt again. */
 	vepu_write(vpu, 0, VEPU_REG_INTERRUPT);
 }

-- 
2.55.0


