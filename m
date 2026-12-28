Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429268;
	b=adMeH7WU9apYQdDrC6YPBxQ649IeKlH54YDprwRlX4tlRt3yoSfvdmvz6KmH9WStI2G1
	 kcegJ3Uc+lvsPJpiHHxB/2CQyeIy3fzdrvcr+1domZ2vUFXYgzT0pY+bh6HZU3SkURp4a
	 LE6Ug+f+l+gQq49pq0IUAjZX33YF6ickISeVhswx5yxOqhVr5HOEAtPDM6RvOCLMAR6xL
	 qQPvUyqT6xrrHT46bkFRv3aFI8ljNutJ0H47qKeYUDzZD14Sy0HfcJeMJ08j+Xl1igHTc
	 VzxORC0II92oyD8OllwuuPQZlxQvbPVsFO9dMenuvcp3WQd2MkWxiSnnavSq10gOz2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rNZndfBjUDTneZBn80t37yu5EMKAuo11tgW+VeokGIU=;
	b=i0F63cSvGnz/1GY3CJ+3LaOWEVEymwLdST/XN20q2fYXEMbopzJBePsT69W1IYyUqyV1
	 nxEjJoMypZ1U8VzVHirG6gijoB0PjSYbor3r1dDfU0T1QZdZd3YbdkmMCIrbM84wJKSOr
	 ca4M9V04nZJQ1+MIm33XVfjXQHL8zp15ibbvaqaUO7ALFf/bvXXGv0ZaHADq6XWnBGL/H
	 x1nn28UPlONhmnNNmXHacpleW8jHp0Ybcx+jEYToooJ7ZFedhWBwa8szC32et5ZqRSu9W
	 jwAaMg83s7+00UWEM31uj1pGIQLfKvUdgS2znSekb3J91xWFgZVMjvzipkFu1bOJmbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=aZn+uV8u;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7E8606A699
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 03:41:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7E8606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=aZn+uV8u
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa42d64daso8303611eec.0
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 19:41:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798429265; x=1799034065; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rNZndfBjUDTneZBn80t37yu5EMKAuo11tgW+VeokGIU=;
        b=aZn+uV8uC7l9J4IE03e9Q+iQiFLgWF4DYDZ794jrOwitiPjRZIPZxOc3YWDNcGPPs7
         MZ2jMMKzMPzfLtuq0EEkvA+D79OMbkmVWZZZphAq0oGg30mP7rLH6Bc4FFy7lMsmYX09
         2HzY8Wlm6v8MScaZxChLK1MR4zszrtPK6HAxgfBxi0EMcuDWr0VcGqQmb5YbfEUiTsGA
         JYM5wnP0ClkGWtWo2L5CbumAdgTOF5Kj10MLualqbP+2dJQLOiPgFmixKrpuaZDE3Lq9
         LMx70EG3yb+7o5A4qjgCECcrTGNqmI1yyQlTBIENqtuTwCa4SN7XOEEcQDUjUWWfcdbC
         Nepw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798429265; x=1799034065;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rNZndfBjUDTneZBn80t37yu5EMKAuo11tgW+VeokGIU=;
        b=yyqlfIJ0Yppdn9ixreIw33VV1Oe3oxjCBMY+QCEsetuh3TuL3uN1Ewlz33fK3bNAG1
         0fC2O2hOLTPIKpoTuyyT9vXKS0QBchE4OacsQVWjKqoHvNOsov1LEuvYngwSERRoTPB7
         4INi+lkiIcifmsD4druGgm3WST5tjP2Wg0CU9odF87EgBApw0+rT4si/GuuNsUutyYC+
         gR39g9E9270Vp3pw5vrHNb2d+zomIW8JPTbTPe63GeSGBPZwXDuzER1UinRLW6ZIcTtR
         LsolvY0QPeN+u50sKNqnTojKVnpARuneihOobu39MpzVRr3CPoFEPv89ZT1IdNZM3s3T
         Lu6g==
X-Forwarded-Encrypted: i=1; AL+hErGrn6SyI35J4hWaMQVSTAzQMVfDBimmYuHy31HKXNFncr7W5W+3rRcUS5QO87SFVetW8NQr5g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGS5AJgMX5nvaje5dVWJUsNAdEg2qqBNnPECyGogg7JAqaOnun8
	bwWoeyMozmTHa7Mmrdr03aQ3qQJd65J+4yJqu8GXcUzVZiVMrdzJ8Sa5d63YTpuWY28AJMMehOz
	GekW5
X-Gm-Gg: AZFdTZf8KQWDP2kYBNN63VTjChk4QXaHRiVMno+X4noFsThlx1ZFYHuEjjDpc4+mA+e
	rPjhN+h7SxzuhHv+rnS9knf+QY6bjP7zhiMwQ6O1OO2n48RPppmLbkHe+NMzxjhYbkB5YdG4Xw2
	AWGaUAyMAyVGasNhKrIl3uE+rYEF6venmDCUu1ijXYqIsYWlI1N4VjkIePURnZqtOYXQQW3bwhe
	p0nkd5gcwayJzuWAQcrMRjibsxm5hRFHQ+YL8Kv1n6CuQFnrEb8gSY8fLRipvjLe6O2LpKHdrao
	bT/NaXPQ/ATYz5aTlC9yhzJy+bymWY7Kdut8pB6Z3ZkOu5wvY4BBcY3xdscMQwXu8ubAykUvEY7
	TXymDxqavfrYYsow8YWnJnjmnt3qlWqOQpD24P4EH6zpuyIPLg2Lmgf4lxhjYoeR+yifbBgIbsK
	cvEyoX/fLySntcrelusEcWHKhJKsmAPhgXc+NtiO+eFmyqcWm3sRwy8as45REKUSHw6MY7sFmyV
	maQStSHuy6XnUB1AZo+Qw5cQs/qxl0Q1jsk717/w3NvErfpGqQkXqOUy/vc1VUv72mOuDdTaZjT
	UBtlDaRhh24lcTr1xxO8GqTsdCkukJMyVHCokn6/2Pd9JSbmrVgG2E9ygpOhq9T+KNBSP/ydr01
	Y67vT+uo0
X-Received: by 2002:a05:701b:4594:10b0:1a6:53cc:7454 with SMTP id a92af1059eb24-1c9b94dfe3cmr16827714c88.27.1798429264995;
        Sun, 27 Dec 2026 19:41:04 -0800 (PST)
Received: from sw04.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm68811164c88.2.2026.12.27.19.41.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:41:04 -0800 (PST)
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
	Chen Pei <cp0613@linux.alibaba.com>,
	Fangyu Yu <fangyu.yu@linux.alibaba.com>
Subject: [PATCH v19 1/2] drivers/perf: riscv-iommu: add risc-v iommu pmu driver
Date: Sun, 27 Dec 2026 19:40:58 -0800
Message-ID: <20261228034100.3734698-2-zong.li@sifive.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a new driver to support the RISC-V IOMMU PMU. This is an auxiliary
device driver created by the parent RISC-V IOMMU driver.

The performance monitor provides counters with filtering support to
collect events for specific device ID/process ID, or GSCID/PSCID.

The RISC-V IOMMU PMU separates the cycle counter from the event counters.
The cycle counter is not associated with iohpmevt0, so a software-defined
cycle event is required for the perf subsystem.

The number and width of the counters are hardware-implemented and must
be detected at runtime.

Leave out all the dead cleanup code (i.e. .remove() operation) if the
PMU driver is tied to the IOMMU driver and can never realistically be
removed.

PMU-related definitions are moved into the perf driver, where they are
used exclusively.

According to RISC-V IOMMU specification Chapter 6:
Whether an 8 byte access to an IOMMU register is single-copy atomic is
UNSPECIFIED. Use two separate 4 byte accesses for hardware
compatibility.

Tested-by: Chen Pei <cp0613@linux.alibaba.com>
Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Guo Ren (Alibaba DAMO Academy) <guoren@kernel.org>
Reviewed-by: Yicong Yang <yang.yicong@picoheart.com>
Suggested-by: David Laight <david.laight.linux@gmail.com>
Suggested-by: Guo Ren <guoren@kernel.org>
Link: https://lore.kernel.org/linux-riscv/20260618143634.7f3dd6c5@pumpkin/
Signed-off-by: Zong Li <zong.li@sifive.com>
---
 drivers/iommu/riscv/iommu-bits.h |   63 +-
 drivers/perf/Kconfig             |   13 +
 drivers/perf/Makefile            |    1 +
 drivers/perf/riscv_iommu_pmu.c   | 1344 ++++++++++++++++++++++++++++++
 4 files changed, 1363 insertions(+), 58 deletions(-)
 create mode 100644 drivers/perf/riscv_iommu_pmu.c

