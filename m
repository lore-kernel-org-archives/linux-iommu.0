Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917476;
	b=3poPquuPA7E11KoIKX5uF6Uxhz6Ey8jWQsuGO2g4glvOnDSktbgt7wYkPFDARcMa3PQY
	 ZWrZe3jTPxvga/3TVeOO0zxsa2t2c/HzAAXKydfmc58C/da923dKEJFOy86b48gZrwInH
	 TryIV/btajPNTIXBtp1PzOB3RZ/3rCQS0G6OGC7CUPu+gYeWYDo35gloLeJWo6XQtsKi+
	 LrApryxizp9lbdSmVfKvzqkTf+KqDD9fffXkr+msiHOECcauRI/adPf233p8Ez22jegyp
	 88h8FPYYWbactQszxn28J+CqcCRYt/tBcW1lYlTyzY5xlkS5Q/RaEV3AZzjdyQ0nxmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917476;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=sfgrZ6eQEoRli+m4Pi+uCUP6VrpkxnSieTYQBnAyyjU=;
	b=CsmhHiPXIrQzA2Dpri97P0HU+kMx4pMHYNFRe91V0vtzG0l54mnz88e6ruoCMyr4rBQZ
	 Ccc8Smhm4DuFKhAMovPUffz7hXfLLAKQVAz2onL4g+hDzHORvpXeSRte3jbuLLrfqGZpE
	 q0F0G8Lil3acI+ciXYGaiVwWMW5HNHXSQbLE6Yk4Mb3psHUZSb8hIpL2g2IrtSQm+FvR7
	 WLEXBAkzwGKabkQ1q2mibnOsK/FHX1tHbSkpA8P5PGS2yP7a4c31EJcyXDXwlpvNjDHnV
	 gPlITIE/dsJCEQqKtn763jszkyAhHROQSAF/+N8CzfdFT5mO9lvB9OqOz+N5QUZ4jBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gahingwoo.com;
	spf=pass smtp.mailfrom=gahingwoo.com;
	dkim=pass header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=LGztQs2X;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LQVUhNX4;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F78606A334
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 05:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F78606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gahingwoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=LGztQs2X;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LQVUhNX4
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8074C1400247
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 00:31:15 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Tue, 22 Dec 2026 00:31:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1797917475; x=
	1798003875; bh=sfgrZ6eQEoRli+m4Pi+uCUP6VrpkxnSieTYQBnAyyjU=; b=L
	GztQs2XKcVAgqvbdAE8D913jgLPKyxJxuNpmUfmhMalXoGu0zIhAhvRlfBNFHpKm
	Puyh5ZQTgGSfwXCsr51GZachX5nESevh6dyaRloW3ISIv7/rf4Qy10jp6d6/6wA+
	eY6WPRUraWSd7nlYfZULZGD5sHzDq5b2hCaunvUn8g7aFrj2sY6/yHq+3i3aCsHM
	ZBLyXppuyMVmjsqneZK21odsTUABljLyb4lSP78f+s9ngJT4jMwNjMccK2BY4lJN
	oLvs6MOux6Z0XAPn71cdPiuNfvmiBLhi/Y/2xpUOhLehzYEuIv/6xuCilsDh6SAZ
	T9TZsBzeVNWhmhYJlxWvw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797917475; x=1798003875; bh=s
	fgrZ6eQEoRli+m4Pi+uCUP6VrpkxnSieTYQBnAyyjU=; b=LQVUhNX4wr6Febqt4
	joa26fieNYUpaoJa7c5cREhGWj4Uig50e8eSGRuDRtfMPRhWcCNjl+/gvhpOIVq+
	A0sM7hh4/WNfNwbxdHzW/bUavrHnOxGnHK6wahAMFNQSI7C8h5mu7oF2bPHtP453
	ymTdoRH4VexM4NUHDEvR6N9o1Sb+fFNswAX5+xFZ3U/I6mxhvjEhouqPs4tHdtmt
	dWui7IIP3+UdEqmMihIIdhav5yM2fO2OJIx4/xrrGEBVvvD8YvPguuDqBvx3fnLE
	A4xUXX5/YPN5tldTI6TGy4pdwpKtnQWPZC9tw0IAUxppuQ0C9mT0UOHgJ42kEi5r
	Ednig==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917475; d=gahingwoo.com;
	mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
	rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:de58D11v7c6bXZLkH+YB5jRoLXcm07iZcHaOpnYPdu97qn6
	rm7TzIqBHxRTwFdm84OUnLVlBlOb3oMF84bm1UUsuVBjGZU6nzwCnCIVqgWQR4Uu
	THxKST1X/VJ/ha380LxrdI5kYTtLWR2QAuKyCM9qvUsBVXbHRg6TijuEnXkIw1+a
	onqcOQMN2GuDKv+wFGY0ThGTx8n7iUkIyYugn4CmugP2lAdkXAnXMz7SRBTanK6R
	jtsikCfYCpqUnzuHjpLMDLr4rpftOcv7xQ9SIGOieODzVgPbCLcKZ6O++8HfiRxC
	lcKFOOyuheCsMIPTp04gqII2lld75NzvilYVBJg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/+6WpNo8O2f5i0kYexDnpyQHPP4fItCUhJkfbqP65OA=:zMMSSXm7Dm9cYpqfne3DqCOAzMMiWFYxmjyZ8yz1vM4=;
