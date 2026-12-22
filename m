Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913085;
	b=tEHrZwoegFWTUMTTV2YcT+TUJmfQxgXfI2m6yiayAEucJ2p82kRdwmnOyPXfi80Wpq0/
	 v3SgQvagM5e54f5Icxz+DUl8rxOwr76qIqi2sCUoKMN+yAKN3Tu2QbtYMTiyM5BO5vPmm
	 g3OackKqdf7qWgMj9qfp/VZ8e5li4/7EVj5skUdLf2xst6KoXDfbfiX9/JmitUkY7VhQ/
	 NEpr4I9/AIVrzK2LxgyZs0l6Cb69KZeT74wM4gam02C6OUC+HNDP/SFSuZvSy+BTcCqsO
	 gBrjs8u8r0iOS/3RVNdsmFKucpzX5vdMCFh0wh9TJsUWTPR4gadWCthFG3PdjDLHtQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913085;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mRL85mc4ovpiAs56e/XPUorU0Ig5W0TjKVUnwuIcCJw=;
	b=B5JheY7OmFl9NKVn0NpCDwnVDuYTZGCYNiT4sUQqoyG1A9ah30ZzRC81qtSo9E70AoKm
	 v8MUE/8i5osycoT7eDdVQkYBmj8wiYVsNuvJTbiYUGhvrzbKmOJNDh+c1noai+QQN7h47
	 fv3TZJW9FyqJWI6AnBDtURqrqWv95XqKS/SmnlV6Mjd1W0sXx2tS2tOqu1LsZJ1KFvLtK
	 cbwEoxQvuqy1CX6fs3A0BC5y2Hl1IR2K+YbDqWzpt4su+50QDsbIxi9MZGnYciRmv5owD
	 7XJXiDekCEIRQnZ9xHTRR5VfBMi6KjetW9nTlZSimTu2h7w3pxqJqpBpUnusLTGioog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=Q9BlCe9n;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qeof859s;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED51A606A69B
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 04:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED51A606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=Q9BlCe9n;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qeof859s
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 21F16EC039A
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 23:18:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 23:18:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm3; t=1797913084; x=1797999484; bh=mRL85mc4ov
	piAs56e/XPUorU0Ig5W0TjKVUnwuIcCJw=; b=Q9BlCe9npOpHfdVrOkppQxJi6F
	YnyrabtplzSfTGEakj9QMvoSafsrXOmfhgxOCQtYJLcAqITaorKfXg/QOwcglgjU
	Y50mA9Whqw7p3qizra9mDn5prhjB61KpfUZIsmk02qSc8j8skJFB+WYD8A485pIs
	wLcX0hPbrW+ZieVmAIgSZm1VndfKQFQY4uybAH/zpgD2XAlOJKWmACZYmNYaxY0K
	bnVVuBd0z0LayY+0prwXQIVm/cQqTgGQvfVYOEAbZE0S3EuBw1z+NOhHoZMNZeGZ
	sZOH/47cRk9fRbalhnmoDRDOdRYZUuX38QTzc/5MCL9OKccDkOuiYdVjM4Dg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797913084; x=1797999484; bh=mRL85mc4ovpiAs56e/XPUorU0Ig5W0TjKVU
	nwuIcCJw=; b=Qeof859sXsF7lZ45NASgDBK2Aw3roY/9jLgyHFaG4QMk0Uaoop2
	hXDE+WneXFXm1JnIGmCbBHU8KE2hEJmwjzj0QFvzkpmC2SUjr7UBApEzbgYLHPuG
	fF63get49VTUYR6CD+4u42H0fYURUPyaM4+fsVgw5KhFBVtRzqbVglWgbzKg+lK5
	PSRnOx4ztFsrWUsy/UdFv1l41/MfK6s9yqtrTreeLj25Lw6CYnewOFer+qSXz5Ho
	7oDFeVfhcN7OkzcGHDjEJexJ03VKhoYWghrQkHoxC/hTKqDaacr0JvzL684Etq73
	wsXUpsVIU/veHCsc3B16Wa/8PzpzhEqu9Pg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797913084; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:lX7futR5Oww/PiLeFAjbrdPuHjCJ9LxT8SuiOt6kWIL975m
	JuTpHvK1BuAzXwcQKRwQzgSsRHeIggD2+HbDnkqekb0QCi1xxOmzE7LcH9MYeFP2
	e3fGptE/QVNYFs3X5AQemyGdO+i2/k0PYyL1FB2aQpvcN6vmm3I3CViNmjpta23V
	5/b7aKPOufgJyhxemdQ/svQOkn6dIgFP4TEzawGXns32EMvumeo5drSUe2bEqZPz
	p0kcoTgywIl+0f1yXPANDen4m0tx8RKDQdSqBo2BJ7wMX7gfb8ZuPkWfVfRcN6R8
	9u5Lhup/AihWwNaT/A0/XXl2dkJPbpHmuoVO+Jw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:nhm3b5wbItr9y/aALWpIEwxfsKWJZtl2y4yjJXaTPUU=:2db+Ma2jtiUrFA34GkYnWg0xKsmqgrtm97V4kn7KG9E=;
