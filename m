Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798701698;
	b=28oM7l+2IzrMDJctDFbfKf74OUB9fOtQidlqhaewTgKgI3V+UmBe2sW1wXAbgJcysb4A
	 Bq38J1JPzbuYFD7rYxgzqhJ6kykPZbknoPMXfgEg2h6IcYhX9zIKU+9nN4YDQb815Ct/4
	 jj/Pm2oexoULXKCamWGkXGeALOBfGy83Qkl8UTzyl24LfhEncR1aywY4Et8OYOoo1MYVg
	 T7Voe/ma5faFPnqc39PWWAucmsQ9wPXUZtIAXmITuNHQAcvLuPpWX8ryA2Q03jJDXc0kf
	 c/01oSmGA3wE6F1kPjHCZloG+Jt2kdbSsTSxooGrSLZ9rz0ZWD87LD6V7z1YVZLMjTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798701698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
	b=bCajtBdHnQmJE6ed41yATN4JaOv5VuPfKXM5JCAmepxonU7jFPsS+Bh5bQ0mgu26HaVM
	 K5+pJbo5wniDPWxSo5G13SQgC+sAq29hW851nFHGF427dpO5ky85B6xUwbvdrOVsyr8wA
	 oVJzF9Pqrwd65DNwZUZd2OoKnFGgN4ZzQVxTrM5377IuGY2Hs1/GWwH8HZSPmPiH+/3KQ
	 dzr8r04QD41r7tY6taqSc1o2Hpt6oOrRSTUJeoYGjAdRtTZKXV7SBx0216uU1sHr7sKAC
	 Ai6Vk9iJ3RJkNOaNcJ5Cn7YyxlXIpaB2JKhqaH4krv0SqHFKK59heSjxZ9+t8nO22+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=U0faIDwp;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA26606A698
	for <iommu@lists.linux.dev>; Thu, 31 Dec 2026 07:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA26606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=U0faIDwp
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so10437120eec.1
        for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 23:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798701697; x=1799306497; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=U0faIDwpwoTJI2aONtvo5r7BhjwFJw2eRCsr3Yx0sU0hd6ikZPq+jrDEKltYWEGRNq
         UGu2mBokowwWpI+nCmPRzh8gF6jtd6xV63MLYTl6N4f3s8PgcGekE+Jt136BUM+6R0uf
         TTpRGqe1d2U8TvoTrvfHtyJhQHngrUoYkpksKWp/Kib0L4wHlXYz2la8GJ7ReaX7wzDQ
         ZYmF8WyMdJLIkbleHw1xcCLZHRzfWDCUXvlcUHlwpZqKKxkosvlSVR9RA5U5IY7XxFjd
         FZtUFEOoIg4qB5BYeiCNmh9w14Ba3OHhyoGhui9AJWM7TptT5kRN0hQuDgyeu9xmL+Mu
         irXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798701697; x=1799306497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=npgdWcu7nEaZ1ZSXs2y8/EU0LnuzYImzZ1ME+3iZEKM=;
        b=U2kFwfGg1gQxrglFuXEIAsDMmCGKiKPJFbcqt7Lc6IE2RJl6RVXtH+cAbVxD4M2CMK
         Rk4mNaNcFnrXcVe7CLQaZBX5qpuZuNhhOoQNwAsOFZsK5g8WeDcM9VCeQ58gdoLgAkQQ
         UKctvOqY92JiMMq51iT+oor26zibh4KSfYMHDknNEs/3mWMgm4FWFL1aCPSqi/RRdoko
         xPRMPYcLUcGvfDpV2Lc+RNPRIQMh2+qs1O552+EnBAJr0UPR3JhCDvcim69zElOfkif5
         AgLljxSIzUUkuhLnsJch8YUF/IPFG84z+TCEgixu2ttXJi8FD0Q/WVh2UOG4pUksEf3o
         EqEw==
X-Forwarded-Encrypted: i=1; AL+hErExIpK0JFYFUsQ8JcRjA9C7+a+AkFcGalZMc6CGfnoa4Y8SHhXIB6gS6Fgh8quVkB+Z3Vj1lQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH5F7EviD4PEhnF+JS7X1kET7BBKXuhXw2ywRIF+44gTbIftC5d
	5zZ8cL9FJt2cluCXZe0uxAAaW2T4jHVSJLSiFcqU+gmfnMYYNcG5R3AmBTmCdFJPVEI=
X-Gm-Gg: AZFdTZcGg6KMGTFRbpH1OlNMymV5Q+v+TZZIWGQbSt7dAvbM27J1xTX1zyLpibtKq1G
	rTkBt3wpp7ShjIhilV7PX70jNi+AmgUygXi2epMd3uPdWHieSRp4GdhdNI8FhXW9S/NvLqMipsi
	Rw5wU48NkC+z5MyWdsZUKKlyml/cYOYfPnnMGHeIVheqpsrTQIESQgHapHfDaKYYdyF/kcWpUGY
	2obETi6tq5x1biAgg7yWxntzW8EbviqMhs+J6FQwX7bjTvd8KxfjdEkihqG3kABxyXtDNGsuYi+
	oahPAjWNIGkRPEZbAuW26k7ZkI+cTNQGxcvc0laU5QfEw+KWkvrFAz+lbx860aHvgzlb1wDbXVp
	WOnYQV62fy/iqDbnc51BgLJONijA/AZnvXqqH2txfpAjPNiGOXCqdV1Z8WRovDpibYITj4mIGSc
	jyzFn1Dr/2/aqQ3QNqUO5dDOywgmeZO/gXXt0f5qa1f8+2gevblu9GVFS+VJtPxzGws95S96yQL
	Nl857niJwncXNT9q5uTwWxNAlQldH41wH93MBZMb6xJV1c61rwUuJIBdxN35IA6/j5OT4K8/2rt
	zVcsjDLWY9gW5scv+J3rGiKEjkyiB9JbD+GV8ZYPSrd/7o7zs6p15uP+25SosZeZOcYJO7luMio
	/yX2+5e5B
X-Received: by 2002:a05:7300:1481:b0:38a:42e6:fa9 with SMTP id 5a478bee46e88-38b23e5c3dfmr42143203eec.27.1798701697208;
        Wed, 30 Dec 2026 23:21:37 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm58938324eec.9.2026.12.30.23.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:21:36 -0800 (PST)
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
Subject: [PATCH v21 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Wed, 30 Dec 2026 23:21:30 -0800
Message-ID: <20261231072132.3408333-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261231072132.3408333-1-zong.li@sifive.com>
References: <20261231072132.3408333-1-zong.li@sifive.com>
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

