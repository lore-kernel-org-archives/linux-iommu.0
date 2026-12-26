Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285725;
	b=LYonSPDmsWXTMeTGXd06PvA5JqkoKDQLfbCFp3acm/6l1HTjept9wa7J2FhWbt8hX9gd
	 tE7Aqa239e9WaWKQB9GDdHDbVt7eDASnm/XGEhvNDI2J0siFVD+6p+jB3MNr+iV39FOXa
	 DlXUe5H9hg+kGB02ozQZMUF3kpr3o9YBNFGRprwrMTiqi2VBiL7kSJGXbpi1YHbGNuoQ3
	 nH3p3AIOGObMtdrfLj2be10dR3PKH82Ok1N+sMWRHtX1ULdj25PayZdWWhsDDPY544Hy3
	 meHOTxWvtJdP27ZBl120G4A+gAGZpSc1WqnON+nElcURDnSABvAJQ5s4Xu/mZOFSLnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285725;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O65fgKgqEwQwJFG1jOKotEI6tjqJ/yEdXLVvVQR1s6s=;
	b=l8W3vWOcmutxn5WKepmdVIUXVplFHio28jfiilY/jIKRp6nXxSmwH3N9Dqlfrwe/JQsH
	 0C4wpewpqxltXx9kQkdhfSEz2jL0omdKPh/1JYlPGQ0ooVXqvO3ywsVhESWM041HVAbL6
	 vxstaHVcJYsoYkSEw9wWdXoCA1YoIgEY8vK3AcFitN2nD36ErySaDm5K7cYs45GADKc1J
	 tH0gfy1aWr7JSBbLJnqLDm6quarJjibTVSgSArKdm3cAhdXoUp+YDnRJR4YNqJoC4KFxl
	 g9zV/9ag3Otlk2CBq10jj/EEY3YpSK9HhVPwYJm2gh28WerBxBuWdXiKSAiHP6gM9vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqOn+cEH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52825606A33B;
	Sat, 26 Dec 2026 11:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqOn+cEH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285725;
	b=ui8tCa5mPifaSYewR0zmi4tiyiEuTW98/QUn44clblV2ZpjRpY+XwkBqVQi/HFOszAfv
	 v92UDpJVN7sbxbv2QIX8ZmrXf1KYo7Q0dhAhsHNEzw9bpPHqAfn9Yzyg8Cs3K2GGMH/gw
	 vMAN/rxFOtg6WlQXdPfm2Q/wzJx7ERVKelRZrus8P4XcJ5aTNJEPeOhL5pyLy/fADQeWw
	 7s61vskr90m3ARh5OSVvLc6OqRqjWn8AcuVF0te5eUtlwRizLlsBx44h3uhPruP+MfdNY
	 bKqIVPmTs0WUkV+j+1Xm5GEMC0IzhUQHrIZm+sMyaqasyhfyMJ3X3XAlDYWUASA+Kuw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285725;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O65fgKgqEwQwJFG1jOKotEI6tjqJ/yEdXLVvVQR1s6s=;
	b=rNvR3FSuniu388WSEoKKlxOFNxgBIQu3DiNP5srmSrwCybcPSOYV2iD/z+fq92T6hY45
	 FltTopsp7TLhMDxAHAfa9vQCweYENqCnFY2mxRpAphBS9vuQGeOFczLEk75rwy4hTNlv1
	 JqTfVZbgbYiIRPynYhjTR0iOOcAtVr4S+ceDc2nfttFFtM2KIJF1M8xD5ormEdugk2jr7
	 Na89xmp0bQPyTsZAGg/411iKlygaIqRstmfQyWdDXuOtYzmDfC8Shz7ofTmcjyXBidlfr
	 qM7FBM3OhxwmINfGeuv1hUEcSjcpp8X33tzw4gSeSmJkrs6FxnwoTYb7SFBTmf3D/xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 291B91F000DD;
	Sat, 26 Dec 2026 11:48:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285725;
	bh=O65fgKgqEwQwJFG1jOKotEI6tjqJ/yEdXLVvVQR1s6s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lqOn+cEHmUuGMmWWDccWDl1yI2/sq7GFHUg34zPiwbr7nRyVTMS0+Yx4DqQx5mlPw
	 2j3Fh19X4znNdBoSG7OOz6UctUvZhNo2+A1/na4nkKbkmCbr3Wc1uFjQg6BfPunVy3
	 0eqbzHALq2tmANbK1p3J5+Ly9tSCzob8RfY2+OmYr0BUB3s1eMCt17ydCq2dO8CEs4
	 nMnIE6uJduVsW5NNskN6BkNqPyJs/+XVPdzr1ufju/SH45m0AUUxFfl2URh9nNTdf1
	 iUavrkvw9pJw+W4/p1EGKwUslkFFYCGElrfow1eSVuv8zUYKC5XsMGNwufHtTdTB6i
	 bgbtHBq34ixtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA09057C46;
	Sat, 26 Dec 2026 11:48:40 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:48:40 +0000
