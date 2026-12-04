Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380087;
	b=1wyOB76IC7UsFmTCmhs3FyvNt4CfHAqYlcwMNMi7+nDvt+bOyBSgxT6CZto5P7mU4KmS
	 CoFzZMJkUpJ1B1GRo99hiOQDqw6jq9sT44qwOH96GZfFF+S/nSV+Dxy/DP2CIlESWK0su
	 oJ9FiQSQ/g3ZFTCllTHLPf7cONkc90WaDsP8Z+79tgQ7s41Fd4y7kPKef5s525b5jk8Dm
	 Jjk1oeIzG2dpb5dW8hRnC8GMLcgvuj0WLMJ7AkUB/KJjhVkQsIlpGjBCW3fgac3+pTnUZ
	 y3tnzc88hVa381YRL8VCpqt8ewX9DV+77GOomh9ivAwOA2n/vjml65JSLNTTxfUQ76g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9tE7w3e0IX69WfEplQpC1wty5DDKgYPfmAS8C8JQP94=;
	b=Qnxm0Y6tuPZmdJ1OjoS0XpWy3wzBg5lSCUQZ+f7kRa5WdOW5312wQGQf37a8EK0lBCpX
	 DiwfqDlIVRmZW5SKa4VFLSHP+QzE+/l2pgiBbD+lGnOnOhHPTS6EkQDLNql5oO9gGkXOK
	 +m2LuSjBYTVD1gfXjnUHyDHQJD8WRxx6w0IChA77OBhhUAcUCaL3gmeachnI4jmdhixVg
	 gVa0ASPklTA/PrVS8QEVXiRztzDPT1DJ3Bi1HB7mNY3398v+HXJh8k6FTT+80mesmAWrJ
	 cui6WT6uxZiZ72s2ezmJpdDLR0T2fUlQcBY43mEJSczVShfGLNFTVIrG5VFoTEWGBcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8fbIW5n;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470B3606A6A1
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 470B3606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8fbIW5n
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so6188275e9.2
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 02:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380086; x=1796984886; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9tE7w3e0IX69WfEplQpC1wty5DDKgYPfmAS8C8JQP94=;
        b=h8fbIW5n9eE0F4ahk8K1Tt9UwHJGv1kGW40fDj2ULH5WO7F8OPf6q7zL5K3XgzfZRu
         ymg4qS1covolw0ijYEbt3pMA3r7THW0ZonGrVaX3Q2fV/Kae0RHwwVer/RNbkU/MFm4/
         6/zeuOWr0WE4XeVx9Gem3b3s6ioLTzuJUoKxLc89U8X7eNesfdrNK688v9yosYdhRqwV
         UNLIPLv48ZrF7jfxelbtuIeHZ/s6MJh/ws1RnvFYEleExK0oyqw14IhYiQZhUu2mnFwf
         ZWHYim1j/EStu3sSa4B4/xCjJC8uP+GEl+HpRVU0U3OH02gJ+aZ4GmjaKM2rcFK/yhgw
         tRfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380086; x=1796984886;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9tE7w3e0IX69WfEplQpC1wty5DDKgYPfmAS8C8JQP94=;
        b=xEr+V/17LoP8EJg4sYsYIn+JNAkKdxrh+hDlBgHrWzifQrZ7Avo/0ib++KC4b5lu10
         DpdnwE5jBTMFlxndGj25EpT8CoOGViUZkPk67BngHGO2oXijACgLk5l1WuGpcEha9bDi
         mVrmN0Q09TUFSEUJQZrZtrfq26MWtl8Cn677SbSZORwITCLFG9hLa6188yoQBD3auSfu
         yFDAnNvUvpcMWd282Ud6faWUFg3qLK5cha3JSQPgC4XjetX3AJHjq4uV9pa+djjrBdk4
         ZV797qj/ZdU3dJX70smnXifBm0tFwJf4kLlVZZXeMZs2z4NKVwqr7Hv9Q+dS6/8g2N2O
         MaZQ==
X-Forwarded-Encrypted: i=1; AL+hErGXXohgpGoh1x7WCiaH9PtY6ZJ0kA0uM2QTWTC0W/MbZhITY040js52GZPGj46AjISpXq6fkw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/kmOcEHuaYmExcWEre6GDGtU7w8g3h/d028yjfgoNsyoup862T
	HAzUIbu+Qju86Ptp31twG95SGMk/v467JC25EP6T4od+mnP9nK2pr1s=
X-Gm-Gg: AZFdTZdWOQK2+dZdvcF97YGDe1SydnyZD/HP+WKibD4aNGraNkOkAjR+jzZtUfM6qMw
	BzZ+JOgEAvmzbowMhLRk0BXB/Q8dOo+KLHUDCIe5lVEld6osHR/QXzYBRalPeSTy8h+YYJmCddT
	jptGLxw8DvIko5H0zWlPYDpXi7pOua92GswrSuDiSVyhz0rRt5WYPqtxcNiOzzc/K7u7xFJvv38
	uDV6UsYYFB0/xxoHlTficNa2bwNHxdjMT+4FSaTaueJMKFBYGQAZMQR6bGdSf5N4NUgqh1ZGBMF
	EVtIJkpgFqqeI6uPRLJ2WlRZASnsw7piynsQoXfM+C9sTrIxkPFo4udzAHQPlBzIKMIv34DKIru
	yV8ELKQ59WGlj9ZobgL3adGwpJPaHN96RYtOTwMEoUsm4cbYE/1pY+JwkKUBayy7mXYBq0gtE2a
	3gE1tfitB1/oLAelDEQtnwOWBXpNbCi8XyCRShfUFosyFEFkUr60MAN0moDY+kRpUjaca8y2d/c
	T+Q2Wjo6vJqa3PG9pQZ5eKmW7crwi9cKLErO6E2Cmm6r/yKpdPxpHEs+d1jqVomD/WlvYCI2Y9a
	YY3lDNqygEUvjHNe1OfArJSF2jtr/VEQYS7u4A6NC3cj61zFcKyq/WJX5dlB/o6BE9Hlmy/h3lR
	3MxIPN1cFMfYMpHSG
