Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365470;
	b=XPGpg22gP1svJ5VLJkATYBLtUOxx/FShzrr0L+6VAPBTQUOlLxKEZBkNPkVKxK3lZ27F
	 CfYgPR5UjIQoiwOlh6pE06RzrQjgfLdZd/MiRi/S0vCQEMOCtTfEdaiIrTuRUlbW0a7Yc
	 KrbwS3C/HaRizOvBAaSJlfraWGVsGOePxsoVEm375uKpp1W4DwGvQ0OkslA62M+q6MTBs
	 n2+UQyWu+EYkWn0LBj0C/L8IUfX1g4B9yKO0pKasQwLApPInv3cnyPvNq+W/f7MSiJnWS
	 2yky719UJhA6pNaT2RfSLUGlXRCpi5ePftSZ30jxwX4JByG4oq1XKWjqviZULFMa08g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
	b=NO+lpGxOAjDHa9ghe5nkPbRfF/mNpqmvmLJPr4OBV+D2gZapmmSiinhz3FmlUP8wwjGy
	 LfIUJ0XRgygUdBeXI+Cfee10t4Z0a38Q4TBpR+8qGRJNzeocrZpzEojCPUJi/D0y8EGRw
	 pUxYrdTdCAFM3DV7+4blDHU0vdjdGjhBM0HYWYaEgjCXThY0ZFqxPvHwlfv8Wc0vXVMre
	 jqtzZyizxseCSjOf/tMDvsv+Trb8E9SeAQYeT/pXQngy3rtrnAMi2i0Caq22UgLmqjRl0
	 2sqcPEMr7nPlNs84V4SJUeIdtprZV4lBvuXhlldCTESQin73VuC0ePD8f+g55xHiRrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gg4FR377;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C675606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 06:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C675606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gg4FR377
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so1458445e9.1
        for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 22:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365469; x=1796970269; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
        b=Gg4FR377LexbXQW6dNE8ETeBvQQfr18SMG1uosp/P43xDoiH7ViDGky+ue2Rv1kGSr
         FUdpEcrCpAiUq+xYetyJLehjq2nUOlf1qBvkdyWo+8c/h2d9n4EUiQEMskUmFxFebzHM
         sQxb0uekDFjWZAhRxoXjJbNPT3iat1zVqCZa6MOybdMyv/uwGchQbfMA8DUrxc9UwSMS
         +3RA89U2mzHTT/Bvfqo3lyjZjxkA/yv51aeTU9o+qR7glyam0ZzzYQJ58a5c4rdfVT5/
         Cc9wxbqTXrebZyGShdakMnot7xRnB/a9//F/0Nomuk8VVB9f2WyjF9GRoWTi+WnRuHDM
         V6pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365469; x=1796970269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
        b=WDUe349o9rYzaJo7ZBmk5Ay1AjKhrZDi6eQ0tYGfvSH7e97QUSnbRkSf7pQmUH29Gw
         ThADHhocBr1lSgv6Y2WA5vmjP9iBD0Z5N8JakniojOJbjaGHNkomaDNg8z5B40Ph4OKI
         5VDnaS8VdI8OVTLqb/U7nZqoSAeirtxrcOzWiqtkbVnSZTd7H+0VxkQzyiAAdeek9itB
         oHtRiD7Ob1vZ2Q6FR2N2+nXoag3uu6FaGAmFHSzdUlaLmVJhRBX9J7xb3rjGSc7yKyTH
         7ZbMnvONpI+pNUrx7T7IZaxqWOYYF/YOlbFJUGKuD5VRq1hjN30SWx2ZjPaCJEvG4X/5
         vs5g==
X-Forwarded-Encrypted: i=1; AL+hErFh4zKDBMMtvzen7JyZo4QSqatRdEYhnrpxnnEpFYQhpbeGTpIqaDqTALWS39Z97Hdt1n2cWg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/d0B6YV/j07n8OZQvV4opa6vXJoqB9tfaUADW7JTXjyWArqMua
	S7aBOZ67+wBRWKyf08+kYZiZATE00ofswX2VruuadAqKfeRzg7EWAO4=
