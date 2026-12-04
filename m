Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365463;
	b=REQUfdWA4jNntvr15MiRtY7sMT0PVzHX+NZaybG/ZjuRE7cY+6G6nkoXBELNPjscTgtz
	 ZGWya1lQ3AE75QTbyCY4yAgl89rH82NY6r4wniphspnrmV8q2OrGiwSZeBjxmSVmbfJel
	 NNuNibDhYrklqgZPmv7NYqjmaVEhR2xO4irn5APYhVmi/SCLGlCMEGm5juR7IEHtOMtaC
	 X+h/qcouTfCL32wmDlE1SVhCUHAqXr96nRgjGf1sv3YhTfznfBgrSfiDWG/lLI6FsA8/8
	 HPVh28mOggr9n5MBdC763i0FffBY2Kd2veK2rZw9IsS+/poX1+6yW7vugl/As6k7+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2lppYAAK9w0VpOSI6NPBhMAeE06J2JhCezctDOYzHLw=;
	b=w2BEt6iCcfwFVjlVa+e8dSRYZGbxAN5mPZrbJ3mRzAj98mRzpkvHOloiZNZhr23B20Q0
	 W2QApNILxEfKQRj4AV3G+VXqnayXb+gZs7US778Hm4Shz7qDaPFkFidbzvHUChVArByiM
	 gblvHuOuT0jZtklcXP2Zr+9220CS0GczThmKwmxMRg3PgTTdB+yBC7ZkcNXfq7k1YAonY
	 dD/aA7dDThpRiRcZBzX5KQTR8dDesykiYNsVoOhfKCZuOP3MmTOUKkvlC9YnjJ3kX37jT
	 ARHTX1NQjdEaMs9BZ7aVYNVOWiE+X+g2SFGN6u4THSQ5V4tcllIVp2Yxw3RDdpC5DXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZ0jBcji;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0AC606A333
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 06:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0AC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZ0jBcji
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so294027f8f.1
        for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 22:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365462; x=1796970262; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2lppYAAK9w0VpOSI6NPBhMAeE06J2JhCezctDOYzHLw=;
        b=wZ0jBcjia9YtuC/isV/BrG85lJNmZSKibIYxG1LjHR/vCOjwveSnoCpgEHNHGuq+gW
         mO0spwSWBpjsj9uJFvoVLJR3isUzJ1HwMsRyVmN/U9OBrYH7jK8pVKmorCNoVLgHovXZ
         LU48QA2/dKRYE2udph7V2sPlyI4wEouL7cW8LMFxmGkI4whMZNJ+byeHabqwL+NZhIkR
         MYTivR5T5JkBlO1D4i+PVXNu8gwh4NoN2rSd8UZ+hPo/7QKOP+1+wv121XJNCg+VruJ1
         kifRtknW0CZiBS2gEP5i5ZDvUVxUvS+leihi6tJKa9aZ8DBJMe78/Gv2nXaePktAEc6w
         +WGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365462; x=1796970262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2lppYAAK9w0VpOSI6NPBhMAeE06J2JhCezctDOYzHLw=;
        b=g1fmUxuLwhq8jmFO2wLF1wLzVhdMYPt6YH/3txXojz5TI3XP1CPa3fVOuLudqyqYU8
         mrKEQ2Xy3elegNj4nGCIKkSZBDJlyknjJ+AJ0pBi5I9k2v4QMyLwWnV+RrDArlnar+eM
         DEL/tv8n87gcD9lpKG0LNXTGpMKwf5AhD1lB3byLmBqKYab4IIhVci1ofH+bqnLlISrX
         B9dE0xCtxkqK4E7ka5W8XUBKzFE8v5Jb2zi6vIdKpy6/tBldlq4e0+mZgq3kKA+Yyo8b
         XA307yC+t9hDRlR8iK4ojAW3f88BrPZ3MbEdB9daFbjKRrDnS4EEFHUpOkh62rUuGWuW
         fqEA==