X-ME-Sender: <xms:-_kpa4KyZOXhQ5mguwH-NX8uR1lg14Q1vZw0Hi6KtGSIBGnRJmfLig>
    <xme:-_kpa9UUmaDMb71TK4nj0rDH9PhKFMIMJOO1rCkpWEQvJSplgIw_RziAyEz6RGEAq
    chBXvnjet-c7zd4Zo7pzsi8e7cXWmJ8-wvHdCj86unHFxAnOY4J5o1E>
X-ME-Received: <xmr:-_kpa8HEq_PV8e7JPpID58IcM4aodguaLligv0FMGEoR4pE_NTyXvXfeNqOyxWLuJo3b7QakYuZCPzX8Pp1UwqH85fdM1hR7udymy41L7A>
X-ME-Proxy-Cause: dmFkZTGLYLrQBEcRnL97q0J8DNyaDEsRX0EFgMWcCs7yCcjgTNzRBFjPQ5923wrk4hrhux
    LQ/trBoaJSr1i0LYzP9r8VlQfKswax0WynQvGJKNB3aKfv3lfLITXxA3/B6LT5H5Zq5zgH
    Oef/+ZVEhkF+vQWDL4q33DvMbq+z7SSA2rwY6xWLz3CGXsoaq0yMuiDqdU1RmmDlKGiWzr
    2fl/LmC8tLyMtmV+/flvkBJ9naGTCpA3EedOXrRh8iYpswg2LXPngbHjuL8MfkB/QLoayv
    i8xgSclIXAGkNU5/ETnPylRXMCmbEYnqEYLmXcYmqMaCyxiv5sZAoZ8fo+MmOHNePw4+j2
    vKD4Ur+hLf+liVF+p7enhZ7YvFiNbvOOtpDVLX91+PpADUHxTAKRtQiW8Wt2nmE1muBr0F
    5u6OjwB5v2bt9ULA7Yoyy/U9GNZwsGwx6oI+vx1pt3W1rUwOZnjkdEw/fPyFolPyDOseTM
    1vIHq4xtE2ozq2LbJosQ2lCZyq20CoExm55D7zEpvRf6NaRKx5xuKeWBcOrj8R/hrN9+6C
    1MEp/hp8s+3X7pPqgzTN5+z81GZrNm3OYjE4g3k7ll35B4lSDDAvY5O/FHMfHwrybmJk9D
    w/snJuLR5t+uCwTxKxO/dhfb+dLztTuOGdpWFtTepFJCABRpQ5ONIU+297BQ
X-ME-Proxy: <xmx:-_kpa05r8nCxW8mopYzFfW4j3YXozPH_ljTbdZuGff6Z51sAoESS0Q>
    <xmx:-_kpa6dXA1bzjyXr-v9SR_589ZRoebl0vsDovPvYnuEgmHyH9FzadQ>
    <xmx:-_kpawncAIG4rfOQNQZlYnRjY1kmlJ8lbQBN6AYzHdieIO4sTKBKAA>
    <xmx:-_kpa_9WFZy7UOPNh2x2vKaZuMt1ttBsHhTEmNQWnPfoCAAGYiGpvQ>
    <xmx:_Pkpa9gezGx7CMQDP2SUIqQtuBvTcBPWJjnQk2Hf3Le_0gI9lFzyd3m7>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 23:17:59 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: joro@8bytes.org,
	will@kernel.org,
	heiko@sntech.de
Cc: robin.murphy@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: iommu: rockchip: describe the RK3576 NPU MMU
Date: Tue, 22 Dec 2026 17:17:31 +1300
Message-ID: <20261222041731.2543354-1-gahing@gahingwoo.com>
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

The RK3576 NPU IOMMU is compatible with rk3568-iommu but needs four
clocks: aclk, iface and the two CBUF clocks. Without any one of them the
IOMMU reset fails and the NPU does not probe.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
This was patch 3/8 of v18 of the RK3576 NPU series. Heiko suggested
sending it on its own. It is unchanged since v18:
https://lore.kernel.org/all/f44a5cb03bf1ac543d35ff30a8411d1ee95525c3.1795478392.git.gahing@gahingwoo.com/

 .../bindings/iommu/rockchip,iommu.yaml        | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
index 6ce41d11ff5e..e40c9ac2b463 100644
--- a/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml
@@ -26,6 +26,7 @@ properties:
       - items:
           - enum:
               - rockchip,rk3576-iommu
+              - rockchip,rk3576-npu-iommu
               - rockchip,rk3588-iommu
           - const: rockchip,rk3568-iommu
 
@@ -42,14 +43,20 @@ properties:
     minItems: 1
 
   clocks:
+    minItems: 2
     items:
       - description: Core clock
       - description: Interface clock
+      - description: Convolution buffer core clock
+      - description: Convolution buffer interface clock
 
   clock-names:
+    minItems: 2
     items:
       - const: aclk
       - const: iface
+      - const: aclk_cbuf
+      - const: hclk_cbuf
 
   "#iommu-cells":
     const: 0
@@ -72,6 +79,25 @@ required:
   - clock-names
   - "#iommu-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3576-npu-iommu
+    then:
+      properties:
+        clocks:
+          minItems: 4
+        clock-names:
+          minItems: 4
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
 additionalProperties: false
 
 examples:

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

