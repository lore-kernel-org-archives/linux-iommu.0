Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698218;
	b=xQG/ZPx3l25a/6++Vjf1Yxq9PDOheMUTn2mD3ryIB9yGRRrLohSQgW3bZs99M7wF5HHS
	 sFSkAfC5Lt/ajoM18uw2FPkuSaBV4klmQ+9oTAvfkJqgO7ckEtPGZgVBPMT+liH1XQR+L
	 MIyk7SnmLAS3qx66HGtL++MXUhtHSoMu74gjkDtQ3P/SfbzEXRvYrQy37bgm3E7pGpMbi
	 YSkM2JbAUWlrwr5PY/BX+/v2w8E7z7rm0AlmjWe1YBzOXOZ7XRsppjxTwX8pohrHHj3XV
	 smrvBMoxpECWM/OgcAoO9Xh0SOiJOofVGs6OaqjkgAooTKgFWk7gyjat5NfinS0k/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
	b=h3CHov3yWOWaQvRQtfwJN6bWDXHrrxrZJ1tGQ6675N/wulLHo6cQPIQFAKURwll+rWBT
	 rw7yNiA+cD20FLzj1+p3lm1miy1pX68wVRV+QPsJGSxHpYBe3DbiCfhWMOVe7AUBWvHur
	 qSYgF14SBZVr4tuk6ip6wnRz6kUb0anw8x+O0EioRetqbBOEtLKJogOsqdenTFON+WBsq
	 xH2z2n9R+ABRFGxVM+SYRJabuEs4OQ+3XBI2G40NrLUBKAnUR4H9hP0Zg7hRaR8jGd4GI
	 AhmFwjNKlaql5C/Z4I/0tD3HtEe6yDhIYZNKly5hUJ3JSNs9sm76xvk4cGBTdjQixrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBWZaaVT;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4A2606A6A7
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 02:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4A2606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JBWZaaVT
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso1910254a91.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 18:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698216; x=1797303016; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
        b=JBWZaaVTcdMvp6JzdzhyytblaNbZim+K5RYRUp1TkRkLGroUY8uxzpH7rNWyCRxpc1
         E2PiC2BhJwU0PwHNXeFeqhStBYlTOielxDiFj05wyBv6zkyxYlDQ8Or5/Z+5u53Kbj6l
         7Nbn08sb4N1mwUUyW9YdSLjwut3MTtU2aDL2Bz5Yxc2rUWcaNydKMElTDL2LFA2/xkNK
         Q7LT8wKMrars0PgzyJGOXfXQHWXbFEEBiDVcwgHt1xT6vW1ofJoERBRJom2Ld5XmIvQY
         My9xiQtjsiaKYmAdgrNIfICxIOTJqlsER3ASBzeD+c+cG3s1PfFtb+a9khVmrkz5foem
         A4DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698216; x=1797303016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rsgagqZ48Fp56btvuhIXw4Jxwlw6ssXYkTMNzBv7coA=;
        b=zo5fHRvHDnXqZPMo3e7a3kQLPDcSdJci8wq89WcLZtCbhB3RYIrVgvGaXfNM4c8m1G
         vdXN/8ma2vH/sGkuo8XD2BRwQe3CVn5FcqqOvZBP9p/ngJTPZksa7C4u2c0jfz/V4VhV
         Ij606NU6tq1XYtLmoS6fvta5j6fAcG050dlKkxQSoMIm6rn8r21ACZzWxIHgwt41L99f
         UAVjFkXrVba1iqsf2fyAFTmg3j64UE/yrlVOfmAQXjDpBPcnYvM1gBP3RxNq//GWDmIs
         lkFnxAC3h5rTT64znxsN08O1RYYxRpHc1h1OCJc1a1a0+skNIEiFyodOAnwwiuW/2apI
         1VWg==
X-Forwarded-Encrypted: i=1; AL+hErExRzahwV40mKI+NZNrYV3qzmng60m9z5SPGDGy45Brkc3KeqBb6IgWq5iMhdCUj8FAN3PiYg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFENNJEwwhQ//SINe98emuwkH5MnAzkeoBzjl0RkbyKKPVtP2gD
	DWn9DXmjBeOVSGbSirPrW22Eee7/v79WyAB5TR8wav1eLHkI2KcLbBj5