X-Forwarded-Encrypted: i=1; AL+hErE5eFZmRhTmdtFe/7rgV+Kwdmqw9oxZskE78eF/vNjxhMm7n98WeD3w60HCsljqnsMxLwRZAg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8DTFIqJUsJb4u+zrS8sjHoxuV0tHDS3+hMR9UEVnXrCs0nfWjt
	D2vh3m1A3lxovGSBjY074TagFWgyDTJDyANAinztNB+WOtjvCJqKM1M=
X-Gm-Gg: AZFdTZci7EpG2cd4UOXqp8ITWcF+Wz/APWTyGyViIR2Rh/9Ebg0QDQrToW3W847OfOT
	bm9yA8QY3qQZ6KLts91mPCxw7c14O6x0o5DqwfpyJkV84b4LE4W1zcrouEMDz0vBJJ9uug3ghr9
	tB4HeYhg3KkycStnmgbs343yPEliXlTWlUTwFuoqncx+empVk0ld+xZUOUooEJzZhOSUBvo0i/b
	VrSE3whbJaqHNep+AI49sWnH2XhgCUcLO7wyGVKCYfd5wfzTEYj8q/udi+ok2EixGForzsCZPkh
	Jq5ZiVta1S94A4eyJZM3YZes6v9uaRI7gtBhFR+JWmKxRQt2EbJci7vaKB32FB84ZivyhuhXxwK
	C0aRArKspIK6MmNDT+bCpW9HiFgQnKy40jJtP0dnzdwmWvLkv4QdmoTVGBHIx9EgQe8K3whhAMJ
	fsvkZ0wiXXl6Sa2Kuj8ZF5YSvFxn8hyNvAMx5Frdtyyt8mcMpVU/wPT5M34VMr+xKXXv5tKpzF3
	HzBkvwd6koVXzIGebjTxKvrfVghxUdI1Ipp/XnchAgO/78C3gUnaNvlz77TgLGTvv/aDib0julJ
	F5xFMSEGAXf1+HSGLKjQO90fo10r8B6KS0eD4LUIPPcOHCzfJKmYIP2YgTN91NuvOG2bk81KHJ/
	UtHHFNaZy/tk=
X-Received: by 2002:a05:600c:4e93:b0:4bb:818d:8d8f with SMTP id 5b1f17b1804b1-4bbeb8c4879mr15642085e9.23.1796365461529;
        Thu, 03 Dec 2026 22:24:21 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:21 -0800 (PST)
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
Subject: [RFC PATCH 0/3] rockchip: keep the bootloader framebuffer mapped behind the VOP IOMMU
Date: Fri,  4 Dec 2026 07:24:07 +0100
Message-ID: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

This is the series Chaoyi asked for in [1]. On a ROCK 5B+ (RK3588)
started from EDK2 the firmware leaves one VOP2 window scanning out of
its framebuffer, and the VOP MMU faults on it: first when the default
DMA domain is installed with an empty page table and, with the fbdev
client on, again when the VOP is moved to the private domain of the
DRM driver.

Patch 1 makes rockchip-iommu report the reserved regions from the
devicetree, so the core maps them 1:1 in the default domain. Patch 2
lets a VOP2 node carry memory-region. Patch 3 gives the same regions a
1:1 mapping in the DRM domain and keeps them out of the drm_mm.

Tested on v7.4-rc5 on the ROCK 5B+, with this node added to the board
DTS by hand (not part of the series):

  reserved-memory {
    fw_fb: framebuffer@e6810000 {
      reg = <0x0 0xe6810000 0x0 0x00e10000>;
      iommu-addresses = <&vop 0x0 0xe6810000 0x0 0x00e10000>;
    };
  };

  &vop {
    memory-region = <&fw_fb>;
  };

Boots with rk_iommu errors in the log:

                              fbdev client off   fbdev client on
  v7.4-rc5                    3 of 3             2 of 2
  series, no node             2 of 2             2 of 2
  series, node                0 of 4             0 of 4

