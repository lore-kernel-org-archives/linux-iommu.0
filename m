Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035951;
	b=Xe2DwQmegx5zNcQyPid3hpDWWmUz0xsjhxnW7fpt934FGzz/Y5q47a+R5bP+Cm8/0/ih
	 SM/twboGjoDaRZhf7+XLi4ksyut8HN/XrCDRzlZcUPjYdmZZgp+FJL6QHiuHudyuoa5HG
	 TX909oGFh/jVTvg/iF7aHYd4QJ7WvSssVdlTO9BJcXHNzSPbKA+eWlvJF/WcjkqGeo210
	 jTIlFqKQ6T149yqlnpfTKMoFySho7kTwcwGbpU7YiqVQm8zBSroR+PaHIjHeIWLty4kRC
	 zQI7vOFgT8UZA1UjyQbUP6s3g936VX0tOMghhUnh6TPi+RUcqg+HDVC6BmRyt0cLaJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n7mBvgY2RfQ2aPH9cNZb4iU8wRcG1GqONVN9R7RO9oc=;
	b=i3mz/SxHtJnfPNTnVSa28Mr+T6s0v7wBKz2EfaZMTQ4xnng6B1kHSu0L1e4GO5HCqeMZ
	 YJfC2LrGBmOVDf/wWOJkstdKvf3ZenNC013vas1OQfIMtRBWKMXIH6SQJ3bX6FoznUCJv
	 nWWRuTuducz6kTwQCy4hghC5LW5x1kf6vDyWq3csIZrUy7Hxv9MelYcMf4SELhCCeWnjJ
	 JCSpIqQsVoVJROC+fhfqkeRx1W9H4ZoGldl6Sg6zdcByzZ8T7D4GpCMXIwfh4LfUlW8aE
	 MgabetWMC4lWzYm2WURfBb8kpFrDTgZ1YeiZGwZVxT9prBxbXgVRTWOeYsnfCBM16Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZCvSfF0;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8258E606A325
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 10:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8258E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LZCvSfF0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so100038265e9.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 02:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035949; x=1796640749; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7mBvgY2RfQ2aPH9cNZb4iU8wRcG1GqONVN9R7RO9oc=;
        b=LZCvSfF00J88kdCAz8JDHZmJ2iSpAo72Ev1jvdGi8cPlwiPI07Nh7kuuwzt5TDe3d6
         cqEDi5zD2qUqqSUWR98dVmkp1Ia2ak+GclMFC024KxvuTbllThV+a5VLyygVFNs2ZFKf
         FvSyLAN+DRjL/y1VYrIvn/WV6fnJ/Wu6DCD7GiQj1MB+6R63mmpOi5qw7ti1aNxNsHzZ
         6c94V6nweUDnGYmRD5vVfZavsHv55TUt0exKhynBFsd7/38MKxt5uaQftDdyKN2UlDFg
         CaB9hzwXfCkNtDZvJuB9maWFd6XGAFwQ87jZxIWkFeoU0ApSJDRhlJAlQNltopjr70kj
         PoxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035949; x=1796640749;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7mBvgY2RfQ2aPH9cNZb4iU8wRcG1GqONVN9R7RO9oc=;
        b=LxBHyWjNqWpCQT6bnt34pop+HYl60giBXTtg6+pd7lUgzIWt8JhdAHlAlF8L8C4qnh
         wSU6h0MO7jBHdhu7dstyVz8bqoXTKp+muLewZn+cTT+5XUW/vzSZCK0y8logBztQKB9y
         YG+XTKXFit9E5b6b9B5L9RWwUxBamWp7bw/gEPdDlL75wECTqy7+PGq7eYZ2jj92yVFx
         gWLQwkg9fFsJ0Y+xOBcawsWtKcfL25S2jDiLVMnIF6rJ9TIfxVkBc7eYhTiCkbclq681
         RMMWLvQ1pQASoTyhgaekAk/jF7LYf4dconO7VAn3l7jgQn4iB6dHGXe2SKfevElzgbIl
         +65g==
