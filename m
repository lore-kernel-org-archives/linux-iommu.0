Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365474;
	b=h+o/2kzbhgMR5E4Gi20keug57Zyeco45U8U9Xv9J2DdAD2zGnCz4a+okiySrq5UihR6y
	 5/MXbaej9hUqQE2u+FJked7yFwB1bPYcy4Jy345Y54jT+c0gShkws5bIkSeDhTBHnVmxH
	 950r+KK26KcAmr9+dnbTImkaKUtLyQLuiPsFXYmw467wojoG2vxZrogDZe+RWsn49yEYI
	 3hXlSmuY+8WLmGDprgAYXPVNJH2lel8ikfJ1HlqBMgoDJzcFCo/GLAaUy15e1SJVgypkA
	 /lojJ7QeGSeqMqIMuDxRc5JYShN82ffXxDifgPsQG/uPFW5b0wALnn9npm2g7RypGAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
	b=baulIUcizz8jayWmYFqqyt2Si071B/FzE7y8UIX2ILleKWeuuRprUrB8SIQAovdU5awG
	 k1HBGYPBYGkr+ITK9DL6/VvKMe1OSSkpmQhf3IPW1GdBjhiwqa3R9ZzwvBaLuLHLizw1V
	 8cbVLXeiF8Qmbuy04jDcEDtw5cNxFSXQDZBFrnCxJvT0+BpMwoSQUfnhMbO/e7ZWOvixN
	 gYgLbV7Eek0yCOt8e0BJG6VOpp1rS/vTdC233tjik4iBzWSzsLsYwcZqQJoq+QF/77Zmn
	 /AhAG+kg1fxZUlV8LGEkxXPZ+AEkhg8uYJeQM/EdZvr5IkG9GRXUxFvWiZW2JEZpu4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMMFqPNR;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E4FB606A32F
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 06:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E4FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMMFqPNR
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-498f5fa5103so334362f8f.2
        for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 22:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365473; x=1796970273; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
        b=mMMFqPNRrudVqF7QtkNy7iBd7LwNnO3kMEwa7T2UX3Oy7ClsKxBJiwEDhyHOyRLpmA
         uYsxOA79ohC+OG8IYEqRpbS4gfnpf174h0efkKb+OHDMrpNAcwcoRjOcg4ULtd9hOfKc
         cB6IfHzOKmJ7K6YwDcka7b1qH9K5BvstZhwGsNnkQ+dnhE13QlpqeOQzcJg9aujxVhL5
         cvyWzt0//UwlLQ5B3+JNmYE+A8cYUl8nKx5akfdmTlV7W0bmoCNUI6W2oy9xi/hxq1JA
         0ENYAtoRkbCBWJCQhC6nqtyVdJ8N2N4kufUKUlia9y3Q/ZuIE1Xz6fhspyiXIgKe9jjv
         UdQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365473; x=1796970273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnLi05RDxq0zf1k08aaaaXMo0WnwgLTnOWVHn1jHCAI=;
        b=jmj84EAD/K3D9FTvxfEmKP9BIo+bCvz8tYJXDu2+O9XuDDtydkbnCVfy5s/t4TfG75
         ndVxWK9U9SzppUUWzVaUoBT1QzFgXvArT3Dl5Ge+WPV7mJr9KZsA4HLWke0mnnFI/DQx
         R2yI6flllbtpVKM0Zp8EXhQp+ZobCawrKz8hMIM8IqdRYVa0HAw1QIOr1N7BczjUzA8f
         owjxnTlcLgTwt9hovCR3f7dzQ6YnBshh0C+7T1Cf52lxHtG+smTbT8av0zI301neqSnZ
         1PY9sehACDRWGT7iznlI3kZrxaZBWAASsHMs8LcPTQbu0+neSBdYiC60GPomMXj3LmvF
         6eDA==
X-Forwarded-Encrypted: i=1; AL+hErG9YzXVIF0lKGDWG2m71sJIrkMRsO/IoEL1O8/q0SUsIz+qXVyMzxJ3KipnKdf59l/NZBS5bA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9DDHKgOrD00y+zuPFLIH1EvNkOKfCkGvGgxHryR5J/uKfs3012
	XxbomznYVa4qCtV6j6MI6Iy2Yh52UPtO+3hLpL7fonukUNJMu8kI7iA=
X-Gm-Gg: AZFdTZc6HtHDjuRItbzwseLqKvBE5R5/9ahpdlTM0JGOKlnTPl4umwpKKgoVxtGBB1s
	nwLekY0Y4Yn6L+6zME7NDMWUAQ3ShWNIKuu5B5SHDLDoP/5BWZ3qcy49eS5T7cwFJBmYzzTl75L
	ezxoUYmjd6PjmseTatI3KmVHfSTn58EvriE0+aC1i6pYzkhGyBrvuf7RLE7Nzg1rHyxkUgHhwWf
	+6m/NvFl/StH9vITlPl3HRau4kPW7x2CglCVAUVw4BPehoa4uNhnhWHzoq+7hZ6WCHwmcfRGLD7
	pddC+gc15EeZsOVMWczaH47cEoJvrU3+DJVwh3YtpBGFRrw2DGGlq7m2WZTBgONQHE50iaxsHoX
	H2hnj0WFUcoc7wjZirx1ucartvHtafjVq9P3b8tZaiyU/haFjwfW2tmCoOYWwOJD1tV1d7Hkj+N
	XivzhCy9w71Il7Dx6pOIeW1CLKl9GM+704W1VTC9Ur+uRRnwxI6LZBuqSMU07s9L9BzK4hsOVAx
	L6kEWuKDW8TomVHwVJgNXP6zBo1PQ17fdxGePf+2FWn2tI/OWLG7KS7TXhmibwAb0ElGuafl0eW
	0AASttuZqxyyI0wTCwGVF6QZWR4xYrOTb1oOKjGHac2EZJEMfWRZiiEih2NWIhSw3qyittGBwHR
	r43dWVRhxbwI=
X-Received: by 2002:a05:6000:2612:b0:4ab:c3f8:9f65 with SMTP id ffacd0b85a97d-4d1e86121d4mr1869606f8f.26.1796365472856;
        Thu, 03 Dec 2026 22:24:32 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:32 -0800 (PST)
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
Subject: [RFC PATCH 2/3] dt-bindings: display: vop2: Allow memory-region
Date: Fri,  4 Dec 2026 07:24:09 +0100
Message-ID: <6453e078a3d3e8f102a34a48e8bfa98720eca3ed.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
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
the generic way to keep it mapped 1:1 behind the IOMMU until the kernel
has taken the display over.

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