X-Gm-Gg: AZFdTZf8I5GlkpDRuyQrjSbEm1J/RsLxyv7dcREgLzYqfUgfI7dkGAXeNUvvHaA/MwG
	Y961ddvf9oRYqaFCvNh3Uz6UtkRRp9duK0Z8moeE01ejh2mcNRqOA1AAypfQzNTRhcHdhraNMVM
	PSiOqiaoNbVp3XDvjQMhcwiBw+YX0RCijUpxr17DwbO+Qr5QqatI6+pEgHqc/li7h6qVcyzDZxc
	ec6HQErrsL1xxn2znJKiU7pd/lrIj7btVnSIYIB2ZxS+OU2Vj0pZasP/dN4ddxmUdG8Af3OS5j7
	Qu4VvX8Ppkkqb6FwZKtAo7YgQyfezcnbQy0DEhfabWDUwabnggybD7Pnt2DWirfor9t0IhND3W0
	3b6qVRVAAh2sPszW0duE4cxjEnoT+OTp2a9HlX0dywJd1iB18bnsPoPH754+rVEW3CbdpSPBLfl
	xHC6j+0OYurV0UvIOgEeoNUUS+HdtP4ccbCIQiJKx5SzZYlkhYyltldNsMXgqo4aO+Cizh2XXjF
	K3KBBMpoiKTiXPH+Wn+Qvs44w+tFdDwIX1tweB0eOGV1XAK3ll+FzF0a4SvcT55XnTCzK1WEMgM
	DcwRQlPoqqnPaMs6sTvv/v7g2LbyrgE7rxyghhH09kU=
X-Received: by 2002:a17:90b:1a84:b0:3aa:6b5d:a00a with SMTP id 98e67ed59e1d1-3b5e069989bmr12086305a91.53.1796698216372;
        Mon, 07 Dec 2026 18:50:16 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:15 -0800 (PST)
From: Wandun Chen <chenwandun1@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	robh@kernel.org,
	baoquan.he@linux.dev,
	rppt@kernel.org,
	m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	mark.rutland@arm.com,
	chenhuacai@kernel.org,
	kernel@xen0n.name,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	saravanak@kernel.org,
	akpm@linux-foundation.org,
	pasha.tatashin@soleen.com,
	pratyush@kernel.org,
	ruirui.yang@linux.dev,
	robin.murphy@arm.com,
	ruanjinjie@huawei.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	devicetree@vger.kernel.org,
	kexec@lists.infradead.org,
	linux-mm@kvack.org,
	iommu@lists.linux.dev
Subject: [PATCH v11 2/8] crash_core: fold duplicated memblock arch hooks into the weak default
Date: Tue,  8 Dec 2026 10:49:26 +0800
Message-ID: <20261208024932.2843062-3-chenwandun1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208024932.2843062-1-chenwandun1@gmail.com>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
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

From: Wandun Chen <chenwandun@lixiang.com>

arm64, loongarch and riscv open-code the same memblock walk in
arch_get_system_nr_ranges() and arch_crash_populate_cmem(). Move it into
the __weak defaults in kernel/crash_core.c and delete the arch copies.

x86 is not affected as it overrides both hooks with its own
resource-tree based implementation. nr_ranges is unchanged on loongarch
too: its copy started from 2 without crashk_cma_cnt, and crashk_cma_cnt
is always 0 there since loongarch has no crashkernel CMA reservation.

No functional change.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/arm64/kernel/machine_kexec_file.c     | 29 ----------------------
 arch/loongarch/kernel/machine_kexec_file.c | 27 --------------------
 arch/riscv/kernel/machine_kexec_file.c     | 26 -------------------
 kernel/crash_core.c                        | 27 ++++++++++++++++++++
 4 files changed, 27 insertions(+), 82 deletions(-)

diff --git a/arch/arm64/kernel/machine_kexec_file.c b/arch/arm64/kernel/machine_kexec_file.c
index 14f453dd0946..18695f01043c 100644
--- a/arch/arm64/kernel/machine_kexec_file.c
+++ b/arch/arm64/kernel/machine_kexec_file.c
@@ -14,7 +14,6 @@
 #include <linux/kernel.h>
 #include <linux/kexec.h>
 #include <linux/libfdt.h>