X-ME-Sender: <xms:Igsqa0DbMuBmrjT3YtvkN4m7Saq9b7ctasBDM_oQNBQtozfbXCqvFA>
    <xme:Igsqa3xbfGF9S7Q6WsY5quyrorA1a_btQjYKkggG8QgE2RzX58ygZ1Usmjq4mP-HF
    KM_B85swnvQmhn8SsYCUCx7zjYFaoGGe3PLdAFiYpWxdHp84-ERNEDW>
X-ME-Received: <xmr:Igsqa84WFGjuRYaE4RKVfaJt7RMNzYwhY1AMwmxxuxpRzDHHxxOZYRUkfO1XN7PT9Q1n-C71a3lObXdtSmAoqdvt1BdTzXdRZR2m6ehw8g>
X-ME-Proxy-Cause: dmFkZTEPzA1swQ88Ehd6FM14p53xXpHX0MENPpo9qegbYDsx9maCM4zNNZpyX4oUmrA7e/
    LyodgKhrVpEc6Y4tzkRiSeDHNMwTj1fMR2Uz09Hw5VU2xUdxXeuF+UDz5NV+2Xj+rkQ5ek
    l/MRBs1uUjTizFtRHusNlqYCniw2DlPm9JbQyan/wm7KVlWbnknJk0otis94J28I57lo34
    xdy7uUokljyJ4VyFLR5vpCfXmaT23vgzCL2WhKrp7Op2wsgMaLBA9dBNqrno2wxEwNEqDe
    fHEbNxuE/C872SkANud0/xb/KM8MxyDXsotxivHvMkqrR2IRcCsC1VWVu12zRDMSjVSHT5
    wV30h1mrEieuHCaitl0uP+Q6VfQf3CzX631UgNPfWDLkZyIaRQ5OonJWdsIi53eorsyuoh
    9Z0TL0Mba3C9ZIZRpDn/DqWoFZllXBnHprcu0o/T4oMmpwxGry9VmJIGqVF9QtVKV8pgA2
    JFV00Bd9vCy4Gu1eCT8iOTkkpgg+J2iBfmst88JuUh30ZVVMLnlkY+04IabeWJEToUnTXZ
    LQ1MBrFv31AISfLimuwyHRMsGVqlbxsDfuSXneSMYE731wf23rFym4DcpJcFTs+bu3C3It
    DIigdx3W046aVR1PSIzjxcX0K77b64ZY0uJmICyx3EIvP9XMCsV3Pcw9xoxg
X-ME-Proxy: <xmx:Igsqa4tbK9awNDoe1GP2DJ9tFEu92CcazbzRNZjLQMLXCdOvCT2wuQ>
    <xmx:Igsqa5uoAOWAHexb4_FOk1k3VAhSh3m0H4WvxVmAvcibUSKYakIVMw>
    <xmx:IgsqawvEjvsZbcOICoVouTaqu3IvcsbLSKS-g_eZcnsYcAIBdcvMgg>
    <xmx:Igsqa57bnodfcLjkFG0TmwCG9vkHaH-8Dm07E3-cg4sei85F-eAxHA>
    <xmx:Iwsqax8HN99y3-qHDrEMmJ148k6U7qPS9Ell3Jn-Eo5Lup3nhTedkXhS>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:31:07 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com
Cc: ddrake@baylibre.com,
	royalnet026@gmail.com,
	sidong.yang@furiosa.ai,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v19 5/7] accel/rocket: add RK3576 NPU (RKNN) support
