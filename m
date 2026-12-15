Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306723;
	b=ZM28YoOfXSE/Sy2+wnb9ZNdJVMGmNxLkA2hVVILdf/ClaF4FDcgurbXJfty5ZzgdNo5R
	 1cqBf13PokL+YSO2aCrS2Xw8TtXV2PN25dychp2v3bXL7X+zPSaYiqrm49wSrWtQZIqIx
	 RlMgg381rODY/DJyoMdcp0p5UXff+3O5udP0aB/TAWqa3Lp+5AztIHd76rOQAwkXNFFEL
	 1J9XECoWV+OPpIQZmFLAFyQ2hRlYI+ce+Ai86Ns/RkWXCYya6jqRXWUWRGYCydNiCCvsh
	 Ratcqo3KlUS3BOIKIFIHD1QyD9/1QqU8Sg3JzROkjvZ352nFDikXrhNgkAgKsONVi/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
	b=A0/6EynTuRARwUa1CmKbenC/DwFUdjCzkmCdKenovqQp0Zmi5Lmmd4JBkPNBJiB0+BmD
	 Vel01FkGaBYzcEfP5Y7BHgTfQUHfvzXnxH2oor1GoGZJMUUrBQ2HYUQic25gBfbZA4cko
	 WvXan3Ew6wZZE7vKxh5hHFe/UYcQVJKji7hyd0y/aK2Wit96AYHlsOqlmmU2LiooBb6uN
	 HcGwwTyU/xtdEhUcLsWkuNKAkZA3NpU9y+Pot94KD1aMqPUhgjaV7+UsEiLcAFo2PURHH
	 4clQ+JZUQC9d4tzY3fFFD07Vr+IfeW9YinJAdUQGIFn3EEWcxM73f54mfDv3dLgz5Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=fupvI76+;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D6B4606A32E
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 03:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D6B4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=fupvI76+
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf7625cso360676eec.0
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 19:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797306722; x=1797911522; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
        b=fupvI76+xuulkOZV944ypvFWdnYPf+sHg+WJzR7a3lW8TXFiYcHEuHZqICdKWYYTM5
         y+rW6gVpq1m6bIHBAEfNWKz1fIKSSvAywGSa9dR0mJL4OfgJId1i51rGNX7kCQt8HsgI
         wLPi9wMk2886mdZQ9Jp+NRGR14uXzePg/EoZ51wjg0slZe2hIEPifFbhEgnAuVRPgcI9
         E78yerB0NjTlov0cmFZUuxpgDNbIyN0xAbZS+y7g2q0VOEd8yWJs0JHmQ6gNTGqbnq70
         fu8va1t0GdkLAVVImztnh/yf57zuZdSceersDU5B58xjf2Ye3RPvX1GbYgPTwSW/32ww
         hqDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797306722; x=1797911522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5PEMQA3tfF3Zk277SoUirkR5fqrZXGIh5pTVO6NbLs=;
        b=O0bYZaxQbqQ34oYnQSq93j7D/wSuXMbf70Lq2GWgii7DyPsQqn+WqK/JjjepTVtBze
         1aG0Fu99KlSRmctmL+WkyhZ0sw32tKsZzH4g7332+7gAEO4U2OW13j+YMPvJo8C/gX7W
         Bskl9R9qsAMe86V1BFODFHFNd7JM9Z2R77C1UcUuI7RF+vcRSAhB7UDglmzHd4gOEVCC
         ZSrnETbX5ZJ+KEzpNiKVxHPAZZ/YIxyIFDRsno5La3iATS6Af9ZjHphgf8XIcsx37A1D
         mIf1Eh8L/THeQ79mWgY6N+h3U4GFX0CzoH/4W2IVvi6ctC5ewfSLz3BHEJ9uouV/JuAf
         0tyg==
X-Forwarded-Encrypted: i=1; AL+hErHVPTZrW43C7XM0IdIPvMxu6yJG07PxsQfmWa3F5FJsAYofqRay3J14scfrNDBLFhmjSyfUag==@lists.linux.dev
X-Gm-Message-State: AB4q+uErS4upYx65TemBwMbODLBCIrHSBXa5W1DMFbaKU7LxQbvo6YfN
	nDDHuDDSjWlaJ4zDioFWkDVo3LXMiGVMC0V+6eQx38FSP1IKgfzvVhe+bn6kFZBQ7uY=
