Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380094;
	b=cQOsfNTSkqpCfpL4CREESJYn3svPPN0sMhz7oNJ674lsWOlgxx7PzSVOzP/28FUnkNCK
	 q6ULGD/jZ06y5r58fL1FxEeoCoBhgZ+okOaY1PzZCwo7lex5TGRUzl8kJ183pqHE4gcX9
	 EpczLMaXnaVNYvmD4+tXgxaQbPY15wx7339z6J6hzXhLWBH1sYoGW5TSD4qGAx8DfbR3H
	 /mZLtDPUoCz8v85vIi1l8aD7U64vlOWfVZ1olG7xQ+iLkCoIQ+BGuP9XsBUfR3aamXT14
	 B/HikhkIKmkviLGiXMkhn1ZKeuYntHeDVh0Q9vcCYxSYpjTsk38Z1OgeDQ+WyMK9dDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
	b=O2oJEGVGf93x7T8gJbNXB+JM82UWBJ80+rht0Mf8Vn4tHnwIdNwrYg7l1jdWKABwxPFj
	 P+jfE3duMIAYvR5x1+PyrbmzhcHk2v02lXMcxA/6kr3VxJw2HOhAFf5lFDqCDq+6PfSQx
	 UKpALRME8Ha25NaVnpEA0JPOJyLDRFP1pysfAhenOgVVbk/M55265yNCovU36j5WH8Ccc
	 1sRNlf5SHKDEXi3b0Wdjhh/tm4C5kONB6T1czkNNoGYQyNLdvk0cQ8FbWvn3p/CbmxC8Z
	 FPvyiQMHPI7juyO1tm7ALYm+7+BprLmn+1Gq8HHNshDStfhK3OhHepilvidMFTL3Gkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ul1nQPeJ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB24606A333
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB24606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ul1nQPeJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso4100835e9.0
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 02:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380093; x=1796984893; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
        b=ul1nQPeJoltvW8mpC7iRZLTDHwcHoT1fn9ncrR/Ss+BDgmiViqaes6nGKFrcPmY0Hi
         x4qZRsYOoDXIr/ThdZ5GG3SJd0tkpNzfQq84uvwZ6n2xVKU7jxdG/p27j49LwfcfqtbN
         oY+AdqQB6ozAM8nipkYfuut3NxOGJkhZObke1rZ9piJdzqiat8ukZ191JIZ1UE6I14tQ
         yTVJfpS0/Ir5ZLETGxsCL2kRLW2UzkvA/iuwO21DQdT+y1MRBa1WWxOhqqbpyGK8ZM3s
         i4mMR5jUOoecNw/006HaQFkHO+n5DpOk+AtqVqgVj1cIzCI331KGERQrziiBp9PGBahv
         TLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380093; x=1796984893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
        b=RgP14IHwkIe8lbLM1lC7MrxKYq0ND93epavszN0fcR3xtfuYmSsJsu831oBmllZ103
         p6vMmK/fX++ZQXWtUSYkI8hyC1NpLTxoSN2h+0bDsAZZOwGONQT7VFW8U4gXzdtDL9DI
         3stsOpTz7u6zxTGsn4BpZj1PRMyXrWS72wbuW4yHL2hngdhtBF67uCoUkPSaqLrdwqA0
         nqVCCUS9aZ13/7OGo0efsYZFFAdvw4c9uEff8Yv1KN00U4OXdG5Da60PiF8BuKVRiD0Q
         wr+VZo+kyHeVqQt/OR+ryuwxWCmZ1i1tudgQy3oBhOXWVSh3KCXv1WBwTmM0+BUvndUU
         N44Q==
X-Forwarded-Encrypted: i=1; AL+hErEgpNi9W8/F0luP1Y9A+82KTghS0nvE277dy99SvaE937wYUDIWkFG67ih3F531F1/X2t7stA==@lists.linux.dev
X-Gm-Message-State: APuU4Z98RD1po0DQCyo3u+1hKEG/kZu/u6yMj/796yrsRkWxNT7RY2KD
	yYs0GdZNqDdykQS206yUdL+qe1k7Zc79HKtq11Lq1X7g4thsFhjTpLg=
X-Gm-Gg: AZFdTZcjIre/2TYPuXYPkONA8zlnniutpbJHHfyOSElMtYfAiCI33rTmhxG2khR1syB
	/fmIiYteaP/ug9GsWi1drKqoq/OfS3bCtlq6KRDHODdCkk40i7ra6XzZEaEYHzgg1zhFBxkzY6j
	X/8szWcXUN4XmAYf9ZgmhuyWl5bdbK52rgdF/i8JVEweCH2FyQ8iMh+hHxCQxiEaCWzaq8qHcL0
	AvisetrQ1hkcUurqXAZgOaa/YqDikE6BlD3qw+7GHanjDqy3zOvxyPDsG08PebFhDQmYvLMDa0G
	VLweIc9o7tpRKlHqaGu3BVpxvXWmRqmrTxdhLE+0DrlaIlXF992HfUyi6cM9jAIk9fLErL/DXJ4
	dBAot+BcKqkXCp3IwHZo8kJrsILYyTvNvYFHX0m4u7IA7IUt48XLeVyoHt+8DXgrtrKfJTfzgoV
	5A3jHNvhcXJxVtAmyI3u7+dv1H0+dfapBUBMpG3DJU0V/ExgU5fe4D/IDKSzx0gaO9F4ewabrqY
	bsVluGv48eW8KcNRYKJR1wz5sZ4yOXP2NregAqvUZs8jWLZuCKS+HtooCK8aLDEq/uUgjbdS5wg
	mQuRiPrtMdyfAUOwiplYX9F/w1ZIne1TeRVHQlxmuilidDPS4SnR/j+3vqw0/CBu8vdbvt2LyWw
	XnZblUItxCy400Kfz
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bbeb8cf058mr27122725e9.30.1796380092769;
        Fri, 04 Dec 2026 02:28:12 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:28:12 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH v2 2/3] dt-bindings: display: vop2: Allow memory-region
Date: Fri,  4 Dec 2026 11:27:52 +0100
Message-ID: <20261204102757.47697-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204102757.47697-1-pavone.lawyer@gmail.com>
References: <20261204102757.47697-1-pavone.lawyer@gmail.com>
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

A bootloader that shows a splash screen can leave a VOP2 window
scanning out of its own framebuffer when it starts the kernel.
Describing that buffer as a reserved-memory node with
"iommu-addresses", and pointing the VOP2 at it with "memory-region", is
the generic way to have it mapped 1:1 behind the IOMMU, so that the
scanout keeps working while the kernel takes the display over.

The binding sets additionalProperties to false, so allow the property.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..be75c5ee7042e 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -120,6 +120,12 @@ properties:
   iommus:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      Phandle to a node describing a reserved framebuffer memory region.
+      For example, the splash memory region set up by the bootloader.
+
   power-domains:
     maxItems: 1
 
-- 
2.54.0

