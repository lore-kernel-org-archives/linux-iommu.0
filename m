Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536659;
	b=hBWWWu1PFVaMTM/FcyPlCG8maEhu+GEXUl36YIcimikz2NZXFZn5N8eT2O29p4PGYDjs
	 gcmVa1ML6dAYQU7cVlsAatgGODq55s+OiZuWbz+mTQ/JbLzaw5qvxMfL2f1j4+1horujJ
	 8qNjR16IsG7BMbdf+ANX2knzciPkpdOw3CTLosw+nRdJ7aSUncOne4mem4vM9QE6D/qSH
	 SiXGXIJav7bNSdAwiw90xjZXt/fZq0cqwDuN92DlYXRXfNP1x1FlGQ+/gux1ADwD0lr85
	 wrDDWsbBKyWZ/RTa370VStw+QAd3cFTPU9q5nrrHf2beAFWEo6B2gGjYmth9iUDZPgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536659;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yz/8g0n4NRMp1v0RG/mbf9AW0/DPBjADn4ea0vIBins=;
	b=EfC8PGcQPhs3hT2LNIhQOHoanOV1i35CkFE74AXDLIcQcEwKSjrbyHbNc7TVPNlk4vKu
	 F1x0T+JYcMkyD59D+TfGlzjnlG4AReGN4oMzVdVimp+wY3odydFXWAKBRdsGJWNtRQ3/4
	 GgqA++JnBGWIDi4sPnq6wgrOj4Lk81a7q/uNzwcX3zMmTMPvh56On6T7IYKz7eLOri/1e
	 +GuWaXX2JMvbAM/MfW+is5okKtogySmJAkXxk7m4kdNUKceMIT7QabED8s/QsU5ep1UlS
	 Itficv+1qbQjouBGyNU7aay9luIqZBM8KWPiOr8B9AkWz86CO4pXKzViDFe98+rbliQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9BjamXb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5426D606A31F;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9BjamXb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536659;
	b=ir4/LAi1SFoCRHBo0J5aWI3S6b5jXlDLhp8RAX/EaM+3EvH7o/20meJ2Jtg33Cq+/8vx
	 vcZ2arW4vmY7vjEr75EJol5CYscASBlR6x7uZLPAFFatbuaegoEToCdguO2Lbwbcbpa3x
	 hasi0SQbgE+jVIigzF3er1oxBiMs4N+rDtxrhFWCDU+mC48VR/AdiBo2oJt9GV2B5mlVi
	 g+6i4WfgUb9nw6rn7pVGkY1yB0Y4Cf/WbRecWiwzPaDK9+E94LysSfPnfuJTLmfAUPliL
	 8kcQAKiATTGOhGJtNHXb9fQ1eFJc28f6CPRGUnlEPgzVR3GgjJFjp7KeLDW5QAvyRyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536659;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yz/8g0n4NRMp1v0RG/mbf9AW0/DPBjADn4ea0vIBins=;
	b=WzJvrMu6ATcSFZPEYEh4P944w7BGqz29svXdX0n+yv0hmLAEChvyPSauoVPaMUKh2cVA
	 yieFP7d7S+4bPWtadWoE9MpPg4+COt9KMHYHJXs3eA859PfJCzVv/xxBWevrqTLXT236H
	 JsLm849UcJSuZlhKuOF8pAfJeHPlZSZVpsIMDxX60U5PzplmF0PBcQ31us0LbzO4r2OSt
	 KSM58DQYeguDHxeE2eJ8hxHTUxSDHkbyP3+R477ZVjUAKybkPk6CFhLcFQ6x1n4QURS2s
	 JH8tyVuhdqs3QRgvylE31pmCgViQVIHwYtxAkN0JSxMvNPqqv9rmt/PmyWBQyNYUkpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 940691F0093B;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536659;
	bh=Yz/8g0n4NRMp1v0RG/mbf9AW0/DPBjADn4ea0vIBins=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z9BjamXbw8dEWpY7+3WSLYVxjGDBN7jKDLNr+kpzNQB8HuBTIGhBoHk0UQ77S59KA
	 SgWAK6NX8hqe7Y3PibOIynbcs9iW7ofx5c0Ni1QGtSzN4iwYDCU0mEpWJnUqZKFE9X
	 Vi1/vvaf+vLg0Ccw5bqgsoBFUMIlN7oSrKj5yzdQ2FqyLV4UyBR6TsXP57NCNI8EEh
	 Ht6DSautADgYmPYfu0675jH88cMjXkRRc2W3iyLiqsqU6k+a3t3HQqKrPxap3V9Nzt
	 ffcWZjpf+IkANr09VSpIW319aMjHsB0GfTxArwpvAbUK1WDlUgGIJVrlv5WUlziTyW
	 5bDdIf1EVllCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1CBAE505FD;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:36 +0000
Subject: [PATCH v4 01/18] dt-bindings: media: rockchip,rk3568-vepu: Add the
 reset lines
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
Message-Id: <20261206-hantro-robust-v4-1-b99d33a5ec6d@gmail.com>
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
 Arun Iyengar <aiyengar1990@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536656; l=1209;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=MRydKxLJI0KA7GKlYnR04VTSaxTd+BLkO918wvLJV3w=;
 b=j4phGawxT015eYdXa8Sd6oqpmrTFiy958VBCeMQNIT/uHHCJx0kwI9dNygG0XGh+tjinNxGHz
 7GulbD0HGwYCLai8LySwBiyc1JSqNmDnQGIpcthGacGO2cgr/gdnQtx
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The VEPU121 encoder cores of the RK3588 each have their own AXI and AHB
reset lines in the CRU (SRST_A_JPEG_ENCODERx and SRST_H_JPEG_ENCODERx).
They are needed to recover a core that is stuck on the bus, which its
registers can't stop.

Describe them as optional, so that existing device trees stay valid.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 .../devicetree/bindings/media/rockchip,rk3568-vepu.yaml        | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/rockchip,rk3568-vepu.yaml b/Documentation/devicetree/bindings/media/rockchip,rk3568-vepu.yaml
index d246f5d38427..e9fda4373f0f 100644
--- a/Documentation/devicetree/bindings/media/rockchip,rk3568-vepu.yaml
+++ b/Documentation/devicetree/bindings/media/rockchip,rk3568-vepu.yaml
@@ -32,6 +32,16 @@ properties:
       - const: aclk
       - const: hclk
 
+  resets:
+    items:
+      - description: AXI reset line
+      - description: AHB reset line
+
+  reset-names:
+    items:
+      - const: axi
+      - const: ahb
+
   power-domains:
     maxItems: 1
 

-- 
2.55.0


