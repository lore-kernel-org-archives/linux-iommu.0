Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380091;
	b=FYP3e/qViIuS6XbGSxBSPsk6Fww7nGEmCDictJPDeOoC1ICt1y/EjFgLAggQLT9QCjF1
	 mnjHUzC0wgT1Sko7Gu95Uq6Lpa2PO8kXNWg8sIP3nJIozgDpRZnDtDvwUcMlKopRq/Y/S
	 mkkWX8wgf11YthGL/7JBElTmuYRzPvGXPCrWZa2WfFVW4/ETCewuMxhE2RiTY+M3JYjdn
	 w+I2k5FezrvATtPLc47D9TGR7Bc+TuvqPGRiq29f2VbANHMKAiY2zIo96IMA+xwwGzoQ9
	 +Y/48TzE5LjsH/MrUq+J1bB42bjS/1sjoOKOlNYvltjwRK8tAAJlzFqMnSWGozEs4cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aTxV1hNK+rCkU/wH8FY8SWfUMcEQ3ifwPgxwMRAf86s=;
	b=4aPXyFlrb+cETl62HAa0bE+7zciNOzmiJHnm7NwigBZeNqTOhpe75WcOeBuA0RmHf+cm
	 Sv171QA54f2+i+kmZGq6hc4GkR2fvTp1j48p65a/IdkvA8Lj6+kehkGJ3shr9ISn0SgET
	 LkoAW+PO+62f/O0ybLTCr0mm4PRjhJGx985xg48ue8aclVSO9R+aE2hilzFNyA1x8Qcdg
	 QEZWeD9jbUmxCKRLddQ1VfNxIylkY9JjWEIIDwS2XUu1QMHEsJ81YcxiTorhlB2UUpV/o
	 D4PUgrbu2ATKkSZXRT3TuaKkiCnZvqr64cabosKZSIaSXgQFLN6U9UkSumIQ3xxiVmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWvnvUzy;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DC4606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DC4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TWvnvUzy
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-49d05d51553so4957325e9.2
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 02:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380089; x=1796984889; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aTxV1hNK+rCkU/wH8FY8SWfUMcEQ3ifwPgxwMRAf86s=;
        b=TWvnvUzyWSlq/ueo95T2esZ1+hMF2WYwVzakLBT3rwvKQ2Dof2AvVr98Bndoeocr2j
         gpdM9Dna7tpbnGr11L1gkHyNObxmCJ0nmym0yydLrVLLP+/N3tLryUtfI0jtmN43x3lb
         NJvWUk6PtWizMkapSa804QY2uD1Z/UcFT6Yq19eIEKdWgaUPXPx+cjBzYTXNKENUR1K+
         1D05DqnUqQwJn3K2JJvverTwCET7j4JpYtjKvqLHGfo5n3h1wTa/X6Xm+wb5a/l+guEV
         R0TXTVq8bRyUCdQ8cTMDNJtsPdy3plzMW8XMKmZ23lAuKqcIcZ5yakP9BnA5YSuJooaf
         o9DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380089; x=1796984889;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aTxV1hNK+rCkU/wH8FY8SWfUMcEQ3ifwPgxwMRAf86s=;
        b=JahlXyE6/aLSzHZC+qhElwAjGs8nAyBy+nNEJortCrt3Hd9UX9qgSNPh/UHwPzjvZr
         qjEqzhJuDabdF4sdtn49wc2XFRH7AF4sy7sPGgtu7hjSdHFZpP4D7e5my4iNEXYZ/n0C
         dR2Cc6lU2en+G6nkyZNfcllNdQg7H/cMQJgUWsDEbZo1ZFXyPQUN/uNj3Vm+mhDg9Su4
         LIho7IXS26x6Z3R10uQ4/pw+iSTXw6CcSftwcNGrYzWu2eWh9Q9XdeO1sQWixELBmPRM
         ivTf/REHWQzRFAgQ8UWxJkFhv65p11ps7PqvQCua6/Fbd1JQEgXwyMQNNu4RDuPy+BaC
         BZKA==
X-Forwarded-Encrypted: i=1; AL+hErEnJUT6XBJLiOlB2bEgtY3tTUtN4ccdIat2+mfnp5oqdOHaIvO1omiZOhcft/NLjoie+54B+w==@lists.linux.dev
X-Gm-Message-State: APuU4Z8wVuOAKish7hVf6pqGBz+Sc+9Ec/V8MQrsMqet7m6Wj8Y0OLv1
	/ZUebW4mtX3QlAOb5EqZ6DkTyHAvx04eIEw30eb6h2W4eWR+59yDT1U=
