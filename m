Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536660;
	b=DCUX2/gXOFE9kar1x/xp3t1wbacP97ZlTZCXq+Nb2PE3VSv7KRn6J1WieBTOYWMRfpEV
	 9w7q6X6eoevEwCXOYUV19X70eiR3fp8yBVmhr27QN6tp2MaLJQHWtg8/9A7I0mePZsg+o
	 0kol6YWhm2EiIsJ5pAxEoA5P6/yUFoXAfxEhLPXyyFj+1izV4KkYFBGzi9vlFka7rWG3u
	 u2lRGFfZhMnlHQK/sm9dTfwaraKGzr+nFjcdlqIXDxlniJkw69C1Mw/khziPg0bId/Uz0
	 SkUAUmlh8tPcC5rJG3mbQo4eo3sqPWq/Y3Z1lCD/4y3fHeLZP1XHMZbwOuF7SHoaB8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536660;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MEJqJOk1ljAizmL/llyImqjUZGxc5i7caLE/zJrk1Zs=;
	b=tcXTyvbM21ZrRO3nP9zpVZOWr6V9M1m/kXb9RdB54SEQJt+xM+ZJRdUjCJAn29SShVoj
	 QW74Kla5dg3Wq4gV6lUhLDIZQxNjlpd27V6Lv7oc1Xs/teizmu7kjsJr3N39vp7N8vZPq
	 MslaiddbEGfyJDk6nGn8cPJz2VE8XBgUrOnKIiR9yMKhyGRnmXZ/PO+xn0HgHEUchpqvP
	 czKehc3hR1W14K6k7FZwTNuSjq77OgBWMNP4offoxugLIpr/AsZ7XJveEpEjeEC5eAl4C
	 eHlxzN1eapaMnPM7Pkzhli+AnfeFk6ES84lI7Ua2J5qZWZo6zDp+El+dn6vb5VwyDSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdNC+OYm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FDD606A6BA;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdNC+OYm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536660;
	b=HPHx6WIr9DJyQmRBCqCIOz81dRHOc9a/WTdrwOkN1vqrPSPGAxOc4ew4IU2tXJ52YToq
	 +BHnGgsO30cAQfJj5xKaU/cS7q3YCOfVc+BzUDOx+r4EbiVCkmq4y2WOkO9GRfFBqU0Dc
	 gzsEeMnJwN/zviryTZB74l9oahD7MQQFfsJEuMuGfaVaGViSKMO5pCjZrYndODYEv+YEr
	 /beFZkhSECIwR3DvK07fW5z2V2Oo8OAde4oCcWlale7XlVUO0sb550K9LTMGE8NU2k7dd
	 JfF4NfIVJLks220I2ixXlFlGT+f9lXQ/nfCrNEGZwTBc3d56aRqqoYRlyQQ63uQSmbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MEJqJOk1ljAizmL/llyImqjUZGxc5i7caLE/zJrk1Zs=;
	b=bGc7LtLHUYskZZqRVbdGdpWF+NqNVGRc6/q0vAs9JchXJWlzVyBSvClj1/UrxVtIwlT6
	 CSpXm7AXVH2L5ydmCGtWuUKCcH7Zo+0/IeC+yOb/M+iskQ7dqtZoIqrzdg49JmErQmu6g
	 ACSPYg/zE+vvgDZYfKyWF5Qt1j712QqcOEE/PzO0LrhHqsmJaXhgOXmIv+9RWAYKngbSm
	 ZqCqrzfYrYsvWyiZx47bU+6dBMLHUiWTSWIzPMxI8av9TJljj6Ehc/Nt9rZ+K7bbGWAOD
	 BZG+AP/fmwOH3RQiY6Qri8WTyB67GPBsBKO5BV4MOSaph/Svm1fQLHMkc4R0jWr/8xQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C438C1F00A18;
	Sun,  6 Dec 2026 05:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536660;
	bh=MEJqJOk1ljAizmL/llyImqjUZGxc5i7caLE/zJrk1Zs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TdNC+OYm3UoSRsFdDktaS+MqLsKEm8n50XjdFJX1aXeCpZ225xQH1Vk3jy1XS1CsG
	 8kDIBdkejGPNty0c9XYBXn0WQUfghg7aR5SUbHElTu0DJaQNwCsJL+ReyBzdECWyAI
	 I0cpsPrth2Ybbiu8TeVM8fhYkIw0VekrwQgFYkjfmNjqB93qM10C0FBqiQwzieDL1f
	 1EHjNtcg86k7w0oIxpY8PitzhiPh7YaNH8Nk0Ix/wty8bdMr0vzrxYXkawLX2pMr4R
	 3QZwujmHgukWCKJ0lTE8/vbxvQ02tRM5+f7WtMxcY4Q3KAqbvHxHeNRPpvOOutItL4
	 DOT0aYfkFtPEg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F13C550624;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:41 +0000