diff --git a/drivers/iommu/riscv/iommu-bits.h b/drivers/iommu/riscv/iommu-bits.h
index f2ef9bd3cde9..15f2684ed816 100644
--- a/drivers/iommu/riscv/iommu-bits.h
+++ b/drivers/iommu/riscv/iommu-bits.h
@@ -192,66 +192,13 @@ enum riscv_iommu_ddtp_modes {
 #define RISCV_IOMMU_IPSR_PMIP		BIT(RISCV_IOMMU_INTR_PM)
 #define RISCV_IOMMU_IPSR_PIP		BIT(RISCV_IOMMU_INTR_PQ)
 
-/* 5.19 Performance monitoring counter overflow status (32bits) */
-#define RISCV_IOMMU_REG_IOCOUNTOVF	0x0058
-#define RISCV_IOMMU_IOCOUNTOVF_CY	BIT(0)
-#define RISCV_IOMMU_IOCOUNTOVF_HPM	GENMASK_ULL(31, 1)
-
-/* 5.20 Performance monitoring counter inhibits (32bits) */
-#define RISCV_IOMMU_REG_IOCOUNTINH	0x005C
-#define RISCV_IOMMU_IOCOUNTINH_CY	BIT(0)
-#define RISCV_IOMMU_IOCOUNTINH_HPM	GENMASK(31, 1)
-
-/* 5.21 Performance monitoring cycles counter (64bits) */
-#define RISCV_IOMMU_REG_IOHPMCYCLES     0x0060
-#define RISCV_IOMMU_IOHPMCYCLES_COUNTER	GENMASK_ULL(62, 0)
-#define RISCV_IOMMU_IOHPMCYCLES_OF	BIT_ULL(63)
-
-/* 5.22 Performance monitoring event counters (31 * 64bits) */
-#define RISCV_IOMMU_REG_IOHPMCTR_BASE	0x0068
-#define RISCV_IOMMU_REG_IOHPMCTR(_n)	(RISCV_IOMMU_REG_IOHPMCTR_BASE + ((_n) * 0x8))
-
-/* 5.23 Performance monitoring event selectors (31 * 64bits) */
-#define RISCV_IOMMU_REG_IOHPMEVT_BASE	0x0160
-#define RISCV_IOMMU_REG_IOHPMEVT(_n)	(RISCV_IOMMU_REG_IOHPMEVT_BASE + ((_n) * 0x8))
-#define RISCV_IOMMU_IOHPMEVT_EVENTID	GENMASK_ULL(14, 0)
-#define RISCV_IOMMU_IOHPMEVT_DMASK	BIT_ULL(15)
-#define RISCV_IOMMU_IOHPMEVT_PID_PSCID	GENMASK_ULL(35, 16)
-#define RISCV_IOMMU_IOHPMEVT_DID_GSCID	GENMASK_ULL(59, 36)
-#define RISCV_IOMMU_IOHPMEVT_PV_PSCV	BIT_ULL(60)
-#define RISCV_IOMMU_IOHPMEVT_DV_GSCV	BIT_ULL(61)
-#define RISCV_IOMMU_IOHPMEVT_IDT	BIT_ULL(62)
-#define RISCV_IOMMU_IOHPMEVT_OF		BIT_ULL(63)
-
-/* Number of defined performance-monitoring event selectors */
-#define RISCV_IOMMU_IOHPMEVT_CNT	31
-
-/**
- * enum riscv_iommu_hpmevent_id - Performance-monitoring event identifier
+/*
+ * 5.20 Performance monitoring counter inhibits (32bits)
  *
- * @RISCV_IOMMU_HPMEVENT_INVALID: Invalid event, do not count
- * @RISCV_IOMMU_HPMEVENT_URQ: Untranslated requests
- * @RISCV_IOMMU_HPMEVENT_TRQ: Translated requests
- * @RISCV_IOMMU_HPMEVENT_ATS_RQ: ATS translation requests
- * @RISCV_IOMMU_HPMEVENT_TLB_MISS: TLB misses
- * @RISCV_IOMMU_HPMEVENT_DD_WALK: Device directory walks
- * @RISCV_IOMMU_HPMEVENT_PD_WALK: Process directory walks
- * @RISCV_IOMMU_HPMEVENT_S_VS_WALKS: First-stage page table walks
- * @RISCV_IOMMU_HPMEVENT_G_WALKS: Second-stage page table walks
- * @RISCV_IOMMU_HPMEVENT_MAX: Value to denote maximum Event IDs
+ * The other performance monitoring registers are private to the PMU driver.
+ * This one is shared, as riscv_iommu_disable() needs it to quiesce the PMU.
  */
-enum riscv_iommu_hpmevent_id {
-	RISCV_IOMMU_HPMEVENT_INVALID    = 0,
-	RISCV_IOMMU_HPMEVENT_URQ        = 1,
-	RISCV_IOMMU_HPMEVENT_TRQ        = 2,
-	RISCV_IOMMU_HPMEVENT_ATS_RQ     = 3,
-	RISCV_IOMMU_HPMEVENT_TLB_MISS   = 4,
-	RISCV_IOMMU_HPMEVENT_DD_WALK    = 5,
-	RISCV_IOMMU_HPMEVENT_PD_WALK    = 6,
-	RISCV_IOMMU_HPMEVENT_S_VS_WALKS = 7,
-	RISCV_IOMMU_HPMEVENT_G_WALKS    = 8,
-	RISCV_IOMMU_HPMEVENT_MAX        = 9
-};
+#define RISCV_IOMMU_REG_IOCOUNTINH	0x005C
 
 /* 5.24 Translation request IOVA (64bits) */
 #define RISCV_IOMMU_REG_TR_REQ_IOVA     0x0258
diff --git a/drivers/perf/Kconfig b/drivers/perf/Kconfig
index 8cef4bdef76a..0678d3c67652 100644
--- a/drivers/perf/Kconfig
+++ b/drivers/perf/Kconfig
@@ -105,6 +105,19 @@ config RISCV_PMU_SBI
 	  full perf feature support i.e. counter overflow, privilege mode
 	  filtering, counter configuration.
 
+config RISCV_IOMMU_PMU
+	depends on RISCV || COMPILE_TEST
+	depends on RISCV_IOMMU
+	bool "RISC-V IOMMU Hardware Performance Monitor"
+	select AUXILIARY_BUS
+	default y
+	help
+	  Say Y if you want to use the RISC-V IOMMU performance monitor
+	  implementation. The performance monitor is an optional hardware
+	  feature, and whether it is actually enabled depends on IOMMU
+	  hardware support. If the underlying hardware does not implement
+	  the PMU, this option will have no effect.
+
 config STARFIVE_STARLINK_PMU
 	depends on ARCH_STARFIVE || COMPILE_TEST
 	depends on 64BIT
diff --git a/drivers/perf/Makefile b/drivers/perf/Makefile
index eb8a022dad9a..90c75f3c0ac1 100644
--- a/drivers/perf/Makefile
+++ b/drivers/perf/Makefile
@@ -20,6 +20,7 @@ obj-$(CONFIG_QCOM_L3_PMU) += qcom_l3_pmu.o
 obj-$(CONFIG_RISCV_PMU) += riscv_pmu.o
 obj-$(CONFIG_RISCV_PMU_LEGACY) += riscv_pmu_legacy.o
 obj-$(CONFIG_RISCV_PMU_SBI) += riscv_pmu_sbi.o
+obj-$(CONFIG_RISCV_IOMMU_PMU) += riscv_iommu_pmu.o
 obj-$(CONFIG_STARFIVE_STARLINK_PMU) += starfive_starlink_pmu.o
 obj-$(CONFIG_THUNDERX2_PMU) += thunderx2_pmu.o
 obj-$(CONFIG_XGENE_PMU) += xgene_pmu.o
diff --git a/drivers/perf/riscv_iommu_pmu.c b/drivers/perf/riscv_iommu_pmu.c
new file mode 100644
index 000000000000..d70183144577
--- /dev/null
+++ b/drivers/perf/riscv_iommu_pmu.c
@@ -0,0 +1,1344 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 SiFive
+ *
+ * Authors
+ *	Zong Li <zong.li@sifive.com>
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/io-64-nonatomic-hi-lo.h>
+#include <linux/irq_work.h>
+#include <linux/percpu.h>
+#include <linux/perf_event.h>
+
+#include "../iommu/riscv/iommu.h"
+
+/* 5.19 Performance monitoring counter overflow status (32bits) */
+#define RISCV_IOMMU_REG_IOCOUNTOVF	0x0058
+#define RISCV_IOMMU_IOCOUNTOVF_CY	BIT(0)
+#define RISCV_IOMMU_IOCOUNTOVF_HPM	GENMASK_ULL(31, 1)
+
+/*
+ * 5.20 Performance monitoring counter inhibits (32bits)
+ * RISCV_IOMMU_REG_IOCOUNTINH itself comes from iommu-bits.h.
+ */
+#define RISCV_IOMMU_IOCOUNTINH_CY	BIT(0)
+#define RISCV_IOMMU_IOCOUNTINH_HPM	GENMASK(31, 0)
+
+/* 5.21 Performance monitoring cycles counter (64bits) */
+#define RISCV_IOMMU_REG_IOHPMCYCLES	0x0060
+#define RISCV_IOMMU_IOHPMCYCLES_COUNTER	GENMASK_ULL(62, 0)
+#define RISCV_IOMMU_IOHPMCYCLES_OF	BIT_ULL(63)
+#define RISCV_IOMMU_REG_IOHPMCTR(_n)	(RISCV_IOMMU_REG_IOHPMCYCLES + ((_n) * 0x8))
+
+/* 5.22 Performance monitoring event counters (31 * 64bits) */
+#define RISCV_IOMMU_REG_IOHPMCTR_BASE	0x0068
+#define RISCV_IOMMU_IOHPMCTR_COUNTER	GENMASK_ULL(63, 0)
+
+/* 5.23 Performance monitoring event selectors (31 * 64bits) */
+#define RISCV_IOMMU_REG_IOHPMEVT_BASE	0x0160
+#define RISCV_IOMMU_REG_IOHPMEVT(_n)	(RISCV_IOMMU_REG_IOHPMEVT_BASE + ((_n) * 0x8))
+#define RISCV_IOMMU_IOHPMEVT_EVENTID	GENMASK_ULL(14, 0)
+#define RISCV_IOMMU_IOHPMEVT_DMASK	BIT_ULL(15)
+#define RISCV_IOMMU_IOHPMEVT_PID_PSCID	GENMASK_ULL(35, 16)
+#define RISCV_IOMMU_IOHPMEVT_DID_GSCID	GENMASK_ULL(59, 36)
+#define RISCV_IOMMU_IOHPMEVT_PV_PSCV	BIT_ULL(60)
+#define RISCV_IOMMU_IOHPMEVT_DV_GSCV	BIT_ULL(61)
+#define RISCV_IOMMU_IOHPMEVT_IDT	BIT_ULL(62)
+#define RISCV_IOMMU_IOHPMEVT_OF		BIT_ULL(63)
+#define RISCV_IOMMU_IOHPMEVT_EVENT	GENMASK_ULL(62, 0)
+
+/* The total number of counters is 31 event counters plus 1 cycle counter */
+#define RISCV_IOMMU_HPM_COUNTER_NUM	32
+
+/* Counter index 0 is the cycle counter, the event counters start at index 1 */
+#define RISCV_IOMMU_HPM_CYCLE_IDX	0
+
+static int cpuhp_state;
+
+/**
+ * enum riscv_iommu_hpmevent_id - Performance-monitoring event identifier
+ *
+ * @RISCV_IOMMU_HPMEVENT_CYCLE: Clock cycle counter
+ * @RISCV_IOMMU_HPMEVENT_URQ: Untranslated requests
+ * @RISCV_IOMMU_HPMEVENT_TRQ: Translated requests
+ * @RISCV_IOMMU_HPMEVENT_ATS_RQ: ATS translation requests
+ * @RISCV_IOMMU_HPMEVENT_TLB_MISS: TLB misses
+ * @RISCV_IOMMU_HPMEVENT_DD_WALK: Device directory walks
+ * @RISCV_IOMMU_HPMEVENT_PD_WALK: Process directory walks
+ * @RISCV_IOMMU_HPMEVENT_S_VS_WALKS: First-stage page table walks
+ * @RISCV_IOMMU_HPMEVENT_G_WALKS: Second-stage page table walks
+ * @RISCV_IOMMU_HPMEVENT_MAX: Value to denote maximum Event IDs
+ *
+ * The specification does not define an event ID for counting the
+ * number of clock cycles, meaning there is no associated 'iohpmevt0'.
+ * Event ID 0 is an invalid event and does not overlap with any valid
+ * event ID. Let's repurpose ID 0 as the cycle for perf, the cycle
+ * event is not actually written into any register, it serves solely
+ * as an identifier.
+ */
+enum riscv_iommu_hpmevent_id {
+	RISCV_IOMMU_HPMEVENT_CYCLE	= 0,
+	RISCV_IOMMU_HPMEVENT_URQ        = 1,
+	RISCV_IOMMU_HPMEVENT_TRQ        = 2,
+	RISCV_IOMMU_HPMEVENT_ATS_RQ     = 3,
+	RISCV_IOMMU_HPMEVENT_TLB_MISS   = 4,
+	RISCV_IOMMU_HPMEVENT_DD_WALK    = 5,
+	RISCV_IOMMU_HPMEVENT_PD_WALK    = 6,
+	RISCV_IOMMU_HPMEVENT_S_VS_WALKS = 7,
+	RISCV_IOMMU_HPMEVENT_G_WALKS    = 8,
+	RISCV_IOMMU_HPMEVENT_MAX        = 9
+};
+
+/*
+ * Section 6.23 reserves event IDs 16384-32767 for custom events. IDs between
+ * RISCV_IOMMU_HPMEVENT_MAX and this are reserved by the specification.
+ */
+#define RISCV_IOMMU_HPMEVENT_CUSTOM_FIRST	16384
+
+struct riscv_iommu_pmu;
+
+/* One per possible CPU, and only ever queued on the CPU it belongs to */
+struct riscv_iommu_pmu_work {
+	struct irq_work work;
+	struct riscv_iommu_pmu *pmu;
+};
+
+struct riscv_iommu_pmu {
+	struct pmu pmu;
+	struct hlist_node node;
+	void __iomem *reg;
+	int on_cpu;
+	unsigned int irq;
+	int numa_node;
+	unsigned int num_counters;
+	/* Per-counter writable width; index 0 is IOHPMCYCLES */
+	u64 cntr_mask[RISCV_IOMMU_HPM_COUNTER_NUM];
+	/* IOCOUNTINH value which inhibits exactly the implemented counter */
+	u32 inhibit_all;
+	struct perf_event *events[RISCV_IOMMU_HPM_COUNTER_NUM];
+	/* The CPU each events[] entry was added on, i.e. the one it is read on */
+	unsigned int event_cpu[RISCV_IOMMU_HPM_COUNTER_NUM];
+	/* Defers the software half of overflow handling to event_cpu[] */
+	struct riscv_iommu_pmu_work __percpu *work;
+	/* Counter indices the hardware actually implements */
+	DECLARE_BITMAP(implemented_counters, RISCV_IOMMU_HPM_COUNTER_NUM);
+	DECLARE_BITMAP(used_counters, RISCV_IOMMU_HPM_COUNTER_NUM);
+	/* Overflows already acked in hardware, software update still pending */
+	DECLARE_BITMAP(ovf_pending, RISCV_IOMMU_HPM_COUNTER_NUM);
+	/*
+	 * Serialises used_counters/events[]/event_cpu[]/ovf_pending/IOCOUNTINH
+	 * and hw_perf_event::state against the CPU hotplug window, where perf
+	 * core can call ->add()/->del() on a different CPU than the one the
+	 * interrupt lands on.
+	 */
+	raw_spinlock_t lock;
+};
+
+#define to_riscv_iommu_pmu(p) (container_of(p, struct riscv_iommu_pmu, pmu))
+
+#define RISCV_IOMMU_PMU_ATTR_EXTRACTOR(_name, _mask)			\
+	static inline u32 get_##_name(struct perf_event *event)		\
+	{								\
+		return FIELD_GET(_mask, event->attr.config);		\
+	}								\
+
+RISCV_IOMMU_PMU_ATTR_EXTRACTOR(event, RISCV_IOMMU_IOHPMEVT_EVENTID);
+RISCV_IOMMU_PMU_ATTR_EXTRACTOR(partial_matching, RISCV_IOMMU_IOHPMEVT_DMASK);
+RISCV_IOMMU_PMU_ATTR_EXTRACTOR(pid_pscid, RISCV_IOMMU_IOHPMEVT_PID_PSCID);
+RISCV_IOMMU_PMU_ATTR_EXTRACTOR(did_gscid, RISCV_IOMMU_IOHPMEVT_DID_GSCID);
+RISCV_IOMMU_PMU_ATTR_EXTRACTOR(filter_pid_pscid, RISCV_IOMMU_IOHPMEVT_PV_PSCV);
+RISCV_IOMMU_PMU_ATTR_EXTRACTOR(filter_did_gscid, RISCV_IOMMU_IOHPMEVT_DV_GSCV);
+RISCV_IOMMU_PMU_ATTR_EXTRACTOR(filter_id_type, RISCV_IOMMU_IOHPMEVT_IDT);
+
+/* Formats */
+PMU_FORMAT_ATTR(event,            "config:0-14");
+PMU_FORMAT_ATTR(partial_matching, "config:15");
+PMU_FORMAT_ATTR(pid_pscid,        "config:16-35");
+PMU_FORMAT_ATTR(did_gscid,        "config:36-59");
+PMU_FORMAT_ATTR(filter_pid_pscid, "config:60");
+PMU_FORMAT_ATTR(filter_did_gscid, "config:61");
+PMU_FORMAT_ATTR(filter_id_type,   "config:62");
+
+static struct attribute *riscv_iommu_pmu_formats[] = {
+	&format_attr_event.attr,
+	&format_attr_partial_matching.attr,
+	&format_attr_pid_pscid.attr,
+	&format_attr_did_gscid.attr,
+	&format_attr_filter_pid_pscid.attr,
+	&format_attr_filter_did_gscid.attr,
+	&format_attr_filter_id_type.attr,
+	NULL,
+};
+
+static const struct attribute_group riscv_iommu_pmu_format_group = {
+	.name = "format",
+	.attrs = riscv_iommu_pmu_formats,
+};
+
+/* Events */
+static ssize_t riscv_iommu_pmu_event_show(struct device *dev,
+					  struct device_attribute *attr,
+					  char *page)
+{
+	struct perf_pmu_events_attr *pmu_attr;
+
+	pmu_attr = container_of(attr, struct perf_pmu_events_attr, attr);
+
+	return sysfs_emit(page, "event=0x%02llx\n", pmu_attr->id);
+}
+
+#define RISCV_IOMMU_PMU_EVENT_ATTR(name, id)			\
+	PMU_EVENT_ATTR_ID(name, riscv_iommu_pmu_event_show, id)
+
+static struct attribute *riscv_iommu_pmu_events[] = {
+	RISCV_IOMMU_PMU_EVENT_ATTR(cycle, RISCV_IOMMU_HPMEVENT_CYCLE),
+	RISCV_IOMMU_PMU_EVENT_ATTR(untranslated_req, RISCV_IOMMU_HPMEVENT_URQ),
+	RISCV_IOMMU_PMU_EVENT_ATTR(translated_req, RISCV_IOMMU_HPMEVENT_TRQ),
+	RISCV_IOMMU_PMU_EVENT_ATTR(ats_trans_req, RISCV_IOMMU_HPMEVENT_ATS_RQ),
+	RISCV_IOMMU_PMU_EVENT_ATTR(tlb_miss, RISCV_IOMMU_HPMEVENT_TLB_MISS),
+	RISCV_IOMMU_PMU_EVENT_ATTR(ddt_walks, RISCV_IOMMU_HPMEVENT_DD_WALK),
+	RISCV_IOMMU_PMU_EVENT_ATTR(pdt_walks, RISCV_IOMMU_HPMEVENT_PD_WALK),
+	RISCV_IOMMU_PMU_EVENT_ATTR(s_vs_pt_walks, RISCV_IOMMU_HPMEVENT_S_VS_WALKS),
+	RISCV_IOMMU_PMU_EVENT_ATTR(g_pt_walks, RISCV_IOMMU_HPMEVENT_G_WALKS),
+	NULL,
+};
+
+static const struct attribute_group riscv_iommu_pmu_events_group = {
+	.name = "events",
+	.attrs = riscv_iommu_pmu_events,
+};
+
+/* cpumask */
+static ssize_t riscv_iommu_cpumask_show(struct device *dev,
+					struct device_attribute *attr,
+					char *buf)
+{
+	struct riscv_iommu_pmu *pmu = to_riscv_iommu_pmu(dev_get_drvdata(dev));
+	int on_cpu = READ_ONCE(pmu->on_cpu);
+
+	/*
+	 * riscv_iommu_pmu_offline_cpu() leaves on_cpu at -1 when it cannot
+	 * find another online CPU to migrate to. Report an empty mask rather
+	 * than feeding -1 to cpumask_of(), which indexes out of bounds.
+	 */
+	if (on_cpu < 0)
+		return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(cpu_none_mask));
+
+	return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(cpumask_of(on_cpu)));
+}
+
+static struct device_attribute riscv_iommu_cpumask_attr =
+	__ATTR(cpumask, 0444, riscv_iommu_cpumask_show, NULL);
+
+static struct attribute *riscv_iommu_cpumask_attrs[] = {
+	&riscv_iommu_cpumask_attr.attr,
+	NULL
+};
+
+static const struct attribute_group riscv_iommu_pmu_cpumask_group = {
+	.attrs = riscv_iommu_cpumask_attrs,
+};
+
+static const struct attribute_group *riscv_iommu_pmu_attr_grps[] = {
+	&riscv_iommu_pmu_cpumask_group,
+	&riscv_iommu_pmu_format_group,
+	&riscv_iommu_pmu_events_group,
+	NULL,
+};
+
+/*
+ * Register access wrapper
+ *
+ * According to RISC-V IOMMU specification Chapter 6:
+ * A 4 byte access to an IOMMU register must be single-copy atomic.
+ * Whether an 8 byte access to an IOMMU register is single-copy atomic is UNSPECIFIED
+ *
+ * Use two separate 4 byte accesses for hardware compatibility
+ */
+static u64 riscv_iommu_pmu_readq(void __iomem *addr)
+{
+	return hi_lo_readq(addr);
+}
+
+static void riscv_iommu_pmu_writeq(u64 value, void __iomem *addr)
+{
+	hi_lo_writeq(value, addr);
+}
+
+/* PMU Operations */
+static void riscv_iommu_pmu_set_counter(struct riscv_iommu_pmu *pmu, u32 idx,
+					u64 value)
+{
+	u64 counter_mask = pmu->cntr_mask[idx];
+
+	riscv_iommu_pmu_writeq(value & counter_mask, pmu->reg + RISCV_IOMMU_REG_IOHPMCTR(idx));
+}
+
+/*
+ * As stated in the RISC-V IOMMU Specification, Chapter 6:
+ * Whether an 8 byte access to an IOMMU register is single-copy atomic
+ * is UNSPECIFIED, and such an access may appear, internally to the
+ * IOMMU, as if two separate 4 byte accesses - first to the high half
+ * and second to the low half - were performed
+ *
+ * To make sure the driver works correctly on different hardware,
+ * the software will always use two 4-byte access for the counter.
+ *
+ * This function implements the hi-lo-hi pattern to detect and handle
+ * wraparound during the read operation:
+ *   1. Read high half (hi)
+ *   2. Read low half (lo)
+ *   3. Read high half again (hi_again)
+ *
+ * If both reads of the high half agree, then the low half did not carry
+ * into the high half in between, so the two halves belong together. If
+ * they differ, the low half wrapped during the read and the whole
+ * sequence is retried. A single re-read of the low half is not enough:
+ * if the caller (or a hypervisor running it) is preempted for long enough,
+ * the counter may wrap again before that re-read completes, pairing a
+ * stale high half with a low half from yet another wrap. Retrying the
+ * full hi/lo/hi sequence until two consecutive high-half reads agree
+ * converges on a consistent pair regardless of how long the preemption
+ * lasts.
+ */
+static u64 riscv_iommu_pmu_get_counter(struct riscv_iommu_pmu *pmu, u32 idx)
+{
+	void __iomem *addr = pmu->reg + RISCV_IOMMU_REG_IOHPMCTR(idx);
+	u64 value, counter_mask = pmu->cntr_mask[idx];
+	u32 hi, lo, hi_again;
+
+	do {
+		hi = readl(addr + 4);
+		lo = readl(addr);
+		hi_again = readl(addr + 4);
+	} while (hi_again != hi);
+
+	value = (((u64)hi << 32) | lo) & counter_mask;
+
+	/* The bit 63 of cycle counter (i.e., idx == 0) is OF bit */
+	return idx ? value : (value & ~RISCV_IOMMU_IOHPMCYCLES_OF);
+}
+
+static bool is_cycle_event(u64 event)
+{
+	return FIELD_GET(RISCV_IOMMU_IOHPMEVT_EVENTID, event) ==
+	       RISCV_IOMMU_HPMEVENT_CYCLE;
+}
+
+static void riscv_iommu_pmu_set_event(struct riscv_iommu_pmu *pmu, u32 idx,
+				      u64 value)
+{
+	/* There is no associated IOHPMEVT0 for IOHPMCYCLES */
+	if (is_cycle_event(value))
+		return;
+
+	/* Event counter start from idx 1 */
+	riscv_iommu_pmu_writeq(FIELD_GET(RISCV_IOMMU_IOHPMEVT_EVENT, value),
+			       pmu->reg + RISCV_IOMMU_REG_IOHPMEVT(idx - 1));
+}
+
+static void riscv_iommu_pmu_enable_counter(struct riscv_iommu_pmu *pmu, u32 idx)
+{
+	void __iomem *addr = pmu->reg + RISCV_IOMMU_REG_IOCOUNTINH;
+	u32 value = readl(addr);
+
+	writel(value & ~BIT(idx), addr);
+}
+
+static void riscv_iommu_pmu_disable_counter(struct riscv_iommu_pmu *pmu, u32 idx)
+{
+	void __iomem *addr = pmu->reg + RISCV_IOMMU_REG_IOCOUNTINH;
+	u32 value = readl(addr);
+
+	writel(value | BIT(idx), addr);
+}
+
+static void riscv_iommu_pmu_clear_ovf(struct riscv_iommu_pmu *pmu, u32 idx)
+{
+	u64 value;
+
+	/* Counter is disabled here, making it safe to read and write registers */
+	if (idx == RISCV_IOMMU_HPM_CYCLE_IDX) {
+		value = riscv_iommu_pmu_readq(pmu->reg + RISCV_IOMMU_REG_IOHPMCYCLES) &
+					      ~RISCV_IOMMU_IOHPMCYCLES_OF;
+		riscv_iommu_pmu_writeq(value, pmu->reg + RISCV_IOMMU_REG_IOHPMCYCLES);
+	} else {
+		/* Event counter start from idx 1 */
+		value = riscv_iommu_pmu_readq(pmu->reg + RISCV_IOMMU_REG_IOHPMEVT(idx - 1)) &
+					      ~RISCV_IOMMU_IOHPMEVT_OF;
+		riscv_iommu_pmu_writeq(value, pmu->reg + RISCV_IOMMU_REG_IOHPMEVT(idx - 1));
+	}
+}
+
+static void riscv_iommu_pmu_start_all(struct riscv_iommu_pmu *pmu, u32 inhibit)
+{
+	writel(inhibit, pmu->reg + RISCV_IOMMU_REG_IOCOUNTINH);
+}
+
+/* Returns the inhibit state prior to stopping, so callers can restore it later */
+static u32 riscv_iommu_pmu_stop_all(struct riscv_iommu_pmu *pmu)
+{
+	void __iomem *addr = pmu->reg + RISCV_IOMMU_REG_IOCOUNTINH;
+	u32 inhibit = readl(addr);
+
+	writel(pmu->inhibit_all, addr);
+
+	return inhibit;
+}
+
+/* PMU APIs */
+static void riscv_iommu_pmu_set_period(struct perf_event *event)
+{
+	struct riscv_iommu_pmu *pmu = to_riscv_iommu_pmu(event->pmu);
+	struct hw_perf_event *hwc = &event->hw;
+	u64 counter_mask = pmu->cntr_mask[hwc->idx];
+	u64 period;
+
+	/*
+	 * Limit the maximum period to prevent the counter value
+	 * from overtaking the one we are about to program.
+	 * In effect we are reducing max_period to account for
+	 * interrupt latency (and we are being very conservative).
+	 */
+	period = counter_mask >> 1;
+
+	riscv_iommu_pmu_set_counter(pmu, hwc->idx, period);
+	local64_set(&hwc->prev_count, period);
+}
+
+/*
+ * Tally @config against what the hardware implements: one cycle counter plus
+ * pmu->num_counters - 1 event counters. Returns false once the group would need
+ * more of either than exist, so that groups which could never be scheduled are
+ * rejected in ->event_init() instead of failing with -EAGAIN in ->add() forever.
+ */
+static bool riscv_iommu_pmu_claim_counter(struct riscv_iommu_pmu *pmu, u64 config,
+					  unsigned int *nr_cycles,
+					  unsigned int *nr_events)
+{
+	if (is_cycle_event(config))
+		return ++(*nr_cycles) <= 1;
+
+	return ++(*nr_events) <= pmu->num_counters - 1;
+}
+
+/*
+ * Section 6.23 Table 19 only defines IDT=1 for these events. For the others an
+ * unsupported IDT setting means the counter does not increment at all.
+ */
+static bool riscv_iommu_pmu_idt_supported(u32 event_id)
+{
+	switch (event_id) {
+	case RISCV_IOMMU_HPMEVENT_TLB_MISS:
+	case RISCV_IOMMU_HPMEVENT_S_VS_WALKS:
+	case RISCV_IOMMU_HPMEVENT_G_WALKS:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static int riscv_iommu_pmu_event_init(struct perf_event *event)
+{
+	struct riscv_iommu_pmu *pmu = to_riscv_iommu_pmu(event->pmu);
+	struct hw_perf_event *hwc = &event->hw;
+	struct perf_event *sibling;
+	unsigned int nr_cycles = 0;
+	unsigned int nr_events = 0;
+	int on_cpu;
+
+	if (event->attr.type != event->pmu->type)
+		return -ENOENT;
+
+	if (is_sampling_event(event))
+		return -EOPNOTSUPP;
+
+	if (event->cpu < 0)
+		return -EOPNOTSUPP;
+
+	/*
+	 * Bit 63 is IOHPMEVT.OF, not an event selector field, and is not
+	 * exposed by any format attribute. Reject it rather than silently
+	 * masking it off, so that it stays available for future use.
+	 */
+	if (event->attr.config & ~RISCV_IOMMU_IOHPMEVT_EVENT)
+		return -EINVAL;
+
+	/*
+	 * Reject the range reserved between the standard events and the custom
+	 * event space.
+	 * Custom IDs are passed through: their meaning is implementation-defined,
+	 * so this driver cannot validate them any further.
+	 */
+	if (get_event(event) >= RISCV_IOMMU_HPMEVENT_MAX &&
+	    get_event(event) < RISCV_IOMMU_HPMEVENT_CUSTOM_FIRST)
+		return -EINVAL;
+
+	/*
+	 * An IDT setting the event does not support makes the hardware simply
+	 * not increment the counter, which is indistinguishable from an idle
+	 * one. Reject it rather than silently reporting zero. Custom events are
+	 * exempt: their IDT semantics are implementation-defined.
+	 */
+	if (get_filter_id_type(event) &&
+	    get_event(event) < RISCV_IOMMU_HPMEVENT_MAX &&
+	    !riscv_iommu_pmu_idt_supported(get_event(event)))
+		return -EINVAL;
+
+	/*
+	 * There is no IOHPMEVT register associated with IOHPMCYCLES, so none
+	 * of the filtering fields can be programmed for the cycle event.
+	 * Reject them here instead of counting unfiltered cycles behind the
+	 * user's back.
+	 */
+	if (is_cycle_event(event->attr.config) &&
+	    (event->attr.config & ~RISCV_IOMMU_IOHPMEVT_EVENTID))
+		return -EINVAL;
+
+	/*
+	 * All events are bound to the CPU the interrupt is affine to. That
+	 * CPU is unset while no online CPU could be found for this PMU, and
+	 * assigning -1 here would turn this into a task bound event, which is
+	 * not something this PMU can serve.
+	 */
+	on_cpu = READ_ONCE(pmu->on_cpu);
+	if (on_cpu < 0)
+		return -ENODEV;
+
+	event->cpu = on_cpu;
+
+	hwc->idx = -1;
+	hwc->config = event->attr.config;
+
+	/*
+	 * Account for this event itself first. It has to be done before the
+	 * check below, otherwise an event which is on its own would never be
+	 * matched against the number of counters the hardware implements.
+	 */
+	if (!riscv_iommu_pmu_claim_counter(pmu, event->attr.config,
+					   &nr_cycles, &nr_events))
+		return -EINVAL;
+
+	/* On its own, so there is no group to validate */
+	if (event->group_leader == event)
+		return 0;
+
+	/*
+	 * Software events never occupy a hardware counter, so they do not have
+	 * to sit on this pmu and do not consume any of its budget. Anything
+	 * else in the group does, starting with the leader.
+	 */
+	if (!is_software_event(event->group_leader)) {
+		/* A hardware leader has to share this pmu's counters */
+		if (event->group_leader->pmu != event->pmu)
+			return -EINVAL;
+
+		if (!riscv_iommu_pmu_claim_counter(pmu,
+						   event->group_leader->attr.config,
+						   &nr_cycles, &nr_events))
+			return -EINVAL;
+	}
+
+	/*
+	 * Then the rest of the group. This walks group_leader->sibling_list,
+	 * which does not contain the event being initialised yet - hence
+	 * accounting for it separately above.
+	 */
+	for_each_sibling_event(sibling, event->group_leader) {
+		if (is_software_event(sibling))
+			continue;
+
+		if (sibling->pmu != event->pmu)
+			return -EINVAL;
+
+		if (!riscv_iommu_pmu_claim_counter(pmu, sibling->attr.config,
+						   &nr_cycles, &nr_events))
+			return -EINVAL;
+	}
+
+	return 0;
+}
+
+static void riscv_iommu_pmu_update(struct perf_event *event)
+{
+	struct hw_perf_event *hwc = &event->hw;
+	struct riscv_iommu_pmu *pmu = to_riscv_iommu_pmu(event->pmu);
+	u64 delta, prev, now;
+	u32 idx = hwc->idx;
+	u64 counter_mask = pmu->cntr_mask[idx];
+
+	do {
+		prev = local64_read(&hwc->prev_count);
+		now = riscv_iommu_pmu_get_counter(pmu, idx);
+	} while (prev != local64_read(&hwc->prev_count) ||
+		 local64_cmpxchg(&hwc->prev_count, prev, now) != prev);
+
+	delta = (now - prev) & counter_mask;
+	local64_add(delta, &event->count);
+}
+
+static void riscv_iommu_pmu_start(struct perf_event *event, int flags)
+{
+	struct riscv_iommu_pmu *pmu = to_riscv_iommu_pmu(event->pmu);
+	struct hw_perf_event *hwc = &event->hw;
+	unsigned long irqflags;
+	int idx = hwc->idx;
+
+	if (WARN_ON_ONCE(!(event->hw.state & PERF_HES_STOPPED)))
+		return;
+
+	if (flags & PERF_EF_RELOAD)
+		WARN_ON_ONCE(!(event->hw.state & PERF_HES_UPTODATE));
+
+	raw_spin_lock_irqsave(&pmu->lock, irqflags);
+
+	/*
+	 * A stop() without PERF_EF_UPDATE, as done when a group is throttled,
+	 * leaves counts in the inhibited counter which are not in event->count
+	 * yet. Fold them in before the counter is reprogrammed below.
+	 */
+	if (!(hwc->state & PERF_HES_UPTODATE)) {
+		riscv_iommu_pmu_update(event);
+		WRITE_ONCE(hwc->state, hwc->state | PERF_HES_UPTODATE);
+	}
+
+	/* Any overflow recorded so far belongs to the previous programming */
+	clear_bit(idx, pmu->ovf_pending);
+
+	/*
+	 * The counter is still inhibited and PERF_HES_UPTODATE is still set
+	 * here, so a ->read() from NMI context sees event->count as current
+	 * and does not sample the counter halfway through being reprogrammed.
+	 */
+	riscv_iommu_pmu_set_period(event);
+	riscv_iommu_pmu_set_event(pmu, idx, hwc->config);
+	WRITE_ONCE(hwc->state, 0);
+	riscv_iommu_pmu_enable_counter(pmu, idx);
+
+	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
+
+	perf_event_update_userpage(event);
+}
+
+static void riscv_iommu_pmu_stop(struct perf_event *event, int flags)
+{
+	struct riscv_iommu_pmu *pmu = to_riscv_iommu_pmu(event->pmu);
+	struct hw_perf_event *hwc = &event->hw;
+	unsigned long irqflags;
+	int idx = hwc->idx;
+
+	raw_spin_lock_irqsave(&pmu->lock, irqflags);
+
+	if (!(hwc->state & PERF_HES_STOPPED)) {
+		riscv_iommu_pmu_disable_counter(pmu, idx);
+		WRITE_ONCE(hwc->state, hwc->state | PERF_HES_STOPPED);
+	}
+
+	/*
+	 * Only claim PERF_HES_UPTODATE once the update has actually been done.
+	 * A stop() without PERF_EF_UPDATE leaves it clear, so that a later
+	 * stop(PERF_EF_UPDATE) or start() still folds in the counts which are
+	 * sitting in the inhibited counter.
+	 */
+	if ((flags & PERF_EF_UPDATE) && !(hwc->state & PERF_HES_UPTODATE)) {
+		riscv_iommu_pmu_update(event);
+		WRITE_ONCE(hwc->state, hwc->state | PERF_HES_UPTODATE);
+	}
+
+	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
+}
+
+static int riscv_iommu_pmu_add(struct perf_event *event, int flags)
+{
+	struct riscv_iommu_pmu *pmu = to_riscv_iommu_pmu(event->pmu);
+	struct hw_perf_event *hwc = &event->hw;
+	unsigned long irqflags;
+	unsigned int idx;
+
+	raw_spin_lock_irqsave(&pmu->lock, irqflags);
+
+	/* Reserve index zero for iohpmcycles */
+	if (is_cycle_event(event->attr.config))
+		idx = RISCV_IOMMU_HPM_CYCLE_IDX;
+	else
+		/*
+		 * Pick a counter which is implemented and not already taken.
+		 * The implemented set may be sparse, so the free index cannot be
+		 * searched for within a consecutive range.
+		 */
+		idx = find_next_andnot_bit(pmu->implemented_counters,
+					   pmu->used_counters,
+					   RISCV_IOMMU_HPM_COUNTER_NUM,
+					   RISCV_IOMMU_HPM_CYCLE_IDX + 1);
+
+	/* All event counters or cycle counter are in use */
+	if (idx >= RISCV_IOMMU_HPM_COUNTER_NUM || pmu->events[idx]) {
+		raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
+		return -EAGAIN;
+	}
+
+	set_bit(idx, pmu->used_counters);
+
+	pmu->events[idx] = event;
+	/*
+	 * ->add() runs on the CPU the event is scheduled on, which is also the
+	 * one perf core invokes ->read() on. Record it, so the overflow update
+	 * is always carried out there.
+	 */
+	pmu->event_cpu[idx] = smp_processor_id();
+	WRITE_ONCE(hwc->state, PERF_HES_STOPPED | PERF_HES_UPTODATE);
+	local64_set(&hwc->prev_count, 0);
+
+	/* Publish the state before the index */
+	WRITE_ONCE(hwc->idx, idx);
+
+	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
+
+	if (flags & PERF_EF_START)
+		riscv_iommu_pmu_start(event, flags);
+
+	/* Propagate changes to the userspace mapping. */
+	perf_event_update_userpage(event);
+
+	return 0;
+}
+
+static void riscv_iommu_pmu_read(struct perf_event *event)
+{
+	struct hw_perf_event *hwc = &event->hw;
+
+	/*
+	 * Such a read can however land while no counter is assigned yet (from
+	 * event_sched_in() setting event->oncpu up to ->add() assigning the
+	 * index), between ->add() and ->start(), or while the counter is being
+	 * reprogrammed. All of these are flagged by PERF_HES_UPTODATE, which
+	 * also means event->count already holds everything the counter has
+	 * counted, so skipping the update is exact rather than stale. A counter
+	 * stopped without PERF_EF_UPDATE is inhibited but not up to date, and
+	 * is still folded in here.
+	 */
+	if (READ_ONCE(hwc->idx) < 0 || (READ_ONCE(hwc->state) & PERF_HES_UPTODATE))
+		return;
+
+	riscv_iommu_pmu_update(event);
+}
+
+static void riscv_iommu_pmu_del(struct perf_event *event, int flags)
+{
+	struct riscv_iommu_pmu *pmu = to_riscv_iommu_pmu(event->pmu);
+	struct hw_perf_event *hwc = &event->hw;
+	unsigned long irqflags;
+	int idx = hwc->idx;
+
+	riscv_iommu_pmu_stop(event, PERF_EF_UPDATE);
+
+	raw_spin_lock_irqsave(&pmu->lock, irqflags);
+	pmu->events[idx] = NULL;
+	clear_bit(idx, pmu->used_counters);
+	/* Do not let a stale overflow leak into the counter's next user */
+	clear_bit(idx, pmu->ovf_pending);
+	WRITE_ONCE(hwc->idx, -1);
+	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
+
+	perf_event_update_userpage(event);
+}
+
+/*
+ * The correctness does not depend on irq_set_affinity() succeeding.
+ * Prefer a CPU the irqchip accepts, so the update can normally be done
+ * in place without an IPI.
+ * If the irqchip accepts none, for example, irq_set_affinity() always
+ * fails on !CONFIG_SMP, or when the irqchip has no .irq_set_affinity,
+ * fall back to the closest CPU anyway rather than leaving the PMU without
+ * any CPU at all.
+ */
+static unsigned int riscv_iommu_pmu_bind_cpu(struct riscv_iommu_pmu *pmu,
+					     unsigned int skip_cpu)
+{
+	unsigned int cpu, i, fallback = nr_cpu_ids;
+
+	for (i = 0; i < num_online_cpus(); i++) {
+		cpu = cpumask_local_spread(i, pmu->numa_node);
+		if (cpu == skip_cpu)
+			continue;
+		if (!irq_set_affinity(pmu->irq, cpumask_of(cpu)))
+			return cpu;
+		if (fallback >= nr_cpu_ids)
+			fallback = cpu;
+	}
+
+	return fallback;
+}
+
+static int riscv_iommu_pmu_online_cpu(unsigned int cpu, struct hlist_node *node)
+{
+	struct riscv_iommu_pmu *iommu_pmu;
+	unsigned int target_cpu;
+
+	iommu_pmu = hlist_entry_safe(node, struct riscv_iommu_pmu, node);
+
+	if (READ_ONCE(iommu_pmu->on_cpu) != -1)
+		return 0;
+
+	target_cpu = riscv_iommu_pmu_bind_cpu(iommu_pmu, nr_cpu_ids);
+	if (target_cpu >= nr_cpu_ids)
+		return 0;
+
+	WRITE_ONCE(iommu_pmu->on_cpu, target_cpu);
+
+	return 0;
+}
+
+static int riscv_iommu_pmu_offline_cpu(unsigned int cpu, struct hlist_node *node)
+{
+	struct riscv_iommu_pmu *iommu_pmu;
+	unsigned int target_cpu;
+
+	iommu_pmu = hlist_entry_safe(node, struct riscv_iommu_pmu, node);
+
+	if (READ_ONCE(iommu_pmu->on_cpu) != (int)cpu)
+		return 0;
+
+	target_cpu = riscv_iommu_pmu_bind_cpu(iommu_pmu, cpu);
+	if (WARN_ON_ONCE(target_cpu >= nr_cpu_ids)) {
+		WRITE_ONCE(iommu_pmu->on_cpu, -1);
+	} else {
+		/*
+		 * Update on_cpu before migrating. perf_pmu_migrate_context()
+		 * holds both context mutexes across synchronize_rcu(), and an
+		 * event opened meanwhile must be directed to target_cpu: with
+		 * the outgoing CPU it would be installed there right after the
+		 * migration, and never be moved away.
+		 */
+		WRITE_ONCE(iommu_pmu->on_cpu, target_cpu);
+		perf_pmu_migrate_context(&iommu_pmu->pmu, cpu, target_cpu);
+	}
+
+	/*
+	 * Drain any update deferred to this CPU. This has to come after the
+	 * migration, as such work can be queued for as long as events are here.
+	 */
+	irq_work_sync(&per_cpu_ptr(iommu_pmu->work, cpu)->work);
+
+	return 0;
+}
+
+/*
+ * Acknowledge the overflow in hardware. Safe on any CPU: this only touches
+ * MMIO and ovf_pending, never prev_count.
+ *
+ * Both latches have to be cleared here rather than deferred along with the
+ * software update
+ * On an MSI-signalled IOMMU that suppresses the 0->1 edge any future overfow
+ * On a wire-signalled one it keeps line asserted and storm
+ */
+static void riscv_iommu_pmu_ack_overflow(struct riscv_iommu_pmu *pmu)
+{
+	DECLARE_BITMAP(ovf_bitmap, BITS_PER_TYPE(u64));
+	unsigned long irqflags;
+	u32 ovf, idx, inhibit;
+
+	raw_spin_lock_irqsave(&pmu->lock, irqflags);
+
+	inhibit = riscv_iommu_pmu_stop_all(pmu);
+
+	ovf = readl(pmu->reg + RISCV_IOMMU_REG_IOCOUNTOVF);
+	if (ovf) {
+		bitmap_from_u64(ovf_bitmap, ovf);
+
+		/*
+		 * Record the overflow even when no event is bound to the
+		 * counter: the bit is cleared here either way, and
+		 * riscv_iommu_pmu_process_pending() simply finds nothing to do.
+		 */
+		for_each_set_bit(idx, ovf_bitmap, RISCV_IOMMU_HPM_COUNTER_NUM) {
+			riscv_iommu_pmu_clear_ovf(pmu, idx);
+			set_bit(idx, pmu->ovf_pending);
+		}
+	}
+
+	/* Clear performance monitoring interrupt pending bit */
+	writel_relaxed(RISCV_IOMMU_IPSR_PMIP, pmu->reg + RISCV_IOMMU_REG_IPSR);
+
+	riscv_iommu_pmu_start_all(pmu, inhibit);
+
+	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
+}
+
+/*
+ * Carry out the software half of overflow handling for every counter whose
+ * event was added on this CPU, and forward the rest to the CPU their event
+ * is on.
+ *
+ * Following the event rather than on_cpu keeps this true while
+ * perf_pmu_migrate_context() has the events of one PMU split across two
+ * CPUs, and while an IRQCHIP_MOVE_DEFERRED affinity change is still pending
+ *
+ * Each bit is cleared under the lock as it is consumed, so an acked overflow
+ * is processed exactly once even when this runs twice
+ */
+static void riscv_iommu_pmu_process_pending(struct riscv_iommu_pmu *pmu)
+{
+	unsigned int this_cpu = smp_processor_id();
+	unsigned long irqflags;
+	u32 idx;
+
+	raw_spin_lock_irqsave(&pmu->lock, irqflags);
+
+	for_each_set_bit(idx, pmu->ovf_pending, RISCV_IOMMU_HPM_COUNTER_NUM) {
+		struct perf_event *event = pmu->events[idx];
+		unsigned int event_cpu = pmu->event_cpu[idx];
+		struct hw_perf_event *hwc;
+
+		/*
+		 * pmu->events[idx] only means the counter is allocated, not
+		 * that it is counting. A counter which has not been started has
+		 * no valid prev_count to compute a delta against, and one which
+		 * has been stopped must not be reprogrammed here; ->start()
+		 * reprograms it anyway.
+		 */
+		if (!event || (event->hw.state & PERF_HES_STOPPED)) {
+			clear_bit(idx, pmu->ovf_pending);
+			continue;
+		}
+
+		/*
+		 * Leave the bit set and hand it over to the CPU the event is on.
+		 *
+		 * Each CPU has its own work, which is never queued anywhere
+		 * else. A single work queued from its own callback onto another
+		 * CPU could run on both at once, and the first one to finish
+		 * would clear IRQ_WORK_BUSY under the other, making
+		 * irq_work_sync() return early.
+		 */
+		if (event_cpu != this_cpu) {
+			if (cpu_online(event_cpu))
+				irq_work_queue_on(&per_cpu_ptr(pmu->work, event_cpu)->work,
+						  event_cpu);
+			continue;
+		}
+
+		clear_bit(idx, pmu->ovf_pending);
+		hwc = &event->hw;
+
+		/*
+		 * Inhibit the counter around the update and the reprogramming.
+		 * The counters are running again since
+		 * riscv_iommu_pmu_ack_overflow(), and hi_lo_writeq() writes the
+		 * two halves separately: a carry out of the low half in between
+		 * would land in the freshly written high half. It also keeps
+		 * the counts in between from being lost.
+		 *
+		 * PERF_HES_UPTODATE is raised while the counter and prev_count
+		 * are out of step, so that a ->read() from NMI context on this
+		 * CPU skips the update instead of pairing the old prev_count
+		 * with the new period. With the counter inhibited and just
+		 * folded in, event->count is exact in the meantime.
+		 */
+		riscv_iommu_pmu_disable_counter(pmu, idx);
+		riscv_iommu_pmu_update(event);
+		WRITE_ONCE(hwc->state, PERF_HES_STOPPED | PERF_HES_UPTODATE);
+		riscv_iommu_pmu_set_period(event);
+		WRITE_ONCE(hwc->state, 0);
+		riscv_iommu_pmu_enable_counter(pmu, idx);
+	}
+
+	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
+}
+
+static void riscv_iommu_pmu_work_fn(struct irq_work *work)
+{
+	riscv_iommu_pmu_process_pending(container_of(work, struct riscv_iommu_pmu_work,
+						     work)->pmu);
+}
+
+static irqreturn_t riscv_iommu_pmu_irq_handler(int irq, void *dev_id)
+{
+	struct riscv_iommu_pmu *pmu = (struct riscv_iommu_pmu *)dev_id;
+
+	/* Check whether this interrupt is for PMU */
+	if (!(readl_relaxed(pmu->reg + RISCV_IOMMU_REG_IPSR) & RISCV_IOMMU_IPSR_PMIP))
+		return IRQ_NONE;
+
+	riscv_iommu_pmu_ack_overflow(pmu);
+
+	/*
+	 * PCI MSI/MSI-X on IMSIC sets IRQCHIP_MOVE_DEFERRED, so
+	 * irq_set_affinity() reports success while only recording the request,
+	 * and the move is applied later, in interrupt context. Until then this
+	 * can land on a CPU other than the one the events are on, where
+	 * touching prev_count would race with riscv_iommu_pmu_read().
+	 *
+	 * The hardware is already acked above and the counters are running
+	 * again. riscv_iommu_pmu_process_pending() updates the counters whose
+	 * event is on this CPU and hands the rest over to their CPU by
+	 * irq_work, which is delivered by IPI and does not depend on the
+	 * device interrupt in any way.
+	 */
+	riscv_iommu_pmu_process_pending(pmu);
+
+	return IRQ_HANDLED;
+}
+
+static unsigned int riscv_iommu_pmu_get_irq_num(struct riscv_iommu_device *iommu)
+{
+	/* Reuse ICVEC.CIV mask for all interrupt vectors mapping */
+	int vec = (iommu->icvec >> (RISCV_IOMMU_INTR_PM * 4)) & RISCV_IOMMU_ICVEC_CIV;
+
+	return iommu->irqs[vec];
+}
+
+static int riscv_iommu_pmu_request_irq(struct auxiliary_device *auxdev,
+				       struct riscv_iommu_device *iommu,
+				       struct riscv_iommu_pmu *pmu)
+{
+	/*
+	 * Bind the handler to the auxiliary device, which is the same devres
+	 * scope that frees @pmu. Requesting it on the parent iommu device
+	 * would keep the handler registered with a dangling dev_id once @pmu
+	 * is freed, either on a later probe failure or on device removal.
+	 *
+	 * IRQF_SHARED is required because ICVEC maps the performance
+	 * monitoring source onto one of the vectors the iommu driver already
+	 * requested for its queues whenever fewer than RISCV_IOMMU_INTR_COUNT
+	 * vectors are available. Both requesters have to agree on sharing, or
+	 * this one is rejected with -EBUSY. IRQF_ONESHOT does not have to be
+	 * matched by hand: devm_request_irq() adds IRQF_COND_ONESHOT, so this
+	 * handler adopts whatever the first requester picked.
+	 *
+	 * IRQF_NO_THREAD keeps the handler in hard interrupt context to avoid
+	 * force thread of the handler.
+	 */
+	return devm_request_irq(&auxdev->dev, pmu->irq, riscv_iommu_pmu_irq_handler,
+				IRQF_SHARED | IRQF_NOBALANCING | IRQF_NO_THREAD,
+				dev_name(iommu->dev), pmu);
+}
+
+/*
+ * Put the hardware into a known idle state: every implemented counter
+ * inhibited and zeroed, every event selector cleared, and no overflow left
+ * latched in IOHPMCYCLES.OF, IOHPMEVT.OF or ipsr.pmip.
+ *
+ * kexec/kdump boot, ipsr.pmip may already be set.
+ * On an MSI-signalled IOMMU that suppresses the 0->1 edge any future overfow
+ * On a wire-signalled one it fires as soon as the line is requested
+ */
+static void riscv_iommu_pmu_reset_hw(struct riscv_iommu_pmu *pmu)
+{
+	unsigned long irqflags;
+	unsigned int idx;
+
+	raw_spin_lock_irqsave(&pmu->lock, irqflags);
+
+	writel(pmu->inhibit_all, pmu->reg + RISCV_IOMMU_REG_IOCOUNTINH);
+
+	for_each_set_bit(idx, pmu->implemented_counters, RISCV_IOMMU_HPM_COUNTER_NUM) {
+		/* For index 0 this is IOHPMCYCLES, and also clears its OF bit */
+		riscv_iommu_pmu_writeq(0, pmu->reg + RISCV_IOMMU_REG_IOHPMCTR(idx));
+
+		/* Event counter start from idx 1, this also clears IOHPMEVT.OF */
+		if (idx != RISCV_IOMMU_HPM_CYCLE_IDX)
+			riscv_iommu_pmu_writeq(0, pmu->reg + RISCV_IOMMU_REG_IOHPMEVT(idx - 1));
+	}
+
+	bitmap_zero(pmu->ovf_pending, RISCV_IOMMU_HPM_COUNTER_NUM);
+
+	writel(RISCV_IOMMU_IPSR_PMIP, pmu->reg + RISCV_IOMMU_REG_IPSR);
+
+	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
+}
+
+static void riscv_iommu_pmu_quiesce(void *data)
+{
+	riscv_iommu_pmu_reset_hw(data);
+}
+
+static void riscv_iommu_pmu_flush_work(void *data)
+{
+	struct riscv_iommu_pmu *pmu = data;
+	unsigned int cpu;
+
+	for_each_possible_cpu(cpu)
+		irq_work_sync(&per_cpu_ptr(pmu->work, cpu)->work);
+}
+
+static void riscv_iommu_pmu_remove_cpuhp_instance(void *data)
+{
+	struct riscv_iommu_pmu *pmu = data;
+
+	cpuhp_state_remove_instance_nocalls(cpuhp_state, &pmu->node);
+}
+
+static void riscv_iommu_pmu_do_unregister(void *data)
+{
+	struct riscv_iommu_pmu *pmu = data;
+
+	perf_pmu_unregister(&pmu->pmu);
+}
+
+static int riscv_iommu_pmu_probe(struct auxiliary_device *auxdev,
+				 const struct auxiliary_device_id *id)
+{
+	struct riscv_iommu_device *iommu_dev = dev_get_platdata(&auxdev->dev);
+	struct riscv_iommu_pmu *iommu_pmu;
+	void __iomem *addr;
+	unsigned int idx, cpu;
+	char *name;
+	u32 inhibit;
+	int ret;
+
+	iommu_pmu = devm_kzalloc(&auxdev->dev, sizeof(*iommu_pmu), GFP_KERNEL);
+	if (!iommu_pmu)
+		return -ENOMEM;
+
+	iommu_pmu->reg = iommu_dev->reg;
+	iommu_pmu->on_cpu = -1;
+	raw_spin_lock_init(&iommu_pmu->lock);
+
+	/*
+	 * Which counters exist and how wide each one is are both
+	 * hardware-implemented, detected by writing 1s and reading back which
+	 * bits stuck.
+	 *
+	 * Section 6.22 defines each IOHPMCTR as an independent 64-bit WARL
+	 * register, so neither the set of implemented counters nor their widths
+	 * can be assumed uniform. Keep an implemented-counter bitmap and a
+	 * per-counter mask rather than a count and one shared width.
+	 *
+	 * The per-counter masks are still assumed to be a contiguous run of
+	 * bits starting at bit 0, which is what riscv_iommu_pmu_update() relies
+	 * on when it masks the difference of two samples to handle wraparound.
+	 *
+	 * The specification requires a minimum of one programmable event
+	 * counter besides the cycles counter when capabilities.HPM is 1, which
+	 * is the condition under which this device is created. So a compliant
+	 * implementation always provides at least two counters, and both
+	 * IOHPMCYCLES and the first IOHPMCTR are always present. A readback
+	 * which says otherwise is non-compliant hardware and is rejected rather
+	 * than worked around.
+	 */
+	addr = iommu_pmu->reg + RISCV_IOMMU_REG_IOCOUNTINH;
+	writel(RISCV_IOMMU_IOCOUNTINH_HPM, addr);
+	inhibit = readl(addr);
+	bitmap_from_arr32(iommu_pmu->implemented_counters, &inhibit,
+			  RISCV_IOMMU_HPM_COUNTER_NUM);
+
+	/* IOHPMCYCLES must not be probed below unless it can be inhibited */
+	if (!(inhibit & RISCV_IOMMU_IOCOUNTINH_CY)) {
+		dev_err(&auxdev->dev, "cycles counter is not implemented\n");
+		return -ENODEV;
+	}
+
+	/* Bit 63 of IOHPMCYCLES is the OF bit, not part of the counter */
+	addr = iommu_pmu->reg + RISCV_IOMMU_REG_IOHPMCYCLES;
+	riscv_iommu_pmu_writeq(RISCV_IOMMU_IOHPMCYCLES_COUNTER, addr);
+	iommu_pmu->cntr_mask[RISCV_IOMMU_HPM_CYCLE_IDX] =
+		riscv_iommu_pmu_readq(addr) & RISCV_IOMMU_IOHPMCYCLES_COUNTER;
+	if (!iommu_pmu->cntr_mask[RISCV_IOMMU_HPM_CYCLE_IDX]) {
+		dev_err(&auxdev->dev, "cycles counter is not implemented\n");
+		return -ENODEV;
+	}
+
+	/* Detect the width of each implemented event counter individually */
+	idx = RISCV_IOMMU_HPM_CYCLE_IDX + 1;
+	for_each_set_bit_from(idx, iommu_pmu->implemented_counters,
+			      RISCV_IOMMU_HPM_COUNTER_NUM) {
+		addr = iommu_pmu->reg + RISCV_IOMMU_REG_IOHPMCTR(idx);
+		riscv_iommu_pmu_writeq(RISCV_IOMMU_IOHPMCTR_COUNTER, addr);
+		iommu_pmu->cntr_mask[idx] = riscv_iommu_pmu_readq(addr);
+
+		/* A counter with no writable bits is not really there */
+		if (!iommu_pmu->cntr_mask[idx])
+			clear_bit(idx, iommu_pmu->implemented_counters);
+	}
+
+	iommu_pmu->num_counters = bitmap_weight(iommu_pmu->implemented_counters,
+						RISCV_IOMMU_HPM_COUNTER_NUM);
+	if (iommu_pmu->num_counters < 2) {
+		dev_err(&auxdev->dev, "hardware reports %u counter(s)\n",
+			iommu_pmu->num_counters);
+		return -ENODEV;
+	}
+
+	bitmap_to_arr32(&iommu_pmu->inhibit_all, iommu_pmu->implemented_counters,
+			RISCV_IOMMU_HPM_COUNTER_NUM);
+
+	/* Clear whatever a previous kernel left behind */
+	riscv_iommu_pmu_reset_hw(iommu_pmu);
+
+	iommu_pmu->pmu = (struct pmu) {
+		.module		= THIS_MODULE,
+		.parent		= &auxdev->dev,
+		.task_ctx_nr	= perf_invalid_context,
+		.event_init	= riscv_iommu_pmu_event_init,
+		.add		= riscv_iommu_pmu_add,
+		.del		= riscv_iommu_pmu_del,
+		.start		= riscv_iommu_pmu_start,
+		.stop		= riscv_iommu_pmu_stop,
+		.read		= riscv_iommu_pmu_read,
+		.attr_groups	= riscv_iommu_pmu_attr_grps,
+		.capabilities	= PERF_PMU_CAP_NO_EXCLUDE,
+	};
+
+	auxiliary_set_drvdata(auxdev, iommu_pmu);
+
+	name = devm_kasprintf(&auxdev->dev, GFP_KERNEL,
+			      "riscv_iommu_pmu_%u", auxdev->id);
+	if (!name) {
+		dev_err(&auxdev->dev, "Failed to create name riscv_iommu_pmu_%u\n",
+			auxdev->id);
+		return -ENOMEM;
+	}
+
+	iommu_pmu->numa_node = dev_to_node(iommu_dev->dev);
+	iommu_pmu->irq = riscv_iommu_pmu_get_irq_num(iommu_dev);
+
+	iommu_pmu->work = devm_alloc_percpu(&auxdev->dev, struct riscv_iommu_pmu_work);
+	if (!iommu_pmu->work)
+		return -ENOMEM;
+
+	for_each_possible_cpu(cpu) {
+		struct riscv_iommu_pmu_work *work = per_cpu_ptr(iommu_pmu->work, cpu);
+
+		work->work = IRQ_WORK_INIT_HARD(riscv_iommu_pmu_work_fn);
+		work->pmu = iommu_pmu;
+	}
+
+	/*
+	 * Registered before the interrupt so that devres, which releases in
+	 * reverse order, frees the interrupt first and only then waits for an
+	 * in-flight work item.
+	 */
+	ret = devm_add_action_or_reset(&auxdev->dev, riscv_iommu_pmu_flush_work,
+				       iommu_pmu);
+	if (ret)
+		return ret;
+
+	ret = riscv_iommu_pmu_request_irq(auxdev, iommu_dev, iommu_pmu);
+	if (ret) {
+		dev_err(&auxdev->dev, "Failed to request irq %s: %d\n", name, ret);
+		return ret;
+	}
+
+	/*
+	 * Registered after the interrupt so that devres runs it before freeing
+	 * the interrupt, and after do_unregister below, so that it runs once
+	 * every event is gone: any overflow latched in the meantime is then
+	 * still claimed by this handler rather than left asserting a shared
+	 * line nobody acks.
+	 */
+	ret = devm_add_action_or_reset(&auxdev->dev, riscv_iommu_pmu_quiesce,
+				       iommu_pmu);
+	if (ret)
+		return ret;
+
+	ret = cpuhp_state_add_instance(cpuhp_state, &iommu_pmu->node);
+	if (ret) {
+		dev_err(&auxdev->dev, "Failed to register hotplug %s: %d\n", name, ret);
+		return ret;
+	}
+
+	ret = perf_pmu_register(&iommu_pmu->pmu, name, -1);
+	if (ret) {
+		dev_err(&auxdev->dev, "Failed to register %s: %d\n", name, ret);
+		cpuhp_state_remove_instance_nocalls(cpuhp_state, &iommu_pmu->node);
+		return ret;
+	}
+
+	/*
+	 * Plain devm_add_action(), not _or_reset(): on failure the action must
+	 * not run before the cpuhp instance is gone. _or_reset() would call
+	 * perf_pmu_unregister() immediately, freeing the per-CPU contexts while
+	 * the instance is still on the global cpuhp list, so a concurrent CPU
+	 * offline could reach perf_pmu_migrate_context() through
+	 * riscv_iommu_pmu_offline_cpu() and walk freed memory. Unwind here
+	 * instead, in the same order as the unbind path below.
+	 */
+	ret = devm_add_action(&auxdev->dev, riscv_iommu_pmu_do_unregister,
+			      iommu_pmu);
+	if (ret) {
+		cpuhp_state_remove_instance_nocalls(cpuhp_state, &iommu_pmu->node);
+		perf_pmu_unregister(&iommu_pmu->pmu);
+		return ret;
+	}
+
+	/*
+	 * Registered after do_unregister so it runs first (LIFO) on unbind:
+	 * the cpuhp instance must be gone before perf_pmu_unregister() runs.
+	 */
+	ret = devm_add_action_or_reset(&auxdev->dev,
+				       riscv_iommu_pmu_remove_cpuhp_instance,
+				       iommu_pmu);
+	if (ret)
+		return ret;
+
+	/*
+	 * The PMU name only carries the aux dev id, not the iommu dev name, so
+	 * find the iommu dev name here to map this PMU back to its iommu dev.
+	 */
+	dev_info(&auxdev->dev, "%s: Registered with %u counters (iommu %s)\n",
+		 name, iommu_pmu->num_counters, dev_name(iommu_dev->dev));
+
+	return 0;
+}
+
+/*
+ * Runs before the shutdown of the parent iommu device. perf core has removed
+ * every event from its reboot notifier by now, so nothing starts a counter
+ * again. Taking the lock keeps an interrupt handler which is still running from
+ * restoring an older inhibit state afterwards.
+ *
+ * The counters are deliberately not zeroed, unlike in riscv_iommu_pmu_reset_hw():
+ * that would be mistaken for a wraparound if an event was still read.
+ */
+static void riscv_iommu_pmu_shutdown(struct auxiliary_device *auxdev)
+{
+	struct riscv_iommu_pmu *pmu = auxiliary_get_drvdata(auxdev);
+	unsigned long irqflags;
+
+	raw_spin_lock_irqsave(&pmu->lock, irqflags);
+	writel(pmu->inhibit_all, pmu->reg + RISCV_IOMMU_REG_IOCOUNTINH);
+	writel(RISCV_IOMMU_IPSR_PMIP, pmu->reg + RISCV_IOMMU_REG_IPSR);
+	raw_spin_unlock_irqrestore(&pmu->lock, irqflags);
+}
+
+static const struct auxiliary_device_id riscv_iommu_pmu_id_table[] = {
+	{ .name = "riscv-iommu.pmu" },
+	{}
+};
+MODULE_DEVICE_TABLE(auxiliary, riscv_iommu_pmu_id_table);
+
+static struct auxiliary_driver iommu_pmu_driver = {
+	.driver = {
+		.suppress_bind_attrs = true,
+	},
+	.probe		= riscv_iommu_pmu_probe,
+	.shutdown	= riscv_iommu_pmu_shutdown,
+	.id_table	= riscv_iommu_pmu_id_table,
+};
+
+static int __init riscv_iommu_pmu_init(void)
+{
+	int ret;
+
+	cpuhp_state = cpuhp_setup_state_multi(CPUHP_AP_ONLINE_DYN,
+					      "perf/riscv/iommu:online",
+					      riscv_iommu_pmu_online_cpu,
+					      riscv_iommu_pmu_offline_cpu);
+	if (cpuhp_state < 0)
+		return cpuhp_state;
+
+	ret = auxiliary_driver_register(&iommu_pmu_driver);
+	if (ret)
+		cpuhp_remove_multi_state(cpuhp_state);
+
+	return ret;
+}
+module_init(riscv_iommu_pmu_init);
+
+MODULE_DESCRIPTION("RISC-V IOMMU PMU");
+MODULE_LICENSE("GPL");
-- 
2.43.7

