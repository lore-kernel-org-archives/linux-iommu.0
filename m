Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796536665;
	b=dGNahA/d0wRENq7SwW+oUqsnWpjR025I0xFI5FHTyl3O/DbJt7kUBOruqjKkvGPA9tFS
	 bEdwYFXWnTZmvdk44GPmJ+IDSxwZHQOvVKOXi+rD2mIJuHTy9UU4fnvrLnAc6tdqjSbaj
	 S212r3uyBECTq9fUCdLBx0GMoOrEGBO5eHTGIElgAUV0317JYl4Y/uZAW0DQu6AI4ZLD0
	 nXjyQN+SA6wNLbsOHsMx8H2+qOt4KVua5EPOqlPJunVu68fBfyQ2WtR20AwgHxAUjEnI3
	 emeTEVhPSdvnb509cMeY1EzZswxmI5lJEcd9P5jdiNZW3XQhoMAjFxoZyL9QERfOh2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796536665;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=95/RwlSC5+X7JtvXqqGeeXL+oWL3Awov8zrNqDV6WhQ=;
	b=CqyNbfAtqdRcsh1fCrj4xVmgKNhzJIBFm25tF6jQWtt7N3QCHNQRCJFbTw20jzsvWNoE
	 l63tsYZf670i+KhI3zYHyK6WszedVePe5zJx3/6luQfqddq1raYHRTp5W/FsGBtbi0Lo3
	 fgi7g4IpNtrVn3SZ9SKYfkNFy7Nxl5k104Qmr5Rq+dnQZRb+pNsDSukXB1cfO8zySq3FS
	 4TCbnPw1TrvNq/lng6mVx71VILycy0YHxgCQ3zNC45fWbQGAcdhqRfRKC+n3Y2lmENI5Z
	 l8UXzcEfsP8z6mMckKMWyKNjt1uzkfcawjxvOZVzNDuBhsRQJhsGJ78xtH1kNmTMqXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9qNjH4o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9216F606A6B9;
	Sun,  6 Dec 2026 05:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9qNjH4o
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796536665;
	b=lQNcfUNRV1IP6s1ZYDZrvKVCZ0DmdNSO0ivRgy5wlCyBhp55t7ZongHdClZQOvv1r3q5
	 24lDIa+svelQ2TuvESCEPkG80xIQUQ92iPpxqQFTm6qn30y0TWH+6uN43Nba1odzvNrCg
	 SlV9fd6bLLBKBSOn2wxAsDVW6ZJkm1rb6iRzAR3EjLw1vbTDXOwAdewuN1zDEZjBQgkTx
	 mS1mg2omjbR3XrDo/yvSAEAcWOcjhBad2yWLY8IvAFaNleJPFMI/LoPgVG5SFwX8ZBdtp
	 ZeY394VdJm0pcVaFS0IRfISM7WX/f9SW1hUJDuyw9ag0FERRxyoJ57n94j/04ux3A1Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796536665;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=95/RwlSC5+X7JtvXqqGeeXL+oWL3Awov8zrNqDV6WhQ=;
	b=LZrRIMGbEzIITVDwg1sg4+IbV53s8XWTxvpEqkeNOyaqwHg0U7AUN6p4ls6Pwc0jPsDy
	 fhVX7bo6k1WhbuoX/7EZ4f6rQx/nr8t+TAM0kNcf8WcfPvpSV/e9MZHNog/s5EfPGwxT6
	 KuAuYaww3pWYP9r5FG0qHQUOyQ0lQPGDf+X+ydGAIvU1QOAZNVQnr0LDzaOf86A3Ioovf
	 rUkAhldvA1+pRRrXRusnG3GOmpQKYd+t/9/QTR0n8nA15CDrHeVD2X8Qe2hWbXAEijaOA
	 LFy8BxFgoX1sQ/1zKOYFfkGnmLoHxruH0vx0WKtytGB3map0UCLqSWAmkubhoej2lCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2D5421F00A1A;
	Sun,  6 Dec 2026 05:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796536665;
	bh=95/RwlSC5+X7JtvXqqGeeXL+oWL3Awov8zrNqDV6WhQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c9qNjH4ofR2RYRq7sYIYBO4V9okvQZ4pRMQ5b0CiC4marCBVgT1BHJTx+CZviO3h3
	 C5urbSRR/L8qaBGnclcUXFC9aD0ziU6I3ce9ERzJXYkQG7Jy+7QQNs703JTvCOIPtH
	 yLr9FiGseCswFQcs12ibCkcgAqPEQWlqcrgjirFWWa6FYdQ09TjcGRUWAMr4uXu3Xo
	 xAk1tVjLsde8cbN+rjKFMxvCF+DS6sn2vWjX2QAN/IoAL/PbpRt4qppf55uEhjUFHa
	 n+TjFy1TV9h3BvOIvAK0c7hXLZo5PUgEcb+JM6iXEa/9n+byH5BlFwTzYIHlVYEbuc
	 Pz/nYaGbJ8wHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F2A250644;
	Sun,  6 Dec 2026 05:57:40 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 05:57:50 +0000
