Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598408;
	b=o3rcWg/NFkYPu+SGrvZDQl0obNyN3tQlWMDj34BWz8dAlNQz0utKqnNLlZ8n7SZconRG
	 O02dPth/pIJHRzhPnodHrDS2eZbXbZ0An0oRVWMuhsHYkQytoVZgGe/aOmL+QzJPQSHMZ
	 TiL6gbmFeNvzlQKXiNzVvmpmbxXiZHKBqmmu0Ro18keLlGdnI1Dz8BBSs+Id8wTZQNfL5
	 IhDq9GcvAOtQg6+pGqRYhgai2/PQaYFhtXe6r3qSmepGRb4gvPnLtuKJfYYuJNzQGTvWs
	 VCeiDO0uXyq/2Uiep5WYzVWTNAHD7bSfZb6uDxbvpH4l74OlgjSQwD6YBoahFWYjh9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
	b=pkMhzqrKoAaAodOP0qJSZa1CJXm2Vtp3KN/RMs/2mqXZvhT264OWr0RZofnH4wuPWa5w
	 4hiE+YoW7ZZZDRX1L+hYgsMw82bZ/tL1cyjsns1ZS/+9aWRERq5nblU4wF/HNJTn6rJZw
	 CdNpJ1yCRK+rttgFgB0JezHD2Yb+p8wHJRqxFI3OUriRRVMAjgUXyLjNvVshrYu8Fos0k
	 DdZ08bZjcOJjUCvaNcZv/Jmf6Pv3jcx99CTX2nTVy02KsnL4d6Oa4mw3PLf00gWN/lNUf
	 8CXdQ3jJqZ2TcEuY1VEa/olUqYk1xoSALDazygC4EuYCrl/gI9DNzBVSMZOIZCyLa7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Pk+AFF5N;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD2A606A68A
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 02:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD2A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Pk+AFF5N
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a3a7cb097so12757175eec.0
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 18:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798598407; x=1799203207; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=Pk+AFF5NFs9fJqRwWfG++E9w2k649/J2DCmisxUjmdKfOmU0NZ0ZBOrXPSgz7QZOY7
         jx6f9mHmAfhdUrbJ0pwJxBAPOv+JDlCS0fBs2ameFZTPNlgChzxfSdzsabKkbos9QtAM
         UzQcw1/03/FZv0fpMdtu0IGctNrbw0b2wYKRrHCMombTzevDzMEEb9RDv0dlNutqGJ1n
         EIz3yG11oYXGJ+8o1/NUKTtBkHVj7ma6LNoUlYzvdeQjvug1HlLdY2+tSBIcA5jErlu8
         CPYMsgIlBeBtGX1JKkpBj8Jp0B79yQzzEgRgxOprkvrVneYBj8JJMezJrzuC4alZJkcb
         g1cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798598407; x=1799203207;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=dCYYw8A8wmhUNcK7MoydTCmpzozHxd9JIjdfvHssxGA3r3NkbzSEzc62uXSSH9u4ih
         /CF9pOgk79Lb5jQCm8YKwYYaqpZEOcbbtfRwiw1U44Zp+7cUl3wLiqUwA+9tGD1hc7bv
         1VfjG4Kvjh1Y5wRyGEQ30MBTXExoqcmPV8B/fi4AJeDz4ehzg1vHkUjwzc9tEOcrzkwu
         D8Dylbo/EfaGjW7A9CcEpRS+JU0J8bMBxUkWLzKnOU4QqT1nb5zk/bWbE5BJWtIftsN7
         8G9adD1Udx/1b3qGzUQcYYVk0HdZER3S9fiJKW7ZfLgVgF0HCrn9OhE/njzD41SNo/sw
         jN4g==
X-Forwarded-Encrypted: i=1; AL+hErHIa6GaNj8K7m2FnEjBBRO4ji+mxTcBpBbj9ql0paDbJmhuIlCmSnWEFTnT29KeoAcxIflQBA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFQ+YRfSAHOky3UnaglOFY8KUdCs9GmQ0zFCXD/HKnn+ZPDtJlg
	++0I235aQ3iYE/LG7jzRkSTK2wfadDoNE7barC69CNTANZczgzaP35C2Aj/SElrz5pM=
