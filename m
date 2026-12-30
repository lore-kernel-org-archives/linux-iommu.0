Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605070;
	b=KEoaHexPvUatZMUhwGbJ+zUEYz/8SoMlm3d0ot/vjo7/OmC4L6ixiF5/Jw7NIVA7yTDJ
	 Nv5Gh+2k9WztN9+leetf9+sGEEhb0vAr+fkn5bX+g+u+GhmQ3D/iQv4Ouj/fSyVn9ohTw
	 XgzkPQ/tKDh0PYxrzda1EnBIWRlfAFRdsQ/vUtyt0ZK7zwuoEEG01e2Jp5ReYC5XLPqmx
	 1xI79V8+ABfORMyJzbHm7PHrio8Hc9UwjQ07c0FWKMdNEF2tiat5Sq8DhPwddBg3bE0fB
	 3N7p0vP3O0QpwVsnqgBtyS7XbaRIGttQvqn3Z4k8GIcUkJm81SDx77FZCGv2ji/cyPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605070;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=psUEezRQ1/f18hyleUsYShxW4EWgeoBbFhLjOCQDabg=;
	b=Wh9fGeJSvqPpCCJTR6EcigbcSs1AWy2M041zZ5u8WkzjtcNUyyBIjhUIYXJS5fy3niK3
	 Fc4ZeuJDEDA4ynmlukaEFGCK0OkSVShpZqcAD81FP3rH79evVingTnykf9azu4/Jcv17G
	 nh65jxuHGmgvlB/tmh17PaIypyxmXMATGYX7d2n2AepstBOKNmDP21jOkwy9Mh/KdUrgi
	 a3EBjvMGAu2Xh3dXZqYK6aFmL+4y5viqHfn6DXVGrF3MjVx1w5BFAJxwdynf4ekKcdU1r
	 +E3k8rSdgwVMPTYsLXCCVG5bhlgAh2950k/e4x8dYJrw3G1kRGUB64u8EWrYLv+kbQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=abYpzP71;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Px527S6J;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1867A606A335
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 04:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1867A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=abYpzP71;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Px527S6J
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 798E21D00158
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 23:31:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-11.internal (MEProxy); Tue, 29 Dec 2026 23:31:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1798605067; x=
	1798691467; bh=psUEezRQ1/f18hyleUsYShxW4EWgeoBbFhLjOCQDabg=; b=a
	bYpzP717hAvzHz7/lqa2dp5CIGRRieMLVU43LqVf7eGS5pVKmaOCVC/lffp6bES/
	Q6wQExL9MRZarPWhRrSZfdxYoR9ievBJXV1tiOAqGa7yi7wJzPYQJGjduwv5AZdP
	CfWfCle7kJkACjhvuwBOnF40aAykS6oANA9hzc20lvXqKrrd6M7kWlvtv9lzHbD9
	R8YiXGijopQTCCEECvzJtlAphERhDwm5VIbvSuoSEWzLrBmoOmhH29SNZkWz9A9W
	k29kN6VMnkq8w0A/56d54CEt/DDyCQlmBZnlAP0YLLF8wXb/RUMEHyzp059r+uKG
	9WJL6Csh4U60axVrD8QEw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798605067; x=1798691467; bh=p
	sUEezRQ1/f18hyleUsYShxW4EWgeoBbFhLjOCQDabg=; b=Px527S6JVujuzrlOn
	u3fOwKaJCl8ii7YjkHlcuoEtrNPon8DVbVENgzycXF2DKMkJSnEGSObP+gQ81y1i
	D+iWd3XJeS2cNE5lhlo1flhC+cv7VJG6Cmr09uNK+wfRoc90qTik2mNMsP/rTdqE
	8OVu5Cr5jpBxknalEVDnKzT1huj08H0DmOtFdH5FKYlfTzzO6BsBSYey7n9ynQI/
	noWTbTpqvalBg3Oh4iiR2e7IBVx+EUaB3jbtKBD4Meh0i0Wet7RjJlj9Sz2IemVS
	DyzA/SvQlih1hThtevzfOk7kXcQMi4wsFra3zw1VlYSd65EGTHVcH/mRtZbIPGjf
	8qhQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798605067; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:nI9UF4StX0pfL+EQmiI9MVfJF8sZXUNfCEcea5Qg3MYCJqe
	ZGfiUN7NqXKvscxZXa5sLWNHhpnttme8IndbdAiC96MLAhFx2oO14rCfTMxYzTV9
	d88z4f+DAqKEI7bDIru/A3/jnprRthoWgmYwFmSqbOMAMS996feSJohKTGW3r4Hp
	19OiMDrEwPAQE3d6HtYxSxAdaL1xw34cRMOONCI4MbBV4+T//WmWbAAQ1bw8Ecrq
	PJKsFp/bSlw1jFUmYc5qDpR3p+4pFSQaNFmBDxtIFo9KCQkmbM4NL+oME2/i0Gf0
	Ecv6v6TRkSrwmKrG/apyqDcblu9hwQB8nGYK1CA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CSunkEwEIe17sbgKmLBpif6IUH+0+F2T8/tp3RyavGI=:pboVbRT8zoqTTERdY74ZizN7iu1M1DXpNuN3Os6H2EE=;
X-ME-Sender: <xms:C4k0az-dnGpywArWO309wD3Zt180ww1xrIaNJPwBG6oaw5I6vc_R1A>
    <xme:C4k0a6Zmr9RqLZa3SQspdfdkm-1paZLbRF9mfPTRazspnrQdGB-miy0i3GV20wiBb
    7dKZf4WftfXvG7ZFJTdqsvTSHhvXted4MyCOyLoizj-YYfPBf1g0Gkr>
