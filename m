Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536660;
	b=D+33TDFzxBVIqZ9XaSlX5zCN9AWN4obGR3NZzDRa0++Z32jhf8klK+odU9P1NBciXYwi
	 upUUaxE2yPC2d7zwqiGgU+K2esI/Lz+p/y67Mp6pPHGJo1fCLz/vnheHcuSPidfVGzI/G
	 uXd2SoV9fffwXMKFvidkT4P07+rGzY7MJFimGHU0rVRn23KwT+Cghrbqb9NNe623Kg3W8
	 F/DcUCVySCSUeWS+hfUy9T7Tq+Z3HYw8boELV8rrCX+RVTiPgqyGa11CNEAxuEz0iO7+4
	 rgU+uiWdlBlYQhAdjIx3Gqp0yu0eeu5cTSeHMFE6L+Ha3nUryq3vBE/ZZhAcEiml7MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536660;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ut0EGVEu9vD3SVVet5Xyq+Z5TBilIVkIZsJGq2Nw9UE=;
	b=L3ueAqRwr63MGlKHXqVmod2ZoR54+CEWPq4Qd8xuO1Wtqb+gZT/VgZSsutpgHYF3DQZb
	 XYVBSE1TojTe9/XkqVaw1qwtvCrRzoOCBEuZgwj4Kga5a59Gz2UOvRkrDFyEkDUKLfJyi
	 lu0CUR6etMN3M02doLMzaTE/CMw/3YxJngXayXpXHitAWIjmT+pMswkFKV+oXoJi5joWM
	 XC/5dqCSCy9dz2KiA0salgsv1SS1/Y7YJrdM22NKhik0MYpzWbma/Vt1Qh8lsYJ2LKxiN
	 DPCgc5ncGpSw3bB/2A960rYJ/A1Tj9ZhQL/6c6qmI7P0ADZJuKIfySPdANmtlbj0M7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HmHT8/ta";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DBF606A6A4;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmHT8/ta
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536660;
	b=ZvsC6JJGR3+gRyTYum3MtsiGeNE5MS15zLeNlpeEWY4tBJy2bQpDt2yCggYW07ys6MC/
	 NaH0dkj9/ZY1QGd1B+3dsoRmF6gtZxJd7uAaxQE2cd3RdWY3lh84RbEP2JOAcawt+slF6
	 KW6v5qwzNYAn8IPHdJORY3btrcir2M9zwa987aR8M/+xWM5AkGfqjuJMTYtiH50S6K5bp
	 7I9E/Vl6ctxQQdvFYIakzoC+5viaRsIGGPhPUMHvRzVMAn46LRxjVmKhK/rEXVG7zzgF8
	 KLUtmwkOdbOgrRKqaN6VcBhpQ3h+ndsem7/L8P9nGYBkgh95XlWUw0EpPt0+xon5OeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ut0EGVEu9vD3SVVet5Xyq+Z5TBilIVkIZsJGq2Nw9UE=;
	b=2Gvz3NUwM5r+/huqmBYVvqWbv6jFWa8EpJV7+OufiSjY8MoFdIdfVB/IzpA6uKc3nXXP
	 cCBfyvUL0hTCq9dDN4iFcC1fQAX5XUXgugktO7ZsFSfyxsX3bFEoptaIkqBwI+tKrPX9k
	 4yA7k8/KSDuQQgZhhcSEAUMOcA4m+vXrf6ahryW5I0eU096J2A0wfkR3Uo9q8pFWXdrfr
	 vx3hyidbtHAbW+yKfcY7JrEfo5BOO6gw1qyZKJ1dy1lkDGa5EYj4JeFZVPbqPzcolvace
	 ugb6b77cO5x+lziXUi11llPDWkJbNC6xYwmZm95o3C+uCKIr8DsIeQ3wpqwGdbeVcdw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE42C1F00A07;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536660;
	bh=ut0EGVEu9vD3SVVet5Xyq+Z5TBilIVkIZsJGq2Nw9UE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HmHT8/taTC19jGKxF4N6u5rUSNKMyEjv+JUQoq8p63JaMTzE7OGJuhJT6w/hzM9kI
	 wrbFQZ9DG14Xu1U1U7h5UjMWcs2SSkd4yxIB0KX/NCpiY2PvWG91sONWbD8gUMt5N6
	 to0wlUyABfSaLSn2IqRNiY+4j9ssef0no+7EjF91gcMNDWg6sH1KLX5nFll/OINBOU
	 v8ZNnTqvjo1XNi8nxlNpEbu7LJswpFPu2cbnwQiyACxaqpih4XjN+IebMrYQPm8iX7
	 O80MvOjucqXlRT4zVzCpHNMF3HznE1k6ZURB0ygBiuK7EM1u7iiHrbF9yUZ8BczJ2Y
	 GBh/hgKa2GV0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4669B50615;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:37 +0000
Subject: [PATCH v4 02/18] media: verisilicon: Check the match data in
 hantro_probe()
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
Message-Id: <20261206-hantro-robust-v4-2-b99d33a5ec6d@gmail.com>
References: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
In-Reply-To: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-media@vger.kernel.org, iommu@lists.linux.dev, 
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Sergei Khomenkov <shomenkow@gmail.com>, 
 Tharit Tangkijwanichakul <tharitt97@gmail.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=1634;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=hGC/9KSPnSqrJ1lj/sXBeZHE3f+vWfnjZ+J4buExsAA=;
 b=/2CB/GruUwAG0SL9+RErs9ngNLjn8eO2FfDGKAeWDp3yOwS8yqz5HH9OQYTQx2IZggTyd5z/c
 UNmxGiHe5syCDpzzv+8zWBsEoOZqoPjQGnaPznsttg9JNwHCiD16OLx
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

A device bound through driver_override may have no OF match, and
hantro_probe() then dereferences a NULL match. Use
device_get_match_data() and fail with -ENODEV without match data.

Fixes: 775fec69008d ("media: add Rockchip VPU JPEG encoder driver")
Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 5c962847fdf5..da9813c60cf7 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -17,6 +17,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/slab.h>
 #include <linux/videodev2.h>
 #include <linux/workqueue.h>
@@ -1099,7 +1100,6 @@ static struct v4l2_m2m_dev *hantro_get_v4l2_m2m_dev(struct hantro_dev *vpu)
 
 static int hantro_probe(struct platform_device *pdev)
 {
-	const struct of_device_id *match;
 	struct hantro_dev *vpu;
 	int i, ret;
 
@@ -1112,8 +1112,9 @@ static int hantro_probe(struct platform_device *pdev)
 	mutex_init(&vpu->vpu_mutex);
 	spin_lock_init(&vpu->irqlock);
 
-	match = of_match_node(of_hantro_match, pdev->dev.of_node);
-	vpu->variant = match->data;
+	vpu->variant = device_get_match_data(&pdev->dev);
+	if (!vpu->variant)
+		return -ENODEV;
 
 	ret = hantro_disable_multicore(vpu);
 	if (ret)

-- 
2.55.0


