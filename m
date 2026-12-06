Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536663;
	b=M5fpUvxUoJ5zd+sXYtCWmV9/IfiGLK4y9JCpIc7nTqafD8/EKQ/i40lsMaYquvLjpJ7O
	 DriebmOq46Vsz22LUsOQ2oxv94RxG5eK8BTMH+DoXxnO86v9qWEVky8Xu7vxrP8PnZLyf
	 bBIKGh5u/D/fgdBUa7JgZN8H0np0plKYLLNw9RxqwlAnRvtAFLpSLCw1ToHG2aLArCdRT
	 FGHnkh5KcDp7CTM0K/6o9TnHSQ/9hy6mz4kIXje7Z1MldbRwTK7HegTBgoftblkQl52qy
	 QE1v7yVuovXs0BQ8+YpXMTGHUH/6hajIrHRM6Hthb8b2q3Xj6c/28NA2l8G1v7d5h8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536663;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ftkGVaWmlEcBnSmz/bQQARpxpmtHnb04sqbnV5md88k=;
	b=pe2VQb3l0evIp/G6NNObIAYd4QMDOe9XwuZuYvH2GkQ40Oh96+GX2wWO4rLc1fDF2WxV
	 ZQ61lSwrvdToU7MCqvR9+3UqD9dWX99IZgBDbS3o1CR9T/YdB7gbCtmz5QUppTP10LpNJ
	 Ba6vJmmyGJ28/yVngW0/PQCVLpoMRwRpLL6qTu0gYJanFpqdQbAJ3CZajZPEVH2Dm0qwI
	 9cUicO8CVSbsSonPNoeE1zOaiBRPXA6Kv35u4pG4FVcA75fmr6/uVh/UskH+T7aJEWrqa
	 3eeTWn2lxgkOa1B6Cu0/6Mv2R1sxNjoTy7d9lHlz8V9I9fRKytdnnWaK8PAVb5biS3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeIYGsiv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE2F60A3827;
	Sun,  6 Dec 2026 05:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeIYGsiv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536662;
	b=HPFyEWDYPFpxscWt7seN8xXdOjmeL0706Yduw7rw6lI6E633BKWadBKONHTaWJbXYWUJ
	 qERVV9TG4OovFQNEMcHl0bj0xgtiJ/wQZWXkbD51QVlRBsH3JK0o5IhIoB2pgGSosj9kN
	 ODL7kn/Yy2cG+lTHfqsso3YsdEct0SqtWdlaxORjqPbqJYNO065yg7mJtLoOoDVBkxboX
	 an68oh78QWU+DSsCq6V8OnGoMch4oGqOvfY5urXq1CfsxGgR+PqBaTIkFU1B0T3YIHFQF
	 Ry4MvL6kY4JyVKdaYt6jQQP1rQ1fK2HCAoO0UydE7i9dc0j0lc+qzPsp7Cel5LVR0Qw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536662;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ftkGVaWmlEcBnSmz/bQQARpxpmtHnb04sqbnV5md88k=;
	b=oWE6TVRPi2fJt9CMIF7WmvMafWKtuIyrpEUCF2ALLoKBrm/Q31ZiU78knpwEzAc5vvpi
	 tjMnpnan0g3h+QdoHFIpbMn2/y2DN1MysF2P7YPNjfqD6fSHUlIKruatGw/DMw8yKu+Ga
	 ol/TUwqFPl7mznKZCw8mqcr+/UPBuqP46BeGE6sgWI6QTIfO4LdZ/3jIdYmga6VUEfvm2
	 2M1l5pklL0sz5ZoBai0TwK6y5+CXYmbVMaHUZXzCTCFLJtUdYfLczC6ymA/xwQjXlU8Fn
	 KnXlnCqhKE5LLh/5VQQ0H+kl/ej3tqbpzoyfIeBPYol8uEi2Gh00torjG9s+P4ksklA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E74F1F00A2C;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536662;
	bh=ftkGVaWmlEcBnSmz/bQQARpxpmtHnb04sqbnV5md88k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DeIYGsivbZ9EUkIZj/o2YO/41pXDWrztcj/dWNx5TY1xrj90rQrzzk5SG6PrAGnEB
	 rpcdzyG03X8IpI1u+R41bRxnms0AK+aWAYO+FyhB3iwdBJG1Mt8HVDEEyA7X7qugdf
	 8nSI52ajjTyCt+Y9bCsDc+djcUVAW7FyoXutQrlFnYS7wk+dxAReAIHeawaWGbheRB
	 KMYzobIgs5rXUtUxOjN02bUQ6taSC1xKQUFSFIUWrKYkgsjBgnJjELzE4rWuFyObzs
	 FmeVFes2VVn0eFsk9pUdq2nbcYnaKoWxgTlrkiPv2kVUQZkZjDHkb/0yTN2nYJrskr
	 7uMzhPKmh6EFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63FAC50640;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:49 +0000
Subject: [PATCH v4 14/18] arm64: dts: rockchip: Add the reset lines of the
 RK3588 AV1 IOMMU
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
Message-Id: <20261206-hantro-robust-v4-14-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=991;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=N909YZvJDjc6Eq9/44zn9avdFUylGlgxFkCrBk5+cUM=;
 b=l+oLvau/0fm1B8xLlfVSk86klqzhG7rJpk/xqjieiY6MZpbjhvB08d8+vayvYDDJsQQlSK1Gk
 DPNVrfcEH7PC/vT/ieDUzmpGZgF6K4+D1Ra0sT7ZyeKXnIf2HwK9RRF
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The AV1 IOMMU shares the four AV1 resets with the decoder. Describe
them, so that its driver deasserts them before using its registers.

This needs the decoder to get them as released controls ("media:
verisilicon: Acquire the reset lines only while using them").

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 arch/arm64/boot/dts/rockchip/rk3588-base.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
index 227465d446a2..96898fefe840 100644
--- a/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3588-base.dtsi
@@ -1491,6 +1491,8 @@ av1d_mmu: iommu@fdca0000 {
 		clock-names = "core", "iface";
 		#iommu-cells = <0>;
 		power-domains = <&power RK3588_PD_AV1>;
+		resets = <&cru SRST_A_AV1>, <&cru SRST_A_AV1_BIU>,
+			 <&cru SRST_P_AV1>, <&cru SRST_P_AV1_BIU>;
 	};
 
 	vicap: video-capture@fdce0000 {

-- 
2.55.0