X-Gm-Gg: AZFdTZdPWn+un7CFdp3xGHpNiaY2ZzWfzNwpsrOyLMg1rCyhdXVkm7iWucYGTiDOTsl
	ty/nHKl4wUrxaED0o5ehhhMHsVKYftK1z4oOY4Gheokgy+BPatW9JoyaF4MeYAaXILM2YtUHFM9
	GNFmrcB3NDHDDK/gVuoug+8Nv7DNhaJ8P0TwQpgC9saNlOfM1zh3oSaPnwvhpa3p1pNpUyT0WMt
	Up98CaJrlcqyZ+Grw48/j/mveJ5Ca9+sYeMuqeQo/6BritGeGwaowWgLjn2w6mWVG6jXpOil9A1
	KBYangFSm3JXru1csLtz8JNv+Hfej3QoX9RwzgVU5mWR2vzfHo6Cete30aCGn4VMLS0NO+nbfJv
	sj6fzaERv5x3NHUK9qA3qFULraJWCYux4KlMecG18PQMuERquuYFeo7akyMBfr14F5rp0eCd+a7
	pOdMJKNFvx0X5fAfkrUCGwpC9of3CJgPQ2WKm2PQ3/d3VBTopvTrYB1FEuvFIHc9Bk+n4xghVFZ
	7Yci5NAmz6CYYlWFN2t4jz4DTcn4Nf6gnwuBcqZWMGQdR4d+UNz2KsrldphpkS447tALlJjT/q0
	H6q7JPxkrJUEHlwjSm8D/kRncvHxKeoFWWLzZ/fYXw==
X-Received: by 2002:a05:7301:578f:b0:387:4ed9:405f with SMTP id 5a478bee46e88-389fc961ba1mr9622435eec.24.1797306721753;
        Mon, 14 Dec 2026 19:52:01 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm1726943eec.22.2026.12.14.19.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:52:01 -0800 (PST)
From: Zong Li <zong.li@sifive.com>
To: tomasz.jeznach@linux.dev,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	mark.rutland@arm.com,
	andrew.jones@oss.qualcomm.com,
	guoren@kernel.org,
	david.laight.linux@gmail.com,
	zhangzhanpeng.jasper@bytedance.com,
	yang.yicong@picoheart.com,
	nutty.liu@hotmail.com,
	iommu@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Cc: Zong Li <zong.li@sifive.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Chen Pei <cp0613@linux.alibaba.com>,
	Fangyu Yu <fangyu.yu@linux.alibaba.com>,
	Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH v17 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Mon, 14 Dec 2026 19:51:54 -0800
Message-ID: <20261215035156.3008945-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261215035156.3008945-1-zong.li@sifive.com>
References: <20261215035156.3008945-1-zong.li@sifive.com>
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

Create an auxiliary device for HPM when the IOMMU supports a
hardware performance monitor.

Acked-by: Joerg Roedel <joerg.roedel@amd.com>
Tested-by: Chen Pei <cp0613@linux.alibaba.com>
Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Guo Ren <guoren@kernel.org>
Reviewed-by: Yicong Yang <yang.yicong@picoheart.com>
Suggested-by: Samuel Holland <samuel.holland@sifive.com>
Signed-off-by: Zong Li <zong.li@sifive.com>
---
 drivers/iommu/riscv/Kconfig |  1 +
 drivers/iommu/riscv/iommu.c | 58 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 +++
 3 files changed, 63 insertions(+)

diff --git a/drivers/iommu/riscv/Kconfig b/drivers/iommu/riscv/Kconfig
index b86e5ab94183..8025bf0fb67f 100644
--- a/drivers/iommu/riscv/Kconfig
+++ b/drivers/iommu/riscv/Kconfig
@@ -10,6 +10,7 @@ config RISCV_IOMMU
 	select GENERIC_PT
 	select IOMMU_PT
 	select IOMMU_PT_RISCV64
