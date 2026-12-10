Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933676;
	b=WuqWIW0B2vg/7fD74BAXuUtyDXlaCtkt9mDSlcknU6e24qDJViBpk11SNPimNcDKgA+r
	 LM+st7tGFGRfQL8QVurcwRQw1XIOgpLqd31+BDpbU7iusu7dIt4ywuQ4RTAylzDG8ZlU5
	 tXnIhwoRSgob40qHdy3+jrRerhc8mrzLJTG1MEYko0meZV2pdeqtIAKKjUtZdEeULyzIm
	 4bQ2nEfqbGvp9WFwwD0QpGnQwG5FKxZTjGUwJmuK9ewkQwLMEa+/x6E9ufRQagQn/5018
	 tirXC5x8rJjpoReCH7qsAHKG1nH87WliaMB6xSrptqsh0tIqOmJ6eToe3bA3GMyH+1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933676;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ko8str36Y12VEA9xT5kCWL6hEqZTLIJjFfZDzsoUQ7s=;
	b=OcJd2Apm4QMoLQn6uQvAcPkAPzMi4+7MroQ1PAUyCuNd9DqQOg4NU3bSuizo2SWESysi
	 SUIdudgHAkM/uz5ECfb4N3NTESXtVKyZoNZfdXRUBuMzOOu0lD6YesomlAVVuNIssz/LN
	 Mtzf4M1huFTOAew9gd+gm4HMkEa1Hv4+3B7K6dREJ61XF9+6rPP4sItlskKrN52N3i4DS
	 Rmdizyvw8XuAnIo6Ey2iM3WFKhFH1TZNKpUeFAXseA809hYlJjUpPcGe+28U9au6EIqIJ
	 d5cnTmtnLYBAVH15kt/dJbfOVdw3aiI9flkfHgTCEkD6jYIG4AN7WozlXXzsuU3XBiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="azBX0Pb/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EAE606A682;
	Thu, 10 Dec 2026 20:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=azBX0Pb/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796933675;
	b=xb7XuA3LE6vYVMfhNjm/4fnobbQ0hf8tW0IlT37xe+F8Ymq1qxI+ofHIr3C8vQtkEnwW
	 nGoYQrvScFXrzaDIm0kELrl+tumDVBD7OxbzsSxkFZiTEpyukGU5kQGRESOaKYdFy3RcI
	 AE4rwUHYDPLLIEYK/kCsCdi/ncsd87NMp1JNk0d218U8rzo9sruRs6uBT54WsWu+zuazm
	 P/7urEFTRUDbzhu9FlQru0xy2pBzCQH+tu/qtqsAOCLkxfCLUDH176p4NREtYaEFvN2/h
	 t8axVn/u1lWqXbZJHspmZgy7YdsFPoL6GJbtflsfIeiT1S/1BCiPqr9KdRzZnRhouJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796933675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ko8str36Y12VEA9xT5kCWL6hEqZTLIJjFfZDzsoUQ7s=;
	b=e4vOyKwcEaN6s/0kSlyUIgEFUcBGQPo1R4L1i6mzRYqrOk4FwfJ5a1HS3F1P9c2UXsaf
	 TFHOdUehkh+PGuNNK0Br4ISlvEwUZjLgsDUcirSqRIe/h69u8jPLu3NFQh1sIXNnyob8u
	 9qmeBr4Gw2SkA713/bOHjcCCGuQOXECS5nk9xerx2A7jxOq09Bp2ajAcMW3ojKcPEMo5M
	 z0Ntlf74VOv3Q2HZskxmAZub0YXpVF/SzBne82nnRLSPcyn7XOAGVRpMRURhmXmd0pyIP
	 0tnAbqy+ktpMEb6gMoerP9F2uVRIw5lI311MGQIlDMZOqI19IbkSpTY36lRrbK2UZaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9538D1F00A06;
	Thu, 10 Dec 2026 20:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933675;
	bh=ko8str36Y12VEA9xT5kCWL6hEqZTLIJjFfZDzsoUQ7s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=azBX0Pb/prXDqNOYl1bP3cHtAeBY36+3F+iALzzlX+MAsV5WSZOPpauYXzNhW0Azx
	 aAtOtfG10R4wUDbqhEDtJUkz4hABHVS5VB8w7zth+Ds901DTxyix5efmCrX+hDLzpN
	 FjzKv3UGiyFYYjRLQahPmRBS0TBY24CS7vdHFW1aeWEKSRBW0a6J8FrA8uBBGUi6vr
	 UdVuU128/y8H4sQ8qdf+f+Vji7VbiK1aP0MaebT07t3TU/Catq3ssiKJEJkfHqtgZf
	 QnBCzdbj24+RHLrLDbuVe/xsWBogDbbR1LHcyV+xCZ6dtitTVcWDgO2BkDVhEjwKbH
	 CQ5dxZfYFhqoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2135A522C7;
	Thu, 10 Dec 2026 20:14:34 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 20:14:35 +0000
Subject: [PATCH v5 3/3] arm64: dts: rockchip: Add the clock and reset of
 the RK3588 PCIe SMMU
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
Message-Id: <20261210-smmu-v3-pcie-pd-v5-3-05caafd9401b@gmail.com>
References: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
In-Reply-To: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Niklas Cassel <cassel@kernel.org>
Cc: Pranjal Shrivastava <praan@google.com>, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>, 
 Finley Xiao <finley.xiao@rock-chips.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796933673; l=1037;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=t/g+pNBiRoD0rdFZrx0NxcKY5w4/gVZZrK4FzRkJKzY=;
 b=iVJ/Xb/o0IelT0ARALHXKgpmP56JecO6fUhWkZWdsUAn45G6ATsALsOyGzhdTdah2Rya5zrTU
 /01wKfJ65y0Azs0rS+GAt2RV7ihLa2DiKItL6GhtXQcXIZ74IJ6Esfi
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

With no PCIe controller enabled (e.g. Orange Pi 5, M.2 in SATA mode),
ACLK_MMU_PCIE is gated as unused and reboot hangs in SMMU shutdown.

Fixes: da92d3dfc871 ("arm64: dts: rockchip: enable the mmu600_pcie IOMMU on the rk3588 SoC")
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index aa69fd3793fd..45c1bb335447 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -559,6 +559,8 @@ mmu600_pcie: iommu@fc900000 {
 			     <GIC_SPI 374 IRQ_TYPE_EDGE_RISING 0>,
 			     <GIC_SPI 367 IRQ_TYPE_EDGE_RISING 0>;
 		interrupt-names = "eventq", "gerror", "priq", "cmdq-sync";
+		clocks = <&cru ACLK_MMU_PCIE>;
+		resets = <&cru SRST_A_MMU_PCIE>;
 		#iommu-cells = <1>;
 	};
 

-- 
2.55.0