X-Forwarded-Encrypted: i=1; AL+hErFvZX0dfJcP0CZyO1QzGcKznHhtdTxKNZlPX1kV3rbczzuE7lyOkcu9Miqd/aS/0oZtK/XNZg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9n1ezw5ntcOIu6GNiFK0oeJzmKKmZx4N/TZp/hCj7BrCsX0Zq5
	dms7Z54rMiMFFyIEmANccMkne/3qcokwBYdX+/mvDtCQraUnYSk+NbAj
X-Gm-Gg: AZFdTZfFktErBwEfN2Qnvm8Ug++J5eV2Rt3Xfaq1meTCazdbpA3O6ba1223IJLb5/Ss
	6e/qNY5fcrKaH60y+cxnTndRy+/x5lvaIZJi8NDFofruk7L4hfgx5AiyymdlMQz+ijL+S1HrJr4
	iE7QFFvusoCFIWqw2QTDgBeTRFJFq4xQKYRbCi7t7uA1RPi0aTaT8OBkv5CrW9dx3l5Mm0nVA4s
	Te62zIBwcjQo/fc32pXqGVExoL93FvLMY9W4Q0jO32L92sFt/Jk8+NcSm9yLXTqwQtE0DIEBeYw
	urhkl7uzYF/FGQAD91mCyQKZnBpRIswr5SIu7iA4yg1S6jQy2N9z0tA1xV8nTst+E5stpDruVOI
	mQm2C8ijipRM7wtYjVi3xj/fZ9TSIhGePTk9agoa5BrKpTjM8vvxEsC11xli2WuLvHo90n+tFXm
	x6yu2XJtiPzXJKj1jQIX7uihr7f4M7niLAOwfDiGuKyNP6TnhY6RPUMZHHyWeS+270Obj2lyc4F
	PhANRqOFujKL1ExE4AGRODY9Y3cmu4cB8yTCGJgx8HZp42C4QDftbvRvC2hX/Knoo6XeOy4FUxN
	fVb4Ny0aT9I7OCx4fiLVLpnwLBbj+r6KjXmsMGJB/vRVPjU=
X-Received: by 2002:a05:600c:8b2b:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbc0b76e34mr100822885e9.2.1796035949395;
        Mon, 30 Nov 2026 02:52:29 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1270000735e9.13.2026.11.30.02.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:52:28 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Sven Peter <sven@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2] iommu/apple-dart: Properly check the error
Date: Mon, 30 Nov 2026 11:04:16 +0000
Message-ID: <20261130110418.3531-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The apple_dart_device_group() function expects pci_device_group()
(or generic_device_group() for a non-PCI device) to return NULL on
failure. However, both of them return an error pointer instead of
NULL. The error pointer then is immediately dereferenced by the
iommu_group_get_iommudata() function.

Check for an error pointer instead of NULL and return the error.
Small related change: the kmemdup() error path relied on res
holding ERR_PTR(-ENOMEM), so set it there explicitly, as the
function does in other places.

Fixes: f0b636804c7c ("iommu/dart: Clear sid2group entry when a group is freed")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---

v1 -> v2:
- Return -ENOMEM again when kmemdup() fails; v1 returned the group
  after dropping its reference.

 drivers/iommu/apple-dart.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
index d8302128b465..779be265acbe 100644
--- a/drivers/iommu/apple-dart.c
+++ b/drivers/iommu/apple-dart.c
@@ -981,9 +981,10 @@ static struct iommu_group *apple_dart_device_group(struct device *dev)
 #endif
 		group = generic_device_group(dev);
 
-	res = ERR_PTR(-ENOMEM);
-	if (!group)
+	if (IS_ERR(group)) {
+		res = group;
 		goto out;
+	}
 
 	group_master_cfg = iommu_group_get_iommudata(group);
 	if (group_master_cfg) {
@@ -1001,6 +1002,7 @@ static struct iommu_group *apple_dart_device_group(struct device *dev)
 					   GFP_KERNEL);
 		if (!group_master_cfg) {
 			iommu_group_put(group);
+			res = ERR_PTR(-ENOMEM);
 			goto out;
 		}
 