X-Gm-Gg: AZFdTZdSTjo1m4sMdxxvT6UvmP83jfk/dF8+6w2rqCgWqWpXkSvTEfccxpxnl7VlLoB
	J5vmepYO0XpIcNSXFsUm+vaZKpo1WN4PUsf/fBlXcGfjPb1cAI0d+kzurPkyoO90K9CiFBVhj0k
	RoCCVK1Ffz4pynce70pvrAza8oeD4sH6mLA185RZOlfYqoamWInUzr42Lwjx45xdnEo0QSwRaIQ
	XLavuBilSv9hc1lLIp5cQDL9v2oVHIY80OO2JRKxMDjvUZmQy835gDrgUXseRhkueYxCHK7et4j
	wcZsSNEDNOigAPYbZextcMDHzCnyFdoubxTVm6nJw0IaZs2OJkA+HgKWPAr4Z7cgq6OYXGXIf9j
	oUKrHjt1hyHltGcS2+vhoUi5nfo+Y91+LEQLjb4+cLI8na2UuySbxDRazyXh75Rr6L8052lQ/fl
	eOMEJQeH+YmqUo2gEwTGVcNDzQpy6b3BafxPUEiwMCqL+rA4gHclnkcbDsIEypf0gTvwFFLUX7z
	NCp0nz6sZBNNr96rEo0HXJo42WHIAhoRjTeJPnM/BjRV2R54ND1IFkPvaPWNA5s87Uc3BQ8TXlV
	aCPvF9O/Rw8l8w1uPjhiHcn1957c0EnDDVJ09/0oPh6sDbN2RZTpDGEOBksL3gziB5G5m7UPIYX
	ORYPkm3H7is0=
X-Received: by 2002:a05:600c:8b48:b0:4a1:dbdf:17a8 with SMTP id 5b1f17b1804b1-4bbeb6ee379mr16481705e9.2.1796365468544;
        Thu, 03 Dec 2026 22:24:28 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:28 -0800 (PST)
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
Subject: [RFC PATCH 1/3] iommu/rockchip: Report the reserved regions from the devicetree
Date: Fri,  4 Dec 2026 07:24:08 +0100
Message-ID: <172d332977751cca112c89e91aaff8f3ab71c1a0.1796334467.git.pavone.lawyer@gmail.com>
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

The driver has no .get_resv_regions callback, so a reserved-memory node
that lists a device in "iommu-addresses" is ignored: the region is
neither kept out of the IOVA allocator nor mapped 1:1 in the default
domain.

This matters for the VOP when the bootloader leaves a window scanning
out of its own framebuffer. On RK3588 the default DMA domain is
installed on the VOP MMU as soon as the MMU is resumed, with an empty
page table, and the running scanout faults. On a ROCK 5B+ started from
EDK2 this shows as

  rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00001d
  rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00030b

Use of_iommu_get_resv_regions() as the callback, so that the core maps
such a region before the MMU is enabled: the probe does not touch the
hardware, and the page table is first loaded from the runtime resume.

The driver is devicetree only, and calling the OF helper directly,
instead of going through iommu_dma_get_resv_regions(), lets a consumer
read the regions on 32-bit ARM too, where IOMMU_DMA is not available.
The default domain is not a DMA domain there, so the core maps nothing
and this patch alone changes nothing on 32-bit ARM.

The IOVA space of the driver is 32 bits wide, so a region above 4 GiB
cannot be mapped 1:1. Nothing checks for that here.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142ad..757532a86975c 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -20,6 +20,7 @@
 #include <linux/mm.h>
 #include <linux/init.h>
 #include <linux/of.h>
+#include <linux/of_iommu.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1204,6 +1205,7 @@ static const struct iommu_ops rk_iommu_ops = {
 	.probe_device = rk_iommu_probe_device,
 	.release_device = rk_iommu_release_device,
 	.device_group = generic_single_device_group,
+	.get_resv_regions = of_iommu_get_resv_regions,
 	.of_xlate = rk_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= rk_iommu_attach_device,
-- 
2.54.0

