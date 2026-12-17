Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524694;
	b=422aKZpNEnXQZ6G2CoDnKBDl9U/RPPf2xIJdDUg/nsVsUNNaqi27DyFGDERcQEGkmIhQ
	 wBvdE/nA8squwhcEnReL8C1hNgmbE/JFhG1jrzK2+W1zOJKte3PgDSq0j1mrwPRMmTBlh
	 hDYI4ezgc6hZgmgY5UL5q67o33ECjTsPxe+Kg/KhXXrMsBcUbjuDfLNx/v1XuMUZcjw3s
	 z8p0MlXaS/JvdvkDk3I40Gp5EFRq1qx1SkdY6G31x0WN/0Cbyh7TaBa3DJTQmvP83Zam8
	 jct7FoUqIiiuP6JLFOX9bnU6QNYTn1c1EeblY261WRgrGOPVu8xf6IgteibVwO/kBrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
	b=fWsvbJ7enKW+GUXJwNy4uy7bX9N8xLOI9y3It/UBswbP9L9PNYWJhdMeorDlW1xQCYDT
	 XrK8V2tvVR5J3rQ/EvzOSf6VMlk3+ansHrAdXAuAGBb+KQkCrNuPKmF9+L+lhAUmNtvg6
	 WXFr4kREjN1alAv3+i3tfkfcFTDQHD/E+5tJytwZS+O5SXSx0O2IrRChYv6AngBCQVUlu
	 MyejFm+DBwnkNi+gVN24spaKmCWyKPLNo3Crjc7uCTgGuh1NhDh9Kwp0WpH7WqxzsouQv
	 rIBhUAntmpmC8ptzMqKf81WR1qNLH8Y36NixIlMJQIKRi0rLXkH3QSWkfDRGpohOUjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqvRuHdY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
