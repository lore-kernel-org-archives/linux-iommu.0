Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150852;
	b=CijGA37Mwl86ui2RaS87SuXLLezHQsN1mQq9mP7gQ2NKiI1FT72a4EdKMhsUoph4I0K9
	 ON8lmj2O70+X3qtc/RTaMENTcnDQd1Y96iKcCtPnYVw37z6t+4JJ7AJM4ViHPqCDExQs/
	 czSGAiP+A/6LZ+SSwUBTgYp1se0zEDN5Ia7FALNgVcYuNxVT7B7y14STyUJuAnELTXFxa
	 lnig7iuzib1vgJVpS3t7h+/ZyxPBP2bJPbNZF6wumZsRrOOEsQi6Xv1tmCYQ1OkGAncjL
	 LgdcxLQMq+0lufkFDDXBq10CmMw2eYrJd1IynrTmUDyXB7fQbsCFsCIVKNuRlBfjd9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150852;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JhiPr3ZZLnnCwWImK/DhHIISOiQXYEsb+4zmAQV04MM=;
	b=TG0gDAqtaogO9++aEh5QA5DQIHBM2VGEGlFie+OztjuPT4Q+2UYcqXBJWnRTJ1Aczh4n
	 jhjJsZgA/LxXj5eyEKWiSNvL0Oe61CIFxHrnS1pO3LfccFSWi+xo9NmMliqLsWU6dBGXz
	 TRhv7P70WIOhQRO6VqGrKPIBajRfX5QPjKrgUUl8HPO9KqRJBhmGtH2UazCSOGqJU/IxK
	 ryzdmNgCyEypiY/WTEeg9ZPgZXocruhFcupCbT0r2V2Pdwy3yACQOoicXJzmxQtF+PkF3
	 0kxzky3ZG4YuztmklL8ufBEEMg/R/CqVCfdiKmVUYOFuOcH/OmW7+lj2APKcGDhoT1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O209TdEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CAD6075501;
	Sun, 13 Dec 2026 08:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O209TdEW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150852;
	b=vxme/suTDIrbtiTZQf0BEal6CnKsSGwANEWA1Eq4M3UVG1ohRYiJJIndGRMUfiOlpARa
	 RmabIVN0aJsljPvvP/EXfHtQ12xAYG+w6l+mYDRL3iu2NXT0XOvFmFUykrSHsX0gVBWy6
	 IBUxscjuVeNMj0BGWJa8knhonw6e3TLfOJe/4oCDyTy0utkseIh58WPeIpxOZl/xzTUjT
	 UKvXtAHP/IfnZIYbyaDamHWmMetxBs3QY1nrzOsKoWYDfqj2/yea7U34/5aXqB+NMwtpa
	 rRct+r3RVl7HuRETt7MmA/z8Oom3JrcQPBHvEuH+LW2rCgpGTWoPuMFGE7rWap2th0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JhiPr3ZZLnnCwWImK/DhHIISOiQXYEsb+4zmAQV04MM=;
	b=pUTxOQ6gKuccw/GTSS9PT1nbdHNznGJmL+JeQ1UM6Rr0oFCLDai93fVb3jaNR5dvA0rh
	 UkoQpol2fRQVIEEdvz5rnDwPXdRuYQkN++0+Udn0ASXt3wP75B/vGBOQl5dLTGsnVxDkR
	 fSVR8OlJ+Hku1rQtzIxCQ1aQf5PduO8leI/n6Ax8p53gcteX5vQZizOLgrpbDEgc6jH99
	 XGd6hGfgAG4LAaXcODEY6wuR2QUhDLY5s7FsWsT98wnAg6bbPbuUiZ19X4/nv0UpPnHis
	 0SZkm5M+CGFfmqi0+jIZSq9eM9Gu9HFIJw8ET2eEAxLZDB5M1fO3hADMSGPzPJuvLzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B7F21F01577;
	Sun, 13 Dec 2026 08:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150852;
	bh=JhiPr3ZZLnnCwWImK/DhHIISOiQXYEsb+4zmAQV04MM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O209TdEWZQCZ7vrUUvcyJ8oQCLqiG+pB8ufPru0z4PlVmvuaH6l6a92Exl+De4YZZ
	 RbvZ8ru3M28Q981z3CZvJyePL3mRwkDWh1a95HoeK6iKNHfnbPUJbdVDd1zRoff8L6
	 iECkVNNPWPqpejhSXYe4w3yqkiThHFXqWH4f8WmQIHnNpDozvtQyTQcdDycgaX8iv3
	 S2+l3laN8/yof1vIB4b1Xl1wgSQhyrjlOtAMbK9zZN+K7zQsJNu+MMChZwgF/+bVkM
	 QzRoDvp9VpXmXBmETkkmbfdNKyiAD5FcnaPVpW4OQ3KOx9IeZxHyyKnFTenYv0Bd3g
	 KYVtzgWlkesRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 137615332D;
	Sun, 13 Dec 2026 08:34:11 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:10 +0530