Date: Tue, 22 Dec 2026 18:29:44 +1300
Message-ID: <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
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

Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
Chaoyi Chen confirmed:

  https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock-chips.com/

Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
registers.xml, and use it on the RK3576. Count the cores in rocket_drv.c
against the match table, not only the RK3588 compatible.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+
---
 drivers/accel/rocket/rocket_device.c    |  9 +------
 drivers/accel/rocket/rocket_device.h    |  2 +-
 drivers/accel/rocket/rocket_drv.c       | 16 ++++++++++++-
 drivers/accel/rocket/rocket_job.c       | 15 ++++++++----
 drivers/accel/rocket/rocket_registers.h | 32 +++++++++++++++++++++++++
 include/uapi/drm/rocket_accel.h         |  2 ++
 6 files changed, 62 insertions(+), 14 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index 3bceeb2cbedb..3243cb5093ff 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -6,19 +6,16 @@
 #include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/platform_device.h>
-#include <linux/of.h>
 
 #include "rocket_device.h"
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
 					 const struct drm_driver *rocket_drm_driver,
-					 u32 hw_version)
+					 unsigned int num_cores, u32 hw_version)
 {
 	struct device *dev = &pdev->dev;
-	struct device_node *core_node;
 	struct rocket_device *rdev;
 	struct drm_device *ddev;
-	unsigned int num_cores = 0;
 	int err;
 
 	rdev = devm_drm_dev_alloc(dev, rocket_drm_driver, struct rocket_device, ddev);
@@ -29,10 +26,6 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 	dev_set_drvdata(dev, rdev);
 	rdev->hw_version = hw_version;
 
-	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
-		if (of_device_is_available(core_node))
-			num_cores++;
-
 	rdev->max_cores = num_cores;
 
 	rdev->cores = devm_kzalloc_objs(dev, *rdev->cores, num_cores);
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index 40cabae538bc..b8571750c34b 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -27,7 +27,7 @@ struct rocket_device {
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
 					 const struct drm_driver *rocket_drm_driver,
-					 u32 hw_version);
+					 unsigned int num_cores, u32 hw_version);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 897f919b6604..28bf522b68cf 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -195,6 +195,18 @@ static int rocket_core_hw_index(struct device *dev)
 	return -ENODEV;
 }
 
