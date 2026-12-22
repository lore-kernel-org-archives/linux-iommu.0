Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904976;
	b=fWa3bjh1jHZcTLOOYXpNPgNhjO90NauF8eiyDS2piXBq0Rnxpc7oJ9AlwLbGXuPtpTLT
	 w+O+3O0pNck+pkN0fSPZy7lclPT8WsTXqiLPe3o3wQZUuxNXZcsNs4zJUCaXcDSpQf8kC
	 WA9S137BGrxtMaIirIY3LfHaeAwa+Qg0X/0/nH3QGfM+dqWEicq6K1GIQ4oAV00Oo9slE
	 sQd1BRcPgJ/rEBxA12PLkQ9jpyL8OBr40zhUTKwLs6uzvl73F+jThMLRgZbWSFn3pSrqX
	 UNkj1vOP90vtzrNyzsdPsP1eG+psMb6pJNnKUwnG/Dhlk1FqolXpBSlKgaBn8dYG35w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=89X5EW09sxmf3oIwEelHpbp7ip+7gvlqsPPuWP1reEc=;
	b=piNytcnRvp9HDfmiJ5q7tBlbzWExrtRRDtHra4uNOSjVDHkQfOYOL2qdps7GyASaEFOu
	 0S62ZdIj4ZkD0ygBYBAr+14Oa682hq6hW+Nmp+kpokxpxIChARaO0nCrCd0J93nSCZMKC
	 Z+0MRbHwRvxIFpK+Q6tBHG/fHuEJJ/BLvyRd11aLiOcG1gQ/XQDILDom3mecpopx7qQM8
	 Rmz7oeNal8wcC+z99L01vvGO4MpaaB7ihwGrYr4zRsWlCFzqQSpGWHS2DtstnU5Zm568q
	 ePP+kBnqH2uZYl4sKU8N7w/WtUZ2qMJ0Zi+yeoEiA7zGqSPD3FpyXUTXj7XrU3m25sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b="Itbf/qOZ";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23108606A33C
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 02:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23108606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Itbf/qOZ
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b7839816d1so574303c88.1
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 18:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797904975; x=1798509775; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=89X5EW09sxmf3oIwEelHpbp7ip+7gvlqsPPuWP1reEc=;
        b=Itbf/qOZafQ7UeCk4Sz2w6E1ENT5b1oNfUBLF6o1Y/kbuObn8/49nkTKz5FcreLF8e
         0dyiLOVRdbdfrDF+hWaSC6uNwym4tsnbn9+Ca3XpiDgajDr/+rFPIE2za8BdQfu5sxxE
         nI0scneUSZmWqnvSeM0OYm/1jdFKhlyH5ByPpfPny1NCGkZ3qpSD03ko2X/msOOiNlhx
         EAEBrV9xTVH3aOqsC1lsP/sVm2rcPiasbyEBmLVUXuFXxtm9wyCQcpPV+ykyiz534lbT
         HAQKadewWjVSCJ1FsvowJz2a0Uh2z/bQvB6P2NMgbFnkO7OyKZG4yEsVrfXbkX0lB+ZR
         5Jsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904975; x=1798509775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=89X5EW09sxmf3oIwEelHpbp7ip+7gvlqsPPuWP1reEc=;
        b=bySJItPfCkZt+FkUKKzqPrtty9Z+aZHXVTJL1DqVhaGDrEJJnXDUyM+GXYGvdQgxcU
         NHnGfkEqERS5KIXkscTS1J+28rFU+QF7/JzXRMdfY2ZBEEYaGwhZilze/yRYiEbq8eGI
         hwpK9fQg4B0ep1AonNfPo9PHJ70ibA/X7o7fmfh31slZHavFiFbzM2FqzimgjqkLBPD4
         qbrBA547OrIVoD7pv+6lDPayg/9QDztps12OeenYUXGmetg7klNPvI1tc8AyVeMPKYPk
         4vjrHAVAD84nclsym4ZznndSRoI3EbcfCXaDkRlZavgrcmMfCqqrtmNd9CTOo96OJKJ1
         gmfA==
X-Forwarded-Encrypted: i=1; AL+hErHMUxfIAYwtkHt7C1HitKs9ETvXCuNRFC6NY3/N8X/Gg34tjP3G/sE8uTXdAbmJtDyR+4tw3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGqqK5SBFnkI87SB7H50UUMG6IZNaqFp5bGmKaD+Hd1ABjjk7aE
	31Yl9T7yC9CCdu4QKwGrVn+9XxNR0YVaK0KdjwajUErefExKbh+zfiOQA17P5h0Syok=
