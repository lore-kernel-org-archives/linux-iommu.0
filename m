Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150852;
	b=Kuqfc2NX5h7JCtIYHovOUH/YHBzkrb/uMdqVjBcFHnUYjrpFWfLxHqu1UZPaFhT622j8
	 o6aOuTwZPrmH8oQazrFzihhwoFIueiOzS3TrO1HV9k2WLAnVgbj9Pu8Re2NGUXJPZ5QpU
	 su/a2aJJOo5FnUR8PNb1/Xn4vdzEo3YxZsYRjXcY8wwaBgbLp1TtA6CDDmHuBwNuPusnQ
	 1mOXQtPWOh0AELYHU4Ah309NjUN5/UWTy6GDLUblfIn7eChUpD2r2AWa1uZveAQ0KIY/P
	 3OBuX9Mo6kuky5EHpCfu9qYaizyHu/Xms7Ot2XJ158xeXMg7OT6+8cZPbCS8n+sGMCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150852;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ZZ53xmUA3CZxzkBi+QmvT2ahlTyur+4p07d5fFq7Hc=;
	b=Z9HZ+a38+BVfEADRNnsVZ9+u/TTk3Li4dIQdLHz5ChY10xAeMclIiDTWuj867MltJSPI
	 sAelR+xqreLwUhBggtvwQtwpBWr7zdc3pBnXtdtQmCABhZjzRyuAleezbRXf9+X92Ner7
	 /91xtLdU0LQYtinYHE/8Z7oJAOazMJTWyN0OQoGoqt4KhfqfLXgBNlr/xdGvzxi9Q0fiO
	 OtGCtG1UVaXvD5Uxx5Vt5mVAklc5UyHjB6VpRqNxJgdlTLka8ZxW9az1CL/3FQJepQI55
	 vkBylQutq46KYpzfNOSZ4UH8N9BM9wjA18jkcF1pN/eYR28LzY3DMs6d0bu3bId+Xpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZVtrDwx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C9160A263F;
	Sun, 13 Dec 2026 08:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZVtrDwx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150852;
	b=EgesWIDm2MMPIZRF9KBT9eDQI15sG0Tya8UhW5Qqyzpbuv1yIRun4u0Xq5TWdo2rENiI
	 34Zqg1G8eu3tirTKljzT4v7OrEo5dXVRYFZ/lv/LegvqaBoLm4nWv4OImbfux9qo4bvpe
	 CKYGGR95Bf237aZzkG4wMIehzbgnIuV4Pj3vIU56PK+E7liMkC4jKbaJ8Ml0GevqRYl7S
	 TkBPlPYvwYpJpCvE1QOftWxzzSwSky9c0DLHfq+J5QqfykgxEp5804Dt9WnZYnRzRfkTv
	 uh/8huAWF7xdzyQFwJTHqQ3JBW/Wjh8KeiLEM/UENqXseEoKTLEFDMVCWmE8ep9a0GQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ZZ53xmUA3CZxzkBi+QmvT2ahlTyur+4p07d5fFq7Hc=;
	b=XhqqvNDBAaWBvdsC9Ahx3WaqY7FDJaeq+2NXWYMGFmpN+rSeZXLdNFnaUedDP5Ope7Ns
	 NU0pRTMsOyshVj4GzBEG+m5l7g79ANnRr+vmlnZZVQFz7ON0TPVqTp5wDf+NJE0UrMXEY
	 Kw0vLQkp/jCu6n4RwSnaacY9iE6aCzN795v+uVS4NvaAtvIkU83MHon1tCumHTbcqU/mw
	 162VY+Nw3KfpoUoySeDrz1FYz+j58/F6sgjMh55xQeS/RM4tniekoLeXkRwMcc/9+WLcq
	 t03IxzWQWd3Hoioql9oGgXcneJknQeImimrrNRsp0DPTzVVSjDq821ubx+x/9s3KxzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E63D1F01565;
	Sun, 13 Dec 2026 08:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150852;
	bh=1ZZ53xmUA3CZxzkBi+QmvT2ahlTyur+4p07d5fFq7Hc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SZVtrDwxTxTcFnDJ/YQGx89Agssm5BYdxjV5i6J7LJvD6RQ6XlcU6X9MnTRKzw5U/
	 FVA9+RKioJge3LqXnTG0MIyF0Pbk9+EzAdFXyagIoHQFdQf23VkwEwDJcmEPfZ3IgP
	 C6LmED9um9hqU4qUby+UD6vDOnsGznAQAtdAsyeytWvYBLxQRDddP6hrMvTycDWL0a
	 suVS61C8Hg00q0uJPEbWVyNC8OzPEwji0mBgwC2TdrdxA4/I8kWDkBtaRTrkd5BL63
	 yvf2zTAdPcnSfZz9KFYpPSraa0h1UZ0+7FJoJV8d7fkUqAfA6Yg6rAZm9FeBBoNX7D
	 vUNRbFEeBUiEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CE74E53331;
	Sun, 13 Dec 2026 08:34:10 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:09 +0530
