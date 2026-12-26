Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285724;
	b=y/UxFE7C2Zz9bdkeqJvdlp2YNEMvONwXiQFXTzCkmo7JGJlvcJpA2a3TzKWKDsIZRij1
	 kurFJU6Tervyw1JlwDauA4PvzqiEx05H9wZNQrqQMrw1GmIHmSkbItjl/6fxnvLevw4/g
	 2R9YXbd93gA3oJF4jweFXX9e1WMChf6YDhjmcQtSev3zwIfE7B9hkPbeT0O/zOYB443Zn
	 wHTmsrGzEL7vaHLchlV5+xjuC6bmJxl6CWRbfHJYxZcvrRjk7oHq2ccUZOtS8FW5UuiLc
	 6UYPLUeg59roZ/TH4JyHKnv0WXz5q2/8es2OLCxuWjyIo9QOlUVYLUsJndP32Rr5N7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285724;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9bLiV6zBYj+OTARuChuAi0PfMp1Xfl65dAO5H9+Uh9I=;
	b=S074gWpG896eBP6/voTofHu0/SKue0HLhILSQBmAkv/03a+Urwu0K9qa97ZqvuASoxux
	 i4P7J4vq5XgHLcJpEf+cgDQjlt11Thhxg2okjWP4XUU5zlR22WhD1iBx6DnEKwKuNcJZg
	 pFWSNs+W2WxWiVo/DxXJDFSJy76lgpZlVPJm4OWVlmBLsZCxcgPXXqj29YAxMHeqiqR+3
	 f+61OdqfbxEIz/x6tMJ15/YVHE8X91V3G43IqwKm5ydN+YjWSDzNCeAtrpKsW+wr1uw57
	 /DPC3Zq8yt2InEglcQekWEx+AeA1jcYcSm3ijyDtAw0Ws64vQiqnKoORc98K4fw2+5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bm7QyOFG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6857A606A322;
	Sat, 26 Dec 2026 11:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bm7QyOFG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285724;
	b=G12ONmk/e/QMDIYEQOVkgvWrqn1XFAPANNDeoVHGQC7litAboTJZPXVKLu9jfxQ3yQ5v
	 OKa2itilRw3axbICHTPiWkjMYf0gV573ZtPFEXAME23/X190YM9JHJ1of1iGMVr1gQydv
	 JMwlzcFfc+gzGa6wR38i/3cVgqCfllq+UKtBEAv9Ds7UZgkfwD3Cv1krxUJEUQU3USHYE
	 iTQ/059ZjqHyiXl7hzpXU5Bmb4WT5/dGiPiulQ52oY/z5YF/fVAmjX7r3lX5SkjMma6FI
	 JHFmtE0yfHOWN3rQ8AvsijBDf55MTRWk0TaKHuxMiVjeWMnNHnHE7R6g4L8OWcL6K6w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285724;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9bLiV6zBYj+OTARuChuAi0PfMp1Xfl65dAO5H9+Uh9I=;
	b=c6GYpdke1VVp2ykO9hRVW9dEPYetlIKnVg0KcRRzvi2msnf6go5T8RtxgnWuNL0rryKO
	 +ImGk5/ndi9fYG4isUFEH1bI7ETAC+H9kl6jvljUOy0az1hIy0VHg4opAVTaEylbGS92f
	 iYEjR2R+hp/oCBwm4U2AVUaU1pEgDzDR3jA9XVdVJBdPTB6+2ihQM4lDn/3++zdxqletD
	 K6wan54Yc57tVVJ7Pf04TnjoODNlVhyQ7YjB/6Te3VivFFJjwKve70AltzLfTyLyYak4w
	 pw0vx0bvvBTfx7TE3xHUZTFHdaVFGzcTkXEVN85ryL5jmLS90xDyoBh2L1vNf7UTfag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AE30D1F00936;
	Sat, 26 Dec 2026 11:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285724;
	bh=9bLiV6zBYj+OTARuChuAi0PfMp1Xfl65dAO5H9+Uh9I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Bm7QyOFGnQgTj2KbZxYyT9AgKXKIOTnFXdRLOkWeEvIdhoLbSKXf9+4lRgaj+gpEz
	 9KktShk28gxIuXULKvYyJN41U3CmBKbopGLG6qMNfPqaPaU8uDYklE/QluAubaZDif
	 4jrQFRim8ltXa0oSTduX0+hBh+73APjTiq2FCp4hOKLkuEtlQOSbIyA4eV4gLMFg2a
	 prlJ/aEXHPMXsNLAJBOVBf0sTnHBx8KK+f49jlm02S4/x8jrs9TKMSx+sg0jEgPwLe
	 cMYRHqiKbJ/nBbec/UplmdiyQa7GFUA1yzDpyeCSlnXGIq0hcNvHmroQEkegF5Kqym
	 AWfdzfYw6JAtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35BD457C4E;
	Sat, 26 Dec 2026 11:48:41 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:42 +0000
