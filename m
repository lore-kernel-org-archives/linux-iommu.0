Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933675;
	b=5dPjRO4XHcaUsYkGT9itlmX1EVljcdLJwcTQepnKsd8GTyulAHlVfGDDCbenD3CRA9Sn
	 f8A3Ru93Y99T4w8m/fE6B6y/m/CiIP6zwcRINQdf1y/J6pxAfbXZWYqjUBNMc2LkAN0Gb
	 qe5XPbalIzGvdgg3DT2r1A3xKqBoOMYGtkxhptCRepvUY2gqV6hvDV6Fe3KtK4VD57ekk
	 GPgT/OPGUU/7GYq7WpTrAi+9uSHbEZnxu3NqTB3tWA3Br41VzyDOl78M5XvMMMGuXETQ8
	 rccWJ+H/Fm2V4KlAcFmxZRG5m5MuR/jqXUIm3bWNHOms4iOLcaJFgysVQsLB6hiheTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7tw9tmUhPM3ddD58P6TzBvGUJ6HaspLGQQmwyZWw8dQ=;
	b=Slzzq8XvKF3OOrFhr5Qvdlqaun3PpuOSnEMQO3L/zGbp0DSoQ9gw412KO5IS4ZG5EJ6f
	 9LHCKtT1vQf25jH7jQdwY1PutIpzjaH/ekUGCGQwqiiUgv2x3fbKHjeU/DUCedH8fOvxY
	 5u/0pGXG3b1X9XnViw/qkKEfxKFzhcWkFghhM7XCupDWYQxRrlrIAozdsNHhWjF49qzsP
	 20pqLUwiXOJjlF+/nyKXBJzkBEFjWtQpU2jfsAC64IHqsRYeOaXF8zScRlZV4huJskbv0
	 0M351CNRHfx/AJddIYmHf6N3Bgg1Ho5sLv3qY6t170p1KpjzYdXG6jqkP9WZJ4Towig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ka+g9e5W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559F2606A339;
	Thu, 10 Dec 2026 20:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ka+g9e5W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796933675;
	b=PX1e6xQVeYg8M9M7jM2kOHBiMc+1smrscWo7ix+FiyxAotEMYWc/9agRv36+eagwB9pu
	 wuoMsPPw3PJ2U9Ikr8hB1E4Ft0D/ug80QCnUipULjZJH1nWjgj07NifqpflRThMyFyyjY
	 zFyrXmCCEE3apuft8ry1o5iBg1iqg8vrKI7iABiuIdRye1g/F+9hkWnzVWdIekrgxoDsP
	 OdVVyibki/uFqBU/1c6cJdpBCtFR82pm8srW8Z9AwC5lsJ+4GLjH9VbQvp2e/HV4YaCQU
	 /MHmEQr8yLQF9F/X95jSMlJkxW6Q6haiJPXqj6Odl3DTPc5y9W68olQ3XkenrzzXA+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796933675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7tw9tmUhPM3ddD58P6TzBvGUJ6HaspLGQQmwyZWw8dQ=;
	b=a4cq+xheU7WlSMOfidxe0BsMyD9rKBlQzuqEZ8pYeRkc4tRAXi4ANBxXzigBJTM0tkgA
	 zGo3huvms3gAWU2ftG3qgpGqlGyp0veaRRIwQu2fN2X3UTqhE2LTY33wwR+4vjJCVElPI
	 XekBpFqNpky9IRHzdrSolEhrB8NQU7RfT0p8RfG40n5ZaKJMZREnIAAabyF7tWUeb31NF
	 +JNXZSrcejBf+NZWVVk0be4i2YvQM3hChlafBdScXBjeWUJ1MspB0Afer0HD4RSKccCse
	 SzLur+QV0icc0AyMPhvuBy7lrlw9g3VnY3B8aLPj0LO0/94YqMIugJ4TIrKb1ynuz7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 674F51F00A04;
	Thu, 10 Dec 2026 20:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933675;
	bh=7tw9tmUhPM3ddD58P6TzBvGUJ6HaspLGQQmwyZWw8dQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ka+g9e5W1I3bcxFOycta9ZBAaO5zEKwf7iXHlGjkE3YdciJGYYeC8TQ5MXjhjop/B
	 174sh2gqg0yDw6js5kk86pf7wHhn6EIkHW5qqGr39KrwBdmRg7c6ExvpL2V15rZCRX
	 eI/NtidFaDlLldETy3Do0xDbleI0FHXqwWaCl4RL/5Mkx6SNgtwHMua5zKIvl8rwBx
	 ku19IHgx2vX10sMXmb89AEjR6r63EhtqoxIVEu43jfyz+h+4nvI4BR28JhmSN5w/Uf
	 kLXEwKfSr1SGKdyXvii6RhC7V5cNTdwv8+nk5mpH7D7y3czahyvKTrBuQ8XB+u/JOq
	 T1z+/lmjaoskw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8134522C3;
	Thu, 10 Dec 2026 20:14:33 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 20:14:34 +0000
Subject: [PATCH v5 2/3] iommu/arm-smmu-v3: Enable an optional clock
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
Message-Id: <20261210-smmu-v3-pcie-pd-v5-2-05caafd9401b@gmail.com>
References: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
In-Reply-To: <20261210-smmu-v3-pcie-pd-v5-0-05caafd9401b@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Niklas Cassel <cassel@kernel.org>
Cc: Pranjal Shrivastava <praan@google.com>, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>, 
 Finley Xiao <finley.xiao@rock-chips.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796933673; l=1662;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=LuX+0B+5GWEqM1vVKdPfhhp2WjYXTVvsqi47KWK1Byo=;
 b=CREGENh8ewNe6h2duNWUUXyMCytbtkQcBoYTneSQO0kyPTDsBV2oO/xjQ3GQqJ8Yr9hubyRmy
 E86GUH7obwNCJeQUs12cd2KzmvYuCMhZd+0Q29zcyjmXHGId8gRC0mb
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

On the RK3588 the PCIe SMMU's clock is gated as unused when no PCIe
controller holds it, and the CR0 write at shutdown then hangs. Enable
the clock from the firmware node, if any, while the driver is bound.

Fixes: da92d3dfc871 ("arm64: dts: rockchip: enable the mmu600_pcie IOMMU on the rk3588 SoC")
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
index 100b34f07032..beea222dcf57 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -12,6 +12,7 @@
 #include <linux/acpi.h>
 #include <linux/acpi_iort.h>
 #include <linux/bitops.h>
+#include <linux/clk.h>
 #include <linux/crash_dump.h>
 #include <linux/delay.h>
 #include <linux/err.h>
@@ -5786,12 +5787,19 @@ static int arm_smmu_device_probe(struct platform_device *pdev)
 	resource_size_t ioaddr;
 	struct arm_smmu_device *smmu;
 	struct device *dev = &pdev->dev;
+	struct clk *clk;
 
 	smmu = devm_kzalloc_obj(dev, *smmu);
 	if (!smmu)
 		return -ENOMEM;
 	smmu->dev = dev;
 
+	/* Before the firmware probe, which may take a CMDQV reference */
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to enable clock\n");
+
 	if (dev->of_node) {
 		ret = arm_smmu_device_dt_probe(pdev, smmu);
 	} else {

-- 
2.55.0