Subject: [PATCH v4 15/18] pmdomain: rockchip: Add rockchip_pmu_idle_reset()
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
Message-Id: <20261206-hantro-robust-v4-15-b99d33a5ec6d@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796536657; l=3657;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=8nsXZAsnlVRWEVfwH9+ATyfwCUrfNDyobG4rP8xTCmc=;
 b=HEdoOLyI2KVBfhkKargkaUMmwIL8Vi6dpdyPxsDFjbu7axouv79P9IcSqBSIdjTaEN1KYXADy
 rd5O/UWKaBJBiXukzXkqRNVYm802ItQbSEQqul7zax9j0OYLt3HaR/k
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Randy Li, Caesar Wang and Jeffy Chen posted "soc: rockchip: power-domain:
export idle request" for this in 2017 and 2019; it was not merged.

A device reset during a bus transfer can hang the bus of its domain.
Let drivers reset a device with the bus stopped, as the vendor kernel
does: idle request, reset callback and idle release under the PMU mutex.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/pmdomain/rockchip/pm-domains.c | 52 ++++++++++++++++++++++++++++++++++
 include/soc/rockchip/pm_domains.h      | 12 ++++++++
 2 files changed, 64 insertions(+)

diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index db3879846db6..5dc1c4c6e211 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -743,6 +743,58 @@ static int rockchip_pd_power_off(struct generic_pm_domain *domain)
 	return ret;
 }
 
+/**
+ * rockchip_pmu_idle_reset() - Reset a device with the bus of its domain stopped
+ * @dev: device with a single power domain, which must be on
+ * @reset: resets the device; must not access the domain
+ * @data: argument of @reset
+ *
+ * A reset during a bus transfer can hang the bus. The caller must keep the
+ * other devices of the domain off the bus during the call. @reset runs with
+ * the PMU mutex held and must not change the state of a power domain.
+ *
+ * Return: 0, the error of @reset or of enabling the domain clocks, -EINVAL if
+ * @dev does not have exactly one Rockchip power domain, -EIO if the domain is
+ * off, or -ETIMEDOUT if the bus did not stop or restart; its state is then
+ * unknown.
+ */
+int rockchip_pmu_idle_reset(struct device *dev, int (*reset)(void *data),
+			    void *data)
+{
+	struct rockchip_pm_domain *pd;
+	struct generic_pm_domain *genpd;
+	int ret, ret2;
+
+	if (!dev->pm_domain)
+		return -EINVAL;
+
+	genpd = pd_to_genpd(dev->pm_domain);
+	if (genpd->power_on != rockchip_pd_power_on)
+		return -EINVAL;
+
+	pd = to_rockchip_pd(genpd);
+	guard(mutex)(&pd->pmu->mutex);
+
+	if (!rockchip_pmu_domain_is_on(pd))
+		return -EIO;
+
+	ret = clk_bulk_enable(pd->num_clks, pd->clks);
+	if (ret)
+		return ret;
+
+	rockchip_pmu_ungate_clk(pd, true);
+	ret = rockchip_pmu_set_idle_request(pd, true);
+	if (!ret)
+		ret = reset(data);
+	ret2 = rockchip_pmu_set_idle_request(pd, false);
+	rockchip_pmu_ungate_clk(pd, false);
+
+	clk_bulk_disable(pd->num_clks, pd->clks);
+
+	return ret2 ?: ret;
+}
+EXPORT_SYMBOL_GPL(rockchip_pmu_idle_reset);
+
 static int rockchip_pd_attach_dev(struct generic_pm_domain *genpd,
 				  struct device *dev)
 {
diff --git a/include/soc/rockchip/pm_domains.h b/include/soc/rockchip/pm_domains.h
index 7dbd941fc937..e1f488140b12 100644
--- a/include/soc/rockchip/pm_domains.h
+++ b/include/soc/rockchip/pm_domains.h
@@ -6,10 +6,16 @@
 #ifndef __SOC_ROCKCHIP_PM_DOMAINS_H__
 #define __SOC_ROCKCHIP_PM_DOMAINS_H__
 
+#include <linux/errno.h>
+
+struct device;
+
 #ifdef CONFIG_ROCKCHIP_PM_DOMAINS
 
 int rockchip_pmu_block(void);
 void rockchip_pmu_unblock(void);
+int rockchip_pmu_idle_reset(struct device *dev, int (*reset)(void *data),
+			    void *data);
 
 #else /* CONFIG_ROCKCHIP_PM_DOMAINS */
 
@@ -20,6 +26,12 @@ static inline int rockchip_pmu_block(void)
 
 static inline void rockchip_pmu_unblock(void) { }
 
+static inline int rockchip_pmu_idle_reset(struct device *dev,
+					  int (*reset)(void *data), void *data)
+{
+	return -EOPNOTSUPP;
+}
+
 #endif /* CONFIG_ROCKCHIP_PM_DOMAINS */
 
 #endif /* __SOC_ROCKCHIP_PM_DOMAINS_H__ */

-- 
2.55.0