Subject: [PATCH 1/4] dt-bindings: memory: mediatek: smi: Add MT6983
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
Message-Id: <20261213-aries-iommu-v1-1-707362ad3b10@yahoo.com>
References: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
In-Reply-To: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150849; l=4302;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=nEGpPyWDNZFfhyPqCgzXm7UwTk3aFh1Sp1Xvra3/g+4=;
 b=XXhuWeiyv9BhsPTR1EhpPyp7d6f7tzApTAE/+lcM0zI7InLXhaH73e8wW+N4mZR0cOME4V1pk
 HqBA/YA1V/TDqLHanQAVqjfTmD9IdTanUTU7ATPFaXfp4pcmUsJmczq
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the SMI local arbiters (LARBs) and common blocks of the MT6983
(Dimensity 9000).

The MT6983 has a main SMI common, the display and MDP ones, which select
the IOMMU each LARB uses, and sub-commons like the MT8195 ones but
without their clocks. The SMI commons are in always-on power domains,
so they don't need one.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../memory-controllers/mediatek,smi-common.yaml    | 39 +++++++++++++++++++---
 .../memory-controllers/mediatek,smi-larb.yaml      |  1 +
 2 files changed, 36 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
index a2544f5685fa..8d4b6fbb4d91 100644
--- a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
+++ b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
@@ -51,6 +51,10 @@ properties:
           - mediatek,mt6795-smi-common
           - mediatek,mt6797-smi-common
           - mediatek,mt6893-smi-common
+          - mediatek,mt6983-smi-common
+          - mediatek,mt6983-smi-common-disp
+          - mediatek,mt6983-smi-common-mdp
+          - mediatek,mt6983-smi-sub-common
           - mediatek,mt8167-smi-common
           - mediatek,mt8173-smi-common
           - mediatek,mt8183-smi-common
@@ -101,11 +105,23 @@ properties:
 required:
   - compatible
   - reg
-  - power-domains
   - clocks
   - clock-names
 
 allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - mediatek,mt6983-smi-common
+                - mediatek,mt6983-smi-common-disp
+                - mediatek,mt6983-smi-common-mdp
+    then:
+      required:
+        - power-domains
+
   - if:  # only for gen1 HW
       properties:
         compatible:
@@ -128,12 +144,26 @@ allOf:
         compatible:
           contains:
             enum:
+              - mediatek,mt6983-smi-sub-common
               - mediatek,mt8188-smi-sub-common
               - mediatek,mt8189-smi-sub-common
               - mediatek,mt8195-smi-sub-common
     then:
       required:
         - mediatek,smi
+    else:
+      properties:
+        mediatek,smi: false
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - mediatek,mt8188-smi-sub-common
+              - mediatek,mt8189-smi-sub-common
+              - mediatek,mt8195-smi-sub-common
+    then:
       properties:
         clocks:
           minItems: 3
@@ -143,15 +173,13 @@ allOf:
             - const: apb
             - const: smi
             - const: gals0
-    else:
-      properties:
-        mediatek,smi: false
 
   - if:  # for gen2 HW that have gals
       properties:
         compatible:
           enum:
             - mediatek,mt6779-smi-common
+            - mediatek,mt6983-smi-sub-common
             - mediatek,mt8183-smi-common
             - mediatek,mt8186-smi-common
             - mediatek,mt8192-smi-common
@@ -178,6 +206,9 @@ allOf:
             - mediatek,mt2712-smi-common
             - mediatek,mt6795-smi-common
             - mediatek,mt6797-smi-common
+            - mediatek,mt6983-smi-common
+            - mediatek,mt6983-smi-common-disp
+            - mediatek,mt6983-smi-common-mdp
             - mediatek,mt8167-smi-common
             - mediatek,mt8173-smi-common
             - mediatek,mt8189-smi-common
diff --git a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
index fbccb1bea277..eb8b2d81e99d 100644
--- a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
+++ b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-larb.yaml
@@ -22,6 +22,7 @@ properties:
           - mediatek,mt6779-smi-larb
           - mediatek,mt6795-smi-larb
           - mediatek,mt6893-smi-larb
+          - mediatek,mt6983-smi-larb
           - mediatek,mt8167-smi-larb
           - mediatek,mt8173-smi-larb
           - mediatek,mt8183-smi-larb

-- 
2.56.1


