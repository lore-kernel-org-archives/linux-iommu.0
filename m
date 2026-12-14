Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211024;
	b=JKgVOUj/G8Zx1PZyozZFDcwnbynoK3cYfvB6ePZho5eBWE4TXFV+VOdvqlSq17H2Yc5D
	 heaxGPgwBNXEBHmdpz3kpQZfBpRU2hC0ov90EmrUxYdIqFX/XreQMg20psNMzCNvwP07V
	 bJ1d7fF9atV0MfPnS5049uqkIdHhbRR6SMEO3xx9ar7QzWJMqUQO9dgw+yWnYzdtbROvx
	 GQ7QMA0H/CijyMoaQnJiOl3hln8DDl3a8bR8RXCZj4+ohhUfvUaVqXoled53RVtZ+Czac
	 6NyGwCSwIxHZGtYxIv5dK6nyf7bOQcFnyxz5yxvpc0hBiTIrQ3sDCtQ9HQKfYJPLaFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=bsfMa6j1YNC0hYZxfenShsvGmMRar18rRtcgrnVErMs=;
	b=GX4C5Kj9ksQsk0zfuP79xSdap/LJwIhhLKBvG8Um6ZoDGw2tjOp6xBwwKJqUKZ8b9rqI
	 K/2m0JVIeJ9mBVAGmJLu4FFwDwgYnkefqZ0g4ZQT4Pl2d407CNNfvnmWZQSu3NpryViWa
	 kMT8Fs1B7PAOjEanq6grgox3bRw+8BxP+K4PIMgZ++8PwytTFHINLAM0HjANrZ5RnOYC4
	 r7K3ojWNwwxuykTFejG1VoDCh60HqSOlHZFmwVtn5tACc0Y+mvwVSnKpZ/Q3RUZB1+dwg
	 VvEnQ0pNT1mqMFH31fj0VVvj++3cKtQeYfq3vwL8HmafIpwZemG6X8wT4f7pTT38h5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="SQM/Oy8W";
	arc=none smtp.remote-ip=209.85.160.70
