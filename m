Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374605;
	b=YKeEezODX+LRY+tT99LCXnqoNXytKqxP4A3R9TgiM0foJnJAhkRsJjKszT+3K6HZuXe/
	 HucMU/mf0wu4Ben4lj0GTMtSNoxXtqdtA0IV8SdUGOVYN7gt0fuQ+o8QeE47J6rBqcjC4
	 iy0actF7FViqfO6t2pv5l3FeX0QNHzYWxObL3ke0fpc4FBZ32TT6hFzQ2BmP+e6Cs2O3d
	 GQo8sznDpZTZmJVBKvrQZIUCo+K2bxb2nOUVp1hS822Xv29rn5QvAAeT0VY6mcSrcQQNN
	 PdxXYalgQstw/IhF7sGi7nq71i5+qs2Z/EYX5ffPj+vvhJCF2sGHLL25oY8V1LHDukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374605;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=mShqVHdTSMsLVNtJY2W5oLB0394uNhw+tHDmEnboXGM=;
	b=iZ27bg/6VKsmr39wHLQYyfKtxrIiA9pZ6nX3LUqa+TVcBeKkuC9t+YYR3xRroqGuzfr3
	 utbTF7wNPM49qC4+Y+HuheL0ImwrMIQjHW0xYRpukYTzzXC9mgspLL2ch+s+PCQuTpP19
	 7Kb5gYB+w2Ev56nVOEoa0xRksIp1i3YiS9Et4dZB+Jq4CJ4JiHOB1K30cYIYVHLIzqGMs
	 4MeJaOe02J66SDGnu8tDWVb8+DDyHdMeWoXi1JBtO3EMrK1R4HCnzLwUJYc+bf/gM7siS
	 SE61DYEOED+OVN+ubkYv/xr35hgURyO4s4MdW79SCwqcSrPw8dYcdTFajVLep1LOYKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=ZvgOyLZq;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C5F5606A31D
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 22:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C5F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=ZvgOyLZq
Received: from abreu (ip-095-090-245-083.vkd79.pools.vodafone-ip.de [95.90.245.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 580D74C5E4F28B;
	Tue, 15 Dec 2026 23:41:35 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Robin Murphy <robin.murphy@arm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ajay Kumar <ajaykumar.rs1989@gmail.com>,
	iommu@lists.linux.dev,
	linux-media@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [RFC PATCH 2/2] arm64: dts: exynos: exynos7885: Reserve the IOVAs outside the MFC window
Date: Tue, 15 Dec 2026 23:41:20 +0100
Message-ID: <0978c38ad7128b03fa05fc15c14882030dd211fa.1797372665.git.pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797370235.git.pmenzel@molgen.mpg.de>
References: <cover.1797370235.git.pmenzel@molgen.mpg.de>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797374496; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=mShqVHdTSMsLVNtJY2W5oLB0394uNhw+tHDmEnboXGM=; 
	b=ZvgOyLZqbewyjqsF2dc3yFVgKhvWBQgRzGh66kwgf0uiU+fEqHtBOtG3V5erNDLkqU24byvAQuFq
	fx3OS1hZcgsmP+7VcE+qAC6gmXLBr6O3YsVrFFIndAZZDIDmP71yU5KptTf23a/6WSzTjnL8ii5ZST
	u9DttNGcTmdQpGj47SaDL8JZkW8Zwg/CpBvKY98/35XN5b7AzbgdIB56G9iFdBB8U4zuiT+QhBagRp
	qgvKU39VaSQXuAEe1UeYfG6n6QeD+QsWV2w9pKdkB57GOncI+vIQ13kN+yBgF5cs8EWKZUV38PrcFy
	IvTatjfvXYFo0z9fWC/XPOpGuEWinFCg==

The MFC firmware rejects buffers below its own base address, and also
far above it. With the firmware block at 0x00800000 and a stream buffer
at 0xffe00000, parsing the HEVC header fails just like with a buffer
below the firmware (the first line is a debug print):

    s5p-mfc 12c30000.codec: TEST iova mode 1: 8 MiB firmware block at 0x0000000000800000
    s5p_mfc_set_dec_stream_buffer_v6:601: inst_no: 0, buf_addr: 0xffe00000,
    s5p_mfc_init_decode_v6:1784: BUFs: ffe00000 ffe00000 ffe00000
    s5p_mfc_irq:681: Int reason: 32 (err: 00000037)

The vendor kernel gives the MFC the IOVAs 0x10000000-0x7fffffff
(dma-window = <0x10000000 0x70000000>) and puts the firmware at the
bottom. Reserve the IOVAs outside this window for the MFC, so s5p-mfc
puts the firmware at 0x10000000 and every other buffer above it.

Tested on a Samsung Galaxy Tab A 10.1 (SM-T510, Exynos7885, MFC v11.2,
firmware 2019-02-08) with ffmpeg 9.1 (v4l2m2m): the firmware block is at
0x10000000, all buffers are below 0x80000000, and H.264, HEVC, VP8 and
VP9 decode bit-exact with the software decoders; encoding works.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Written with an LLM (Claude Code, claude-opus-5-5), see the cover
    letter.

 arch/arm64/boot/dts/exynos/exynos7885.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos7885.dtsi b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
index 7ac1c20361df7..1c64b95b018c8 100644
--- a/arch/arm64/boot/dts/exynos/exynos7885.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos7885.dtsi
@@ -171,6 +171,22 @@ oscclk: osc-clock {
 		};
 	};
 
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <1>;
+
+		/*
+		 * The MFC firmware rejects buffers below its own base and far
+		 * above it. Leave the MFC the IOVA window of the vendor kernel,
+		 * 0x10000000-0x7fffffff, with the firmware at its bottom.
+		 */
+		mfc_iova: mfc-iova {
+			iommu-addresses = <&mfc 0x0 0x10000000>,
+					  <&mfc 0x80000000 0x80000000>;
+		};
+	};
+
 	soc: soc@0 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -253,6 +269,7 @@ mfc: codec@12c30000 {
 			clocks = <&cmu_mfcmscl CLK_GOUT_MFCMSCL_MFC_CLK>;
 			clock-names = "mfc";
 			iommus = <&sysmmu_mfcmscl>;
+			memory-region = <&mfc_iova>;
 			power-domains = <&pd_mfcmscl>;
 		};
 
-- 
2.56.1