+	select AUXILIARY_BUS
 	help
 	  Support for implementations of the RISC-V IOMMU architecture that
 	  complements the RISC-V MMU capabilities, providing similar address
diff --git a/drivers/iommu/riscv/iommu.c b/drivers/iommu/riscv/iommu.c
index fbdca69c436e..882c676ed280 100644
--- a/drivers/iommu/riscv/iommu.c
+++ b/drivers/iommu/riscv/iommu.c
@@ -14,6 +14,7 @@
 
 #include <linux/acpi.h>
 #include <linux/acpi_rimt.h>
+#include <linux/auxiliary_bus.h>
 #include <linux/compiler.h>
 #include <linux/crash_dump.h>
 #include <linux/dma-map-ops.h>
@@ -49,6 +50,9 @@
 static DEFINE_IDA(riscv_iommu_pscids);
 #define RISCV_IOMMU_MAX_PSCID		(BIT(20) - 1)
 
+/* IOMMU PMU auxiliary device id allocation namespace. */
+static DEFINE_IDA(riscv_iommu_pmu_ida);
+
 /* Device resource-managed allocations */
 struct riscv_iommu_devres {
 	void *addr;
@@ -588,6 +592,46 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
+static void riscv_iommu_pmu_id_free(void *data)
+{
+	ida_free(&riscv_iommu_pmu_ida, (unsigned long)data);
+}
+
+static int riscv_iommu_hpm_enable(struct riscv_iommu_device *iommu)
+{
+	struct auxiliary_device *auxdev;
+	int id, ret;
+
+	id = ida_alloc(&riscv_iommu_pmu_ida, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	ret = devm_add_action_or_reset(iommu->dev, riscv_iommu_pmu_id_free,
+				       (void *)(unsigned long)id);
+	if (ret)
+		return ret;
+
+	auxdev = auxiliary_device_create(iommu->dev, "riscv-iommu",
+					 "pmu", iommu, id);
+	if (!auxdev)
+		return -ENODEV;
+
+	iommu->pmu_dev = auxdev;
+	return 0;
+}
+
+static void riscv_iommu_hpm_disable(struct riscv_iommu_device *iommu)
+{
+	if (!iommu->pmu_dev)
+		return;
+
+	auxiliary_device_destroy(iommu->pmu_dev);
+	iommu->pmu_dev = NULL;
+}
+
 /* Lookup and initialize device context info structure. */
 static struct riscv_iommu_dc *riscv_iommu_get_dc(struct riscv_iommu_device *iommu,
 						 unsigned int devid)
@@ -1582,6 +1626,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1693,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
 		goto err_remove_sysfs;
 	}
 
+	if (iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM) {
+		/*
+		 * The IOMMU is fully functional without the PMU, so keep it
+		 * operational if the HPM device cannot be created - but do not
+		 * leave the failure unreported either.
+		 */
+		rc = riscv_iommu_hpm_enable(iommu);
+		if (rc)
+			dev_warn(iommu->dev,
+				 "cannot create HPM device, PMU unavailable: %d\n",
+				 rc);
+	}
+
 	return 0;
 
 err_remove_sysfs:
diff --git a/drivers/iommu/riscv/iommu.h b/drivers/iommu/riscv/iommu.h
index 5676001548cc..7fcd79fa47c8 100644
--- a/drivers/iommu/riscv/iommu.h
+++ b/drivers/iommu/riscv/iommu.h
@@ -19,6 +19,7 @@
 #include "iommu-bits.h"
 
 struct riscv_iommu_device;
+struct auxiliary_device;
 
 struct riscv_iommu_queue {
 	atomic_t prod;				/* unbounded producer allocation index */
@@ -62,6 +63,9 @@ struct riscv_iommu_device {
 	unsigned int ddt_mode;
 	dma_addr_t ddt_phys;
 	u64 *ddt_root;
+
+	/* PMU auxiliary device; torn down explicitly before MSI teardown */
+	struct auxiliary_device *pmu_dev;
 };
 
 int riscv_iommu_init(struct riscv_iommu_device *iommu);
-- 
2.43.7

