Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365479;
	b=hYjbv7EaWHdif1aynNZg4XbjNrsoZgBEL7/CsPOh4MEv4zbz1RZEkZhS0SEG9RUsRs/T
	 tx2LNtk3cBOMdejh85pXmzS0JMneYvwk3A82u5Mpe15J8QBlbqowt8uo5wtApudoO3nJv
	 TUqsaJ71BmYnZVU5qFMxvLvS6Y8A1RgmIP18PmzYLSc0+rqyhEPtSrygZvQf9sqmCjw3u
	 ltM8bkMb5ntR/O3/u/EAY1a6kfT0Wmnu7FRgkmIF5saBZdwK7xjtJhaWEd0/+fkBPLhkn
	 17IncWHrXrU+35fuRMYgDlfMqYGlfiCi8FJDuSl5k1vVue8w23CAYW9C/PCzEMIWD9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=;
	b=V6e1MTQ8vN6HjLfSZYca9VJqzR8+Tp+Av88jba1ZHRWlVXJGdnPrBTrXE3IRrNTK1+Fn
	 GtARil8EjbPSE7h3vnYzsEvP6raNF02WwxU6mqELffvEKEDd94peGI/SZAPohKPJ1pTVU
	 CoA3/9zrQhCx3qUgA/mlrUe1+sH0DyyaJ7PUKgkEqL9dbthY22c5afus5og6oSG6U57gC
	 X93aH95FaiapD2mtYs0Qow4GZfJWoRQK/LxYLyYDUEe14wexPLTkNqUKsSdAdCs6O6DtX
	 a8Ro48xh2Tys4Mn8Qt4Pta/nwOcKgkIKTtfi7SvrUxC7cil3ROP4ExepHPmoenkdyEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jfZ/3Ab4";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2BD606A334
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 06:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2BD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jfZ/3Ab4
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso4234975e9.1
        for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 22:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796365477; x=1796970277; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=;
        b=jfZ/3Ab47pa4jMomNvFElxpeQCwRliwBsr+Th/QY8R7VYfGvR3z/a10tvdYOAkhk0w
         1JR9hmHKGUpmo/9r6J1EndmQaYauMiSjCSlgF2b5uCoUDRhoTFAMiiILxwdsMPNvUuxq
         beI8huxfjYOPmcTNu4E+GtljLOMzTpXd6djM2vJ+es3jaStzStpyNZXSkx1SiS0gtn/4
         G6WLviVeFIjnakx6h6LSzAcT05Cvkakbd3Q6r0O/YD34qeJKRH79pllT/SjqVZR8bt36
         qISsJDv05XR4EALGmupSHjv6jJhVjm1OsVEClixfVhqqo4QHkGUlw2BXCH6f/SoFEEI4
         0RbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796365477; x=1796970277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LzrKsuoICXXoMgiZYQxYpQgPOdmNLCb3Hb+NSWDs8Ls=;
        b=cs8eqBHBPp4Ual+oqRjFPZsf1OTGGd5zlCvAVCuNk7TyIu/tSmQ7+TAMiW8cRbRALC
         bKv/i5FOpO/Bb+wrEoS6gAWkbqrLCXYpYIytr9hfb/qq5l1elv1eT3gFzLyROTOdgzBI
         bP8wyHd94WtdurDHIb8Ey1Q3UF96vsxH8mI1IzftF0acvSZNuh7YtdPT8mD+Mu+gHdwx
         mfNFKu27/Qxa2uqAW7JFyBPr2rm9pma3vOENBD3QdKawaGgEE1LT5lCWViOkmnQwq2Gp
         3s7HJMtMV+x/hNWazAE6jWBKWw4DWcJN6pcjiUQTOfZ1A93WzNik9weft3N/TH5ZcQ0w
         ogaA==
X-Forwarded-Encrypted: i=1; AL+hErH1LwO18dw7dLKKLW8+rmL6P3G1+52C79EEmrNspi7689sSN1JbOR2xIm8Eb2CPzUGa/YiNHA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/23LkJEspOLG4wDcA9lIvae8rqTjYXM7IWvRZRo6tA8VdQMwoG
	v3YRgIzFTIRTiawGbVsVqQ9qqtsiGacJ2U1soOG1h8BP7WL/HTs7Zc4=
