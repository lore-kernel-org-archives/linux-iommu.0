Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796857399;
	b=uo3E/jVtqSJHyiBEP6XhUOYWSwMhJWOKlFFRpZ/ZzgLOuCEqv0loU0I0gYqFEomEK/Zo
	 HKUPy+VPTNktozQfbc4BQiMBRKoHfrTvjZ5FdJQLrYmVMrMHv7MFPrcHQLBUMVwOAfoR1
	 4UjJ8JdP2KffeDJMpt2ducs+KmIXaeNTj9ErbYXK7BNW9yLvFzbL4kGLoMXrMFSEZkun7
	 VU3sg1Z02evqWgbCTHlxP83P+BTrIE1/S/vUWGw5vvgpxH6ryF3VipO0A4nAHL2LbiB6d
	 G5g2kTzsVNlhDmktXKDUP+U7NjptHccrNzJb0CmKhYQwjts94aUk+e2kHOyc/8jUi7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857399;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1AoIy+pOPyPfjQ7uqoo2DQxvosLcM7f2RZIyP5OiRo=;
	b=2jqwp7GAVg4i4F+i4mSBHAP4jbPEJNMiUtYJBjX+zYdwGE9dHw8aPc++eeWNJHEnzUtB
	 9JxCoDvBb7a9FoaM+9QYhGAZUtecAa2NMwxKtMRi+AkvsBoZfsoarLux+lHDjS1XrY0tt
	 LX7r4lbk+Fr40r15bLxg/QHGV04P+X9vgYCKnahE87BqRQFlH6T19LAFX+8LZEi+QYyHY
	 tsFii3e5AFTNeJ4nw1du/Ybra3tyAlqbbqc+WSLKvGJrurtsBeHBTwmuLGt/3lS3jibcc
	 9OlrX+YMGYpkioZqlTBMDkJN8l79vJqZ9z3jkDnwMf0FTV4NtuXL5Jy9ONQPWXtQbbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBQ0RPtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826D9606A329;
	Wed,  9 Dec 2026 23:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBQ0RPtT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796857399;
	b=YyqHzr9FGAqTPjEKZYb6RNAuVPWiTpiYznG4be8FMt5DS/pwi6LMbW5Wp8v4ZMZ2Cse4
	 WXsaY0LzXsGrpY11FQNdKMwhzjqbr/e2HH36OSvy3D2FnFBlty1chvXVwpP/v/EpSYb60
	 KwuxCe4oD8F0FcaTjv7bebkBE9YrKqO42LYaYbHnSFI7+Ntt2mBuvvKY5GXsxIqUJ0g8u
	 vVrWIuY2gdZQvBxEaQ67y754uoEStzIhDKr5dNeXzdFEAmZlKdMr9CKwNAgEqKySk2owk
	 3JfiIEUzZbVtirzEpoqO26pQBqKv64hGf1feChWkke851mbXnKNK9VGM1BxdUIGCyDA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796857399;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1AoIy+pOPyPfjQ7uqoo2DQxvosLcM7f2RZIyP5OiRo=;
	b=Wt2CiyJGqAqpKt7uoKP4MjyO/ersI4IWfz+bhnqJn9DE9RoU4CE4a9xuuf9Z4ZldCGaK
	 nljI0KtiaMv4HU4ijHBTUVMVFyF8x+hq3UWLfAQvqqb5cMSj71FCC3FULbuDBxTxSotZU
	 UqIkXKJ3o8k4yNcQ8T16YmqHov+zrDjyzTunFums+kXtIjrGwt778lfeUTo4LyjnrfU4c
	 xtMLuWAtPzDm5pEL3zVzR32JQ81lxMigbNCOhqPzk4oQerm7Op66KpeMUrQlaAV/gPzjY
	 ddAodxOFW0IahwUSMGjeRX38CDzxMvswQNSHYiMbcZrsj8WiYnIsL0wwk4y0jdZltig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D02191F00A06;
	Wed,  9 Dec 2026 23:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857399;
	bh=B1AoIy+pOPyPfjQ7uqoo2DQxvosLcM7f2RZIyP5OiRo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oBQ0RPtTUpVNeumzDSgfIjIUTC1X8wv2gYRBtF1jSpmqNMahsh/6aCpiGCabFZqDc
	 9si26lNddDxTKzU6fQe+vV5d/cXps/7BrMpzQiiGW3w7P8n4dWDsVpQiPUtUov0ATz
	 oTHmraJoOjV/f2oxk3TN8Q1Z6JU7N6ZfYYDaI/BUC2L3+O5k8JqdArZa1eMgC15YrC
	 o51Odbi5aFkRXMWFsTGPLhaMNaQqeeEvhgVNy9XUTwKEmwvUPYkojnCdpydwP9gBgv
	 ozmcMDXfrbfPTGpca+KLVUJQd34zHKs3nrP9cAwxpJwgCIC4d74y3FuaoErVZb4y4S
	 qrg6ujMbid0sA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6091751C46;
	Wed,  9 Dec 2026 23:03:18 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Thu, 10 Dec 2026 01:03:16 +0200