Subject: [PATCH 2/5] iommu/exynos: Move rpm_lock to sysmmu_drvdata and
 track rpm_active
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
Message-Id: <20261226-iommu-exynos-owner-lifetime-v1-2-d55d25fefc95@gmail.com>
References: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
In-Reply-To: <20261226-iommu-exynos-owner-lifetime-v1-0-d55d25fefc95@gmail.com>
To: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org, 
 m.szyprowski@samsung.com
Cc: iommu@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285718; l=8926;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=RdYboNlwZ7rzW8QTqTsDU/REjGtPIt83ygEUoFLnExA=;
 b=419fW4sAQAQm4A97Bpy0a19uLvmCqKsksYZQkZho467cDZiXvVMrKDK7RC51Kb81XC+z+lACu
 WOMhcsHHuk9BieirA/2BIV/04SfCHBdSS13xuIdNqeWs9HSInSGxoXJ
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

exynos_sysmmu_suspend() and exynos_sysmmu_resume() currently read
data->master without locking and dereference dev_iommu_priv_get(master)
to lock owner->rpm_lock. Because pm_runtime_force_suspend()/resume()
invoke those callbacks directly without setting RPM_SUSPENDING or
RPM_RESUMING, pm_runtime_barrier() cannot serialize against them,
preventing safe teardown of owner in exynos_iommu_release_device().

In addition, checking pm_runtime_active(data->sysmmu) in attach/detach
paths leaves three races:
- During RPM_SUSPENDING, identity_attach() skips __sysmmu_disable() and
  clears data->domain, so the waiting suspend callback also skips it.
- During RPM_RESUMING, attach_device() can skip __sysmmu_enable()
  after exynos_sysmmu_resume() already saw data->domain == NULL,
  leaving DMA bypassing the SYSMMU.
- After pm_runtime_force_suspend(), pm_runtime_active() still returns
  true because disable_depth is non-zero.

Move rpm_lock into struct sysmmu_drvdata, track rpm_active under
data->rpm_lock (initialized to !IS_ENABLED(CONFIG_PM)), initialize
domain_node and owner_node in exynos_sysmmu_probe(), and check
data->domain and data->active under data->lock. Introduce
__sysmmu_detach_controller() and iterate owner->controllers in
exynos_iommu_identity_attach() so detaching one master on a shared
domain no longer unlinks other masters' controllers.

Lock hierarchy (acyclic):
  iommu_probe_device_lock -> group->mutex -> data->rpm_lock ->
    domain->lock -> data->lock
  domain->pgtablelock -> domain->lock -> data->lock

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/iommu/exynos-iommu.c | 124 +++++++++++++++++++++++++------------------
 1 file changed, 71 insertions(+), 53 deletions(-)

diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
index ff5c390..a7485f7 100644
--- a/drivers/iommu/exynos-iommu.c
+++ b/drivers/iommu/exynos-iommu.c
@@ -17,6 +17,7 @@
 #include <linux/interrupt.h>
 #include <linux/kmemleak.h>
 #include <linux/list.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
