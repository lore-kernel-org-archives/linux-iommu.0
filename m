Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285725;
	b=Jc06EjbBI9vVK/WqrwEvjMvqMOyyp0MTkY0fd3G5TSBamfbz9qHjtD2LA3W+RPoyZWFy
	 Dk48BzBB8Wmes6m2M3SxFoKInj8HrizsJIeWmiBglbKR0/jOHCpCeHHHEnaF64/BK9dw3
	 k0e2HDaoWL9uBJ6g+AQ2QTvgDlyIXt3fy/qZzU5UV1gAdO5ILT27zPdXxyIG0TphqtqFf
	 gkpwMHePvvwV03V1HrnKOQ5GPT2dVdctncXiGMYctUh7lj5NivPtV9WbG2A5w3XQTG4rL
	 wSNSgG0gLD0lOcgnTm0OFMDg/cQcF1VFqJbie5YTa0ra/kTzhjHMWaQm4Ndw0Xec6+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285725;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=THM+2eLr7GARccneppagGvGqCRW5BeX8AETmbNpfsTs=;
	b=EYq8MhGDGiEq2ZRf6IPpdlJtjSYTRpenfH/70fGOljNMY+7GafbtBocWxv6icvd5fiec
	 UXfRrvSM3LLR6RNTwyKHyC4mEWO06JPsVZM1TcTl1QqjK04G9QusDL1Y3GsJjSbtrHIqJ
	 eL8eD+eDI/643jwQIink4IdbRRZWtg9gi4yTQVTKzSwWBD0PP2HSQ0mVLjSxoYlB/kHxR
	 eaOs1UhzoWBWP9/16G5lxvZCxg0uYnweHyH/8iYCEnSAcpyjSs+fEg6ZiFwdBinpbchp2
	 GEy2VCUOuOzHSykTzO0Y0lHr7jpCOLbSaSxSDIz0toogtlvde+UOMYguvT1A7JZR/vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="if76d/Oy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B12A606A333;
	Sat, 26 Dec 2026 11:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=if76d/Oy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285724;
	b=P16y0zmzhea5+AekjOybL7ooNvWEkhQxsAiTcDKSU4wrF5bOOtJPds2Buzq+n2di4sPQ
	 l0xrQF9OSRG6erO2I58uwRXFu0XcepGOkYO85lZtjNCLIsDSkJNxotH/p8MRh87EfuYoq
	 ueRQaeGpeCj8Wet4Tx1PziA9WPPZeQddLrQJoeUmqVVOkYpXdV9ABHFlUh1valfDCUkbP
	 Ubj0b6+ft/3XgetWVXHg7KJNW0f2dq3ICUKaFqjW9050t6KlOAUZdOEh7DZGbv5uobJx4
	 Y9sBg144UR5l4t/hPKxkSFaezICunuobuAOMrb0LyTB+5+NioWjRsEp0tfF3EmB8Tog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285724;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=THM+2eLr7GARccneppagGvGqCRW5BeX8AETmbNpfsTs=;
	b=ufl7PFbrYPfQPbRE5TDNKk6paTtq1covfbT6BMHIUGo8jjiDMGD/b8JIVmdcXZtz6Hs8
	 bTZrrMvrlLrtf4pC5fvRPiEvSYiHvTjN5VJ4RICIUq0JkP+w6vAjbzDBZkti1yDddKh2d
	 D8EzijWPsciCK+zWllJh47DWhtqvACQBi6N5VzCu4gV0uUyTn/qe9vlmt9pCzqlPte/u0
	 s8PbRHj21hakzX1bWQJBglsqCdYuL7b78HHMo6z2u9BhxH+t3qGU002sxPYvnKkoYdOcZ
	 W62JGxttBnOTB/wUJdT5XC1oiJaGFAsJVdjp3CJGwMW9w/wc01zp4JMvIFHqrJqa/kg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F01CE1F000DA;
	Sat, 26 Dec 2026 11:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285724;
	bh=THM+2eLr7GARccneppagGvGqCRW5BeX8AETmbNpfsTs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=if76d/OyC5huqZ7hySj53wpdituBYp5+LJgll0mndBiNxcupESYaTNRJ7dKSyVvVb
	 0WJcdr9R7EMixl4CHydsLOOIpmKWIrLwBFgNcZ8Rgj9TzqGW71GzUXtU01zTl4vEXV
	 Xz4CDi07bNcpn+9Dk146WLumzm3LNhQUkEcvbN1hbWqtSyO34J3M6xpvgOcNWxU3Bs
	 S4p+irEfdj2Fx5ewCTSrqtr48II/efvfdnilfIVnknGlodOht/upjtnRajOZ3MKdsB
	 IuRceu1mYsNR/4F3+1Wp92+jRjxGNMLd35NPySsc9de+Lz3kYIXpQF4YI/E+PiUZqh
	 wZff9ZR6ATr9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7613557C51;
	Sat, 26 Dec 2026 11:48:41 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:43 +0000
