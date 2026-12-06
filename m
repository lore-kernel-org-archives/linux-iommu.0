Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536661;
	b=x7NSPyishOev1L530Moa90U1HNkscIrkmM82oA49W/JXDO9FntSa+qpawiY0u3iRxG0y
	 /AX5VTvbWYvffmjLHsll92rMkMGkMfJSGNJfTgGXqh5rbyk6mr2ia8x1KeQDZGwOharJD
	 MPko4qnjLoWANJ7y9SBnnlbXwQFhj4VsSZQJtyIBoK/EonAaMbqcb4nZHLgyhWkG+8Q/o
	 Qo808eQBq+94LeEzfmcBadoTd2+lY/HTbjDM5QF6ci9SUosu7qOPdOtd+H69WabfaA1DA
	 m05n0ZTb1DJzCoMh1sGn1H3nqZPmay070/8PTVuauJ0K0nTVvpmZzKr72xvDgbPIqew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536661;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9SkduncoeqpAEz8kfYcbrpmJFOgT2h+Rxz5gBAwErF4=;
	b=3TvS7oTgPiwWcg7qp/jMv3bvgrjr2TUouSETXyMtgwXkT7kQ1/lPQHD2wIcjYU9gYDwE
	 ly9GrYSuUxF1bkRWAWrbUdDinsdQDBktAwVAMZd4vUd3Ayel8906Lr7cQ0JTb73Wi0pNC
	 37JYiV2nmaPvcOBe9pRccRYvYjP9f/aHkus/V0/dnSGuCvhp1s5qK/tP/C246O/CAwq9b
	 ifgDLhflAixbQJ2xZKdAthTzxdgTlz6WFaGHKFkUhRL48oTQIwrb2ehIt1bnoTNzSiEZr
	 Q6FnjiE2kOUD1WzwVz0whqxv7HEE5qDO75H/Meqzn55I8B6LkDd5kBegBs2XnRnIqCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3fDDq6y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D480260A261E;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J3fDDq6y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536661;
	b=mICAMk058rTylH7vgzQjKTOAA6GelIzN9uNovhhbHCeKmeJ4ja3I13XdImU/71P+biaX
	 odGq9y7uMgtqxwIU+pBvRTLOzpfSMq1mLlFTS4xoZWi8GwgdzY65LSeHWRT0VkgtA1vyr
	 RK+Z2Z79Vsce57gKTxKI8bDYmIjHbT1sbH6QAONThwalijFW0hAQz2AhmfV2QTyDgN+s4
	 C90QXXHmteKMfD6koceXA3Ez3pxv0YvZyxGDtlnNVoVlsckdJtHoLO4TAuPB4ek9JtiWZ
	 WkQtQ3ZFf89CJdCOOprqb3lBZgbH4fXfWi/l6au6hhf38dafy8ytRYFebAqeThmeSiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536661;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9SkduncoeqpAEz8kfYcbrpmJFOgT2h+Rxz5gBAwErF4=;
	b=P/i7B0xKopA939K/VwvZPpC+Z635h/5BO0czchY46g/L5Y+7kiUNS/iA3A/fSwkHCuej
	 pxejbTVanfxgzeQ4Y6OLV3/CMp6lof1pdkUGmBhaHnlZFroSqGwylw9zlwA3dSBRxCEEo
	 rdxRsrP2Pdz6SLV5l1E3KeUQd/Cb1X62JEh5jtZMqCVgAU72GadyZhGB9ZV7G/mxddeov
	 uDRWtHAK/H1DEU0hO7OGBvwMMgutHlYa6uAASoD/aBJZZCJ6lVGR83HqS3Xi/bxo2CJlJ
	 SppeaLFjlwlK37mJhjYFVDyv3CEerajP7cnyC8zgriYtbqB8CV0rLP8b12Rr3TvngfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77C7B1F00A10;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536661;
	bh=9SkduncoeqpAEz8kfYcbrpmJFOgT2h+Rxz5gBAwErF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J3fDDq6yhRmsJkBN1TiCB32Yp35zh/TgjHaB8XaiQsufIlTmYkzyJ02+v3jpgmSPN
	 eig7BfRrjwkFx1k7o4aROy3xGf0LSXn4T5qS5+njszMoYuFn6CapL8HmltwBXS4HaW
	 NDMuWh3rK+enKGUD6pDVixPPpppI3uDuUuz3CMUXt9hZ4hVaJy8MFjihgSf+4Cok0j
	 Z8fwhtGqqdo1U9Z6lzGRd4K4DEBZuacQV1gwrTIiwoEyWU2auWmi3mtJzc0hWKB6hi
	 JG3Sv3Ukug8rg/cpW2NLVUjGpClFwcvx/8vJhjfxJmBcNarIqHNIPIovHtvqu4zPj7
	 BSexJzdQfiGbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D459550636;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:46 +0000
Subject: [PATCH v4 11/18] dt-bindings: iommu: verisilicon: Add the reset
 lines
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
Message-Id: <20261206-hantro-robust-v4-11-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=1692;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=DG8SZ7oaVVm+5XayMBy/fIndEBcLFrEjqT2nUQ3Y1UA=;
 b=KEo10tgg9wVKZ+UZpxJ1stlWQxrwUh+dQmm1LzckUzoEWnrResLqHz4hIEW2GoPI3tq7gRgb0
 jsO/RWLlWnpAa7xp3ognbobywj8c2loFI4dT7JY1w8ML0B7+UUUjZKH
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The RK3588 AV1 IOMMU is part of the AV1 block and has no reset lines
of its own: the four AV1 resets also cover it. Its registers can't be
accessed while they are asserted. Describe them.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 Documentation/devicetree/bindings/iommu/verisilicon,iommu.yaml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/verisilicon,iommu.yaml b/Documentation/devicetree/bindings/iommu/verisilicon,iommu.yaml
index d3ce9e603b61..70df03102015 100644
--- a/Documentation/devicetree/bindings/iommu/verisilicon,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/verisilicon,iommu.yaml
@@ -41,6 +41,13 @@ properties:
   power-domains:
     maxItems: 1
 
+  resets:
+    items:
+      - description: AXI reset line
+      - description: AXI bus interface unit reset line
+      - description: APB reset line
+      - description: APB bus interface unit reset line
+
 required:
   - compatible
   - reg
@@ -55,6 +62,7 @@ examples:
   - |
     #include <dt-bindings/clock/rockchip,rk3588-cru.h>
     #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/reset/rockchip,rk3588-cru.h>
 
     bus {
       #address-cells = <2>;
@@ -67,5 +75,7 @@ examples:
         clocks = <&cru ACLK_AV1>, <&cru PCLK_AV1>;
         clock-names = "core", "iface";
         #iommu-cells = <0>;
+        resets = <&cru SRST_A_AV1>, <&cru SRST_A_AV1_BIU>,
+                 <&cru SRST_P_AV1>, <&cru SRST_P_AV1_BIU>;
       };
     };

-- 
2.55.0