Received: from mail-oa1-f70.google.com (mail-oa1-f70.google.com [209.85.160.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D12960A260E
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 01:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D12960A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--skhawaja.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SQM/Oy8W
Received: by mail-oa1-f70.google.com with SMTP id 586e51a60fabf-4ba0e4ca606so1532929fac.2
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 17:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797211023; x=1797815823; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bsfMa6j1YNC0hYZxfenShsvGmMRar18rRtcgrnVErMs=;
        b=SQM/Oy8WsfOZ/yqh9N7cPt9CICt/uMD2OcZHhVDfRmVLLs9N7c17pHAiyjC8YxQyH6
         M9YfNNKXugCuWr8XxWt2JnGElGB8NQu4beiIvASROecJTqYbJdPHW/BMHXdy3jZHPQma
         5j1GASMAF9Q+nQ/BU36llrpzjcyhRbTZDsvgzvTJaTw0QCDdiJARMmKbJSIBq/tSqYqP
         ESd19qJRwqeV83SRliHjfuPj00Hrm+UTMyOcV4FAQCi0r/+ufGunjcVpfOke4TJc7n8i
         pL7si7UANLqM5xHUSmfVL/AijtvG+cRME40bNV5vUt6TtgfiF8kgY2chpXdT0Bf9k6Kf
         PSUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797211023; x=1797815823;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsfMa6j1YNC0hYZxfenShsvGmMRar18rRtcgrnVErMs=;
        b=cF6A5ENUzyTFictGXuq6fmLvQtSEbRzH8klJwx8mEzxygD29QpoHXx7jwMfuKOJh9X
         BknZJ5gbUtDSPDbQoqCMtwSyqNadrP3OCKjZNpVJNkS0oSiegqDxSVgZKUYF8Ry73ZYM
         9LNUkkBltUHhpejBEjCR+XBMkmW2OcE7xRRIu+7N+G/slwbvYnCdIfXRUReNg8CipJzP
         gk8GJSHyhYsiOrvExYm17+C97ZhISBnUSWcc6MhuN67YOKszlGhUu5xHDTKjOt1kGFDD
         SjfHqKy+yG8HewaU6NgsF69IUUSRV6nud+SxvFxRlcrdUV4Fy34OItmxkLlXSGlEKgdl
         3cGQ==
X-Forwarded-Encrypted: i=1; AL+hErF1CRktxCP27jR17vvtSAOwVtPfDsPiMgeZWdEsOAuLI3GVyhUmgfm94OJb7T0U/v01ViWOAQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8ps2acu2TgvnWaGtsTyi2YQuu8+947P2BeDuI93iARPpjAS434
	RMNuLofIjtSnm09Po7MyNe7Xldx2qzog+BS/w4f2fV+XxXA2r0AW8Yynl1Lhl2GWG1gsAHfoCoF
	CJF1jpFLZoxZI6Q==
X-Received: from iocny17-n2.prod.google.com ([2002:a05:6602:c751:20b0:9ea:2162:c663])
 (user=skhawaja job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:1629:b0:6c0:7620:fccf with SMTP id 006d021491bc7-71c623d22c8mr5272386eaf.57.1797211022981;
 Sun, 13 Dec 2026 17:17:02 -0800 (PST)
Date: Mon, 14 Dec 2026 01:16:40 +0000
In-Reply-To: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261214011648.1324877-1-skhawaja@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214011648.1324877-11-skhawaja@google.com>
Subject: [PATCH v9 10/18] iommu/vt-d: Combine disable_dmar_iommu() and free_dmar_iommu()
From: Samiullah Khawaja <skhawaja@google.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	David Woodhouse <dwmw2@infradead.org>
Cc: Samiullah Khawaja <skhawaja@google.com>, Robin Murphy <robin.murphy@arm.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	David Matlack <dmatlack@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
	Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>
Content-Type: text/plain; charset="UTF-8"

Every caller of disable_dmar_iommu() immediately follows it with a call
to free_dmar_iommu(). Combine the two helpers into release_dmar_iommu()
and simplify the teardown and error paths in init_dmars(),
intel_iommu_add(), and dmar_iommu_hotplug().

Also drop the early return when
WARN_ON(!ida_is_empty(&iommu->domain_ida)) triggers so translation is
still disabled before freeing the IOMMU resources.

Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/iommu.c | 30 ++++++++++--------------------
 1 file changed, 10 insertions(+), 20 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index b880eea48eff..d7bbf21059a1 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -985,21 +985,17 @@ static void iommu_disable_translation(struct intel_iommu *iommu)
 	raw_spin_unlock_irqrestore(&iommu->register_lock, flag);
 }
 
-static void disable_dmar_iommu(struct intel_iommu *iommu)
+static void release_dmar_iommu(struct intel_iommu *iommu)
 {
 	/*
 	 * All iommu domains must have been detached from the devices,
 	 * hence there should be no domain IDs in use.
 	 */
-	if (WARN_ON(!ida_is_empty(&iommu->domain_ida)))
-		return;
+	WARN_ON(!ida_is_empty(&iommu->domain_ida));
 
 	if (iommu->gcmd & DMA_GCMD_TE)
 		iommu_disable_translation(iommu);
-}
 
-static void free_dmar_iommu(struct intel_iommu *iommu)
-{
 	if (iommu->copied_tables) {
 		bitmap_free(iommu->copied_tables);
 		iommu->copied_tables = NULL;
@@ -1867,10 +1863,8 @@ static int __init init_dmars(void)
 	return 0;
 
 free_iommu:
-	for_each_active_iommu(iommu, drhd) {
-		disable_dmar_iommu(iommu);
-		free_dmar_iommu(iommu);
-	}
+	for_each_active_iommu(iommu, drhd)
+		release_dmar_iommu(iommu);
 
 	return ret;
 }
@@ -2280,12 +2274,12 @@ static int intel_iommu_add(struct dmar_drhd_unit *dmaru)
 	if (ecap_prs(iommu->ecap)) {
 		ret = intel_iommu_enable_prq(iommu);
 		if (ret)
-			goto disable_iommu;
+			goto out;
 	}
 
 	ret = dmar_set_interrupt(iommu);
 	if (ret)
-		goto disable_iommu;
+		goto out;
 
 	iommu_set_root_entry(iommu);
 	iommu_enable_translation(iommu);
@@ -2293,10 +2287,8 @@ static int intel_iommu_add(struct dmar_drhd_unit *dmaru)
 	iommu_disable_protect_mem_regions(iommu);
 	return 0;
 
-disable_iommu:
-	disable_dmar_iommu(iommu);
 out:
-	free_dmar_iommu(iommu);
+	release_dmar_iommu(iommu);
 	return ret;
 }
 
@@ -2310,12 +2302,10 @@ int dmar_iommu_hotplug(struct dmar_drhd_unit *dmaru, bool insert)
 	if (iommu == NULL)
 		return -EINVAL;
 
-	if (insert) {
+	if (insert)
 		ret = intel_iommu_add(dmaru);
-	} else {
-		disable_dmar_iommu(iommu);
-		free_dmar_iommu(iommu);
-	}
+	else
+		release_dmar_iommu(iommu);
 
 	return ret;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

