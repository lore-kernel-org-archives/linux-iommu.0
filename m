Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289219;
	b=1+te+RztHb5x3f2+LQ4xJKI/B6KPf6TS5Mg9m88jr05KlheXPk1J8OyB47yQGiSBQzPv
	 fpjguIY5uxHn51Jk88n9oobwxYcMde/+G2M8cXfpFoYMPQkC+nywGgfT/YjXu0LVftztv
	 cleIQCxopmJP1ADCgyyxGUq7ql8Y4h+A0vcZjVJB3PEFJzE9ZVVz417+aOU0QBF95Ew/b
	 eYHrkP3FDxZjZwRPCFHmWMsET4V0sjGdUlHgLXEkOAuc4b/WS/IRHTxC5SmYElOs2gbon
	 ECqMG387L9qBuz28QTtTMa6YPbTFi0z3TF5kNcoURHDyvVumtKwwU4miev/IzWTFWzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=gfH2g69XPz5bE/NJ637d559Uf/Ha73FF/T16ikDgjO0=;
	b=r+jRIxW8WqLgmdKOHf7GmmiMFH1fmsX7+fkHAyn5cKa6UgULVoivXWCPyXwYUsQKkVWk
	 naWxBp6vXnXATZebyPDAdTZdUuHsVHlL86HxtIAigYnO9Nf+Un/kxb7uoS8LfgJW8eMBN
	 cflG7d0jkJiW5ifIzmW3j6MNFPL7ewDYzqzxwQaAb4X7r0PKciBPT31jtad86mzZ4e6jK
	 bR7FyXQmxgBl0yAXiwg4oTZ8RksQ/1gvX/DLOSM4jzJM4SRFFjPngUqjGWsXKtb1urQL6
	 bzCj3ik8xkIUqXaUijZAATjSZiyw2K7BO+7s+GUiB1PbWugCYbj8QdrKKJEo0sCEtZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nmDz5jDz;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF54606A32D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 23:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF54606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nmDz5jDz
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8651b60905fso37163a34.3
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 15:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797289217; x=1797894017; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gfH2g69XPz5bE/NJ637d559Uf/Ha73FF/T16ikDgjO0=;
        b=nmDz5jDzyaiOtr8+19RvBWS1IcAol/2R0sdNEPQHyCNE5zh7kI0w19Y+PQQBSZGJSP
         Pk3+eTwmmx2S37m6xWIKTKklq7XoT7tG5ZKKMmXSkWJL65vt1eEdLFnW6seDVlj4TWyj
         DvucdzRSthLTrAl1C5MwUyu6prgt809++VPdmh104cYbrBV1ZfJToCL0D3By/2GZijes
         GovEPXDL02Nxw68Q918xSN6TNT7y+kXQ6ZFQkBflDpNCivj10iL/zj/KwXR/qZqPCdtF
         d190ZugsNgc8HYBXasErapA0WKGfm+YH21b6yVwaT7etrmwAhAV6xHH10BSPjwclAZ6e
         gnFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797289217; x=1797894017;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gfH2g69XPz5bE/NJ637d559Uf/Ha73FF/T16ikDgjO0=;
        b=1bX+5ovnf6kxmiscmbBqqBYJYAeE0tvnXcA9mQRb0wme41RO3Ktti98gSSEcNZq7eI
         LhldKTtyQzuij1DTgG41pc40efvOgkhqHbPQpQjekmibwzBXltKZkuG9KBee/bfQscaz
         AvV2A8EQ7nXhXP4mMT5RTuuWfx9d8iCbOXVwl2vIM3PHhB1eTYB3YWybO+n4cJQp1nKK
         dz/HRzluPU76Kg5vScnxRdEUHMa1I4bA+B+Lk4MhyQXk7dHzHSUIPzfGIvekYrhd1O1C
         e7kFnDugTHrL3Vam1PNuc+mzOEklqQestMspaz2pJX9QOYrCBQ1OgTovXzkT3U/99Cgq
         5rYg==
X-Forwarded-Encrypted: i=1; AL+hErFm7xyu/kvm+/pIZYFgcFXXkRLcfFpyeP+1wGH/MN4nAn0LJoI0Ov3bKBKd4tDrCcLQLR7muA==@lists.linux.dev
X-Gm-Message-State: APuU4Z812KcxxNrHazMQavX5EAj1vp1J7GgpQ7rKeaqwMpqy+ID2elG9
	JG6tnYdGwVY3vE2yRevIYeKZg+tNku24pzgdn38kxp1Q0j/bC79WgfUR1yJ0q3jLuL6ts8crIKC
	N9ZXLriLodv0nDQ==
X-Received: from ilej7-n1.prod.google.com ([2002:a05:6e02:6207:10b0:54e:9334:25f5])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:34d4:b0:71a:f1f3:558d with SMTP id 006d021491bc7-71dfa22e88fmr158081eaf.89.1797289217452;
 Mon, 14 Dec 2026 15:00:17 -0800 (PST)
Date: Mon, 14 Dec 2026 23:00:09 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214230009.2959636-1-skhawaja@google.com>
Subject: [PATCH] iommu/vt-d: Drop goto labels from domain_attach_iommu()
From: Samiullah Khawaja <skhawaja@google.com>
To: Lu Baolu <baolu.lu@linux.intel.com>, Joerg Roedel <joro@8bytes.org>
Cc: David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"

domain_attach_iommu() takes iommu->did_lock with guard(mutex) but still
unwinds its error paths with goto. include/linux/cleanup.h says goto and
the cleanup helpers should not be mixed in the same function.

Free the resources and return directly in each error path, and drop the
labels.

No functional change.

Tested with the vfio_pci_driver_test selftest on an Intel Sapphire
Rapids host using an Intel DSA device. All tests pass.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
---
 drivers/iommu/intel/iommu.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 1a44c438603c..806a467ef59e 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -1033,7 +1033,7 @@ static bool first_level_by_default(struct intel_iommu *iommu)
 int domain_attach_iommu(struct dmar_domain *domain, struct intel_iommu *iommu)
 {
 	struct iommu_domain_info *info, *curr;
-	int num, ret = -ENOSPC;
+	int num;
 
 	if (domain->domain.type == IOMMU_DOMAIN_SVA)
 		return 0;
@@ -1054,7 +1054,8 @@ int domain_attach_iommu(struct dmar_domain *domain, struct intel_iommu *iommu)
 			      iommu->max_domain_id - 1, GFP_KERNEL);
 	if (num < 0) {
 		pr_err("%s: No free domain ids\n", iommu->name);
-		goto err_unlock;
+		kfree(info);
+		return -ENOSPC;
 	}
 
 	info->refcnt	= 1;
@@ -1063,17 +1064,12 @@ int domain_attach_iommu(struct dmar_domain *domain, struct intel_iommu *iommu)
 	curr = xa_cmpxchg(&domain->iommu_array, iommu->seq_id,
 			  NULL, info, GFP_KERNEL);
 	if (curr) {
-		ret = xa_err(curr) ? : -EBUSY;
-		goto err_clear;
+		ida_free(&iommu->domain_ida, info->did);
+		kfree(info);
+		return xa_err(curr) ? : -EBUSY;
 	}
 
 	return 0;
-
-err_clear:
-	ida_free(&iommu->domain_ida, info->did);
-err_unlock:
-	kfree(info);
-	return ret;
 }
 
 void domain_detach_iommu(struct dmar_domain *domain, struct intel_iommu *iommu)
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

