Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536664;
	b=e+cxGJp5rtG3iGI7Uc1UsrEn5j5OOxpXlE+psb4R+iD5Hx+eGEE26ptT5qtdb9m8+yqp
	 VjeROopk6pgC3cATnpNDoHrW4ak6J9sCqFZhdgDRGjaiXEHV2yt0GZtLiLeaV2dMQsJkL
	 +moSQXEqt0lxFdtSn24jyXKMLFYxNG1ZJWGCUydXbPiZhACGFRrd/QHDU51osdyrbmfve
	 FMuIyKZ/S+7AWytrKXdfJhNxWNt5flh8JEesostFQkf9msEhUSKI42sac9lHUNKMt4+oI
	 +cP++hlY49Tuyu/76Q5gdJSIhhUY5bHGwjGwaffa6Bi2t9ZXAzZbw/+wP1wJFtYfGjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536664;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FYkTaVV0fWzeKNMvIz4sq8rCJvyMBu+tL9eDOhLcs6U=;
	b=2XjuHM4fAZyrcAUcfjECK1s6an7yilZfz9xu9isoKOyMf1PVBOvFD201QXynKOQJ19wH
	 /lJOG1iQPYTAcLqCDHSU3qaV7bjIzR2Sq/Df14eN39QQ4JoTWArVBD8eLxk77xmLjFijc
	 asrq20ybE9bKxqHJAOxgIyGIQHZ0Ell17J2JcXR0iCaclIhxW2AVhsLnzOR7Fm2lDiM2t
	 LGmmtwLz8jU5lwU8xveso6ow2/Hpf1jWUupKYPNw/RGPvKobvUrhA2NgX3hcwPDNkHPMc
	 ODLqLM9w3n8HoRFhew1+/v0fc8cIa7JXtmcznbkXKANI0fiVD3JKzzp6lqPwTvWZ5HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uq3HdBlG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4445760A5BE9;
	Sun,  6 Dec 2026 05:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uq3HdBlG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536664;
	b=cdwgyijnLan1xoWjmKObkTn+Sjt9blZrJTgJQ9818YqYnO8oIFrMKbFTYoO9p1W/vI19
	 RtOmOUyV+RONEmreFmvQCHuv6eQURTErKYWNm1thG3Ii72CfZH41C9eUQaxkbZRjkIPLz
	 8Fp1ERjY/J9aEPTCnuMtozSNnz4/bcpyABju8zViltr3X6LkfEVfQdYaS1xHnt84lQADp
	 0DhtptRiVmvwUHUtF7syFZnsR6uh+1BBAHjuOTowLKogZldietauhJAcjiBHRebGTzEIy
	 3pFR7m5WYGs2bQXS2wjENGIPmNhw0wwHhed5xaRN/7lDd1CDkmqiiEInfeIdj9abJSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536664;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FYkTaVV0fWzeKNMvIz4sq8rCJvyMBu+tL9eDOhLcs6U=;
	b=FtaPfgIuf4jaFwiea8HIymw0PcgVZgXcTgn3BvLiiCVqGu+PC278gS+HVajGadhMn9uB
	 JhXfN3JVg2aP9Cn7dujyAca4scohg3qLt5tevTNArUQvkoOSL7aAfOVrbFHQUw1bbWgFt
	 ixhTQoKV/NnVTzd+E/pcE0mxQlzCeZOJ9D/kiaCI4JK2aqzje1SIl+SDEK7jY62dm6H3X
	 1pkjx0OcJNk/uB4wi/VBNW1sNTo6hNI8U2gtmhglQiDHq1SWmN6ax44cP4zuoKWt3ucJp
	 9TcCXWTRYd2juIzJzPPvcB0sNelzVAuk304C/H2MRMUJLcPwn/LdAgOMIHt38Ii+jTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EFF71F00A1C;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536664;
	bh=FYkTaVV0fWzeKNMvIz4sq8rCJvyMBu+tL9eDOhLcs6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Uq3HdBlGf0bgJ/q1VB+HZ4Q5KFsuzSr9NgHsqdEJHtt4oMxq18aR1ZLLLxwCy9L4V
	 OkL9HNAsVziqYTNb9CkoAgIGyccLwgbOJqsBFEouqnUJrQWT+g8Hl406SjyB7CGURy
	 JlXEEYjcJ6lNcQHrFhJHbBdWxZCnmYkeM0UzCgDZHQJn9KDslC0qvfGd/0wumipvGT
	 hHZj0xNspzMw12ljrru7uq4jBb0RF81TXF6bL1CNsATWqBQA38O+RQ2x+R1kepfH95
	 fUDsyQDRTqOtkkeYskIuFmSvXOMuuEcHF9qnmRil/Yn1ZTQjiKOYEuITikyhgQL1x2
	 8y2x6f7vEXhPQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0BBE95063A;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:47 +0000
Subject: [PATCH v4 12/18] iommu/vsi: Deassert the reset lines on probe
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
Message-Id: <20261206-hantro-robust-v4-12-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=1757;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=7/YPVx4qDegy0I+GiqV2r/FsoZZRHAX+0GSiqjWtgfw=;
 b=hk64fxfd+9KuGwzr+BOYYha/0GwX56u/WgK6m0mC0sfZID3WtyQ/saERtXPfxRuA8mq3gnkIH
 OwrGXE8OXMLBs/OBAuEI1ojUM0dY5rTQIgMAheYkXO08/RcR27NT6Rq
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The RK3588 AV1 IOMMU shares its reset lines with the decoder, and its
registers can't be accessed while they are asserted. It writes them on
attach, before the decoder's probe deasserts the resets.

Deassert the resets on probe. They are released exclusive controls,
acquired only for that, so the decoder can still use them.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/vsi-iommu.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/iommu/vsi-iommu.c b/drivers/iommu/vsi-iommu.c
index 5dac20b143a5..a3ec2fe5ecd5 100644
--- a/drivers/iommu/vsi-iommu.c
+++ b/drivers/iommu/vsi-iommu.c
@@ -33,6 +33,7 @@
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/reset.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 
@@ -669,6 +670,7 @@ MODULE_DEVICE_TABLE(of, vsi_iommu_dt_ids);
 static int vsi_iommu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	struct reset_control *resets;
 	struct vsi_iommu *iommu;
 	int err;
 
@@ -688,6 +690,20 @@ static int vsi_iommu_probe(struct platform_device *pdev)
 	if  (iommu->num_clocks < 0)
 		return iommu->num_clocks;
 
+	/* Shared with the decoder. */
+	resets = devm_reset_control_array_get(dev, RESET_CONTROL_OPTIONAL_EXCLUSIVE_RELEASED);
+	if (IS_ERR(resets))
+		return PTR_ERR(resets);
+
+	err = reset_control_acquire(resets);
+	if (err)
+		return err;
+
+	err = reset_control_deassert(resets);
+	reset_control_release(resets);
+	if (err)
+		return err;
+
 	err = clk_bulk_prepare(iommu->num_clocks, iommu->clocks);
 	if (err)
 		return err;

-- 
2.55.0


