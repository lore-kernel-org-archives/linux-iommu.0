Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150852;
	b=tBSRpuX7ry6vhpBs1Tso4ksmNTrmf/O0EjOj/CALpJU9SaL1xc+YReWHvu1zSX/yPH2g
	 3rM6GjDE0p5rvYxxfasRSnydC0UsQuNZuPuNrNuFVRjeDIvYOYbWjw/tP/x8of25qCEsk
	 jdWtfUJ6Be5lZ2dOpAkZ2qiiiOfFMgAYogw/BWwbhgs+kICetWGRuC4zRvNpIEC8AjLbG
	 ssOgDTmtiu6bmWXWa1zy049YDKzOnFY0T7mFlr9qj1+/XvMSaxD0g5dnic8kZLeGY8kwv
	 0naQKhSx4Ji2Yd74hC819wFCG3YU+ioBvOvKl4q519EUUznOAVPLGqS7I5QFzsM2kCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150852;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rS7SghlqrDwA5c2a/UQOoqiBkzwkr7JIZv3U1xPUOkE=;
	b=z/ZFsamWP011wP0DZga2rPSe4oc8sCovN5KA/h7I0D7MqlbNAuRCE+YJ1BFsivmHXU+p
	 gfBKRUIdp40rEUDRq3gUxZ/QPk+Ll2LGn4/+ArIFO4Rg1wG2gkk4S9mUznPlU+fuSuhaW
	 69Qivdz8OHDMQx3i72g26SiCmNjx6ndWiD9FG6lSDUyqt7vca9YTIqUqI9n6jlaSKAQ+m
	 amfHJTAz26l+xmMM8IKtQ0Oiqs6hwbruYiqwg2mBO57NHkzrNjxlS9r0QI3v0NV3PW5N/
	 kRq64AkMDzgz+EGLz6EGkZTW1MegPvtuZlp7GaUUsf0d2FWuH6PdveGYPJGhJTIxEbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozXSUom+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2B9607550B;
	Sun, 13 Dec 2026 08:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozXSUom+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150852;
	b=aKgMPKGO1SYWo6zkCt+ibJq7pFlO5ktbI1O32fPwv/S8OcClzzD80UTItay33W2fR9/1
	 4JfewLjAUFnMbFzMCBcw4Ulft7f5mkWBVur2msEZ7h6xa1LtV6u6Htd2YsRlQb82jg39x
	 l7EvSa1sQl1OaAww5jYCar5ZiVtZFod8tsz8JT/wr/LR5idtRaUq3Qyo9/f0U6vRT54tK
	 qYmRJNc8x2lHgIWa4jCzp+Hl4qXXrDiEGPT7HXyD59ZZTLLEG4rPQro86J+6FlgGzQjnI
	 iNNrLBDhZY5Qtyn8v2Le6XlStOTX+1z/zdZEYZelYVRQwhfM/2zZZrCaWYRmqZnKX7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rS7SghlqrDwA5c2a/UQOoqiBkzwkr7JIZv3U1xPUOkE=;
	b=Mmz7z5CSF2JliLBIFKKTRs9Q1N8xf5Z7fl57+XK0Wv99DaGhuaC+fLfqXXEzXqVQpA3u
	 IZL98BUJtbHRqg4euT813X14u0oiwTPzALr+l5GT6loaNVpDIihp960xauj3a0wE+pUg+
	 MDpqweiOzjY/u4zqWwTpafUCkVrweymVh9qYSUJrxlg5zKv9LbmZsNeP3+SQfCMTkdJZl
	 /fiDO6HEOSwRr+N+rhI6aTfN+DZBQyOfakUr0GqO/BZwCqmhrZyI+raW/NjzObqnvq0r0
	 0EnNluWgz9Rf/oV78gXQQpH0G1V68v3lxwEP9H6TwiZyffF+c4+JTvHDsyFsLLY1cQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD23E1F0180B;
	Sun, 13 Dec 2026 08:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150852;
	bh=rS7SghlqrDwA5c2a/UQOoqiBkzwkr7JIZv3U1xPUOkE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ozXSUom+EbZjzzLXL9WrLtKWrvtcd9Mmhcy/6sHcKQ8XPWOtU4CBjgW3vVb1padnA
	 N/3TT93dPmewDW0r39pRw9T/dHgGkBSLS7NpVeavT6W+EHZkkCgQ6HJCvHNKosfTU2
	 ux5eK+zzVpDCYEB6sNorlr1sT3d75tYpZ/Zedq6WF87yxNG3ZVa6oyboF5KT44wSDp
	 Z3j+9wxPWvj1tQacfarIfRBkgLerYorjLFZEMBthgue4hNTpvipvQxFMxf6OmonB7l
	 UGJJOKl4ogW65rFaPxh1NoYMjCNoDtKU4OcOj3IpwqfxfOmYq2Olb/zs4d8ecQxOhO
	 s19/XrCtsnBEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4A29B53339;
	Sun, 13 Dec 2026 08:34:11 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:11 +0530
