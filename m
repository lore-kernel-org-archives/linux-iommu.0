Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796519872;
	b=bg/tJzDVbl7EesVZxl6P3C1/rbzZLUGmOgWlXj8oYAFroCDyRz3GS6T+pnmrC5SeLbLG
	 S4YaMxntQiICTHWjJiMmowGiJYmb6s+x4k4x45oSNVxEO8/RiUSqi5vtFt+wwzmMdpCkh
	 HIhZnO/XJZ2G7DluRX7ARBNMOc2ko6HkQovTzQ4UWwyNvya6ugg8Xa3COpjsB8iJePb/g
	 r7Xq+QtxyvLrWrjTY0Nd9o1yN8IXGkZzumC12z2MpxTSLLduYmQmxgWXk6HBq8d+Wwal+
	 1sGnDj2EyxowVdpSQJGre6hXEeh0oNDmQzPIVoQe6NPbEJYDG8sfP5o6Qsl62T7hgZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519872;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctTSddonSs0BoosFQwrTjykMnquTcQV4kBea69kWWb4=;
	b=ZhnVeChWW0WAxPd72ky1mrDkWP1nY5kWmT/x77ku3TR/RPeIxEWX2dkk2ZMNzmixsPv6
	 E6fBK3JfxgEqQW+h3gaaepNCMW/CEdQZ8M5+tJwWQyGD155zOOZrCH2FxzRIUnfkkq6TB
	 jE0pNPW9aDiH42jZjpruNQrkR1vV+dIAVPHvVQ7eStJr2FeDNjxnAuzP8Q5m9l2Y3ej7d
	 xJJMOyaKDH+nZclJN9ZCu2p+/6Ju4a3nPW9uie8XEH2ksxz8r3BXAwqG14WwkL4wAjR7h
	 09OGx7yY23Rip6iIogET38OkoS9vVctg/frnczCPyhTF0A5o5UNqoO+1nPqjnBONWoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRWy6YYo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B69E9606A31F;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRWy6YYo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796519872;
	b=XpUFZEFRGmZxtlDitrGecW+Ep8ijOb2J8Vq5ziPh0+gxb0azrU/o/aEkgWgoRRzcXydO
	 Kx11Te3RsU6hqZahaUb09Fa9ZjdjbSpUftVf7BISKYbtMNMDjfkSYOfBMEBn0x6MgIplY
	 ySkFufi4yN173ru17XS5Ikj4NoBQ324mvZaakGdni4/6ekRrr8dpPfBIDKp8KypbAiTpO
	 PuckATKfBP4pOYp3Z25NnCxP9PKOKYvYdj95dppxPdl7Y4zAd7CW2RvqYZDgdG3Ry/of7
	 OXRZ9u6tDmhpLR2lOjb+PgxsH+PuZiIyk1aF7z2FxodGGQJvDHyfc1lMs5YOsgF9nKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796519872;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctTSddonSs0BoosFQwrTjykMnquTcQV4kBea69kWWb4=;
	b=KBh6jmcp3n3zD8SbdaSQ0hbzfRnRvsVt7ytUB+pXz2aRERfrbUHYUOY4+PMqaAtasKYy
	 YX2+Tb/YpKqdhPze2YhctIkFA8VjENB94li7LS8goeBwXepfSuAVPk+6BDGjiXxu7Sz5r
	 05koFRfOsdED9WRnSK5PsgQDH/4i2AW3zjXj5KHuNcF4EvCF2GTq26x67fMaEF8kzf7Hx
	 0iLXPea3rin2z9csVwh/R45hiYfr0nsjSttW2UHpkdnMN8ux+EUS0JLW5f0mu6ZTiDdZ1
	 17oP14/KzeA3uTqjKT8S9NFwkyvlnN8GS/NrojxH7o4oSbUpWbs1QVEygsUDkYkhk3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06C351F00A07;
	Sun,  6 Dec 2026 01:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519872;
	bh=ctTSddonSs0BoosFQwrTjykMnquTcQV4kBea69kWWb4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BRWy6YYoyupaWx4oE11zphFcjYSSgzbIr/UFqnGZlI5RZHInW8SE+8BnOkdCra+7/
	 klwYd3NQ3MvxqovJBfhIcjJW8KRJwK6ExB17maI9wPS4BewLMKTshAkV/dbsT4cHrW
	 h15QXl8BMMgmxqGLQH83hJCS5/WVz0Mh0kCGj04VeawvM9gCTVQ0yAC/2/e1dHeq4x
	 ASTK6Y2kDix5K9PBq3PLX36xPm2hkxwY3l3Z5cIymSwpUu9fFxmMWRwVPXBEE7B67Z
	 ooHmeMjTSqZlD9DFqgNHuaNF0DrjhsRc7XTDI+cVGkARHobIeKzq3JBf00kqjeuupy
	 mEs0LG5dk3jJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8798050544;
	Sun,  6 Dec 2026 01:17:51 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 01:17:51 +0000
Subject: [PATCH v3 1/4] iommu/rockchip: Fail probe if an MMU bank cannot be
 mapped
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
Message-Id: <20261206-iommu-rockchip-faults-v3-1-c74f38a3b6eb@gmail.com>
References: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
In-Reply-To: <20261206-iommu-rockchip-faults-v3-0-c74f38a3b6eb@gmail.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>, 
 Jeffy Chen <jeffy.chen@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>
Cc: Simon Xue <xxm@rock-chips.com>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796519871; l=1063;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=B1piyHF0Y3cAOPBuA2H/nMbUGdu+RaHgAOaYnKdddyM=;
 b=woH/XLkIszwCrjjVD8aSQHKR2sThbefR9RB0HpeJJc/wJ4M8A1sY0Uqo9aonHVbhOrcd8oli2
 5le6GhTfU3nCGTJtSzG3grXtyElq2f8OaQUYNdj6l8zjCIgBW8ZBtQ6
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

If a bank other than the last fails to map, its ERR_PTR stays in
bases[] below num_mmu, and the first attach or interrupt reads a
register through it and oopses. If the last bank fails, the IOMMU
runs without it. Fail probe in both cases.

No IOMMU node in the mainline Rockchip DTs has a reg that overlaps
another node.

Fixes: cd6438c5f844 ("iommu/rockchip: Reconstruct to support multi slaves")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 45d78fca6758..c9e1183daa5f 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1266,7 +1266,7 @@ static int rk_iommu_probe(struct platform_device *pdev)
 			continue;
 		iommu->bases[i] = devm_ioremap_resource(&pdev->dev, res);
 		if (IS_ERR(iommu->bases[i]))
-			continue;
+			return PTR_ERR(iommu->bases[i]);
 		iommu->num_mmu++;
 	}
 	if (iommu->num_mmu == 0)

-- 
2.55.0


