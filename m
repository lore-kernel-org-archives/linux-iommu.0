Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536668;
	b=KvBs/tMhGGf7v3FkRMYDfr2A1PlO5y+wxPCFwC2/8soLfaBs01J7mo7QX/64k0adw8Ph
	 gUnOooFeqO6L363llJI1pGMXNH7KXh7yc5uWAED7Ih4h0mnOyK7DIiQaNf9y2EF2x6gbQ
	 bdyA0pkiGAmdwYkmfy/9FM9DJe6hrypQEeEriKXqg9CwvyeAwhG9E3K2DneCNOnCCmuZq
	 T0gL/ZfbVSK371lriyee6hzJriknyKF/NGRXWM+0n8EFKhtIaUe/vcYvZDzCxlJKknajn
	 iKIFIQTmKTDFr9HS9/VK5AN4wouLk5DzLm+um1kvQMXRXbE4KFlKWJTTUDn2O6RdhbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536668;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NWtQvYmCIIamze/DV3+UcAhq29ZIaYfGpkAtjJc8j4o=;
	b=0n9d724QHQ6y5bb0l1XLDWWTEm7MV7Xaz8F7j4NSIBgX2iQpVTfF+V1jgwwwxiWulGpL
	 7+sQd/7O8C4niG7UPEaew8sboboSbi8OUFIRmcTW0sPli15ZLPgpUwAm2tx+LHGYX97NE
	 juXJzNpx3IjKXMDN0miy9dYvMlJ49xWLtiBXFEJdWv7327ljB7DmkzGoO26n9qjK0eoLS
	 VUnRVrrG5WFisoEWlupPAYkec8CR2BbfydC0x6L1U/zQFsdmZqXXV+BeBjo86U0+8e0WJ
	 /X4RTe3jyGo5GqCFJce4GPAMRiWSl+fQWzHydTmCBhfteduD3nIK6smkw2+AwTm6b0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjxJ+oOL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FD5606C57F;
	Sun,  6 Dec 2026 05:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OjxJ+oOL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536668;
	b=kpG8QHgWWwHpAQnv6Y01CMxBR6U39lqbGfyhfMUYl3P2K85J8PnWcE8zWF/e9KzC5l9H
	 tjFU7Eza2h7BtVIHJ55JZBbaDo6nBZCwuvnyiQsfmhiOgk/GALCWHAUqTsliK7Xc4pQST
	 exIuG+Hs7lKLY4qpCOWkL7vR8XmbgE3jhtoD9ddacndvQFTyYMZj/0u/gaESJb7MTsllb
	 Se6TtvHtMWGAHKADzbdyF0b3QlpqBeWdk8Q9IuXXbJMD1xjhcbliWs+Z95QfsdLW4QHbT
	 KsPrRMW9uYcTxEThlcBXNW0hegJQmB0yScn0iqUoDsyT253l6GPgAGBpnTFJ4lwLz3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536668;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NWtQvYmCIIamze/DV3+UcAhq29ZIaYfGpkAtjJc8j4o=;
	b=xXJTHcGE7AvFuZItTaEd3ac5qUCRiC/we3T5azpb6TSb29XYcQ+7frcWoWLGRhD6yYsQ
	 f5zXr4/0BxIxroU/7+OplVWe53tbsmi51c+ItL0jLaAL8oG2L3L+EVGNgOu0LG9Xew/Hm
	 V3HPfhTpiJH68ZOfofkGgspK9mhBkHUP/hPt6t3APFpk5jKxsEC5sTI+iXhar4/CiKvaE
	 R62Mhz10WzL00wIwSoECh2MadahR55t+mRfltlqFITjPn6rbau7fxzDlnwrcPRgMcYqSr
	 rWZpsMbTRNf7u4jiCHl8OjCxaHGMjHYNu4p5BJ6WZ4yDPjZCPaecndjNhi1OLGYxn+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 974561F00A1F;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536668;
	bh=NWtQvYmCIIamze/DV3+UcAhq29ZIaYfGpkAtjJc8j4o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OjxJ+oOLltv13FBYMRRor45/KN3zqlOHKA0d5rhlNosU6vzyqj6nAf91WCKS7Sn0a
	 +wReqLDdbdOgWh8dqAk9i3MrhHfx1kvUkJlZNBouAjeWF13DnIwDm4YtWKxj4QC+gS
	 EY1HSdXjjRbiZSGERaLLBl02aAF+YxX2gEmad9gq0Ln1XYQfmrBTBOwsfJOQ7P7E/O
	 GyNL7jmAFacXraOqd7kvXoQMRnsNDEvY/SVAEiVBWSEqe4lCxYhKiZrMG9QJxatWmt
	 rrKNoAqzIhRQnRtaJIV0EhWUkAfbVsAkaJiQ+GwJpkYnk3g44fc5qbFN3NZ+rf58oz
	 LT6J33Mos1pbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1871B5064D;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:53 +0000
Subject: [PATCH v4 18/18] arm64: dts: rockchip: Name the RK3588 AV1 decoder
 resets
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
Message-Id: <20261206-hantro-robust-v4-18-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=1045;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=9vVnjrao67n98lLub3uC2hy2enb6HQIdVN6wImiJ2wg=;
 b=EcLbweh64ryloss/xc94oUfre7q8NjUrmYdG7s+84iO29S+DpazQbec26HfCWB/2RAxMj+H7N
 8YtKsecm/4mCcVIQ5tceGDc1KesUHtIACmMS5wKp27d9//rbYZqrd+s
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The AV1 decoder driver picks its core resets by name. Add the names and
list the resets in the binding order: AXI, AXI BIU, APB, APB BIU.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index 96898fefe840..ffaab952d0ee 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -1479,7 +1479,9 @@ av1d: video-codec@fdc70000 {
 		clocks = <&cru ACLK_AV1>, <&cru PCLK_AV1>;
 		clock-names = "aclk", "hclk";
 		power-domains = <&power RK3588_PD_AV1>;
-		resets = <&cru SRST_A_AV1>, <&cru SRST_P_AV1>, <&cru SRST_A_AV1_BIU>, <&cru SRST_P_AV1_BIU>;
+		resets = <&cru SRST_A_AV1>, <&cru SRST_A_AV1_BIU>,
+			 <&cru SRST_P_AV1>, <&cru SRST_P_AV1_BIU>;
+		reset-names = "axi", "axi-biu", "apb", "apb-biu";
 		iommus = <&av1d_mmu>;
 	};
 

-- 
2.55.0


