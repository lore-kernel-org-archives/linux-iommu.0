Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192969;
	b=BBteQ2CgmGJ5VfG/YQ3LLL4slzeEbGfDCEU635+4mDauZYXXQ5l+bIK2NHpGjioPjZop
	 8HBsXCkbcP8Q+a8mbweQ/rnEkjMstadEy7zBLehcnr2JbRk1VzQ2sBZbI2y0ngmrctfxJ
	 z+tvIT0QHVSnI92sMmT8tCdHMr7Mq0HzkkGungQl/zVy6C5EhM+3Gj2XNFqWf4jyAAPUk
	 9CdJYG4WPniHgrIxmojwwBkFbZ9nnjQm10zzi4FZjhDUFv8dyGDNWxYmv35eT8D3hUeL9
	 JhWxHjDAX3GI5VhsHACGIzevmRIwmZptWUOPqCv1o1ZTIHtMmMp+lrhBZnLV5Z3TpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192969;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vRVzcBMTIdBfQXY1BPSU+o45eh/PL5L0j9RN1pAZEz4=;
	b=bH4hsHZfu0ZPvspceFm7BvkDkaHG8rDTYEFqQtrjviTB+pUp4s7jVzuPEZ0aGX6Cc92q
	 T0VrqBTPC0RBDdTcSnn07H+qh6hOIP/66IGaJ3DTxvOhPFFH4etZlw14WkBBSCxFrQ70k
	 ov9Wf4UTooJqqaTDa2Mneg8khJx/CkPbZ2sj6eg4WQYYdRlmEu43oVpcx1oimffR2+Mot
	 tnnJnyU37Wvu23jaflhGcx1GQTDn3GZtYjByds+4232HQwsTDdDF+Vt+GfCJSIJQ9NJeN
	 Gwub9GIa9GTb/uP7JmE1+QM2sGfBSFlLsm9TtOFZ7LvgkmXxG61611XNZql4sn0TczQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ej4kfvN0;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7079606A336
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 06:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7079606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ej4kfvN0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ej4kfvN0//m9Fi2mWjUWk2J6bnVcwix/PkB/SArowC4sJAs1M7SNvE/LlUIUPdPzhXxcWVWxwzzHz
	 l7B/hr48BYhycMiWuff5Jr/J1HS6deNB49RyOk0NxiJNI0LSXH2FmID1MTBaUzkp8/j9O7G9hHtyS4
	 BFqkgpO98ZepFsb8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b0fbac45f8-58c99;
	Wed, 02 Dec 2026 14:29:25 +0800 (CST)
X-RM-TRANSID:2ee36b0fbac45f8-58c99
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from DESKTOP-3K8GUTQ (unknown[223.108.79.97])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b0fbac3789-3a3e4;
	Wed, 02 Dec 2026 14:29:25 +0800 (CST)
X-RM-TRANSID:2ee96b0fbac3789-3a3e4
From: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
To: joro@8bytes.org,
	will@kernel.org
Cc: robin.murphy@arm.com,
	heiko@sntech.de,
	iommu@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
Subject: [PATCH v2] iommu/rockchip: Fix device reference leak in rk_iommu_of_xlate()
Date: Wed,  2 Dec 2026 14:29:23 +0800
Message-ID: <20261202062923.1037-1-laixiangwu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

rk_iommu_of_xlate() takes a reference on the IOMMU platform device
with of_find_device_by_node(), but when the subsequent per-device
data allocation fails the reference is only dropped on the success
path, so the error path leaks it on every client device whose DT
translation hits the allocation failure.  The platform device is
also dereferenced without a NULL check.

Check the platform device and release the reference on the
allocation failure path.

Fixes: f48dcda8f6a4 ("iommu/rockchip: Allocate per-device data sensibly")
Signed-off-by: Xiangwu Lai <laixiangwu@cmss.chinamobile.com>
---

Changes in v2:
- Rebased onto v7.4-rc4 as requested by Joerg: the treewide conversion
  to the devm_kzalloc_obj() family rewrote the devm_kzalloc() call that
  the v1 hunk used as context.  No change to the fix itself, the diffstat
  is identical.

Link: https://lore.kernel.org/r/20261112021845.1867-1-laixiangwu@cmss.chinamobile.com
 drivers/iommu/rockchip-iommu.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110..72a5243 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -1185,10 +1185,14 @@ static int rk_iommu_of_xlate(struct device *dev,
 	struct rk_iommudata *data;
 
 	iommu_dev = of_find_device_by_node(args->np);
+	if (!iommu_dev)
+		return -ENODEV;
 
 	data = devm_kzalloc_obj(&iommu_dev->dev, *data);
-	if (!data)
+	if (!data) {
+		platform_device_put(iommu_dev);
 		return -ENOMEM;
+	}
 
 	data->iommu = platform_get_drvdata(iommu_dev);
 	dev_iommu_priv_set(dev, data);
-- 
2.50.1.windows.1