X-Received: by 2002:a05:600c:8b4c:b0:4a1:df52:3e36 with SMTP id 5b1f17b1804b1-4bbeb8cf4eemr28408735e9.27.1796380085367;
        Fri, 04 Dec 2026 02:28:05 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:28:04 -0800 (PST)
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
Subject: [RFC PATCH v2 0/3] rockchip: keep the bootloader framebuffer mapped behind the VOP IOMMU
Date: Fri,  4 Dec 2026 11:27:50 +0100
Message-ID: <20261204102757.47697-1-pavone.lawyer@gmail.com>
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

This series keeps the framebuffer that the firmware leaves on screen
mapped while the kernel takes the display over. Patch 1 makes
rockchip-iommu report the reserved regions from the devicetree. Patch 2
lets a VOP2 node carry memory-region. Patch 3 maps the same regions
1:1 in the DRM driver's IOMMU domain. Tested on a ROCK 5B+ (RK3588)
started from EDK2.

Changes since v1:

Patch 1:
 - Drop a direct region that does not fit in the 32-bit IOVA space,
   clip a reserved region that crosses 4 GiB and drop one above it.
   A dropped region is reported with a ratelimited warning
   (sashiko [2]).
   I did not add range checks to map/unmap/iova_to_phys: iommu-dma
   allocates below aperture_end, the DRM drm_mm covers only the
   aperture, and the core direct mappings now only see regions below
   4 GiB.
 - Shorter commit message (Chaoyi [1]).

Patch 2:
 - Commit message reworded, it overstated how long the mapping lasts.
   The binding text is unchanged.

Patch 3:
 - Keep IOMMU_RESV_RESERVED ranges out of the drm_mm without mapping
   them (sashiko [3]).
 - Round in one helper, with the smallest page of the domain, like the
   iommu core. A direct range is mapped as the core maps it, so the
   head page of an unaligned region is not mapped. Every range is kept
   out of the drm_mm rounded out (Chaoyi [4]).
 - Merge overlapping ranges, so the union is kept out of the drm_mm
   and each direct page is mapped once (Chaoyi [4]).
 - A direct range that overlaps one with a different prot is not
   mapped, with a warning; its hole stays reserved.
 - Drop the comment above the collect function and shorten the commit
   message (Chaoyi [4]).

Test, on v7.4-rc5 with this node added to the board DTS by hand (not
part of the series):

  reserved-memory {
    fw_fb: framebuffer@e6810000 {
      reg = <0x0 0xe6810000 0x0 0x00e10000>;
      iommu-addresses = <&vop 0x0 0xe6810000 0x0 0x00e10000>;
    };
  };

  &vop {
    memory-region = <&fw_fb>;
  };

With the node, v2 had no rk_iommu line in 2 of 2 boots with the fbdev
client off and 3 of 3 with it on. The VOP group lists
0xe6810000-0xe761ffff as direct in reserved_regions, and there are no
warnings. I watched one boot with
the client on: firmware logo, console, desktop, no lost picture. The
rows without the node were not rerun. In v1 they had errors in every
boot: v7.4-rc5 3 of 3 and 2 of 2, series without the node 2 of 2 and
2 of 2.

Not tested:
 - No devicetree exercised the new paths at run time (reserved-only
   region, region above 4 GiB, unaligned, overlapping). I checked the
   merge and rounding logic with a small userspace test and by reading
   the code.
 - 32-bit ARM is compile-tested only, with clang.
 - No 16K or 64K page build.
 - VOP1: only the VOP2 binding allows memory-region, so nothing is
   collected for VOP1.

Limits kept from v1:
 - The direct region stays required for the life of the device.
 - The mapping stays until the domain is freed.
 - A late bind as a module loses the power domain of the VOP.
 - Nothing in mainline writes the node.

The questions for Robin in v1 [5] still stand, except the 4 GiB one,
which patch 1 now handles.

Checks: W=1 builds of rockchip-iommu and drivers/gpu/drm/rockchip are
clean at each commit, on arm64 and on 32-bit ARM. dt_binding_check was
not rerun, the binding text is unchanged from v1.

The patches and this letter were written with Claude (Anthropic). I
ran the boots on my board and checked the logs.

Thanks for the review.

[1] https://lore.kernel.org/all/e725f663-43ab-4011-8635-f59eb016d148@rock-chips.com/
[2] https://lore.kernel.org/all/sashiko-outbox-249243@kernel.org/
[3] https://lore.kernel.org/all/sashiko-outbox-249247@kernel.org/
[4] https://lore.kernel.org/all/2e35a072-45ff-4438-a5d9-cd67cf8d1424@rock-chips.com/
[5] https://lore.kernel.org/all/cover.1796334467.git.pavone.lawyer@gmail.com/

Francesco Saverio Pavone (3):
  iommu/rockchip: Report the reserved regions from the devicetree
  dt-bindings: display: vop2: Allow memory-region
  drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain

 .../display/rockchip/rockchip-vop2.yaml       |   6 +
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c   | 227 ++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h   |   6 +
 drivers/iommu/rockchip-iommu.c                |  32 +++
 4 files changed, 271 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0

