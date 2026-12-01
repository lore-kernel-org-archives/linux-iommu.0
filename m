Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109798;
	b=nKnKdzEwhU0FFChH/Zd4A8bx8HRfk+Dlmd+XQgf5Qg66Q/nOEwLqS9xKLrfTpKzdHTmM
	 +gXJg7P4qZb7ybh03fRFjFQGPQV7NYzUbucRLbxU67HHWFYSOwcxZgj6TRgOt3t4UYojK
	 h9In1m17CHKLscu1ThAn8K7/yesYWEOPf3WMt3q0aHednankNk6qLqS6W9xONaYzrBrnr
	 fDor89QiA8UaDNw3gYB+xK8HiQRsJSrVzT6BYV1RQmNThKWdXvcqw4xMmC3brFzPfuxJB
	 3hJ/Cg3MmTLP2xWcXM4PoOyXwuxoTDgJj/gOYkzZoGIw55220gHb4qQCsiMu5XQ6ePw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109798;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=hZCqgcCY4BfaXn6WOwB1ReaIFPuGLRtcxRdMTi9B8j4=;
	b=rI42hEls/kqNdzm6+zgvqoTcVhcfssPxu69zK4JuTp6hhqWuydDlQIUuv8w4b5aagzh/
	 Fe6Br1Ic1cJlkuMR4MNMwPV4bptX4Sz8Ufa1y4hYE5pqgpL0z+Jrp4SCQ97iL9MWnkfT7
	 rfeLltSo42V6iG6aHq7rE6yMFLg0gmK2oox5TrmS21VOF8ZZAAT7PPoeZkvFoF9WJe8BZ
	 fcIIjo/E4dK87rRCJeYzv54BcD4BGQdZ77zoYLb9gOIwmmxz8/AAPtGRNNB6AurIWTvge
	 tZ5VhVptugmL4I6bobJpoiMLP+LWEdEw4vGVPVGS+AdNevF4OlHQXvlg+Hj/kCJciDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MxGxMi5h;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2194A606A32A
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 07:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2194A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MxGxMi5h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=hZ
	CqgcCY4BfaXn6WOwB1ReaIFPuGLRtcxRdMTi9B8j4=; b=MxGxMi5hx6pdGKVS1h
	AuJ5ChjkCi1Hj8HKXHW74TR/xKeLidLbfgALquYKsk3be7nUN9C+6cyq6hMbGP2A
	Ln4LypTBKSfiPuloe4MXq9OjKt5S1hplSZVWd9Da0jy3Ghs8jOYNJERERwyBQerI
	NncsVLHiVs/yDSdmCRvDx5GRk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3X9_LdQ5rQ2A_MQ--.4330S2;
	Tue, 01 Dec 2026 15:22:53 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com
Cc: iommu@lists.linux.dev,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH] iommu/pamu: Consolidate pamu_domain_init() error handling
Date: Tue,  1 Dec 2026 15:22:50 +0800
Message-Id: <20261201072250.3116728-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wD3X9_LdQ5rQ2A_MQ--.4330S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1rWr45ur4UZF1xuF1kuFg_yoW8Ary8pa
	y7G3yYvrWxJw1fCF45Aa129Fyrtayvq3W293y3Gws2vF17uryDKr48tFy8u3s8WrWDAF47
	AF4xJrn8uF15GFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR7rcfUUUUU=
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7g3ujmsOdc3fEwAA3S

The sysfs-add and IOMMU-registration failure paths in
pamu_domain_init() destroy the same two slab caches.

Add a common failure path to get rid of the duplication.

Signed-off-by: Wanhui Fu <fuwh1120@163.com>
---
This is a follow-up to "iommu/pamu: Free slab caches in pamu_domain_init()",
addressing Joerg's review comment about duplicated failure cleanup.

Compile-tested passed.
---
 drivers/iommu/fsl_pamu_domain.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/iommu/fsl_pamu_domain.c b/drivers/iommu/fsl_pamu_domain.c
index 683bf005a3a2..c3252b2e8ae0 100644
--- a/drivers/iommu/fsl_pamu_domain.c
+++ b/drivers/iommu/fsl_pamu_domain.c
@@ -449,19 +449,21 @@ int __init pamu_domain_init(void)
 		return ret;
 
 	ret = iommu_device_sysfs_add(&pamu_iommu, NULL, NULL, "iommu0");
-	if (ret) {
-		kmem_cache_destroy(iommu_devinfo_cache);
-		kmem_cache_destroy(fsl_pamu_domain_cache);
-		return ret;
-	}
+	if (ret)
+		goto out_destroy_caches;
 
 	ret = iommu_device_register(&pamu_iommu, &fsl_pamu_ops, NULL);
 	if (ret) {
-		iommu_device_sysfs_remove(&pamu_iommu);
-		kmem_cache_destroy(iommu_devinfo_cache);
-		kmem_cache_destroy(fsl_pamu_domain_cache);
 		pr_err("Can't register iommu device\n");
+		goto out_remove_sysfs;
 	}
 
+	return 0;
+
+out_remove_sysfs:
+	iommu_device_sysfs_remove(&pamu_iommu);
+out_destroy_caches:
+	kmem_cache_destroy(iommu_devinfo_cache);
+	kmem_cache_destroy(fsl_pamu_domain_cache);
 	return ret;
 }

base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
prerequisite-patch-id: d039757ac768fe2429618fce24a0694fa1d7b152
-- 
2.25.1