X-Gm-Gg: AZFdTZc/YEqYokEPqnuOlu60K/4FIaYMmbLwCZP70nlWX8GDPxr4C9nMNRX6PhKX4nQ
	EXACn5UidCnQRT6q8susIVthFkqqV1R0GXMZ+9NiciO+6UYnoRo/tIFcMkywGDIRELaF553H+Y1
	JNsstSt8R2VkSjATc+m8JJ2M5GeKrls7MK9s/rAXYldM+5ZTmBbp+7/rHB7/GJpSXBM5htFoXgJ
	BboAUjV+pcsf7NPQpCvQeJaVdTAyoYnTo5bWModQNDRvErVOWSUMNczDJ3UKqo0GQxgcujCC0/7
	yY/LJDhE++z9BlIBix7XCE8prZphcitlOZpEfLkbFL5XspyrGHz2gwWOYWFnqxvJODGAAGU9X14
	LPK7lB2ILa9dxFiI0J6DgKT/jEBuzmClFOr027r1kJwgPHrI/9WcJg70K7kEMzoLUMgRNAgVgTv
	bOZCmc/rwqwQ1nMadu3yIoRnPWUxRzap9a8k5RCP/2rfcksztEbZDHjfO22hiWmw7kzRMq6jhRY
	M7QSRdzFWG6UDuCdFwzOTEPpB5mPq4naGOg9WV4mTpVgMg4+VXQASCa4WGtbkKZBm9G15LCIsEm
	AtguSWuZ26p7tvN9NIinJiP3pw15g3VgrviKPHCo18n8O53JgkRNYRV7Vt7cm1xHsBCbspwbsdc
	pQ3ZYofXCvvKYAZDM
X-Received: by 2002:a05:600c:c104:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bbeb8f592emr22580325e9.30.1796380089370;
        Fri, 04 Dec 2026 02:28:09 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:28:08 -0800 (PST)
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
Subject: [RFC PATCH v2 1/3] iommu/rockchip: Report the reserved regions from the devicetree
Date: Fri,  4 Dec 2026 11:27:51 +0100
Message-ID: <20261204102757.47697-2-pavone.lawyer@gmail.com>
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

The driver has no .get_resv_regions callback, so the iommu core ignores
a reserved-memory node that lists a device in "iommu-addresses". A
bootloader framebuffer that the VOP still scans out is then not mapped
in the default domain, and the VOP MMU faults on it.

Report the regions with of_iommu_get_resv_regions(). It is called
directly, not through iommu_dma_get_resv_regions(), so that the DRM
driver can read the regions on 32-bit ARM too.

The IOVA space is 32 bits wide and the page table index would wrap a
higher address. So drop a direct region that does not fit, with a
warning, clip a reserved one that crosses 4 GiB and drop one above it.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142ad..2df71a3e62e2e 100644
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
@@ -1198,12 +1199,43 @@ static int rk_iommu_of_xlate(struct device *dev,
 	return 0;
 }
 
+static void rk_iommu_get_resv_regions(struct device *dev,
+				      struct list_head *head)
+{
+	struct iommu_resv_region *region, *next;
+	LIST_HEAD(regions);
+	LIST_HEAD(drop);
+
+	of_iommu_get_resv_regions(dev, &regions);
+
+	/* The IOVA is 32 bits wide, see rk_iova_dte_index() */
+	list_for_each_entry_safe(region, next, &regions, list) {
+		if (region->start <= DMA_BIT_MASK(32) &&
+		    region->length - 1 <= DMA_BIT_MASK(32) - region->start)
+			continue;
+
+		if (region->type == IOMMU_RESV_RESERVED &&
+		    region->start <= DMA_BIT_MASK(32)) {
+			region->length = DMA_BIT_MASK(32) - region->start + 1;
+			continue;
+		}
+
+		dev_warn_ratelimited(dev, "ignoring reserved region %pa+%#zx beyond 4 GiB\n",
+				     &region->start, region->length);
+		list_move_tail(&region->list, &drop);
+	}
+
+	iommu_put_resv_regions(dev, &drop);
+	list_splice_tail(&regions, head);
+}
+
 static const struct iommu_ops rk_iommu_ops = {
 	.identity_domain = &rk_identity_domain,
 	.domain_alloc_paging = rk_iommu_domain_alloc_paging,
 	.probe_device = rk_iommu_probe_device,
 	.release_device = rk_iommu_release_device,
 	.device_group = generic_single_device_group,
+	.get_resv_regions = rk_iommu_get_resv_regions,
 	.of_xlate = rk_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= rk_iommu_attach_device,
-- 
2.54.0