Received: from mail-ed2-f5.google.com (mail-ed2-f5.google.com [74.125.228.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAF2606A689
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 16:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FAF2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqvRuHdY
Received: by mail-ed2-f5.google.com with SMTP id 4fb4d7f45d1cf-6c41c2b12fbso357126a12.1
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 08:24:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524692; cv=none;
        d=google.com; s=arc-20260327;
        b=YsniVMlxpExPzs4fTgYxWnCFqlW0Dh8Nge5spX8vewGVM9tTNz4tT5e90HVTrmc5yK
         paZxXT7XraDpWnzQrLUW3eACIjKXKxLcfuIdlq1WfKaZm5A9m6iZ/4xWbPTbreQuv1gB
         DYsPfAfBywYLpySIL6cZnBFuqTYUq+0vcKBeSJLZmCokYok2J1cvjld3BaYm0T2eppzS
         paf2narFookRQApvPNfKujN9ljTJTW18ycFIaQqCORpDTR9A206/eoRzBoqntQ0zvozZ
         zZAoQGveGk/ob6uOMUdGTS98+8nT8DP/8Eo7hLrezCyHq/mQcxz3TbgWmhQ9E0qknEcH
         PZeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
        fh=j7azH8Q3vz95OTMu0nlKOhY1nYvCqrPM7xXGZuLhVAQ=;
        b=la2o64R8Hi24Pycq7PKHMtowxHHn6SzKOeBzy51k8ISo5U9vzVVGpy501VPel6GsIu
         lwImk6qjmTQlzqoOAi3AivvezIo8dbQHsD3sAMdjiHzeA7U7t+YnNfI0GsQyJfO4YxYt
         HtiYnA81IU62QAOtrlQuAAmNNChGSoktuYt2Dpcc1b+M3GtdgfloLVPJwcuN6/7R/4+E
         3AFLLyffbyFM+CTcusF9nORaJXnG/hR1hXtb2xLEZa/4Ad1aXTssZUzjMEQGNcWgtP/f
         qPfoz7jra3L28GzbTlLRlkJGhcIFiI6YVw1PmnPCkprGbKMBzK1lJeh+ndBcLqbLUw2b
         PwOg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524692; x=1798129492; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
        b=GqvRuHdYyPMNL3e3Ta9/SX219BFDDbdOS4zz9k2Z7GdX6Hbw5oIzennpD93wV2RS5d
         NFe8gHwByNXDuS4NrjUX8VWD5ApIAmG8kWb0F1neF4rzasvH+wSDXOwKY6uZ8haTUEh3
         Y8zdDQM1K/WAVSbg0vO/GmP6fBN+cgljc/13HYyjp56aU+9ELApHcWMuUONkjxOMMM45
         H4UO0YXfmrBCIldP3xOYx9BrGiWp6O3V9Sicm6VNsbXLFjY+VteG8iNIO6QbUjiEpl0F
         5Sbl0PWx+YWqxBKGTVk8jNHplUGJlgPnkmr9nfyrVli9YhZUMnGykW4Vz2UtKbCr8kNx
         EL1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524692; x=1798129492;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hbK8G5S2jrCFdp19sS9YCsh6j2yBVfd7GQgWIms2dVo=;
        b=16d8WvIRR5yxWzvkmgOdxA5FGb94sWjcnRjgIOIZdI5Em/IU+e8EnB+vdtyTBqqA5Q
         qQTWNXRaSiTkbiKanIObHn2yyS3E3VmO15iwIkjwTwj+a74BEYHdyRZhnu/+BfLR8Ijl
         fJ4wUHuIMb6JpbJcqysxi7g3Qiz46mlU3VHigeEpJ9EPwCT77J6wBHyyk/k2to4pSW0A
         EOMkB19ggYRoH5WOlheqBo0NgCfBzNVGiOKQRPUvBn3Q34wCmujqSPmDzEQviHQd6g88
         2Dai/3O5kYpL3ySO4XYjv5yqNja/Bt2qTk8U0fl9rN8M208aD4aRHJD9mGSWS5SImGbi
         sP0g==
X-Forwarded-Encrypted: i=1; AL+hErFPwDRonstKAx7ANJAgBtkflwJZ/xH93ILaaJdrvQxJwdXzFq2OAtIqYA+yZWrFjCE+O1ZoKg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGa8rNu+C0p2UnYhHoFU7zKGIqUC2b7zHv+vpeTXnaLyTREVRVf
	5zDnHvJeTS4rpybYQmFTrEpstABMFT7/Wai0nDpDmBwzAmAJAP7ntZL2Kx31p8du8Wsu5By+jsn
	SHFbvLrQWbUk7Ftv/l2NT0YRdC1DCyiDNNV+wcSzlFTC66mo=
X-Gm-Gg: AZFdTZdoEdFaXDxc7Wz0RH6qHY1x7/U8yLiMqYlLbIZcEx9MOPPO1iNGSoX5Vhb7o7d
	5lb9E5BUGB930+eJWvZ6J4hJAajXiasbglMxHCGkdzCbklRDAFqaWaHPKWufK1A7o78pwxh0Fsf
	6RqaOKeP5LE+nynjpSUIoEYAIpL5EMKTcqTk7EnAml8FG9x7VcwY+ecOUKoyYClr1jUdGUN8ZiU
	czmH0q1Ot+ktspB+HGOjWavd+zT+fvJNfUW/FN1GduupTjknRj7A86Zg4vRGGLFMO9GSndyUV13
	3UMxd1rFySDZ4mGtAiDFbvKwwXM1xLK37CCmZo7BdO0Spu0DJYJ3VL4DjfQtbjK/UQbVTeFAEG1
	eexTZkiI6WTZHdGHiFG/0mg3FsfNfBRHvXFyr63f42A2MjVbuMjNf/scdDA==
X-Received: by 2002:a05:6402:c542:b0:6ba:128d:24c with SMTP id
 4fb4d7f45d1cf-6cb35d3e226mr1014466a12.34.1797524692288; Thu, 17 Dec 2026
 08:24:52 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 11:24:51 -0500
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Thu, 17 Dec 2026 11:24:51 -0500
X-Gm-Features: Aa3M54rqW7IsDX4KwBxSSe1zCfq8k3RW64VoGzus-PNop6cxBzlBHA0sMnthz_8
Message-ID: <CANiBRxcAUNe-2Xz+daGksOb++ytEzLjM17_5e+ooRYNmd-TGCA@mail.gmail.com>
Subject: [PATCH] iommu/exynos: clean up runtime PM and dma_dev on probe error
To: m.szyprowski@samsung.com, joro@8bytes.org, will@kernel.org
Cc: robin.murphy@arm.com, krzk@kernel.org, peter.griffin@linaro.org, 
	alim.akhtar@samsung.com, iommu@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In exynos_sysmmu_probe(), if iommu_device_register() fails after
pm_runtime_enable() and assigning the global dma_dev pointer, the error
path jumps directly to err_dma_set_mask and only removes sysfs entries.

This leaves runtime PM enabled on a failed probe and leaves dma_dev
pointing to an unprobed device. Disable runtime PM and clear dma_dev when
it references the failing device.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/iommu/exynos-iommu.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 7c337ba..86908fb 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -829,7 +829,7 @@ static int exynos_sysmmu_probe(struct platform_device *pdev)
 		ret = dma_set_mask(dev, DMA_BIT_MASK(36));
 		if (ret) {
 			dev_err(dev, "Unable to set DMA mask: %d\n", ret);
-			goto err_dma_set_mask;
+			goto err_sysfs_remove;
 		}
 	}

@@ -844,11 +844,15 @@ static int exynos_sysmmu_probe(struct
platform_device *pdev)

 	ret = iommu_device_register(&data->iommu, &exynos_iommu_ops, dev);
 	if (ret)
-		goto err_dma_set_mask;
+		goto err_runtime_disable;

 	return 0;

-err_dma_set_mask:
+err_runtime_disable:
+	pm_runtime_disable(dev);
+	if (dma_dev == dev)
+		dma_dev = NULL;
+err_sysfs_remove:
 	iommu_device_sysfs_remove(&data->iommu);
 	return ret;
 }
-- 
2.56.1