X-Gm-Gg: AZFdTZcMxBrgt9qLirkzgq6nX7nYE5nPEY3yFPJlJUPtphqZn9qQlEM0jwbXdXcUUTW
	z/4/v2qzczw3d6h5+Fbz5183bGauC2TtvRWO9LdbBHZEKPF7GWYY76opggAFWHu9VBGTZe2vh/7
	Aq3TSUcNdOaRCtPRRvVoqjnoyL5SeidrhOgXkb72WG5wQYe1RfN93hTwq9dCnTlQ6YY8A4X5pY9
	0Gf183LdSG3K5wjosciXCfCx4O5mseeOXTGUZ/g0UEAbFK/QrygmM9a+ougSmsDt+vX9xUQxkF2
	O9RosvhGR9rzODzo5tOh0PytF6faypdb0xmGCEzVK+yIII2k/EtrRkc190i7MBY9hiyjBxixByP
	pcdmKcTxdcjQiBdQwo6YC0Xn+Ri67iwRVhvOleL5gx3FPf3vBGLugpEAv0yYJhaNBOHXHxzNuo4
	NEAP5L5oPdVwB8/Gmrv8oqXK9ZEenAE6I3uyJz5K/Tyiq6Zqoe5lVhLx6gP6sCCevtDEsXNAi1+
	6XElbuUQ89e7REo4aZT7K/Dwy7ObvW1iI3Jtbhq/GNKlpzO7jviaX/TIsDcvz1jFxY4+l3r9fVV
	7LTE8/utzClI+OAGTmIY4LKtPdkbnr2AQFk5xWFSqP5uPUfD/iZcJI2dTWKW+X7nyxcZkHFtfLO
	9fHs2NzGtNUaTzde0E1Pv/SGt64u9+2ng
X-Received: by 2002:a05:600c:800e:b0:4ba:6d8:dfad with SMTP id 5b1f17b1804b1-4bbeb8cb08emr14793255e9.14.1796365476534;
        Thu, 03 Dec 2026 22:24:36 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:24:36 -0800 (PST)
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
Subject: [RFC PATCH 3/3] drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain
Date: Fri,  4 Dec 2026 07:24:10 +0100
Message-ID: <43f9ba0b26794fc58762d4e3188796fbf92becd2.1796334467.git.pavone.lawyer@gmail.com>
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

The driver allocates its own IOMMU domain and attaches a VOP to it on
the first CRTC enable. If the bootloader left a window scanning out of
its own framebuffer, that buffer has no mapping in the new domain, and
the VOP reads it until the first new frame is latched. On a ROCK 5B+
started from EDK2, with the buffer mapped in the default domain only,
this shows at the first modeset as

  rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810400 of type read

and the two "Enable stall request timed out" lines come back later,
when the compositor takes over.

When the devicetree describes the buffer as a reserved region of the
VOP ("memory-region" with "iommu-addresses"), the iommu core maps it
1:1 in the default domain. Collect the direct-mapped regions of every
VOP when it is bound, then give them the same mapping in the DRM domain
before any device is attached, and reserve the range in the drm_mm so
that no GEM object is given those addresses.

A region that does not fit in the aperture of the domain is skipped
with a warning. The mappings are kept until the domain is freed: the
driver does not know when the last read of the old buffer happens.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c | 121 ++++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h |   2 +
 2 files changed, 123 insertions(+)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
index ba417f7e9e474..aed22787c05e2 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.c
@@ -88,6 +88,121 @@ void rockchip_drm_dma_detach_device(struct drm_device *drm_dev,
 	iommu_detach_device(private->domain, dev);
 }
 
