Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536663;
	b=xvK2jMxWMSBxwKh34aNRjyyn1AWy+llle7rcNY8YAXVbRxhrZzmFWs+uxOwEPHEM3gSf
	 f8xN7exDhDEkVJShoj/Xzlnmbrs/OqbQTZwH07VEXyXD0pPAU0pF1XOQAoSLjd5SI8CAd
	 lkBmTMyU7zLAdlN7ccRehuuPoWrpIWoYOuW6oRtWUAfpcAnCxkrnge4dMAq/WmoAFIKDg
	 VpaRUQAy64/xX4Eta5YhOkXOmeAsn8pvWWhS8pMknDPmQH85PtbaDu40PhXDp/YqAwAmy
	 LiqBkaVQJ0YFf9HG5ibSLB7jVsXlpdQrcUI9c1dgTydzOsWARWl3Htk3DAxOJiXECSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536663;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rgGgiwSeYzHiuMXnDDPXJVBfF0vn/KJ0FFg8BqJUXBo=;
	b=WJxclGaELH9eBKvXU76bwEWljIi2oSO7AR0wk0yA79X322O3zuX71VMccPmXCBOkSQ4i
	 jvBxttnYYmL9PyM+sXl5/gQs+0XbHEd/bF0t7NWN3VmZghqoSITRLaGOAokuh1kaFNfR2
	 JTu9bn4BZTqnlkRvWNXX/GQDZclodux+A8jCzObaSv2uqiLkorNeD4S4E6wy4zgMpzMz5
	 BsHqfO3xnn0V6qBlQEoB6snW+0muyeGW6XIh9fwKw27ACdJH2tEaAmVsFrBEyPOVFeiC9
	 QQgxokJCceMRyboGFV561bXgUA4BqjjlbNQpLOXC2WZvaqeV3x5RHyoxfUdqIts3/9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3Xq6QyT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C0F60A5BC3;
	Sun,  6 Dec 2026 05:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3Xq6QyT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536663;
	b=xDZXkRatAdH/W5qt4tOyWeN7spyNRYpPB3dW7IOkzv6Q9u4F/EpbaXKrWQDRu+dquQ3T
	 PTVt09oGKEjR6P/hgnHd5hhNexbuU5OG0ACXVZIWCh0wFgq0en7+QbqO8e1uWyZNDLbp4
	 tWivkD0wjVsicc8NrdLYkXdNDkmRYdZdMM21WGB7pm9h7a4sYh8Y2vEjCG4Jr+cvUQ/hS
	 V/J9UpEzy7DR6ZhhnwEltSqL7u1vTxmX9/pfuBJrgH7nyM0Kl6CfKQV1wTlDet2B+V2xI
	 ySTjTw4EMJGhfJxiS+m/rcJfHBUUy/szwyNxZ3xNtIrYjTsh6byd2WY3c85QwVjvXeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536663;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rgGgiwSeYzHiuMXnDDPXJVBfF0vn/KJ0FFg8BqJUXBo=;
	b=h/PUYNeEBxoVLM2VoZ2/tIV+Te1OrJkqVjHq9GnyM9bH0hh1tL4EevZ8N8gwwrenKkjl
	 tqzlqxxHxgUEehux/wEZBXmykfM3AIh/hXfaNdprnf4uUSkJNZMMthkwZhKAulKXSVQia
	 iPgzXFjY1mVJ+fC9OzgppwBoM8SdTlePHT1EkkfX7iBDrdUOuXymNp+4X6RNcmbDVyw9w
	 5sjdEFo51MvUD7I5UkNQIeUvGsG5Y6gnTbzfMgRHO8SeOjSS/ytwzMVSdeUqMe4DNjPRz
	 85aTQsv2AJYd6iKgT3AqqzHVBfjVR8pwrYJ5z15JD8ThZeDZLpGCfHrNrbdjwGfs2eA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E9C81F00A18;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536663;
	bh=rgGgiwSeYzHiuMXnDDPXJVBfF0vn/KJ0FFg8BqJUXBo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l3Xq6QyT0sg5xAWeqbmDKD7KqCVUBOafCGA0Boah8o4Sfz4peFwmcByPCBETT2oQ2
	 Os42GTdpQ48bn5ddJ+8PGGw/ZvDGDQbroZbm84G2s7mLQeSGKVv5vHkvaaVZOAaVP+
	 rp/3i+E7VnJQgYEhGI5jyR1FYV5oOyi+iLj5cFdYO+CDzxqWvVXWffZtzfWtvn1dLl
	 oVUkSli1zESc3lGunGp2A8IeY55rNaUuawgGNr1bp30VlfIN4hdQjTeQg9HqWeYmhw
	 en9tPqXqztJ0RppF6kgeEMX6Eyy7AOavGc28KnV8BjRhdeVDRaVG85dDkw4czLs3F1
	 K/sGlEocOolqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9BC350647;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:51 +0000
Subject: [PATCH v4 16/18] dt-bindings: media: rockchip-vpu: Add reset-names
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
Message-Id: <20261206-hantro-robust-v4-16-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=915;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=4CcLsq1ziNHnpJiobBQhx+OlzcOJfOKtooMHRyEOrCI=;
 b=MCwxewgc8zyNaJmTBY8I4/PJCeIyN+a8Lg/+ZIDDA51U416jogdtLf1EJalPfdT62RcnB1/hG
 ctUQGQjb9mTAlzKOoWjIFZQYE9/laJ2B8+VxEyJCn/eECv+S4aZO+6o
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The AV1 decoder driver resets only the AXI and APB lines of the core,
not their bus interfaces. Name the lines so it can pick them.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 Documentation/devicetree/bindings/media/rockchip-vpu.yaml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/rockchip-vpu.yaml b/Documentation/devicetree/bindings/media/rockchip-vpu.yaml
index 8c2501634080..533ee3eb20d2 100644
--- a/Documentation/devicetree/bindings/media/rockchip-vpu.yaml
+++ b/Documentation/devicetree/bindings/media/rockchip-vpu.yaml
@@ -79,6 +79,13 @@ properties:
       - description: APB reset line
       - description: APB bus interface unit reset line
 
+  reset-names:
+    items:
+      - const: axi
+      - const: axi-biu
+      - const: apb
+      - const: apb-biu
+
 required:
   - compatible
   - reg

-- 
2.55.0