+static unsigned int rocket_count_cores(struct device *dev)
+{
+	struct device_node *np;
+	unsigned int num_cores = 0;
+
+	for_each_matching_node(np, dev->driver->of_match_table)
+		if (of_device_is_available(np))
+			num_cores++;
+
+	return num_cores;
+}
+
 static int rocket_probe(struct platform_device *pdev)
 {
 	u32 hw_version = (uintptr_t)device_get_match_data(&pdev->dev);
@@ -212,7 +224,8 @@ static int rocket_probe(struct platform_device *pdev)
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
 		if (!rdev_group)
 			return -ENOMEM;
-		rdev = rocket_device_init(drm_dev, &rocket_drm_driver, hw_version);
+		rdev = rocket_device_init(drm_dev, &rocket_drm_driver,
+					  rocket_count_cores(&pdev->dev), hw_version);
 		if (IS_ERR(rdev)) {
 			int err = PTR_ERR(rdev);
 
@@ -271,6 +284,7 @@ static void rocket_remove(struct platform_device *pdev)
 
 static const struct of_device_id dt_match[] = {
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = (void *)DRM_ROCKET_HW_RK3588 },
+	{ .compatible = "rockchip,rk3576-rknn-core", .data = (void *)DRM_ROCKET_HW_RK3576 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, dt_match);
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index eed443c8406d..f6cb7685731a 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -166,10 +166,17 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
 	rocket_pc_writel(core, INTERRUPT_MASK, PC_INTERRUPT_MASK_DPU_0 | PC_INTERRUPT_MASK_DPU_1);
 	rocket_pc_writel(core, INTERRUPT_CLEAR, PC_INTERRUPT_CLEAR_DPU_0 | PC_INTERRUPT_CLEAR_DPU_1);
 
-	rocket_pc_writel(core, TASK_CON, PC_TASK_CON_RESERVED_0(1) |
-					 PC_TASK_CON_TASK_COUNT_CLEAR(1) |
-					 PC_TASK_CON_TASK_NUMBER(1) |
-					 PC_TASK_CON_TASK_PP_EN(1));
+	if (core->rdev->hw_version == DRM_ROCKET_HW_RK3576)
+		rocket_pc_writel(core, TASK_CON_RK3576,
+				 PC_TASK_CON_RK3576_LAST_LAYER_CLEAR(1) |
+				 PC_TASK_CON_RK3576_TASK_COUNT_CLEAR(1) |
+				 PC_TASK_CON_RK3576_TASK_PP_EN(1) |
+				 PC_TASK_CON_RK3576_TASK_NUMBER(1));
+	else
+		rocket_pc_writel(core, TASK_CON, PC_TASK_CON_RESERVED_0(1) |
+						 PC_TASK_CON_TASK_COUNT_CLEAR(1) |
+						 PC_TASK_CON_TASK_NUMBER(1) |
+						 PC_TASK_CON_TASK_PP_EN(1));
 
 	rocket_pc_writel(core, TASK_DMA_BASE_ADDR, PC_TASK_DMA_BASE_ADDR_DMA_BASE_ADDR(0x0));
 
diff --git a/drivers/accel/rocket/rocket_registers.h b/drivers/accel/rocket/rocket_registers.h
index 9aef614c3470..efcbb00d2aa5 100644
--- a/drivers/accel/rocket/rocket_registers.h
+++ b/drivers/accel/rocket/rocket_registers.h
@@ -195,6 +195,38 @@ static inline uint32_t PC_TASK_CON_TASK_NUMBER(uint32_t val)
 	return ((val) << PC_TASK_CON_TASK_NUMBER__SHIFT) & PC_TASK_CON_TASK_NUMBER__MASK;
 }
 
+#define REG_PC_TASK_CON_RK3576					0x00000030
+#define PC_TASK_CON_RK3576_RESERVED_0__MASK			0xfff80000
+#define PC_TASK_CON_RK3576_RESERVED_0__SHIFT			19
+static inline uint32_t PC_TASK_CON_RK3576_RESERVED_0(uint32_t val)
+{
+	return ((val) << PC_TASK_CON_RK3576_RESERVED_0__SHIFT) & PC_TASK_CON_RK3576_RESERVED_0__MASK;
+}
+#define PC_TASK_CON_RK3576_LAST_LAYER_CLEAR__MASK		0x00040000
+#define PC_TASK_CON_RK3576_LAST_LAYER_CLEAR__SHIFT		18
+static inline uint32_t PC_TASK_CON_RK3576_LAST_LAYER_CLEAR(uint32_t val)
+{
+	return ((val) << PC_TASK_CON_RK3576_LAST_LAYER_CLEAR__SHIFT) & PC_TASK_CON_RK3576_LAST_LAYER_CLEAR__MASK;
+}
+#define PC_TASK_CON_RK3576_TASK_COUNT_CLEAR__MASK		0x00020000
+#define PC_TASK_CON_RK3576_TASK_COUNT_CLEAR__SHIFT		17
+static inline uint32_t PC_TASK_CON_RK3576_TASK_COUNT_CLEAR(uint32_t val)
+{
+	return ((val) << PC_TASK_CON_RK3576_TASK_COUNT_CLEAR__SHIFT) & PC_TASK_CON_RK3576_TASK_COUNT_CLEAR__MASK;
+}
+#define PC_TASK_CON_RK3576_TASK_PP_EN__MASK			0x00010000
+#define PC_TASK_CON_RK3576_TASK_PP_EN__SHIFT			16
+static inline uint32_t PC_TASK_CON_RK3576_TASK_PP_EN(uint32_t val)
+{
+	return ((val) << PC_TASK_CON_RK3576_TASK_PP_EN__SHIFT) & PC_TASK_CON_RK3576_TASK_PP_EN__MASK;
+}
+#define PC_TASK_CON_RK3576_TASK_NUMBER__MASK			0x0000ffff
+#define PC_TASK_CON_RK3576_TASK_NUMBER__SHIFT			0
+static inline uint32_t PC_TASK_CON_RK3576_TASK_NUMBER(uint32_t val)
+{
+	return ((val) << PC_TASK_CON_RK3576_TASK_NUMBER__SHIFT) & PC_TASK_CON_RK3576_TASK_NUMBER__MASK;
+}
+
 #define REG_PC_TASK_DMA_BASE_ADDR				0x00000034
 #define PC_TASK_DMA_BASE_ADDR_DMA_BASE_ADDR__MASK		0xfffffff0
 #define PC_TASK_DMA_BASE_ADDR_DMA_BASE_ADDR__SHIFT		4
diff --git a/include/uapi/drm/rocket_accel.h b/include/uapi/drm/rocket_accel.h
index c9271e469231..d1102b30f25a 100644
--- a/include/uapi/drm/rocket_accel.h
+++ b/include/uapi/drm/rocket_accel.h
@@ -199,11 +199,13 @@ enum drm_rocket_param {
 /**
  * enum drm_rocket_hw_version - the NPU, for DRM_ROCKET_PARAM_HW_VERSION
  * @DRM_ROCKET_HW_RK3588: the NPU of the RK3588.
+ * @DRM_ROCKET_HW_RK3576: the NPU of the RK3576.
  *
  * 0 is not used.
  */
 enum drm_rocket_hw_version {
 	DRM_ROCKET_HW_RK3588 = 1,
+	DRM_ROCKET_HW_RK3576 = 2,
 };
 
 /**
-- 
2.43.0