-#include <linux/memblock.h>
 #include <linux/of.h>
 #include <linux/of_fdt.h>
 #include <linux/slab.h>
@@ -39,34 +38,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 	return kexec_image_post_load_cleanup_default(image);
 }
 
-#ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* for exclusion of crashkernel region */
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-#endif
-
 /*
  * Tries to add the initrd and DTB to the image. If it is not possible to find
  * valid locations, this function will undo changes to the image and return non
diff --git a/arch/loongarch/kernel/machine_kexec_file.c b/arch/loongarch/kernel/machine_kexec_file.c
index 0fe60907b97f..bef459287683 100644
--- a/arch/loongarch/kernel/machine_kexec_file.c
+++ b/arch/loongarch/kernel/machine_kexec_file.c
@@ -13,7 +13,6 @@
 #include <linux/ioport.h>
 #include <linux/kernel.h>
 #include <linux/kexec.h>
-#include <linux/memblock.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/types.h>
@@ -56,32 +55,6 @@ static void cmdline_add_initrd(struct kimage *image, unsigned long *cmdline_tmpl
 }
 
 #ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	int nr_ranges = 2; /* for exclusion of crashkernel region */
-	phys_addr_t start, end;
-	uint64_t i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	uint64_t i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-
 /*
  * Add the "mem=size@start" command line parameter to command line, indicating the
  * memory region the new kernel can use to boot into.
diff --git a/arch/riscv/kernel/machine_kexec_file.c b/arch/riscv/kernel/machine_kexec_file.c
index dad7f02365d3..fdc6695e8588 100644
--- a/arch/riscv/kernel/machine_kexec_file.c
+++ b/arch/riscv/kernel/machine_kexec_file.c
@@ -37,32 +37,6 @@ int arch_kimage_file_post_load_cleanup(struct kimage *image)
 }
 
 #ifdef CONFIG_CRASH_DUMP
-unsigned int arch_get_system_nr_ranges(void)
-{
-	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* For exclusion of crashkernel region */
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end)
-		nr_ranges++;
-
-	return nr_ranges;
-}
-
-int arch_crash_populate_cmem(struct crash_mem *cmem)
-{
-	phys_addr_t start, end;
-	u64 i;
-
-	for_each_mem_range(i, &start, &end) {
-		cmem->ranges[cmem->nr_ranges].start = start;
-		cmem->ranges[cmem->nr_ranges].end = end - 1;
-		cmem->nr_ranges++;
-	}
-
-	return 0;
-}
-
 static char *setup_kdump_cmdline(struct kimage *image, char *cmdline,
 				 unsigned long cmdline_len)
 {
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index d0bd2d0cf899..faa0f22dbb41 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -281,8 +281,35 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 	return cmem;
 }
 
+#ifdef CONFIG_ARCH_KEEP_MEMBLOCK
+unsigned int __weak arch_get_system_nr_ranges(void)
+{
+	unsigned int nr_ranges = 2 + crashk_cma_cnt; /* crashk_res + crashk_low_res, +CMA splits */
+	phys_addr_t start, end;
+	u64 i;
+
+	for_each_mem_range(i, &start, &end)
+		nr_ranges++;
+	return nr_ranges;
+}
+
+int __weak arch_crash_populate_cmem(struct crash_mem *cmem)
+{
+	phys_addr_t start, end;
+	u64 i;
+
+	for_each_mem_range(i, &start, &end) {
+		cmem->ranges[cmem->nr_ranges].start = start;
+		cmem->ranges[cmem->nr_ranges].end = end - 1;
+		cmem->nr_ranges++;
+	}
+	return 0;
+}
+#else
 unsigned int __weak arch_get_system_nr_ranges(void) { return 0; }
 int __weak arch_crash_populate_cmem(struct crash_mem *cmem) { return -1; }
+#endif
+
 int __weak arch_crash_exclude_ranges(struct crash_mem *cmem) { return 0; }
 
 int __weak arch_crash_exclude_mem_range(struct crash_mem **mem,
-- 
2.43.0

