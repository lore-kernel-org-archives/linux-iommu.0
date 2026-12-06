Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536660;
	b=WftJxW8XVVTVXnDUzKRYIjgIu8eToVCpJSDG55vFHyzk0feTU6HRrUbAlNIzGXvzK3Ln
	 kRqaGBoLOpoIMGiABLy9EBxHo8voFjHhEziXrPMhGBdNtHtqqJosxMoHxfh08Q7MqONgk
	 g78GIQJEU+RzwUFeJCzoolAUICrIHPlWk9Wd498Imr0dpQuogF0TOjWixbtu8wXDUE5ID
	 U2Gl/FTcWcBMjTDIrPmSdJnqRWzQX406wB0FNIB7gn6NLoL/XHXqXfIZ7iXWoaz9UDzgW
	 bLCQWgO7F4tJceV6Wqrc4Cfh9IeF1n/7+GmooIR/6jJ2vkI5jbOMQURxKecBI+gJlGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536660;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GsEW3ibcHuSPVvsQ2PJhr3V3f16EZKkDSKFin17Vvug=;
	b=Bln6uPZOJy31UvNF2WFEt1MqIZm3+UJ08u4MCQio3IBGw8nkhzRG+TeywgrpL6dnjqB3
	 IbeHDijm+W9j4XBf+KYNZmS384GTgxNBuTc/ZtY8hJSRIaPh2B7SJjWrxzWk1mhKKXLIm
	 E8BMrqA52gzlMXiUuU4kSHpP5KsxBZk/E7Xlr20m/ea2Zs1XBv7Vt0mFWXMbYxXEF2uuI
	 TJhzKqhHJTfTkQ0HImX62R92O1Hs8MkXAMVokZGYr1buQ+uLw4OjeO74P/EIB/PcMZRil
	 4o9nQWFfe+lYtDpQKS0I9QCmlqz7+8zvtL+2+OXWbbO1VfcGL8cETLMune6vRDvC8sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PR8MQ66P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA06606A697;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PR8MQ66P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536659;
	b=MM0zQHFs9fpW54lQqvOhEgY3cwuPwFZ2koLSXVys0XevSqUkiWFbgxBRMgjGSrYo/qak
	 2dpw7faRpaKAemsmCzDBI7B+BAg54yZwrob8cRPMXDw3HsWtuuf1IjLVcUxgV/jB4RAPy
	 nvRVADqOvW1Dz+GgjbElpXoKRni5bTUldExj1WQL1nHO4SqT4aJSvWGrnU6trSs5ow0FK
	 w6Qr8gtav3VQ6qu6+y/g0XrvO7N8MweIXp8VjghAy4hPK2vHpxXa4ajxGgOG6iC4p1cVq
	 ocywAlTTdBVTVxvVLF2/brwsLzwrE9bz1D33lRe47a0c74nEPHSHEgsLRvd7le84fHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536659;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GsEW3ibcHuSPVvsQ2PJhr3V3f16EZKkDSKFin17Vvug=;
	b=Vc36t0ponrtxJ6tCXDY2hWmx/UKM5nGXfd60Ud52tJV5FjrjlAl67mDPaQdozEH1CssX
	 Nkoeo6BYHNWKoGhw8Ujclxni5+PztV+PR5s4OI2LL2HWoaXE8DTwFwfrtRGtmoRl7rHx7
	 XRnOYbEqay8csJuOzfNF6KtkuYCH77jRd+gwzwcSTMMPoc/lyCikrR2cSwzmA1bmAwM0K
	 FvAV0bXUMllCMywsmIh2TDZ77g/F5yDFij6hkBVEaX+BUDzCkfvTUS+tyrVNKc72fcuiD
	 pRfxACQcUmWUsZgt4yKFHIua4vv5zDYfUnLKa8iaM0WVxnQn8ksGogtV67wfD0V+1bQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E98F91F00A10;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536659;
	bh=GsEW3ibcHuSPVvsQ2PJhr3V3f16EZKkDSKFin17Vvug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PR8MQ66PVm7THou30xSX8+S9x3eVW3pOb+GQFvb0e1vBdWhtAR8uzb2DCoWGIzUPg
	 xMwKTEe5oBfuc5XJtCqDSHMBSQd6lKURBzigk7U69hBO4VlFKAaNgNrMNveqiUGnmG
	 BJAikn/6akm7O/FTC5V/NDBKEdib+uFqXIw4Ucv0G3qK3l/jrCYi4rjChMgNGLb1Mz
	 Ucp8DFf3vqA2vFS1jnfKLeaTvVXiqwCtMbLCBG1axFZfEyDoZGl2WaQeRxM5jWwxwO
	 sn3ATSMY2qFRSy8UMU6AV5TAqAvKiyJAqF7Rn/4PGfEeBYdNgRIGeYxE5ur7ijVahQ
	 hyWCgV23lI/ZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70BAB50619;
	Sun,  6 Dec 2026 05:57:38 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:38 +0000
Subject: [PATCH v4 03/18] media: verisilicon: Complete the request when the
 VPU can't resume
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
Message-Id: <20261206-hantro-robust-v4-3-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=1356;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=RXpUGYCb74tFccwbm+tGoG+u+Xxx/phv2/1MGWCVEiM=;
 b=gbk97s5alQdqg9cF/UZari4t9rZLRhWFZoJfqAooY88+ozV9HUO9rz4gYWdufLkVVmPk8VBwW
 MWFU+GOf4E+BqQtWo5iDuk4KhuOZ2m5GqAsiZ/MJkHGb0mn/fZ1Rj55
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

If pm_runtime_resume_and_get() fails, device_run() returns the buffers
without completing the controls of the request, and the request stays
queued forever. Complete them on that path.

Fixes: 7d47b45dc590 ("media: rockchip/vpu: Support the Request API")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index da9813c60cf7..fa867168b947 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -203,16 +203,20 @@ static void device_run(void *priv)
 	dst = hantro_get_dst_buf(ctx);
 
 	ret = pm_runtime_resume_and_get(vpu->dev);
-	if (ret < 0) {
-		hantro_job_finish_no_pm(ctx, VB2_BUF_STATE_ERROR);
-		return;
-	}
+	if (ret < 0)
+		goto err_cancel_job;
 
 	v4l2_m2m_buf_copy_metadata(src, dst);
 
 	ret = ctx->codec_ops->run(ctx);
 	if (ret)
 		hantro_job_finish(ctx, VB2_BUF_STATE_ERROR);
+
+	return;
+
+err_cancel_job:
+	v4l2_ctrl_request_complete(src->vb2_buf.req_obj.req, &ctx->ctrl_handler);
+	hantro_job_finish_no_pm(ctx, VB2_BUF_STATE_ERROR);
 }
 
 static const struct v4l2_m2m_ops vpu_m2m_ops = {

-- 
2.55.0