Subject: [PATCH 2/2] iommu/mediatek: add mt6797 support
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
Message-Id: <20261210-6797-iommu-v1-2-773147f5c53d@protonmail.com>
References: <20261210-6797-iommu-v1-0-773147f5c53d@protonmail.com>
In-Reply-To: <20261210-6797-iommu-v1-0-773147f5c53d@protonmail.com>
To: Yong Wu <yong.wu@mediatek.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796857396; l=1903;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=/T4tccJackR7k84YO6XJ738sVunIwbi17Q82ZC+USVY=;
 b=ZUHVIJQa1EeFAZDoQltL+Mr93IiwEnu7LpQfhzHtQzdQJbwiSX3GyN8pS2WRQFdLBfDjwDWr4
 Z6cAwBR6RWlAKElcf8QDCIifY/IliFKeXvOsiiNyZ6m61iJl0eU+7I2
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

Add platform data and compatible string for the mt6797 M4U.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 drivers/iommu/mtk_iommu.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/iommu/mtk_iommu.c b/drivers/iommu/mtk_iommu.c
index e3d471701c2f..d1b0fe803ce1 100644
--- a/drivers/iommu/mtk_iommu.c
+++ b/drivers/iommu/mtk_iommu.c
@@ -169,6 +169,7 @@ enum mtk_iommu_plat {
 	M4U_MT2712,
 	M4U_MT6779,
 	M4U_MT6795,
+	M4U_MT6797,
 	M4U_MT8167,
 	M4U_MT8173,
 	M4U_MT8183,
@@ -1602,6 +1603,18 @@ static const struct mtk_iommu_plat_data mt6795_data = {
 	.larbid_remap = {{0}, {1}, {2}, {3}, {4}}, /* Linear mapping. */
 };
 
+static const struct mtk_iommu_plat_data mt6797_data = {
+	.m4u_plat     = M4U_MT6797,
+	.flags        = HAS_4GB_MODE | RESET_AXI | WR_THROT_EN |
+			HAS_LEGACY_IVRP_PADDR | MTK_IOMMU_TYPE_MM,
+	.inv_sel_reg  = REG_MMU_INV_SEL_GEN1,
+	.banks_num    = 1,
+	.banks_enable = {true},
+	.iova_region  = single_domain,
+	.iova_region_nr = ARRAY_SIZE(single_domain),
+	.larbid_remap = {{0}, {1}, {2}, {3}, {4}, {5}, {6}}, /* Linear mapping. */
+};
+
 static const unsigned int mt8192_larb_region_msk[MT8192_MULTI_REGION_NR_MAX][MTK_LARB_NR_MAX] = {
 	[0] = {~0, ~0},				/* Region0: larb0/1 */
 	[1] = {0, 0, 0, 0, ~0, ~0, 0, ~0},	/* Region1: larb4/5/7 */
@@ -1903,6 +1916,7 @@ static const struct of_device_id mtk_iommu_of_ids[] = {
 	{ .compatible = "mediatek,mt2712-m4u", .data = &mt2712_data},
 	{ .compatible = "mediatek,mt6779-m4u", .data = &mt6779_data},
 	{ .compatible = "mediatek,mt6795-m4u", .data = &mt6795_data},
+	{ .compatible = "mediatek,mt6797-m4u", .data = &mt6797_data},
 	{ .compatible = "mediatek,mt6893-iommu-mm", .data = &mt6893_data},
 	{ .compatible = "mediatek,mt8167-m4u", .data = &mt8167_data},
 	{ .compatible = "mediatek,mt8173-m4u", .data = &mt8173_data},

-- 
2.56.1