X-ME-Received: <xmr:C4k0a3qLr8bg0R288FBDs_wIAhkhuKZdhI92am-h30JI5etqZUCI7AGCZ5Mjplal-h6NuPLl9wSSmmKvJR_L84x8Pfs3oE6Id8eG8_ltSQ>
X-ME-Proxy-Cause: dmFkZTFfzxTLvyWk8itE7j6MFmtjysQAltcBCbS4C8O0I/oCnrqgZw0krlXTMvC2JT1xRX
    gkaFpk4HwvP4enGm03uJQ/h9cTHdBFaEl36/az1rItzzkZ6SQv+ijF4nNxgk//5mn7M4YH
    w50Hwb2UjEDTKP808gWuRLxp4v+ns32hS/vjjg9l9BhRbiQWbnMiGezDV+AuWXQi73H1bv
    GpO5jtYmFB2TjKbF6rx247mmCgSIZK8BDfXzI+5xHJIvHqVkC3OWY9BYU6ul3N6q1/YaFS
    ZdQp4jGCUEOU5rabFGKy7JfAxeebHM3Vsbw7t7Wgey/nCg5pLIvOWV7g6cf5c5zUqG2GOK
    zegR0jCPA9csiscrLllZHL0Dj2Vd16zSYBPL+s1Sw9ornLcVGtkpEF1dS+1JutjC3P+o9Y
    mtgJL2+En8vYWiJLD9xxXB/9w3ztZeoE80BbTvqBxrTbxRxFw9wV21FAb7Z26etoN2v8cc
    587f/jdpkmOVEeD+xZKvnKcV9pdCbjvhbNMwYdG6dW3rt/bktbALmIuyCpQTfwKT2Cishp
    P69Y0kh9fxY2UE3i5ddKCi0T98KJNI7xrQ5K5OT+dAnGNFj0lf7AIsu/x9Ufsp/acC2kcz
    uF70oMqF1WrNw2zMqKt61YbXEfZXkoftd+bSF9e9UDylhMhC07jhna/A46ww
X-ME-Proxy: <xmx:C4k0a6aark3ZhgO6M_-Umh6seOAFXD00ruggVQ2UZrGWtmoK7dviXA>
    <xmx:C4k0ay4c8MG-FC9vCtRM8MyPEvPixQdCBlk1uwffmfq3X2scaQ_bGg>
    <xmx:C4k0a9TqD40WbM2Yeo3NLGd_Q8rCOfUM3Ozih1WWGbrY3bis2p9Dig>
    <xmx:C4k0a6sz6EtOLjrIidgoIokqNpUov9cu8M6Q8ldjYQRj8k7DYRs6gQ>
    <xmx:C4k0a9clPPMa6OMY9fPRY3nFRChAICtV1R7-FVjpzkU5QAy6vud5DgC8>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 29 Dec 2026 23:31:03 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Heiko Stuebner <heiko@sntech.de>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Igor Velkov <iav@iav.lv>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Detlev Casanova <detlev.casanova@collabora.com>,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: rockchip: add the missing clock of the RK3576 vdec IOMMU
Date: Wed, 30 Dec 2026 17:30:30 +1300
Message-ID: <20261230043030.3150867-2-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230043030.3150867-1-gahing@gahingwoo.com>
References: <20261230043030.3150867-1-gahing@gahingwoo.com>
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

The IOMMU of the video decoder also needs ACLK_RKVDEC_ROOT_BAK. This went
unnoticed because the rkvdec driver keeps all of its clocks enabled from
probe. When it leaves them to runtime PM, the board hangs as soon as the
decoder is suspended after the first decode.

Fixes: da0de806d8b4 ("arm64: dts: rockchip: Add the vdpu383 Video Decoder on rk3576")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
Reported and discussed here:
https://lore.kernel.org/all/179606297701.348956.13811482124364500509.b4-ty@collabora.com/

"media: rkvdec: Do not keep the clocks enabled from probe" should not reach
a release or stable before this patch.

Tested on a TaishanPi 3M with 7.3.11 and that rkvdec patch, only the DTB
changed:
- without this patch: hang after the first decode, 2 of 2 boots
- with it: 60 of 60 decode and idle rounds passed

 arch/arm64/boot/dts/rockchip/rk3576.dtsi | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
index f8bc79ac47ac..9d762b299698 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
+++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi
@@ -1396,8 +1396,9 @@ vdec_mmu: iommu@27b00800 {
 			compatible = "rockchip,rk3576-iommu", "rockchip,rk3568-iommu";
 			reg = <0x0 0x27b00800 0x0 0x40>, <0x0 0x27b00900 0x0 0x40>;
 			interrupts = <GIC_SPI 309 IRQ_TYPE_LEVEL_HIGH>;
-			clocks = <&cru CLK_RKVDEC_CORE>, <&cru HCLK_RKVDEC>;
-			clock-names = "aclk", "iface";
+			clocks = <&cru CLK_RKVDEC_CORE>, <&cru HCLK_RKVDEC>,
+				 <&cru ACLK_RKVDEC_ROOT_BAK>;
+			clock-names = "aclk", "iface", "aclk_bak";
 			power-domains = <&power RK3576_PD_VDEC>;
 			rockchip,disable-mmu-reset;
 			#iommu-cells = <0>;
-- 
2.43.0

