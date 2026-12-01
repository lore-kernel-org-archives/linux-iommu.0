Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130333;
	b=qpvVyXQ+udYG55kbTOr2iXn4fptJcSXGkJUv+jE/zsSwG9rRvY8h33IKM+4Et9OVSNuC
	 JrVJQTpcOHk75FHedFU6H6Ke6KhgkPYSvN7v6OcNj12PdxEETEXzUXSAo25qL4Y4TfmCp
	 eXoqBuAktIHL24neva3n/v6S2y+IUr/6jimxfeaSleC7Rx5dAuCYm6jQwwNMQJE2N6EQk
	 7qupO6N01asN2z+MI3da2XRnqDBtvab6EDc1CvznGqVNlinTV/BNOzBhTpIGTy/3LTiBj
	 CWCDsprfn+jBO1v7K96XnJ1CKtY000Iau09vLi1uC+cyraFvRrAeU36roxFn3bIzIUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130333;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=71TScS6MKzJ/X8B7nOQjI4yIPmpW3FvF3W7IQ7WRM6Q=;
	b=XDYeAWuv8IzGRFEQQ9s6FK5ci2LtrZviABrD7AqzagFIIAgZsVQBUDXFDZ6QQtE3aeQ4
	 lF4LgnI/WP6mG83k2IDwZC3TncwfR6BH62Ihgl2vvLA3yuPqHNNe7m8pxwQ3yzZChVp6O
	 HAAZFNC6bzcApJG6YeWb2PnEke/NxiC9x0xjqy7GuVJ4Qz1jpejkYSCdEtmrPN7NDg0UV
	 nZGKYZLOXkTOaWxx3OgdePrNto3eET6t2I1pNu9yCRVScI16Gu4zKHE0zkRNrfrqkYWjf
	 D6P9ZeK7WxA+/oIW5MonC/A+ajW7+mNEgTLAcBkGNs/6DerblvCcu1ZVdPIFX94h7Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EnqmXstp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9EF27606A32A
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 13:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF27606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=EnqmXstp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 15310152B;
	Tue,  1 Dec 2026 05:05:29 -0800 (PST)
Received: from e121345-lin.cambridge.arm.com (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id F2E283F7D8;
	Tue,  1 Dec 2026 05:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796130331; bh=je/xvSmjFUBTgRvzHEEL/X8WAFP89Gyq5oxn6mhIuWw=;
	h=From:To:Cc:Subject:Date:From;
	b=EnqmXstpzrfsGOwFcFZxYca92YxcV/0g4RuS76Ea+zAYiPc4QC5GkqIAuLeLM96eq
	 05s8/qjEoGgzWui3isROyWPIDI0NtD45GY+vNavkOJZmUeptFtz0N/YMVI/+yp7prW
	 bNXwEFRQ0eDWrZO63jOmSZpAf+HBI2n3UtN06ryk=
From: Robin Murphy <robin.murphy@arm.com>
To: joro@8bytes.org,
	will@kernel.org
Cc: heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org
Subject: [PATCH] iommu/rockchip: Clarify of_xlate
Date: Tue,  1 Dec 2026 13:05:26 +0000
Message-ID: <17499732444de0ac3d2b0fa339fcf161fe5efa28.1796130326.git.robin.murphy@arm.com>
X-Mailer: git-send-email 2.54.0.dirty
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

Technically "leaking" a reference on a platform device which will never
be freed anyway, and only under catastrophic OOM conditions, is entirely
a non-issue. But the number of attempts to "fix" it with additional
pointless checks is getting tiresome (and only made worse by LLMs...),
so let's just hoist the refcount drop up to avoid the offending pattern,
and add a comment on the general of_xlate flow for clarity.

Signed-off-by: Robin Murphy <robin.murphy@arm.com>
---
 drivers/iommu/rockchip-iommu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 21af2f621c76..4520f4fd139d 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1184,7 +1184,13 @@ static int rk_iommu_of_xlate(struct device *dev,
 	struct platform_device *iommu_dev;
 	struct rk_iommudata *data;
 
+	/*
+	 * If we're here at all it's because args->np matched what we passed to
+	 * iommu_device_register(), so iommu_dev is by definition valid and
+	 * referenced already since this driver is currently bound to it!
+	 */
 	iommu_dev = of_find_device_by_node(args->np);
+	platform_device_put(iommu_dev);
 
 	data = devm_kzalloc(&iommu_dev->dev, sizeof(*data), GFP_KERNEL);
 	if (!data)
@@ -1193,8 +1199,6 @@ static int rk_iommu_of_xlate(struct device *dev,
 	data->iommu = platform_get_drvdata(iommu_dev);
 	dev_iommu_priv_set(dev, data);
 
-	platform_device_put(iommu_dev);
-
 	return 0;
 }
 
-- 
2.54.0.dirty