The two "series" rows are the same kernel image with a different DTB.
With the client off the errors are the two "Enable stall request timed
out" lines at 0.2 s. With the client on the same two lines come back
when the compositor starts, in all four boots, and there are one to
three page faults on the firmware buffer (0xe6810000 and up), at 0.4 s
and in two of the four boots again at that point. With the node, the
VOP group lists the region 0xe6810000-0xe761ffff as direct in
reserved_regions and the log has no rk_iommu line at all.

I watched one boot with the series, the node and the client on: the
TV shows the firmware logo, then the kernel console, then the desktop,
and never loses the signal.

Robin, on the points you raised in [2]:

 - rk_iommu_probe() does not touch the hardware. For the default
   domain the page table is first loaded from the runtime resume, when
   the VOP resumes through the device link, and by then the core has
   already created the direct mappings. rk_iommu_enable() still does a
   force reset first, with the window running; I have not changed
   that.
 - The switch to the DRM domain is different: it happens with the VOP
   active, so rk_iommu_attach_device() turns paging off, resets and
   loads the new table. Patch 3 has the region mapped in that table
   before the attach. The logs above show no fault across it, but the
   reset with a live window is still there.
 - The IOMMU starts runtime suspended and I found nothing that resumes
   it before the consumer link exists. On suspend the driver turns
   paging off, which for a 1:1 region addresses the same memory, and
   on resume it loads the same table again.

What this does not cover, and where I would like your opinion:

 - Patch 1 uses of_iommu_get_resv_regions() directly, not
   iommu_dma_get_resv_regions(), so that patch 3 can read the regions
   on 32-bit ARM, where IOMMU_DMA is not there. On 32-bit ARM the core
   maps nothing (the default domain is the identity domain) and the
   ARM DMA mapping installed for the VOP is empty, so until the DRM
   attach nothing is mapped there. Compile-tested only on 32-bit ARM.
 - The region is reported as direct, so the core keeps it as a
   required direct mapping for the life of the device. Is that
   acceptable for a buffer that is only needed until the first frame?
 - The IOVA space is 32 bits. A buffer above 4 GiB cannot be mapped
   1:1; patch 3 skips it with a warning, patch 1 does not check.
 - Patch 3 calls iommu_get_resv_regions() from a DRM driver, which no
   other driver does. Should this be a helper in the iommu core?
 - The mapping and the hole in the IOVA space stay until the domain is
   freed, because the driver does not know when the old buffer is read
   for the last time.
 - The power domain of the VOP is switched off as unused when the DRM
   driver binds late, as a module. The picture is lost then, whatever
   is mapped. I saw that on v7.4-rc4; not retested with the series.
 - Nothing in mainline writes the node. The address depends on the
   mode the firmware picked, so the firmware has to add it, the way
   the exynos7870 boards describe theirs for the decon.
 - VOP1 resets itself and turns its windows off at bind, so I left
   rockchip-vop.yaml alone. Not tested on VOP1 hardware.

dt_binding_check is clean for rockchip-vop2.yaml (dtschema 2026.9),
and so is CHECK_DTBS for the board DTB with the node added.

The patches were written with Claude (Anthropic). I ran the boots
above on my board and checked the logs.

[1] https://lore.kernel.org/all/2148a630-6aec-40ee-9c82-3541c65e87bc@rock-chips.com/
[2] https://lore.kernel.org/all/2ea06ad1-779d-47fd-aa7a-20aba129d14e@arm.com/

Francesco Saverio Pavone (3):
  iommu/rockchip: Report the reserved regions from the devicetree
  dt-bindings: display: vop2: Allow memory-region
  drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain

 .../display/rockchip/rockchip-vop2.yaml       |   6 +
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c   | 121 ++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h   |   2 +
 drivers/iommu/rockchip-iommu.c                |   2 +
 4 files changed, 131 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

