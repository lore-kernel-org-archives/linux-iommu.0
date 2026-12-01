Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131213;
	b=3DV71BaYgmfnkKb2rvrb+lUWSE72AzZR7clp/P+Cndx1TDZI7sJOzQSskz7uR2hUvmnP
	 9T40ndkuPsxHoAwTq/SsGtE0IpPDQFhegYnTfmJIuB+m9RY5TOhYSqdzwjahk1toe8xP4
	 TKz22JW7gRO/xKKdiGOEKkw7n9cxfUTifSjPyvekqugZiaWxIFYcuf37uB+ci6UFrJwOq
	 AJTA56kv2PPyVXUMCoswqubIsxdc5ikX8WDeRP3Al2oTdNfjS61otZpf+sKUEUyipj61Z
	 fQwPLyPUrld1fBt8e/My+ybP2AjxTUzhvrryWzD2HM+mqQ6jsnGFcRpVMZM7OkriyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131213;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I5PJOZcprQ/P22hshjsJ1QOsMFtpOxuLTjMYAl52zoc=;
	b=4MXUkrFiIbKh/P+lj4zRmZGdsBf9YteCs7Na/+cyWTpUff16IMnVPXM7l0kKNzuWpDRb
	 BH2Kyhvp2k6KLpH2+LwkDbVAjRWVNBAD6DipA+dK+F3C05/77RzInJy4wEfHaMVmkt0m6
	 JUeMM5GhBH6sQXcCEM/zBzVKCxKtGraBRsIMLMVtsLhI0x0teTavUVXD/XXTqqzpAIKY8
	 JAK/zAbQaPnfx8doWGmj+yqBW8w6R/WwL+vWCuidgQGGR5+N77tumeuBZz4cA+1OSZGmr
	 fDkHM4KS5lop0eWO+wSEf55/12hXC56tH75Z9JYoT70e/pnyXV4r7VQ78IQlvqHcG1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dDZDeQv+;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99452606A320
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 13:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99452606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dDZDeQv+
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1A6F4152B;
	Tue,  1 Dec 2026 05:20:09 -0800 (PST)
Received: from e121345-lin.cambridge.arm.com (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 05A7B3F7D8;
	Tue,  1 Dec 2026 05:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796131211; bh=PFwqVI2gDqItXXnU1J6oOFpXMM81TqYdJsWcoIHBJ/E=;
	h=From:To:Cc:Subject:Date:From;
	b=dDZDeQv+kWZSXl77yEveQ8kdhqYbb4+iTdsybTWVHgRkh2C4M6uniOvwPMH9kAVYM
	 6L7ehv1r0Ao/jfu4GBIDPL2FxyU07zdaUYxqvcbCECe2S9AfJeI3Vhpm4GolF1BgJn
	 clyNkAQImZbp7sikW3z8Y2rJKxceF9tehBk4H9b0=
From: Robin Murphy <robin.murphy@arm.com>
To: joro@8bytes.org,
	will@kernel.org
Cc: heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org
Subject: [PATCH v2] iommu/rockchip: Clarify of_xlate
Date: Tue,  1 Dec 2026 13:16:03 +0000
Message-ID: <ff3f2a5137ae91b5519ffef242837cc7a8abf87c.1796130963.git.robin.murphy@arm.com>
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

v2: Rebase for devm_kzalloc_obj conversion - turns out one should really
pay attention before writing patches on a branch that was left in the
middle of a rebase from yesterday...

 drivers/iommu/rockchip-iommu.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142a..f7dc97e64e52 100644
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
 
 	data = devm_kzalloc_obj(&iommu_dev->dev, *data);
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

