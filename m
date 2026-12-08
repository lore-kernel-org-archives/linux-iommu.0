Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=140.207.15.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723131;
	b=Ya/pT42eY9ph3XBw32RwJ8M2Gjjd9/eIotBTlKcxFuGT7zpEYGxA4f5uiS7UtzCVaAQW
	 57tHwW4KlwDuOkvNGwLCfjLT0Bte05c6RrzK9ItBBko8gzhZv8aVsHwpNwCdupjH8ARL1
	 dkXU4im8H5nhoaIKcnvA2lzpr6dRV+oNOvF3AT1bQ2g02q1/SkDbF1sESBGvxPxwHGMZa
	 LKMwSnmr+SXqQ2ohxHP2YHzDdOuyVeG+9S9lQtS5Tg70A3nmHRlGKAGWNFyi6H4k4bYXD
	 m3wxhKWh5tsP79u8QLToMEoBMqYeL15Hv4mSE2QmBH1g2fMdwxqqbkc3mgztuot1Eyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723131;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pQkRzvLl83lvxNIorD/wQEwY8dd/6/BemSjL2HW+dSE=;
	b=HWc97U7cZZmScWs9ILOmH1pbfdnM1IaJ9SOabkSOleFDXHmDN4e9pPi8y2Rc+AvG3tXZ
	 O/bU4/oLW7SaWvy0LP2OMx+nVfRxfTey6t3qzuuFdBtk3+SOnir2WzVGEJmMskzwXMcNp
	 KwETsUlj7jwZxybwjdsI1t7qdZBJdVhbsZs8Jrd9CzxxPZ0SAuM2LlnAJ1GJzK7dnX3Af
	 4982OcQevoi6OaRJa0alR4xU5dJ4Rt+nWLubE0hKDCHawJ6zZRkxdnhL0svJkQONuBIPd
	 kgReyCd7U1gLXvXgZtIo+ToWz8fJnt99GLawOo8HCi50qVGoTTYqCLogvpfP5mibNeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	dkim=pass header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=aYXbJK13;
	arc=none smtp.remote-ip=140.207.15.114
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18765606A32D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 09:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18765606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=aYXbJK13
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
	s=smtp-int; t=1796723234;
	bh=pQkRzvLl83lvxNIorD/wQEwY8dd/6/BemSjL2HW+dSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aYXbJK13IJRt7pRqTKpJlcYpZ4tytD0JDzjI3HkErAxw7U8xPlIoqBnsX94EWzY6v
	 wb1N8/gpJ8e5ls/8qQKA7Uq/xmab9oLP6WZ0O+LNSk3r1gQPpgQSDuEW+/Ez9pRfGJ
	 +CvqD5LIIr1a9BKWZ5m/y5X7w7KKxkEadYRwznbbmEKzuoSgqBvj2a+vdxUZhK1EuM
	 bSgAA7AQz1Hsp+4MZBzH4+n8R4eOL8S8P7N3r8GfyDTJZ2lki8B98T420X46XBT0/K
	 lSjqlg1oCo/cFW1iGMAr6eX3mvvIqlGN0yt/Q25L+Eye4GtZ3BQDBfRXJev24JKpn7
	 jrOo+wWuYrLig==
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: boris.brezillon@collabora.com,
	steven.price@arm.com,
	liviu.dudau@arm.com,
	will@kernel.org,
	robin.murphy@arm.com,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	gary.yang@cixtech.com,
	fugang.duan@cixtech.com,
	daniel.almeida@collabora.com,
	aliceryhl@google.com,
	p.zabel@pengutronix.de,
	daniel@fooishbar.org
Cc: akash.goel@arm.com,
	karunika.choo@arm.com,
	lukas.zapolskas@arm.com,
	chris.diamand@arm.com,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com,
	cunyuan.liu@cixtech.com
Subject: [PATCH v4 2/6] drm/panthor: Add optional external reset support
Date: Tue,  8 Dec 2026 17:44:16 +0800
Message-ID: <20261208094420.1363742-3-cunyuan.liu@cixtech.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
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

The GPU on CIX Sky1 needs an external reset before the driver first
accesses the hardware. Without this reset, the GPU hardware cannot be
accessed correctly.

Acquire an optional exclusive reset for all platforms and apply it after
enabling the clocks during initial probe. Platforms without a reset keep
working through the reset framework NULL handling.

Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
---
 drivers/gpu/drm/panthor/panthor_device.c | 13 +++++++++++++
 drivers/gpu/drm/panthor/panthor_device.h |  5 +++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/panthor/panthor_device.c
index 9687c59de350..a3a32abec5f7 100644
--- a/drivers/gpu/drm/panthor/panthor_device.c
+++ b/drivers/gpu/drm/panthor/panthor_device.c
@@ -229,6 +229,11 @@ int panthor_device_init(struct panthor_device *ptdev)
 		return ret;
 	}
 
+	ptdev->reset_control = devm_reset_control_get_optional_exclusive(ptdev->base.dev, NULL);
+	if (IS_ERR(ptdev->reset_control))
+		return dev_err_probe(ptdev->base.dev, PTR_ERR(ptdev->reset_control),
+				     "Failed to get GPU reset\n");
+
 	ret = panthor_devfreq_init(ptdev);
 	if (ret)
 		return ret;
@@ -511,6 +516,12 @@ int panthor_device_resume(struct device *dev)
 	if (ret)
 		goto err_disable_stacks_clk;
 
+	if (!panthor_device_is_initialized(ptdev)) {
+		ret = reset_control_reset(ptdev->reset_control);
+		if (ret)
+			goto err_disable_coregroup_clk;
+	}
+
 	panthor_devfreq_resume(ptdev);
 
 	if (panthor_device_is_initialized(ptdev) &&
@@ -553,6 +564,8 @@ int panthor_device_resume(struct device *dev)
 
 err_suspend_devfreq:
 	panthor_devfreq_suspend(ptdev);
+
+err_disable_coregroup_clk:
 	clk_disable_unprepare(ptdev->clks.coregroup);
 
 err_disable_stacks_clk:
diff --git a/drivers/gpu/drm/panthor/panthor_device.h b/drivers/gpu/drm/panthor/panthor_device.h
index 31f9341b5aed..562606be9093 100644
--- a/drivers/gpu/drm/panthor/panthor_device.h
+++ b/drivers/gpu/drm/panthor/panthor_device.h
@@ -21,6 +21,8 @@
 
 #include "panthor_device_io.h"
 
+struct reset_control;
+
 struct panthor_csf;
 struct panthor_csf_ctx;
 struct panthor_device;
@@ -169,6 +171,9 @@ struct panthor_device {
 	/** @soc_data: Optional SoC data. */
 	const struct panthor_soc_data *soc_data;
 
+	/** @reset_control: Optional external GPU reset. */
+	struct reset_control *reset_control;
+
 	/** @phys_addr: Physical address of the iomem region. */
 	phys_addr_t phys_addr;
 
-- 
2.53.0

