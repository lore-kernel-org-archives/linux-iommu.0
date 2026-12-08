Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724081;
	b=i9Em0MmNYaz+uLh8D3TNBDQ2Z4B4/touhHrPk+cxmNSD1oWZryg586CsLqrAO69Lbx64
	 VHzYmSAS2Jt8BEBWuIfGSju7crEBB6UlFwsozxi8Dm3/KfJlAZZ+NZphN1DOfiOE2lS0D
	 qUYGcEdmZhOmpjlwhN93kxRaPM5e7eMBkQVNdEh4R1B51urZfXDwoBI2c3geimFuENv4i
	 CdAjrnRTcBK9z+IciVeM6HmbeMxlRJKSMdDg1GBJgosNXGkJc+JzIS6BEbqyuZaaaI4yr
	 o83QZLD6HYgiLKVrsIZ1mwIkuPm1IplZayxE1gxnHE4xoVZ91OEzDy67Wa3dtIf2x0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724081;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pGHjZZb01s//+FHZsg85wITdJCCurRihxWUJSHBj4ag=;
	b=4JNC1r3QNid4XvndglrVYhZsxHp8N2SJUtMlYdDYNs0i1IMW1YxKqbpCS3iIieU5pymV
	 LMcca9U48WTvvCnf6CQiGdeofw0MYWvPjk2GETACNdKpbG6RbK/pbKlQXstprRCMIRwNi
	 /QGdmY6MskfNtT1H5ZRZnyjpzdZtWJ9qBm1f3LO6eW376rtSk/GMW1lRdQ8b3GDh56yBb
	 EnUrxfrMpwF4Vhfc1ccfJ+rn1e9rto8sKhWfOeVpMDyWfJKfCXjZNnt4yb36WuRHEiEGw
	 b31nXH7GyFfL2yOlSUq2hsKApgu9NtBh9KHhB3qqtSCTPpKBw2a4EyhrKNeVVgKxoWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=EHU6GXyH;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4C9606A31D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 10:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A4C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=EHU6GXyH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796724185;
	bh=pGHjZZb01s//+FHZsg85wITdJCCurRihxWUJSHBj4ag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=EHU6GXyHAHs44c36121QR8I7JQ3aMV+RkGnxeFkUkidKE/bZcsErA9tANZVP4Kyaz
	 XR3gwyy4vvRVRX97sf8qFCHlELzLKZ4laq1lcEnA8CfsL5T1eUWY7qtFUgvVpYjNIe
	 SBcD3TODQcnvY5HZiRuLPl0w9KD+h7OWod+X9GlAtBODnzPtHkk4ELO5cv3dRSyIwE
	 mJO/yYaGkPBt9R+GSD0P7pM7MBx1ZYWWmpIPEcB5PgpMoeD/8IrWgoIFPpYS7/ZY1/
	 JwjOprSuYoodddgByy9Hqt2AecBDQwLOuvNwQNH5C2blnbTqWxzykiIiCyPPRBL6/K
	 Yb8oye0jZjtkg==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	will@kernel.org,
	robin.murphy@arm.com,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	gary.yang@cixtech.com,
	fugang.duan@cixtech.com,
	daniel.almeida@collabora.com,
	aliceryhl@google.com,
	p.zabel@pengutronix.de,
	daniel@fooishbar.org
Cc: akash.goel@arm.com,
	karunika.choo@arm.com,
	lukas.zapolskas@arm.com,
	chris.diamand@arm.com,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v4 6/6] arm64: dts: cix: Add GPU support for Sky1 Orion O6
Date: Tue,  8 Dec 2026 17:58:58 +0800
Message-ID: <20261208095858.1370000-4-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the Sky1 Mali GPU node with its registers, interrupts, clocks,
external reset and GPU power domain.

Keep the node disabled in the SoC file and enable it on Orion O6.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
---
 arch/arm64/boot/dts/cix/sky1-orion-o6.dts |  4 ++++
 arch/arm64/boot/dts/cix/sky1.dtsi         | 16 ++++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/cix/sky1-orion-o6.dts b/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
index e39c87774c12..853c9c6f202c 100644
--- a/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
+++ b/arch/arm64/boot/dts/cix/sky1-orion-o6.dts
@@ -52,6 +52,10 @@ &fch_gpio3 {
 	status = "okay";
 };
 
+&gpu {
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_hog>;
diff --git a/arch/arm64/boot/dts/cix/sky1.dtsi b/arch/arm64/boot/dts/cix/sky1.dtsi
index 0a820f45feb9..d5d347964ad7 100644
--- a/arch/arm64/boot/dts/cix/sky1.dtsi
+++ b/arch/arm64/boot/dts/cix/sky1.dtsi
@@ -762,6 +762,22 @@ ppi_partition1: interrupt-partition-1 {
 			};
 		};
 
+		gpu: gpu@15010000 {
+			compatible = "cix,sky1-mali", "arm,mali-valhall-csf";
+			reg = <0x0 0x15010000 0x0 0x480000>;
+			interrupts = <GIC_SPI 237 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 238 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 239 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "job", "mmu", "gpu";
+			clocks = <&scmi_clk CLK_TREE_GPU_CLK_CORE>,
+				 <&scmi_clk CLK_TREE_GPU_CLK_STACKS>;
+			clock-names = "core", "stacks";
+			resets = <&s5_syscon SKY1_GPU_RESET_N>;
+			power-domains = <&smc_devpd SKY1_PD_GPU>;
+
+			status = "disabled";
+		};
+
 		s5_syscon: syscon@16000000 {
 			compatible = "cix,sky1-s5-system-control", "syscon";
 			reg = <0x0 0x16000000 0x0 0x1000>;
-- 
2.53.0