Subject: [PATCH 3/4] memory: mtk-smi: Add MT6983 support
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
Message-Id: <20261213-aries-iommu-v1-3-707362ad3b10@yahoo.com>
References: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
In-Reply-To: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150849; l=3697;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=eeNS4x9/3OJdAJtH3F5UXK7/YajKiYrqtz9qfMytRXw=;
 b=UKKoT7QsiedsodkY2zB6a3j03Wyl9IofdBi5IEsKJIVZlvjAwSy7G2kcNMReuwdYjZS6d+usQ
 Dux0RSGXtOABe7YZtrdxNu2MrXd6eic2PVRUqDrWEhym1Mym4N2jvjg
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the SMI data of the MT6983 (Dimensity 9000): the main, display and
MDP commons, whose bus selection routes each LARB to the display or MDP
IOMMU, the sub-commons, and the LARBs, with the outstanding transaction
limits of some of them.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/memory/mtk-smi.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/memory/mtk-smi.c b/drivers/memory/mtk-smi.c
index 5b3c6ecb27ae..f006d4071170 100644
--- a/drivers/memory/mtk-smi.c
+++ b/drivers/memory/mtk-smi.c
@@ -604,6 +604,19 @@ static const struct mtk_smi_larb_gen mtk_smi_larb_mt8192 = {
 	.ostd			    = mtk_smi_larb_mt8192_ostd,
 };
 
+static const u8 mtk_smi_larb_mt6983_ostd[MTK_LARB_NR_MAX][SMI_LARB_PORT_NR_MAX] = {
+	[4] = {0x40, 0x28, 0x11, 1, 1, 1, 1, 2, 2, 5, 1},
+	[5] = {1, 1, 5, 1, 1, 2, 0x17, 0xc, 0x24},
+	[13] = {2, 2, 10, 10, 10, 10, 1, 1, 2, 2, 2, 2, 10, 10,
+		2, 2, 2, 2, 2, 2, 2, 2, 1, 1},
+};
+
+static const struct mtk_smi_larb_gen mtk_smi_larb_mt6983 = {
+	.config_port = mtk_smi_larb_config_port_gen2_general,
+	.flags_general = MTK_SMI_FLAG_SW_FLAG,
+	.ostd = mtk_smi_larb_mt6983_ostd,
+};
+
 static const struct mtk_smi_larb_gen mtk_smi_larb_mt8195 = {
 	.config_port                = mtk_smi_larb_config_port_gen2_general,
 	.flags_general	            = MTK_SMI_FLAG_THRT_UPDATE | MTK_SMI_FLAG_SW_FLAG |
@@ -617,6 +630,7 @@ static const struct of_device_id mtk_smi_larb_of_ids[] = {
 	{.compatible = "mediatek,mt6779-smi-larb", .data = &mtk_smi_larb_mt6779},
 	{.compatible = "mediatek,mt6795-smi-larb", .data = &mtk_smi_larb_mt8173},
 	{.compatible = "mediatek,mt6893-smi-larb", .data = &mtk_smi_larb_mt6893},
+	{.compatible = "mediatek,mt6983-smi-larb", .data = &mtk_smi_larb_mt6983},
 	{.compatible = "mediatek,mt8167-smi-larb", .data = &mtk_smi_larb_mt8167},
 	{.compatible = "mediatek,mt8173-smi-larb", .data = &mtk_smi_larb_mt8173},
 	{.compatible = "mediatek,mt8183-smi-larb", .data = &mtk_smi_larb_mt8183},
@@ -967,6 +981,18 @@ static const struct mtk_smi_common_plat mtk_smi_common_mt6893 = {
 		    F_MMU1_LARB(5) | F_MMU1_LARB(7),
 };
 
+static const struct mtk_smi_common_plat mtk_smi_common_mt6983_disp = {
+	.type	  = MTK_SMI_GEN2,
+	.bus_sel  = F_MMU1_LARB(1) | F_MMU1_LARB(2) | F_MMU1_LARB(3) | F_MMU1_LARB(5),
+	.init     = mtk_smi_common_mt8195_init,
+};
+
+static const struct mtk_smi_common_plat mtk_smi_common_mt6983_mdp = {
+	.type	  = MTK_SMI_GEN2,
+	.bus_sel  = F_MMU1_LARB(0) | F_MMU1_LARB(1) | F_MMU1_LARB(5) | F_MMU1_LARB(7),
+	.init     = mtk_smi_common_mt8195_init,
+};
+
 static const struct mtk_smi_common_plat mtk_smi_common_mt8183 = {
 	.type     = MTK_SMI_GEN2,
 	.has_gals = true,
@@ -1047,6 +1073,10 @@ static const struct of_device_id mtk_smi_common_of_ids[] = {
 	{.compatible = "mediatek,mt6795-smi-common", .data = &mtk_smi_common_mt6795},
 	{.compatible = "mediatek,mt6797-smi-common", .data = &mtk_smi_common_mt6797},
 	{.compatible = "mediatek,mt6893-smi-common", .data = &mtk_smi_common_mt6893},
+	{.compatible = "mediatek,mt6983-smi-common", .data = &mtk_smi_common_gen2},
+	{.compatible = "mediatek,mt6983-smi-common-disp", .data = &mtk_smi_common_mt6983_disp},
+	{.compatible = "mediatek,mt6983-smi-common-mdp", .data = &mtk_smi_common_mt6983_mdp},
+	{.compatible = "mediatek,mt6983-smi-sub-common", .data = &mtk_smi_sub_common_mt8195},
 	{.compatible = "mediatek,mt8167-smi-common", .data = &mtk_smi_common_gen2},
 	{.compatible = "mediatek,mt8173-smi-common", .data = &mtk_smi_common_gen2},
 	{.compatible = "mediatek,mt8183-smi-common", .data = &mtk_smi_common_mt8183},

-- 
2.56.1