X-Gm-Gg: AZFdTZfn6VGfivcmt+jjjxNM0K94jgFOA0ryI6lQOHYxVmEzgLsmFW3BPmiAj1XQ58c
	Z7BPzdUviY+4c61EeDgc5x1VMia5iG4OOlkBMM9K/fag8yrX+/bZgCbn9JJIfUOB6cqWx5z6lWD
	D6NrzfQOXV/U7OqjIDoGsnaPVgSl96tfuNr2+UrAMbTXAiUlbC62oaPGwC1J3G5DX/1fKAUpDzD
	TKm0MX5Tw1aATgwj+INGCSqPsLbKuO9QyjF7wzYEiooRN66YVneWlNW4eerGEiopO0QpAbXKbrZ
	Msz9M8iqybvXDTKfcF5VUNORu+A8FwVZv7hp2O/pqqIIrkTZrqEXcsUkI1KbhQdxbIcFSzbniIO
	JXdOqRdx9qoVsNYozbZ2R6TJIJwlVZSxit1FsIJ1DWM5JDlfdlx/0e3+auD7SK3zfxS7sfTzdGl
	urSp4gNgjcNinIvlYygE2HhLWOoCxZ1IOU//YdWZ6BTUBrTLvaMzZR7AwBR2jlQMvII5bU77YNV
	gyVy1uI24N8NLE8tcRFlgIRNF/Nc20ckN7By5o9/10j9Ce7hPJSWglF/iocOrcBj3cZcKXIoITv
	wGHdEG2YGkbzUB58wQ9SvCHmxIvJk+yQWZ8OTgv0QK8W3oyMixPA1aJoPBqhxt0=
X-Received: by 2002:a05:7300:e60d:b0:38d:9cb:e8a6 with SMTP id 5a478bee46e88-38d09cbf4admr32069456eec.16.1798598406736;
        Tue, 29 Dec 2026 18:40:06 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm92239778c88.15.2026.12.29.18.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 18:40:06 -0800 (PST)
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
Subject: [PATCH v20 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Tue, 29 Dec 2026 18:39:58 -0800
Message-ID: <20261230023959.2339566-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261230023959.2339566-1-zong.li@sifive.com>
References: <20261230023959.2339566-1-zong.li@sifive.com>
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

Create an auxiliary device for HPM when the IOMMU supports a hardware
performance monitor.

Quiesce the HPM on every probe. A previous kernel which does not know
about the HPM can switch DDTP off and still leave ipsr.pmip latched.

Make riscv_iommu_disable() inhibit the HPM counters and clear ipsr.pmip.
Shutdown, kexec and kdump only go through it, and a latched ipsr.pmip
would otherwise interrupt the next kernel, on a vector it may share with
the queues, before any PMU driver is there to handle it.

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
 drivers/iommu/riscv/iommu.c | 80 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 ++
 3 files changed, 85 insertions(+)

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
index fbdca69c436e..bb0abecc1c3d 100644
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
@@ -588,6 +592,59 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
+
+/*
+ * Stop all counters and clear ipsr.pmip. Counters left running, or ipsr.pmip
+ * left latched, would raise performance monitoring interrupts as soon as the
+ * queue interrupts are enabled, which may share the vector, before the PMU
+ * driver (if any) is there to handle them.
+ */
+static void riscv_iommu_hpm_quiesce(struct riscv_iommu_device *iommu)
+{
+	if (!(iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM))
+		return;
+
+	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IOCOUNTINH, U32_MAX);
+	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IPSR, RISCV_IOMMU_IPSR_PMIP);
+}
+
+static int riscv_iommu_hpm_enable(struct riscv_iommu_device *iommu)
+{
+	struct auxiliary_device *auxdev;
+	int id;
+
+	id = ida_alloc(&riscv_iommu_pmu_ida, GFP_KERNEL);
+	if (id < 0)
+		return id;
+
+	auxdev = auxiliary_device_create(iommu->dev, "riscv-iommu",
+					 "pmu", iommu, id);
+	if (!auxdev) {
+		ida_free(&riscv_iommu_pmu_ida, id);
+		return -ENODEV;
+	}
+
+	iommu->pmu_dev = auxdev;
+
+	return 0;
+}
+
+static void riscv_iommu_hpm_disable(struct riscv_iommu_device *iommu)
+{
+	int id;
+
+	if (!iommu->pmu_dev)
+		return;
+
+	id = iommu->pmu_dev->id;
+	auxiliary_device_destroy(iommu->pmu_dev);
+	iommu->pmu_dev = NULL;
+	ida_free(&riscv_iommu_pmu_ida, id);
+}
+
 /* Lookup and initialize device context info structure. */
 static struct riscv_iommu_dc *riscv_iommu_get_dc(struct riscv_iommu_device *iommu,
 						 unsigned int devid)
@@ -689,6 +746,9 @@ void riscv_iommu_disable(struct riscv_iommu_device *iommu)
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_CQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_FQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_PQCSR, 0);
+
+	/* Shutdown and kexec only go through here, so stop the HPM as well */
+	riscv_iommu_hpm_quiesce(iommu);
 }
 
 #define riscv_iommu_read_ddtp(iommu) ({ \
@@ -1546,6 +1606,12 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 		riscv_iommu_disable(iommu);
 	}
 
+	/*
+	 * The HPM state is independent of the DDTP mode: a previous kernel can
+	 * have switched translation off and still left ipsr.pmip latched.
+	 */
+	riscv_iommu_hpm_quiesce(iommu);
+
 	/* Configure accesses to in-memory data structures for CPU-native byte order. */
 	if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN) !=
 	    !!(iommu->fctl & RISCV_IOMMU_FCTL_BE)) {
@@ -1582,6 +1648,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1715,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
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