X-Gm-Gg: AZFdTZftDmRa9XljfAYAhg7j920utBEhX5aih/rxNJDTwohyO2crABmR6EkS4Ha5gUn
	377ofWhYVwu3142bmBVuTkJlAqZKv62BKUND3cXIiUjwXJ63fKQQlLXPGCsAXdxSBmhD+cCgK1D
	3jgVVjpUQZuzDeLrag1zC7VR9TQCNkOK5M5Nns6KlKP5akTjqA8J+G1u9NNH0DfYg2Dm7LWeuey
	ksucPKLq8gZAf49zEVjEcTzfW4tqp11WsSy9WPWuMo+FmWH6YbhKGYLz86AAmaNO1A5LUkFwb7W
	godzSwDJ1Gy6mBLQpTBdVAQlTY/+1x2bLmt27N/EIKu5AccffplNTndcc//crSNjoTxHEwUfecB
	iQLkxmRKalGEKaQ/oIOIUjImzXYVuUqNX+UkYBzYsTtT0tDyqEUMEndvcbgv4ZaYOmwm2p5IuQo
	fClF8ybx+jiRpo2h+VfnSRFiulZjpxhbRXtRQ0eIkAy8aCWG5cBP2jrFmZ90YusXHWOjP0Xpkmz
	GSypnYzi7WEVNT6wfwuHTa5rcudpYNTuOEJ1SlbbqbaC9Ola3rccVRyeRRYpt++rsjoE5JN2VLT
	KZMd0U9+4KzIOlmvgN92Fk5vMwptVR262n9m0dQ24tInI1gVkDciazYAIZ+JFJU=
X-Received: by 2002:a05:701a:cc02:10b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c9b8c2a1c9mr538365c88.23.1797904975132;
        Mon, 21 Dec 2026 18:02:55 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm28502979c88.6.2026.12.21.18.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:02:54 -0800 (PST)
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
Subject: [PATCH v18 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Mon, 21 Dec 2026 18:02:47 -0800
Message-ID: <20261222020248.80240-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261222020248.80240-1-zong.li@sifive.com>
References: <20261222020248.80240-1-zong.li@sifive.com>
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
 drivers/iommu/riscv/iommu.c | 67 +++++++++++++++++++++++++++++++++++++
 drivers/iommu/riscv/iommu.h |  4 +++
 3 files changed, 72 insertions(+)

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
index fbdca69c436e..cab76364bdf3 100644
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
@@ -588,6 +592,43 @@ static irqreturn_t riscv_iommu_fltq_process(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+/*
+ * IOMMU Hardware performance monitor
+ */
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
@@ -689,6 +730,18 @@ void riscv_iommu_disable(struct riscv_iommu_device *iommu)
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_CQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_FQCSR, 0);
 	riscv_iommu_writel(iommu, RISCV_IOMMU_REG_PQCSR, 0);
+
+	/*
+	 * Stop the performance monitor as well. Shutdown, kexec and kdump only
+	 * go through here, and counters left running, or ipsr.pmip left
+	 * latched, would raise performance monitoring interrupts in the next
+	 * kernel as soon as it enables the queue interrupts, which may share
+	 * the vector, before the PMU driver (if any) is there to handle them.
+	 */
+	if (iommu->caps & RISCV_IOMMU_CAPABILITIES_HPM) {
+		riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IOCOUNTINH, U32_MAX);
+		riscv_iommu_writel(iommu, RISCV_IOMMU_REG_IPSR, RISCV_IOMMU_IPSR_PMIP);
+	}
 }
 
 #define riscv_iommu_read_ddtp(iommu) ({ \
@@ -1582,6 +1635,7 @@ static int riscv_iommu_init_check(struct riscv_iommu_device *iommu)
 
 void riscv_iommu_remove(struct riscv_iommu_device *iommu)
 {
+	riscv_iommu_hpm_disable(iommu);
 	iommu_device_unregister(&iommu->iommu);
 	iommu_device_sysfs_remove(&iommu->iommu);
 	riscv_iommu_iodir_set_mode(iommu, RISCV_IOMMU_DDTP_IOMMU_MODE_OFF);
@@ -1648,6 +1702,19 @@ int riscv_iommu_init(struct riscv_iommu_device *iommu)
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