Subject: [PATCH 5/5] iommu/exynos: Release owner state and clear
 data->master on remove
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
Message-Id: <20261226-iommu-exynos-owner-lifetime-v1-5-d55d25fefc95@gmail.com>
References: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
In-Reply-To: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
To: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org, 
 m.szyprowski@samsung.com
Cc: iommu@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285718; l=2903;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=7T5BWTKy3XbcOT793IHJsFPnHK31FONkHJVho1fsM3E=;
 b=zxXRzeOt+Vm6lcbOePr2AxpB5vxfOrPeAU12biV6zPO/0TO2uf59r2XRK5hS+AWIw8AQntt7R
 sX3Xku8LkEsDXWjIR5pV3//5bmLNXJFvjNxwJ8AX04KU1jAJSVuCSbI
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

exynos_iommu_release_device() previously called device_link_del()
directly on data->link (which can be NULL if device_link_add() failed,
or already freed by device_links_purge() before
BUS_NOTIFY_REMOVED_DEVICE fires), leaked struct exynos_iommu_owner, and
left data->master and data->owner_node dangling after dev_iommu_free().

With rpm_lock now owned by struct sysmmu_drvdata, fault handling
guarded against NULL data->master, and data->master updates serialized
by data->lock:

- Defensively detach any unexpectedly still-attached domain (under
  normal core ordering iommu_deinit_device() already attaches
  release_domain before calling ops->release_device()).
- Replace device_link_del(data->link) with a NULL-checked
  device_link_remove(dev, data->sysmmu) and clear data->link.
- Clear data->master and unlink data->owner_node atomically under
  data->lock when data->master == dev (preventing a race with
  exynos_iommu_of_xlate() for another device).
- Clear dev->iommu->priv directly (avoiding dev_iommu_priv_set()'s
  lockdep_assert_held(&iommu_probe_device_lock), which is not held by
  __iommu_group_remove_device()) and kfree(owner).

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/iommu/exynos-iommu.c | 38 +++++++++++++++++++++++++++++++++++---
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index ad2a959..5ee3e10 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -1481,10 +1481,42 @@ static struct iommu_device *exynos_iommu_probe_device(struct device *dev)
 static void exynos_iommu_release_device(struct device *dev)
 {
 	struct exynos_iommu_owner *owner = dev_iommu_priv_get(dev);
-	struct sysmmu_drvdata *data;
+	struct sysmmu_drvdata *data, *next;
+	unsigned long flags;
 
-	list_for_each_entry(data, &owner->controllers, owner_node)
-		device_link_del(data->link);
+	if (!owner)
+		return;
+
+	list_for_each_entry_safe(data, next, &owner->controllers, owner_node) {
+		struct exynos_iommu_domain *dom;
+
+		spin_lock_irqsave(&data->lock, flags);
+		dom = data->domain;
+		spin_unlock_irqrestore(&data->lock, flags);
+		if (WARN_ON_ONCE(dom))
+			__sysmmu_detach_controller(data, dom);
+
+		if (data->link) {
+			device_link_remove(dev, data->sysmmu);
+			data->link = NULL;
+		}
+
+		spin_lock_irqsave(&data->lock, flags);
+		if (data->master == dev) {
+			data->master = NULL;
+			list_del_init(&data->owner_node);
+		} else {
+			WARN_ON_ONCE(1);
+		}
+		spin_unlock_irqrestore(&data->lock, flags);
+	}
+
+	/*
+	 * Do not call dev_iommu_priv_set() here: iommu_release_device()
+	 * invokes us under group->mutex without iommu_probe_device_lock.
+	 */
+	dev->iommu->priv = NULL;
+	kfree(owner);
 }
 
 static int exynos_iommu_of_xlate(struct device *dev,

-- 
2.98.0


