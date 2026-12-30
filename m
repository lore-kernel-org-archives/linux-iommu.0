Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798605061;
	b=THyXVYiJFQQDVQdYE/K3IuPJXojTbazjjPpWHgSK82vTAC1eI9J0SCgL2WjaBjno1TN7
	 6eREr02npqHK2qeWFnXIeZ/mF0CLr+OsSePcAc4qYh/XUDpq5x2zTdxeQkNnhdnQdBlTG
	 Bk2aE9OwTkgGleUTtI6ZJX0rebH3zxY0k7R3K+37aUtTyTGJEIfBNS8g9uUnGaYQKX2ZN
	 1hEwNPBAXh5G1gHGvnLo6JGG7ll6d4/eZugDBv6W4KrW/mKxTohPKbtG0wcPhcZCJYVdg
	 u9VXR61QtrhX3kHXq3DOyAB7bA2Gs9FlsdI+bMp3lcrKn5P2N5SXBGMYpCvMoKNlaog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798605061;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IniCCPFl3o6mO27pC0Cp48uDrk3TNN5Mo4o7RhoZSek=;
	b=PJ1wsoPyKQ/tmYCnEf8HUWzoMFPBAjKsWYQZt1qSJDm3TbgB3OvzT7CyQsEoaAYzX+WR
	 mnsZ42WoKFgw/xT0K1SHBXjhKSuHHC3173htSS1OmpUbzpr/Eoa5blAsduFFJjzOOZVb6
	 Idi8UYwZUFvCd7pwkqljgcyjDdeozA2pyPQUplBQZKoSRtgD+U7wJ3YaFcARYZUtq3IYB
	 3Yl5Xx72Ig0scWVJtCf29Ht9SvCTk/7RyTRk6cKLj/pfwfUvX5WpAvXQcciTgna2geYOm
	 5NihvGVcfBQpRwIJNI+PcTlmO/s9TaGSFWQSibHqpvOlu/FSNvdSA+6Jz2SG8qPSLbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=YXCkljAE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=USkt9Pk9;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790B2606A335
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 04:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790B2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=YXCkljAE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=USkt9Pk9
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C86277A0170
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 23:30:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 29 Dec 2026 23:30:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1798605058; x=1798691458; bh=IniCCPFl3o
	6mO27pC0Cp48uDrk3TNN5Mo4o7RhoZSek=; b=YXCkljAEu16dfp5kGR8q1bPgYx
	hFccJkJb/SxDp8+qEteSnLF7DgmVXc5p+S4sQ9M80wBG4swYjMcKYGjbfPrAEop6
	wdwmL545xFtLkli0nfljMOlgFH4hJmU70+FVLkwfA06r71MZJdcg2S2lkHqDNAoG
	ZEsfTikVF1y4qlFtLSnNZsHAGesyLzSOyCEXpQvJMoV2KOD7bfgr7dCyhGGW9SX7
	+G242pDXFWTHAyHo4VIPk7OGXiLaEXtk7ny7EuoXyHkgGxbVkjFQiPWhMPWf582N
	qmx/1nlEMN00iVrbLUkGiZ9hT4vvAXe5lWwbggo8KxPPTracyJ/B3r8i27AA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798605058; x=1798691458; bh=IniCCPFl3o6mO27pC0Cp48uDrk3TNN5Mo4o
	7RhoZSek=; b=USkt9Pk9nh9cMjsd4t8H4FQsCEuLfdUvep5onskRuqNfmstjlpN
	yHoIntN5Gm2dy0btGoIpXtTZglj2jSgnirT1FCqvZ/tl/KNvugzs3LzkW3IlLw2v
	842DIbG88Ws6+5dVfpOl4QPTOxdZDcndHTsGkID0+4flKBIP/fohDRYjroaHadw4
	H7CtOF55ct/YhiWclXH3WSZKDFUlzp4C/AMpbo2rUJclIa7kQ0qsXaeyX4vVadEA
	TaJFVMgH+QLupdg8TczIAUf3CIdt9m8jrwDkrIh1zokE/teHfkuu7uARejWnlBTY
	6QFPN1JgAYzzbAel6bwbFrgGW/bsqhIggQQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798605058; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:mhIPjIivMYk11FCoiC+4vSS8NpAgI/RwZeQxYmjJM9LLJI8
	7z1VbB5BPGu8zmHZ3id157qqv2xW2BIo5copx/d0La41U6y9zFYxfJSaKgkl2qu5
	6j2oZcsIKP+9vW9n4ZvMpo36T6jBHlUyx3IVYlm+xHWRRld4eBjXO4WzUy7HX3RP
	DIhx67jCsNMs1+37p57NphOtZMkok232WrNguWDh5k+/cWy09EL6ASuO1yKb//wP
	35b0fIi/3xepX17t9hxMl+PlpCPzaIeVwmP7Xau3PbjxpsY+XXDNKsVUbbB3HsL6
	salfU7XWmhNLDgyqsSOq4t+DoOj+hhoOJUvBecg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:q9+wycHyPPWPFvnVbLZ078TR8TL/BadoSi6AQv3Xcxw=:W60/GO3V67GmtKCccti+9PoXvPX8r8CjgEO7uph0tZM=;
