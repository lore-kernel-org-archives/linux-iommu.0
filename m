Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933675;
	b=XjjHIWRGxJLiDY/xRRpZc96bR/t4hwf2fLuiFPM7YJ672z/jrKATFCUOZObQEg7hFuHO
	 ZIw+wCLsSbQ7pzwb4XOwl6dYoxVtDJS6F9muszvRHN9cHOazpUGWr5Di9sZY/lRNWW8hI
	 ORx6CyHzQ/CHLQGZ5bNx7YaT+5+EVSQCQJfeGXFtfkLaxidLmH7TqObvulq14MAOLJMSv
	 ZKyGdb8zoo9rOMovWZgUCU4gMrzybq8jUMH8he/WQRbMqyQwlQZScmaDa6l1WfhJzRxdV
	 aRs4Sbja9+GEPyroGfim9PH2olOwVLna/e/W2/d/b3xhoFNVlc2p6RQx8I7nErcwQFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W32PO8+f+dsv0RsTIQW7G/Mmvg15nWEqVMyVAdwt01U=;
	b=KyvS2gNzQckFOlvrKIu9v4EoRebKfvIBAzqAt0yOc7lsBd1YKlPt3C0BJKw/+K27/Cvi
	 sfNnVRAKskkJlW51LOCk0v0mXi4q+Ma+s2GOeR+vgB9DoWCCWtxOoqtpsZkGVsczKNujg
	 eXChuQpHi9pKgpQ+JgI4MErf/09l9p//nXYGmHifMF0REVQ034ZWQllLD5rUKLBPhKm9/
	 QMTzZlipY85gwTq28EkjxOYSEg1wl8g1+AYSrqu2QMQUB3PppE5paO3gqvveFKIxhY9fp
	 engJFcZe9vUEd7gPzbuhCR9Ym6y1mSJ3GTBoT9pU6j1BIy5/nrYzhkl81aaEywUwUzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2xJrDLm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BD4606A31D;
	Thu, 10 Dec 2026 20:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2xJrDLm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796933674;
	b=c44vGYKaAtE2Lk8brVqX10bnTWsZhVdEF955FjAgWz+PRs7Zuh23Ct478GbV+XUSBu6f
	 i6Xyv6b1PLgZ7J3k8ptbkGMJ9eLI83jJRy7+YW0Pj1ZHF1EYbVSMfjATEXiVD0vbOmOgT
	 LuYXUF8Gla3cp1dpKgo0dfbUY3xGIU51eUVjBHjFYzC2U+hqHrGVuj6YHUQAJzqxke/EN
	 ARCZHNN+t5OW4SJNWNWnN1bOoo2YyyjoF4dBYyYYfZUap8qEhdf6iSNeM3vq+tloKrdr9
	 OnSNIK6XZ9DIKLmutLkI5KT4Ndo+PeSagSx07q33Gnuc0zK7Ao6oBsAYVT3lkdresJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796933674;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W32PO8+f+dsv0RsTIQW7G/Mmvg15nWEqVMyVAdwt01U=;
	b=Hh81LGs0dXVW4QtHKDnL7xTRCtQl+6vNSr3u77wWSIJTbkF5Y+h4jDhNaYpYKTyU3ADy
	 nr9Y8+/H3dxKCUQkWklJpDqrTeJ/dN57ySyetYVd7d2/+CR1VoRYnVE3CsdLChHsfRDvC
	 Bl1tYRzSEHBVh/+JdER9Hhf5IQZ0WjA8fac9tf7v+d6fXIdLaQvYJ/PQFQqwOLNsZfFlC
	 ZtFsHwEruLZGab+YmexrL+mr2TGV10MMSSG2LGgXGrKKujtf2+I6VJZGOTmpnBe/8iLf1
	 ozbTpd0GwEep0oyuC0hfkdjBOMB9gfL/czAi2J9P67a6BNCowWNYt9Uccq/JvypTxtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A15B1F0092B;
	Thu, 10 Dec 2026 20:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933674;
	bh=W32PO8+f+dsv0RsTIQW7G/Mmvg15nWEqVMyVAdwt01U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I2xJrDLmq8651c8GVOc2YQqAnzGzSZ1cwANLJS2H8zwr/bH0vgcln4dOZ0YmiH8QX
	 dfD/HrF/yRjwLHROR+tmNB5GIs9r0c5iyq4CuWXnqh49Nserc78Djd1vhH3FNfwTsA
	 Bb2f958Q5YsmKCmDJTKUlfGm21heT00+qQ0STUvvqrCsp7uiO/5znZiuMvdP5Cb3P8
	 verk/NgDrGLjbp9J6NziEldFo9h32T2VN/14vQgc4NJQIVxQTiQD1V2IHgiAVbO6E2
	 UDv8fQ9CmIgZKMevcTvVcYJA9GsBivW5R3BcIB5qGHJRLoq5InzGEq87Shq3JNsU1c
	 05ilqKbCfZfjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9978522B4;
	Thu, 10 Dec 2026 20:14:33 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 20:14:33 +0000
Subject: [PATCH v5 1/3] dt-bindings: iommu: arm,smmu-v3: Allow a clock and
 a reset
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
Message-Id: <20261210-smmu-v3-pcie-pd-v5-1-05caafd9401b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796933672; l=1125;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=uJ49UWLtyVJT6x+9R37WdRb0RXtzmryX5Zkcd/drbKo=;
 b=X7DAEwLrqnYg9eWHCdRRAnklrMiDtY6LILx7i3k+xsf6xdwA/JMTA19KOjrigGkmX+akFOX5S
 MFz+vWtg6ydCfTVoMRO6iWhiVaoGvl71objVem82WqLkBoqWU9DS23S
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The RK3588 PCIe MMU-600 has a clock (ACLK_MMU_PCIE) and a reset
(SRST_A_MMU_PCIE) in the CRU. When no PCIe controller holds the clock,
it is gated as unused and the SMMU stops responding. Allow one clock and
one reset.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu-v3.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu-v3.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu-v3.yaml
index 3c044e4f03d4..bc0deaeb060a 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu-v3.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu-v3.yaml
@@ -30,6 +30,14 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    maxItems: 1
+    description:
+      Clock of the SMMU's register and memory interfaces.
+
+  resets:
+    maxItems: 1
+
   interrupts:
     minItems: 1
     maxItems: 4

-- 
2.55.0