+struct rockchip_drm_resv {
+	struct list_head list;
+	struct drm_mm_node node;
+	int prot;
+};
+
+/*
+ * Remember the direct-mapped reserved regions of a VOP. The iommu core maps
+ * them 1:1 in the default domain of the device; rockchip_drm_init_iommu()
+ * gives them the same mapping in the DRM domain.
+ */
+static void rockchip_drm_collect_resv_regions(struct drm_device *drm_dev,
+					      struct device *dev)
+{
+	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct iommu_resv_region *region;
+	struct rockchip_drm_resv *resv;
+	LIST_HEAD(regions);
+
+	iommu_get_resv_regions(dev, &regions);
+
+	list_for_each_entry(region, &regions, list) {
+		if (region->type != IOMMU_RESV_DIRECT &&
+		    region->type != IOMMU_RESV_DIRECT_RELAXABLE)
+			continue;
+
+		resv = devm_kzalloc_obj(drm_dev->dev, *resv);
+		if (!resv)
+			break;
+
+		resv->node.start = region->start;
+		resv->node.size = region->length;
+		resv->prot = region->prot;
+		list_add_tail(&resv->list, &private->resv_list);
+	}
+
+	iommu_put_resv_regions(dev, &regions);
+}
+
+static void rockchip_drm_unmap_resv_regions(struct rockchip_drm_private *private)
+{
+	struct rockchip_drm_resv *resv;
+
+	list_for_each_entry(resv, &private->resv_list, list) {
+		if (!drm_mm_node_allocated(&resv->node))
+			continue;
+
+		iommu_unmap(private->domain, resv->node.start, resv->node.size);
+		drm_mm_remove_node(&resv->node);
+	}
+}
+
+/*
+ * Map the reserved regions of the VOPs 1:1 in the DRM domain and keep their
+ * addresses away from the GEM objects, so that a scanout left running by the
+ * bootloader keeps working when a VOP is moved over to this domain. The VOP
+ * reads the old buffer until the first new frame is latched, so the mappings
+ * stay for as long as the domain does.
+ */
+static void rockchip_drm_map_resv_regions(struct drm_device *drm_dev)
+{
+	struct rockchip_drm_private *private = drm_dev->dev_private;
+	struct iommu_domain_geometry *geometry = &private->domain->geometry;
+	unsigned long pgsz = 1UL << __ffs(private->domain->pgsize_bitmap);
+	struct rockchip_drm_resv *resv, *other;
+	u64 start, end;
+	int ret;
+
+	list_for_each_entry(resv, &private->resv_list, list) {
+		/* Same rounding as the direct mappings of the iommu core. */
+		start = ALIGN(resv->node.start, pgsz);
+		end = ALIGN(resv->node.start + resv->node.size, pgsz);
+		if (start >= end)
+			continue;
+
+		/* Two VOPs may point at the same region. */
+		ret = 0;
+		list_for_each_entry(other, &private->resv_list, list) {
+			if (other == resv)
+				break;
+			if (drm_mm_node_allocated(&other->node) &&
+			    other->node.start == start &&
+			    other->node.size == end - start)
+				ret = -EEXIST;
+		}
+		if (ret)
+			continue;
+
+		if (start < geometry->aperture_start ||
+		    end - 1 > geometry->aperture_end) {
+			drm_warn(drm_dev,
+				 "reserved region [%#llx-%#llx] is outside the IOMMU aperture\n",
+				 start, end - 1);
+			continue;
+		}
+
+		resv->node.start = start;
+		resv->node.size = end - start;
+		ret = drm_mm_reserve_node(&private->mm, &resv->node);
+		if (ret) {
+			drm_warn(drm_dev, "cannot reserve [%#llx-%#llx]: %d\n",
+				 start, end - 1, ret);
+			continue;
+		}
+
+		ret = iommu_map(private->domain, start, start, end - start,
+				resv->prot, GFP_KERNEL);
+		if (ret) {
+			drm_warn(drm_dev, "cannot map [%#llx-%#llx]: %d\n",
+				 start, end - 1, ret);
+			drm_mm_remove_node(&resv->node);
+		}
+	}
+}
+
 void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 				  struct device *dev)
 {
@@ -100,6 +215,9 @@ void rockchip_drm_dma_init_device(struct drm_device *drm_dev,
 
 	if (!IS_ERR(private->iommu_dev))
 		drm_dev_set_dma_dev(drm_dev, private->iommu_dev);
+
+	if (device_iommu_mapped(dev))
+		rockchip_drm_collect_resv_regions(drm_dev, dev);
 }
 
 static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
@@ -127,6 +245,7 @@ static int rockchip_drm_init_iommu(struct drm_device *drm_dev)
 		  start, end);
 	drm_mm_init(&private->mm, start, end - start + 1);
 	mutex_init(&private->mm_lock);
+	rockchip_drm_map_resv_regions(drm_dev);
 
 	return 0;
 }
@@ -138,6 +257,7 @@ static void rockchip_iommu_cleanup(struct drm_device *drm_dev)
 	if (!private->domain)
 		return;
 
+	rockchip_drm_unmap_resv_regions(private);
 	drm_mm_takedown(&private->mm);
 	iommu_domain_free(private->domain);
 }
@@ -170,6 +290,7 @@ static int rockchip_drm_bind(struct device *dev)
 	}
 
 	drm_dev->dev_private = private;
+	INIT_LIST_HEAD(&private->resv_list);
 
 	ret = drmm_mode_config_init(drm_dev);
 	if (ret)
diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
index 4705dc6b8bd7d..f107342527c6d 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_drv.h
@@ -67,12 +67,14 @@ struct rockchip_crtc_state {
  * @crtc: array of enabled CRTCs, used to map from "pipe" to drm_crtc.
  * @num_pipe: number of pipes for this device.
  * @mm_lock: protect drm_mm on multi-threads.
+ * @resv_list: reserved regions of the VOPs, mapped 1:1 in @domain.
  */
 struct rockchip_drm_private {
 	struct iommu_domain *domain;
 	struct device *iommu_dev;
 	struct mutex mm_lock;
 	struct drm_mm mm;
+	struct list_head resv_list;
 };
 
 struct rockchip_encoder {
-- 
2.54.0