@@ -243,7 +244,6 @@ static const char * const sysmmu_v7_fault_names[] = {
 struct exynos_iommu_owner {
 	struct list_head controllers;	/* list of sysmmu_drvdata.owner_node */
 	struct iommu_domain *domain;	/* domain this device is attached */
-	struct mutex rpm_lock;		/* for runtime pm of all sysmmus */
 };
 
 /*
@@ -299,6 +299,8 @@ struct sysmmu_drvdata {
 	struct clk *aclk;		/* SYSMMU's aclk clock */
 	struct clk *pclk;		/* SYSMMU's pclk clock */
 	struct clk *clk_master;		/* master's device clock */
+	struct mutex rpm_lock;		/* serializes runtime PM & attach */
+	bool rpm_active;		/* guarded by rpm_lock */
 	spinlock_t lock;		/* lock for modifying state */
 	bool active;			/* current status */
 	struct exynos_iommu_domain *domain; /* domain we belong to */
@@ -807,6 +809,10 @@ static int exynos_sysmmu_probe(struct platform_device *pdev)
 
 	data->sysmmu = dev;
 	spin_lock_init(&data->lock);
+	mutex_init(&data->rpm_lock);
+	INIT_LIST_HEAD(&data->domain_node);
+	INIT_LIST_HEAD(&data->owner_node);
+	data->rpm_active = !IS_ENABLED(CONFIG_PM);
 
 	__sysmmu_get_version(data);
 
@@ -860,36 +866,38 @@ err_dma_set_mask:
 static int __maybe_unused exynos_sysmmu_suspend(struct device *dev)
 {
 	struct sysmmu_drvdata *data = dev_get_drvdata(dev);
-	struct device *master = data->master;
-
-	if (master) {
-		struct exynos_iommu_owner *owner = dev_iommu_priv_get(master);
+	unsigned long flags;
+	bool need_disable;
 
-		mutex_lock(&owner->rpm_lock);
-		if (data->domain) {
-			dev_dbg(data->sysmmu, "saving state\n");
-			__sysmmu_disable(data);
-		}
-		mutex_unlock(&owner->rpm_lock);
+	mutex_lock(&data->rpm_lock);
+	data->rpm_active = false;
+	spin_lock_irqsave(&data->lock, flags);
+	need_disable = data->domain && data->active;
+	spin_unlock_irqrestore(&data->lock, flags);
+	if (need_disable) {
+		dev_dbg(data->sysmmu, "saving state\n");
+		__sysmmu_disable(data);
 	}
+	mutex_unlock(&data->rpm_lock);
 	return 0;
 }
 
 static int __maybe_unused exynos_sysmmu_resume(struct device *dev)
 {
 	struct sysmmu_drvdata *data = dev_get_drvdata(dev);
-	struct device *master = data->master;
-
-	if (master) {
-		struct exynos_iommu_owner *owner = dev_iommu_priv_get(master);
+	unsigned long flags;
+	bool need_enable;
 
-		mutex_lock(&owner->rpm_lock);
-		if (data->domain) {
-			dev_dbg(data->sysmmu, "restoring state\n");
-			__sysmmu_enable(data);
-		}
-		mutex_unlock(&owner->rpm_lock);
+	mutex_lock(&data->rpm_lock);
+	data->rpm_active = true;
+	spin_lock_irqsave(&data->lock, flags);
+	need_enable = data->domain && !data->active;
+	spin_unlock_irqrestore(&data->lock, flags);
+	if (need_enable) {
+		dev_dbg(data->sysmmu, "restoring state\n");
+		__sysmmu_enable(data);
 	}
+	mutex_unlock(&data->rpm_lock);
 	return 0;
 }
 
@@ -976,6 +984,34 @@ err_pgtable:
 	return NULL;
 }
 
+static void __sysmmu_detach_controller(struct sysmmu_drvdata *data,
+				       struct exynos_iommu_domain *domain)
+{
+	unsigned long flags;
+	bool need_disable;
+
+	pm_runtime_get_noresume(data->sysmmu);
+	mutex_lock(&data->rpm_lock);
+	spin_lock_irqsave(&data->lock, flags);
+	need_disable = data->domain == domain && data->active;
+	spin_unlock_irqrestore(&data->lock, flags);
+
+	if (need_disable)
+		__sysmmu_disable(data);
+
+	spin_lock_irqsave(&domain->lock, flags);
+	spin_lock(&data->lock);
+	if (data->domain == domain) {
+		data->pgtable = 0;
+		data->domain = NULL;
+		list_del_init(&data->domain_node);
+	}
+	spin_unlock(&data->lock);
+	spin_unlock_irqrestore(&domain->lock, flags);
+	mutex_unlock(&data->rpm_lock);
+	pm_runtime_put(data->sysmmu);
+}
+
 static void exynos_iommu_domain_free(struct iommu_domain *iommu_domain)
 {
 	struct exynos_iommu_domain *domain = to_exynos_domain(iommu_domain);
@@ -1023,8 +1059,7 @@ static int exynos_iommu_identity_attach(struct iommu_domain *identity_domain,
 	struct exynos_iommu_owner *owner = dev_iommu_priv_get(dev);
 	struct exynos_iommu_domain *domain;
 	phys_addr_t pagetable;
-	struct sysmmu_drvdata *data, *next;
-	unsigned long flags;
+	struct sysmmu_drvdata *data;
 
 	if (owner->domain == identity_domain)
 		return 0;
@@ -1032,27 +1067,10 @@ static int exynos_iommu_identity_attach(struct iommu_domain *identity_domain,
 	domain = to_exynos_domain(owner->domain);
 	pagetable = virt_to_phys(domain->pgtable);
 
-	mutex_lock(&owner->rpm_lock);
-
-	list_for_each_entry(data, &owner->controllers, owner_node) {
-		pm_runtime_get_noresume(data->sysmmu);
-		if (pm_runtime_active(data->sysmmu))
-			__sysmmu_disable(data);
-		pm_runtime_put(data->sysmmu);
-	}
+	list_for_each_entry(data, &owner->controllers, owner_node)
+		__sysmmu_detach_controller(data, domain);
 
-	spin_lock_irqsave(&domain->lock, flags);
-	list_for_each_entry_safe(data, next, &domain->clients, domain_node) {
-		spin_lock(&data->lock);
-		data->pgtable = 0;
-		data->domain = NULL;
-		list_del_init(&data->domain_node);
-		spin_unlock(&data->lock);
-	}
 	owner->domain = identity_domain;
-	spin_unlock_irqrestore(&domain->lock, flags);
-
-	mutex_unlock(&owner->rpm_lock);
 
 	dev_dbg(dev, "%s: Restored IOMMU to IDENTITY from pgtable %pa\n",
 		__func__, &pagetable);
@@ -1083,27 +1101,28 @@ static int exynos_iommu_attach_device(struct iommu_domain *iommu_domain,
 	if (err)
 		return err;
 
-	mutex_lock(&owner->rpm_lock);
-
-	spin_lock_irqsave(&domain->lock, flags);
 	list_for_each_entry(data, &owner->controllers, owner_node) {
+		bool need_enable;
+
+		pm_runtime_get_noresume(data->sysmmu);
+		mutex_lock(&data->rpm_lock);
+		spin_lock_irqsave(&domain->lock, flags);
 		spin_lock(&data->lock);
 		data->pgtable = pagetable;
 		data->domain = domain;
 		list_add_tail(&data->domain_node, &domain->clients);
+		need_enable = data->rpm_active && !data->active;
 		spin_unlock(&data->lock);
-	}
-	owner->domain = iommu_domain;
-	spin_unlock_irqrestore(&domain->lock, flags);
+		spin_unlock_irqrestore(&domain->lock, flags);
 
-	list_for_each_entry(data, &owner->controllers, owner_node) {
-		pm_runtime_get_noresume(data->sysmmu);
-		if (pm_runtime_active(data->sysmmu))
+		if (need_enable)
 			__sysmmu_enable(data);
+
+		mutex_unlock(&data->rpm_lock);
 		pm_runtime_put(data->sysmmu);
 	}
 
-	mutex_unlock(&owner->rpm_lock);
+	owner->domain = iommu_domain;
 
 	dev_dbg(dev, "%s: Attached IOMMU with pgtable %pa\n", __func__,
 		&pagetable);
@@ -1489,7 +1508,6 @@ static int exynos_iommu_of_xlate(struct device *dev,
 			return -ENOMEM;
 
 		INIT_LIST_HEAD(&owner->controllers);
-		mutex_init(&owner->rpm_lock);
 		owner->domain = &exynos_identity_domain;
 		dev_iommu_priv_set(dev, owner);
 	}

-- 
2.98.0