X-ME-Sender: <xms:AYk0a5FXcf2u13WLn01X8VNHhFX-vBKYKu4Ng6DBd46d-9-Qb61M2A>
    <xme:AYk0a5BnQFgPmgszavvj0ki0tBXt_TKfrL1WXMEO2GmwAlILRLYKvHNbhBTkCBixa
    Dw3wnoX6J4YShTT4H2HH32sK7B0WfuLegYnD9Ut2utEEApdLJeVZp5S>
X-ME-Received: <xmr:AYk0axwr99V4X1pHtCmOV_AUgw_B2AdZrapJ-jXDZ8sBo3DCdMcHneQwx-P9i58p0jKl9LKS_oUa0fAlXB4LQxMkLSogFCib0M9d1BEiZA>
X-ME-Proxy-Cause: dmFkZTFsRD+6l39p1iHrc4mY77+Kay4yHfU1pnpkSIYjFay3qJt1ONiH6nGdn2FlHbTDWj
    kNPBrTVg2vOdlXvoetH56a8LWjdvtIjtQObXcH4Jk8HBnrc0eDpTz1Ki2EP+50mW2j4HwJ
    4OPrWQxlNL36NXdQk8GitqysvJrfkAPFNOsqY0VSR6AeIYk+MDNqksyRmSJitMSYiVXB1j
    6JJuU7fMpTPBcGMbLB/VNDJZpyzkp20AFZVE/lS40lauQb/BglUFryznmmwddUMke3clnK
    ljzhr0NUFexeaHnooAwQc1+TPVbWlp7IGxXZzdrOg4oYDFQ/T/pp7uTHsDxt4tguuU1jRm
    bWDdv1VXQFKM3kRlpmej0qmvjDjWu7MdjpA2fsz9mmD6ebzGaor3xQRoYGnG6Zm6h9PemM
    xE7SDSrePOndw5i0IRszjOK+1Q27DIOedSV3hdmE3vJKOzTXFdKmOxOXJRidGbXvIJCphI
    VHmMvtHi1JUtChfabrvCNkBqtwIQ2Rm4XTH9LPzY0Hrz9CTLElCTPdIMfryRY6l4XNw8MH
    pUeSiaU9hB+js6wtbQbwRRGrWFaHSSC+IexAHIjl5Mdt6OAcX94BLAtiq14HUpBxPYRBXz
    gs30JRRaG5NxHzy34G8ifMpcytBwsZ2csd8BMLmLv2yZ7iTVALq5k8LTvMjQ
X-ME-Proxy: <xmx:AYk0a6Ae8c2ubTeiVnuLWMju7-8-exHo3bi73suScCGoy7vvVO1zlA>
    <xmx:AYk0a6DpTJce_CpNNSThu0Wm9JYT1kqYMPIuPbo_2NtYEiP0_P3__A>
    <xmx:AYk0a17QPweJdAkuclTnSGvL5_N_jzJ6-YCQ85AcjV-eFW23Ake5Ug>
    <xmx:AYk0a23rvqGh9xoPUTs91kRKCK7YtVTQidYbnbUch3dw3d82xEyCXA>
    <xmx:Aok0a9xUlvHJMKkC7JL81sfjmPM5Q9mMXuScdhhvLHMh4Mic7cV8obJ->
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 29 Dec 2026 23:30:53 -0500 (EST)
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
Subject: [PATCH 1/2] dt-bindings: iommu: rockchip: allow a third clock on the RK3576
Date: Wed, 30 Dec 2026 17:30:29 +1300
Message-ID: <20261230043030.3150867-1-gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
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

The IOMMU of the RK3576 video decoder needs a second bus clock,
ACLK_RKVDEC_ROOT_BAK. The other IOMMUs with this compatible have two
clocks, so make the third one optional.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
---
The binding patch for the RK3576 NPU MMU, reviewed but not applied yet,
touches the same lines:
https://lore.kernel.org/all/20261222041731.2543354-1-gahing@gahingwoo.com/
I will rebase whichever of the two is applied later.

 .../bindings/iommu/rockchip,iommu.yaml         | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11ff5e..c8848650c5b0 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -42,14 +42,18 @@ properties:
     minItems: 1
 
   clocks:
+    minItems: 2
     items:
       - description: Core clock
       - description: Interface clock
+      - description: Second bus clock
 
   clock-names:
+    minItems: 2
     items:
       - const: aclk
       - const: iface
+      - const: aclk_bak
 
   "#iommu-cells":
     const: 0
@@ -72,6 +76,20 @@ required:
   - clock-names
   - "#iommu-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: rockchip,rk3576-iommu
+    then:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.43.0