Subject: [PATCH 4/5] iommu/exynos: Serialize data->master ownership in
 of_xlate()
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
Message-Id: <20261226-iommu-exynos-owner-lifetime-v1-4-d55d25fefc95@gmail.com>
References: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
In-Reply-To: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
To: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org, 
 m.szyprowski@samsung.com
Cc: iommu@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285718; l=3434;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=J2sjSIwSWh2V8toR9NbVKDvJbqw8ELVp9wPxUVGBo4E=;
 b=8NyKOk4PlIsMP3AT4TsBcJaN5zXaKQ4sC3sl7fcZwpACpHPS30UrbEAREIX+CzUm7eH8GRH1v
 /yIKV6ZD19pDVXCHDn5VH9NFkaZFuNuzdrbmq80vHhhM317+3DOJLxU
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

of_iommu_configure() calls exynos_iommu_of_xlate() under
iommu_probe_device_lock, whereas iommu_release_device() holds
group->mutex without iommu_probe_device_lock. Previously,
exynos_iommu_of_xlate() overwrote data->master without locking or
checking whether another device already owned the SYSMMU.

Check data->master under data->lock before allocating owner (returning
-EBUSY if owned by a different device) and re-check when assigning
data->master and linking data->owner_node (unwinding a newly allocated
owner on -EBUSY). Also unlink data->owner_node if it is non-empty before
adding it to owner->controllers; on a multi-SYSMMU -EPROBE_DEFER retry
after dev_iommu_free() leaks the prior owner without calling
ops->release_device(), this cleanly detaches data->owner_node from the
orphaned prior owner instead of corrupting list links.

Known core boundary (not solvable in exynos-iommu.c alone): if
of_iommu_configure_dev() succeeds for one SYSMMU and then fails for a
subsequent SYSMMU (e.g. -EPROBE_DEFER), of_iommu_configure() and
iommu_init_device() free fwspec/dev->iommu without calling
ops->release_device(), leaving the first controller's owner/data->master
state attached until a core rollback hook is added in of_iommu.c.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/iommu/exynos-iommu.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index 43530da..ad2a959 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -1493,6 +1493,8 @@ static int exynos_iommu_of_xlate(struct device *dev,
 	struct platform_device *sysmmu = of_find_device_by_node(spec->np);
 	struct exynos_iommu_owner *owner = dev_iommu_priv_get(dev);
 	struct sysmmu_drvdata *data, *entry;
+	unsigned long flags;
+	bool new_owner = false;
 
 	if (!sysmmu)
 		return -ENODEV;
@@ -1502,6 +1504,15 @@ static int exynos_iommu_of_xlate(struct device *dev,
 	if (!data)
 		return -ENODEV;
 
+	spin_lock_irqsave(&data->lock, flags);
+	if (data->master && data->master != dev) {
+		dev_err(dev, "SYSMMU %s already owned by %s\n",
+			dev_name(data->sysmmu), dev_name(data->master));
+		spin_unlock_irqrestore(&data->lock, flags);
+		return -EBUSY;
+	}
+	spin_unlock_irqrestore(&data->lock, flags);
+
 	if (!owner) {
 		owner = kzalloc_obj(*owner);
 		if (!owner)
@@ -1510,14 +1521,29 @@ static int exynos_iommu_of_xlate(struct device *dev,
 		INIT_LIST_HEAD(&owner->controllers);
 		owner->domain = &exynos_identity_domain;
 		dev_iommu_priv_set(dev, owner);
+		new_owner = true;
 	}
 
 	list_for_each_entry(entry, &owner->controllers, owner_node)
 		if (entry == data)
 			return 0;
 
-	list_add_tail(&data->owner_node, &owner->controllers);
+	spin_lock_irqsave(&data->lock, flags);
+	if (data->master && data->master != dev) {
+		dev_err(dev, "SYSMMU %s already owned by %s\n",
+			dev_name(data->sysmmu), dev_name(data->master));
+		spin_unlock_irqrestore(&data->lock, flags);
+		if (new_owner) {
+			dev_iommu_priv_set(dev, NULL);
+			kfree(owner);
+		}
+		return -EBUSY;
+	}
 	data->master = dev;
+	if (!list_empty(&data->owner_node))
+		list_del_init(&data->owner_node);
+	list_add_tail(&data->owner_node, &owner->controllers);
+	spin_unlock_irqrestore(&data->lock, flags);
 
 	return 0;
 }

-- 
2.98.0


