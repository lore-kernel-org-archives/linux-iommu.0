Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429267;
	b=0X1qiBMczO/mdsHTH95C5ruYLEO7nFug2zhNqRqK1CeDRTVOV1NJGvu9ZcmU2noe/41Z
	 Qd+aEzJvVzn7bt12Miksc55WgXDNTuDvqOLmDx8hITswjKyoQtXyZdJFByLd9cFHmSHSZ
	 Y23aUZhaVbakacHiAtLWddQ0cWtq/8MXn6tCVpIwQna/rZfE6CT19aVpDOFuzLopmJyis
	 Uw8zIWtSq8kpyXsJ3eopnPDGhCHoa4Lw6p1BrUPe+PKuaCghStmT36uBi/6yQvwm2uKCu
	 6BU1MF97+qdE1vNWAS4QWQ5T9sUfoIZwPvjXmD08Po2/R7S0lo7V9kmoA2VLt9yWD8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dOq+hFRoDuJZfNYt4M/Up5Fbxe2DDu4GUrSEYqC5RBw=;
	b=T9oVeKyRynf3D0ffXx5DFVPeZ2bt6QDUlsgYvx/6s39enyFoUHdmdBo94R3hE3efqmgi
	 voHP9BwjWXEnmE4uPaRmxTAaDNtf5Y91mxNuy3A81+mavdz5JXGDrBWnCp1f2jvLPmmOb
	 mIbVZ52wFZnuxt5Bm7w6nqZAUPF3ZZr/c+m1oqIyMlA+LEKIz0apxS92L8OdhLlnOObGm
	 QPQt61pFGMxmzvaI+WKMaTZC9h9QoD07nyqNqx8UgChavAvE8hMHaqvPvqE6WNsJbabM8
	 NMIAieFsye4CIP1JU/aYqL7bBUL4otL6mm1VCgahMRC+854ETO17lieKHMYAg1/1GeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b="A/K/udH6";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C5E606A692
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 03:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C5E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=A/K/udH6
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1d6231bbce7so3170866c88.0
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 19:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798429266; x=1799034066; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dOq+hFRoDuJZfNYt4M/Up5Fbxe2DDu4GUrSEYqC5RBw=;
        b=A/K/udH69ddPZ+mttvDYr06ncaFihdJ0HZ4KGIIHwiD3VsTF/KIZ3QGZ9ckgMgScOC
         zS6jY0zwgjKW8FdyYzrWwYVZ+H//oNSAe+nqVrTMvqwNrW26SGfA7YT9SU1x7GOkHmky
         iJyTGzzYTI2tU2PKrtBB05Jc25ukT6NETscXY7jir1eHnPPtmwXY+1P0rg/eFOHOAtM9
         BQKATGII9rjdE8NQ1B9e+lusXFpPJkeX2MS+X81TZpCHnzaq0pDhd+EBBUp6p6IOFtTT
         IETTtsC6f629L4kI6iJ5iI9UwezUDAUjboZr074xPacRLaHUuMnxOarbZ71wMclpckZ3
         cQoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798429266; x=1799034066;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dOq+hFRoDuJZfNYt4M/Up5Fbxe2DDu4GUrSEYqC5RBw=;
        b=TYlGyjBBVl3oCH+tTk7RTa08kMZVonaGweYlNIoj50AatSK8+Pqv6qSXHJaG2Y+H+h
         r0GrKZPQVoXG2uPrbMCVIPXzrpWo4EbBUYXjPbXCq2topi2Wg5T3yERGirZtdS9b92Ft
         8L8SF3hhjw2+zS+PUwnDOJGk5CNiLXcLYmNLfU0r+E6+ZIVtBQVZxXCysy2LUtGN/632
         JfoHK1GLK8VwZ/rw/aB8zEkBGe1Kj6UwL9UT3hJLJ1R5EUnrLHbrnyYeUqzYcdT4tTGw
         Q0ACXWk8hcZU/nvNo92mQ0G/jYEOHIE+ZBCwL0rGxbU5+OX0gzIHQPYfV5DrZBf79LIi
         PdVg==
X-Forwarded-Encrypted: i=1; AL+hErHDDVnGF8rxBJQjC6rzfT/LMADUG7evwFxyeVBtH+EYX/mH07hSFfgPXGc2hhyL4WowfGN6Ow==@lists.linux.dev
X-Gm-Message-State: AB4q+uGJxQItEfbGij2utcHj09a4CnBFS7jQNxQd8UJXcP6RyIg0o1WE
	ODyh447vsDKY+WdY6/4bAyxmwRp/pM8uKvNNUeQ1fty/yklhH2QBaqt7zgojYdKN6+g=
X-Gm-Gg: AZFdTZeQluVekYBXIfCPrJ822IriOOqxVY8T+WOh5WSKFOHc7AmV4n28IghzBzgBuXt
	fe+/335yPfnMDQ3ALClENGxVAG0F6XnBQzLCHeVAV9Cn9zG6fjwOGWwq/T+IDeklBdRa4vjiVgG
	Zr3GYMOuB2dTXMVdJW1+QMsAWVSDtr50GgXhuIT4QwTHWDvykatARAQKmwzGaVaGTzF7dnP212J
	E8iN5P6/OdyAqEx7iyn7pFrPd/oaLwVwEBfyPHlcEdf9OScS8LuwQhGMnQrqLriPy2qgMcEfjZy
	2pITqVkr6K+nmSu20g4LECZKjPks71p1UTMc23r+zQ3AtpqOGSCjIuZbVRbrnCfchQ6dXHT3jxj
	j69p0W9m9mo1PzEHtwwSOkLag2LjnkxqS/piX0rnRuvRt2GKqY98p2IuZBC2JkbYIXOfUoL6qfR
	1pMreY+MRv1LSVgFCwHt+KWDGG3g+3dM7yspjVVLEEfXfszRRZUDkHTc6EXCmYVRItcBqyWPhHP
	dHe66UFrFx5skh0gT0wLTeCgOoCOvvfP7akezcEDwm+7YyQI5F5zs0GhstCCdX7KJ2DIs7kx//7
	0gZL8rFywPPEFpTwnNe+aA0JKQXVMVCQ08OLwPu17q71DxXTZDL6BQx5iSWRV3o=
X-Received: by 2002:a05:701a:cc8b:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c9b74152abmr18949997c88.9.1798429266193;
        Sun, 27 Dec 2026 19:41:06 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm68811164c88.2.2026.12.27.19.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:41:05 -0800 (PST)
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
Subject: [PATCH v19 2/2] iommu/riscv: create a auxiliary device for HPM
Date: Sun, 27 Dec 2026 19:40:59 -0800
Message-ID: <20261228034100.3734698-3-zong.li@sifive.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261228034100.3734698-1-zong.li@sifive.com>
References: <20261228034100.3734698-1-zong.li@sifive.com>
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

Move the code from riscv_iommu_disable() into a helper to share it.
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