Subject: [PATCH v4 06/18] media: verisilicon: Disable runtime PM before
 unpreparing the clocks on probe failure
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
Message-Id: <20261206-hantro-robust-v4-6-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=4065;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=lb6ieJwD03fvWYlSSF3tmEbBaZCjCr5EVyt5MvAHGGg=;
 b=4hh6HiqptDSEjYCslZs6JyP8qBMBJ/awi6vjlfC7aNkSiMGtcBL9eUXvkFVaueSGMV/h8Wgk5
 L/+PCWO78vdDFzEVCAsetaNG8iXJVsLlY3N+utUgnrsoJgNK1PJR8gR
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The probe error path unprepares the clocks before it disables runtime
PM, so a VPU resumed through its video nodes before a late failure
keeps its clocks enabled, or suspends after they are unprepared.
Prepare the clocks before enabling runtime PM, and unwind like
hantro_remove(): suspend first, then unprepare.

Fixes: 775fec69008d ("media: add Rockchip VPU JPEG encoder driver")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 53 ++++++++++++++-----------
 1 file changed, 30 insertions(+), 23 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index a5d0c09a3534..957ed7a59197 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -1102,6 +1102,25 @@ static struct v4l2_m2m_dev *hantro_get_v4l2_m2m_dev(struct hantro_dev *vpu)
 	return v4l2_m2m_init(&vpu_m2m_ops);
 }
 
+static int hantro_runtime_suspend(struct device *dev)
+{
+	struct hantro_dev *vpu = dev_get_drvdata(dev);
+
+	clk_bulk_disable(vpu->variant->num_clocks, vpu->clocks);
+	return 0;
+}
+
+static void hantro_disable_runtime_pm(struct hantro_dev *vpu)
+{
+	pm_runtime_dont_use_autosuspend(vpu->dev);
+	pm_runtime_disable(vpu->dev);
+	/* Runtime PM forbidden through sysfs: the device is still active. */
+	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(vpu->dev)) {
+		hantro_runtime_suspend(vpu->dev);
+		pm_runtime_set_suspended(vpu->dev);
+	}
+}
+
 static int hantro_probe(struct platform_device *pdev)
 {
 	struct hantro_dev *vpu;
@@ -1211,6 +1230,12 @@ static int hantro_probe(struct platform_device *pdev)
 		}
 	}
 
+	ret = clk_bulk_prepare(vpu->variant->num_clocks, vpu->clocks);
+	if (ret) {
+		dev_err(&pdev->dev, "Failed to prepare clocks\n");
+		return ret;
+	}
+
 	pm_runtime_set_autosuspend_delay(vpu->dev, 100);
 	pm_runtime_use_autosuspend(vpu->dev);
 	pm_runtime_enable(vpu->dev);
@@ -1221,16 +1246,10 @@ static int hantro_probe(struct platform_device *pdev)
 		goto err_pm_disable;
 	}
 
-	ret = clk_bulk_prepare(vpu->variant->num_clocks, vpu->clocks);
-	if (ret) {
-		dev_err(&pdev->dev, "Failed to prepare clocks\n");
-		goto err_pm_disable;
-	}
-
 	ret = v4l2_device_register(&pdev->dev, &vpu->v4l2_dev);
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to register v4l2 device\n");
-		goto err_clk_unprepare;
+		goto err_pm_disable;
 	}
 	platform_set_drvdata(pdev, vpu);
 
@@ -1275,23 +1294,17 @@ static int hantro_probe(struct platform_device *pdev)
 	media_device_cleanup(&vpu->mdev);
 	v4l2_m2m_put(vpu->m2m_dev);
 err_v4l2_unreg:
+	hantro_disable_runtime_pm(vpu);
 	v4l2_device_unregister(&vpu->v4l2_dev);
-err_clk_unprepare:
 	clk_bulk_unprepare(vpu->variant->num_clocks, vpu->clocks);
+	return ret;
 err_pm_disable:
 	pm_runtime_dont_use_autosuspend(vpu->dev);
 	pm_runtime_disable(vpu->dev);
+	clk_bulk_unprepare(vpu->variant->num_clocks, vpu->clocks);
 	return ret;
 }
 
-static int hantro_runtime_suspend(struct device *dev)
-{
-	struct hantro_dev *vpu = dev_get_drvdata(dev);
-
-	clk_bulk_disable(vpu->variant->num_clocks, vpu->clocks);
-	return 0;
-}
-
 static void hantro_remove(struct platform_device *pdev)
 {
 	struct hantro_dev *vpu = platform_get_drvdata(pdev);
@@ -1304,13 +1317,7 @@ static void hantro_remove(struct platform_device *pdev)
 	media_device_cleanup(&vpu->mdev);
 	v4l2_m2m_put(vpu->m2m_dev);
 	/* Suspend first: v4l2_device_unregister() clears the driver data. */
-	pm_runtime_dont_use_autosuspend(vpu->dev);
-	pm_runtime_disable(vpu->dev);
-	/* Runtime PM forbidden through sysfs: the device is still active. */
-	if (IS_ENABLED(CONFIG_PM) && !pm_runtime_status_suspended(vpu->dev)) {
-		hantro_runtime_suspend(vpu->dev);
-		pm_runtime_set_suspended(vpu->dev);
-	}
+	hantro_disable_runtime_pm(vpu);
 	v4l2_device_unregister(&vpu->v4l2_dev);
 	clk_bulk_unprepare(vpu->variant->num_clocks, vpu->clocks);
 }

-- 
2.55.0