Subject: [PATCH 2/4] dt-bindings: iommu: mediatek: Add MT6983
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
Message-Id: <20261213-aries-iommu-v1-2-707362ad3b10@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150849; l=4187;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=rnoW3faqkuSA7m325vWnrex5u/6PgakdAWjKeMNFUII=;
 b=J4L7zRipcyqjV/zwWjpVXgCSXNr8/lX/qId2mHYdIvzKoZmJoTWas9kNslqcpP7KZtvrLtKl2
 JzfIdziD1MODS6BgsRDp5dh/GqKFhKf/KYqyxb5/rY8Pd2xAAr4tlyb
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) has two second generation multimedia IOMMUs:
one for the display and one for the MDP and video masters.

Some masters, the VCP video processor ports, are connected to the MDP
IOMMU without a LARB: add a mediatek,smi phandle for its SMI common,
whose power domain the IOMMU then keeps on for them.

Add the compatibles and the header with the MT6983 master port IDs.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/iommu/mediatek,iommu.yaml  | 24 +++++++++++++++++++++-
 .../memory/mediatek,mt6983-memory-port.h           | 12 +++++++++++
 2 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml b/Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml
index cbda221a4fc5..8f2fbc0520da 100644
--- a/Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml
@@ -75,6 +75,8 @@ properties:
           - mediatek,mt6779-m4u  # generation two
           - mediatek,mt6795-m4u  # generation two
           - mediatek,mt6893-iommu-mm         # generation two
+          - mediatek,mt6983-disp-iommu      # generation two
+          - mediatek,mt6983-mdp-iommu       # generation two
           - mediatek,mt8167-m4u  # generation two
           - mediatek,mt8173-m4u  # generation two
           - mediatek,mt8183-m4u  # generation two
@@ -117,6 +119,10 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: The phandle to the mediatek infracfg syscon
 
+  mediatek,smi:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: SMI common for MDP IOMMU masters connected without a larb.
+
   mediatek,larbs:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     minItems: 1
@@ -140,6 +146,7 @@ properties:
       dt-binding/memory/mt6779-larb-port.h for mt6779,
       dt-binding/memory/mt6795-larb-port.h for mt6795,
       dt-binding/memory/mediatek,mt6893-memory-port.h for mt6893,
+      dt-binding/memory/mediatek,mt6983-memory-port.h for mt6983,
       dt-binding/memory/mt8167-larb-port.h for mt8167,
       dt-binding/memory/mt8173-larb-port.h for mt8173,
       dt-binding/memory/mt8183-larb-port.h for mt8183,
@@ -180,6 +187,8 @@ allOf:
               - mediatek,mt2712-m4u
               - mediatek,mt6795-m4u
               - mediatek,mt6893-iommu-mm
+              - mediatek,mt6983-disp-iommu
+              - mediatek,mt6983-mdp-iommu
               - mediatek,mt8173-m4u
               - mediatek,mt8186-iommu-mm
               - mediatek,mt8188-iommu-vdo
@@ -223,12 +232,25 @@ allOf:
       required:
         - mediatek,infracfg
 
-  - if: # The IOMMUs don't have larbs.
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: mediatek,mt6983-mdp-iommu
+    then:
+      required:
+        - mediatek,smi
+    else:
+      properties:
+        mediatek,smi: false
+
+  - if: # The IOMMUs don't have larbs or support direct masters.
       not:
         properties:
           compatible:
             contains:
               enum:
+                - mediatek,mt6983-mdp-iommu
                 - mediatek,mt8188-iommu-infra
                 - mediatek,mt8189-iommu-apu
                 - mediatek,mt8189-iommu-infra
diff --git a/include/dt-bindings/memory/mediatek,mt6983-memory-port.h b/include/dt-bindings/memory/mediatek,mt6983-memory-port.h
new file mode 100644
index 000000000000..5d2684fa56c7
--- /dev/null
+++ b/include/dt-bindings/memory/mediatek,mt6983-memory-port.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_MEMORY_MEDIATEK_MT6983_MEMORY_PORT_H_
+#define _DT_BINDINGS_MEMORY_MEDIATEK_MT6983_MEMORY_PORT_H_
+
+#include <dt-bindings/memory/mtk-memory-port.h>
+
+#define M4U_PORT_L33_VIDEO_UP_512MB1	MTK_M4U_ID(33, 0)
+#define M4U_PORT_L33_VIDEO_UP_512MB2	MTK_M4U_ID(33, 1)
+#define M4U_PORT_L33_VIDEO_UP_256MB1	MTK_M4U_ID(33, 2)
+#define M4U_PORT_L33_VIDEO_UP_256MB2	MTK_M4U_ID(33, 3)
+
+#endif

-- 
2.56.1


