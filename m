Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698230;
	b=FcpAa+RckmfpPRTnAQ3+bQVfBttgek66Q9IsoVaPNuUridBeCFgnltDs4CfQHZ9E13TH
	 YtFRCzDUJFfmxpguE8GOKi4uNfnNv1ICexPUfcJxMymBFKPx0V8FR4eVG2ANVqG1Cr3AJ
	 V8mW+dmEAb5U0NdkDPMhhVrmxjd6cVMak0HB43S/yWSB+N88ZVOPBk1DoSL/RgUgX2Mcc
	 fL2xqRj2h9nad9Y7nMQuYnHD30wm802YqCH77yRn/9lWqH2GsDTjruRGZGKyj+Cwn0vnl
	 4NUTAkI075TQop6PW8/i+eBlMv7J8g9vHmm72WsS+fzuOD0Nwx7DTetddCAFPHoSDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
	b=qR9KuukDzTUnK9yPvWKS0ghdib0lOJK31rUE9/wQUEW8Iv6vFAKDR2qOKAgTZOVzD0z5
	 hpR6QrtymGR4Cm8v39B9BSMumrlxGW5UJlLFWqX0dxIo6jCN9EvYSGM8oyOwWL420lHvZ
	 Kg9ibWKeU4n9MC3o+R+Ein1jfwhi6RawGjrEjJj3h2iFH1aFqKyezgJd98M9bWLwbwZ0s
	 yGVmFp5gTAQYcUPcii/SEcEF49xnaT87TPIrdyhN1bVagjVTDxsMoOqP9gVBJTD3rDIdr
	 gdtemfqKDKxcwrFbvWTdb7JOFK304NhP9D5FHySGpBKtw4B5wN5xh7fvqIT4awyAlGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSjcGVXi;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84F7606A6A6
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 02:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C84F7606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSjcGVXi
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so77029a91.0
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 18:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698229; x=1797303029; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
        b=pSjcGVXioJ3YiLBR4JtPUG6wMJNqKZ9jXxZIKoWOFXMXLlKsGMM3Q2beQn2GiNZbJg
         WSdKXgNI4722sdUIXo7XbeYiVeZ8GqDWNEQiUSF50nipTySTn0BcDCRbPgl7xx1J7sQ+
         GyZYhsy4Yz51rEqHl5y6m7dCGKTG7egunE1qNPX5bXcfh0BWbDVKaOTS9m6iYYFwv/It
         LXZjsuDrltimZa5oKF71YALnoJtBDreeMKIhjk1QKV2cueLKy2d9pQgaKCSx9BCJhQK+
         vOsWsBu+qnETsQQlTTBBaZnF/aExqk5vkMqHMzuANf/IDyhUqbDAgbiedFPDbRA06Iyb
         chZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698229; x=1797303029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m/W+fMcP6T4xFC8T1bwtRqfnvX7rUXHgJjVzS6qC9SE=;
        b=GYzTkzIowyy7RncjKK8En5SZgZr8qojjSBqNQBWVVWfqpJzc/ynRSXbmTrNnazZA1P
         +SEbhWr320l7MnQ+hFGpaGIdddhoTVrkiyt/+qROP6+Fd3R4StUndWg3nSIHHuLmeyAZ
         6F2KKoc4Fn+lOc2m0zWJqqBCABAsGu01liZFKgLbfEo4ciBwxdd6hZ1ujn6HNNVOJOc2
         1Yyto77e2Tq9cTXzDteVLST7vRTywPFBPaFe21m9Ky5/r0Hks3629xnJ9BvU63zyeVMp
         PWnwshVVD7O3Mhivhr5mmmB1dkes1SNUa8kkbYYuLpWKoVTpPohRpb9tkW0hrBRRKJn4
         Aj9A==
X-Forwarded-Encrypted: i=1; AL+hErGccZG+wvkLpbBBMhR8qz2Wzf00ZF9Zs98H5dcVQNI1OKg7Zs6czSM1V1plpfATOYEzi2WehQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGsRG47mltZnVQMg/WabCR1NavHIuxxhCxmRdX3P5h+NU+bX3ii
	yiiopG8C45PI2z4zM0rYcuKHEXr+9PM1Pdb1Uazjk6xPGo32AoqvKMGn
X-Gm-Gg: AZFdTZeH1aK40FoD6+/++DYbRrmpfPQw2eBPceRpJwIVEaSW8ZWxM2vNwhJiXnHtvHQ
	y3YRUqeplWBS0s35YxHOJJA+l0/1X6kBgRzCKBelhbRUyz2nAtCmhBmFUDsmodSVh+MCeEM3XaC
	eS8csPE/CzlUSIHfFn5WQRuW0h/rv0Z1tB9DR0IwY1hU/W/M7jaN6Hla2brpoOISi7i4Zod/RPG
	G9jx9orgSD9+CK4/+xGgkfHCTs0KdzbvCWWD4xn1EA+nHCOwxejtF/25zoGZH851tFFIxT7z+JO
	9mh8/hM3lJuwmjd4d68usSTpTWPi14S1bg3e+urQjUPbEmEA9AA6Glsfd+D0iNc+zGOUc3Qz0wU
	qVG0C9m0ereCbHwEvvw0k5S0awfXsQVyuoU8QtTS3bJ1tOI7KuJhoidAoO0k4ETfjfw3e9BsIBC
	bt4KxDjmNenOH8c8DJzCQyvkDs5Zt+OwirlKtODqbG6YOkfw71Ffrli+B2wmAGt2TsVlT02+9bQ
	4iNz8vEPwHLDZ9ImYKc3LVeTGWsHjI//7Nca6aBVcoq7moj3rozJgVnE9FFVDMLEUFbamD9/HMg
	WE6hDKhLYCFN9NeVCZtN1q+BpzaGrOlEPTUUaC+JHQ==
X-Received: by 2002:a17:90b:57eb:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b5e056759amr10729177a91.7.1796698229283;
        Mon, 07 Dec 2026 18:50:29 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.50.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:50:28 -0800 (PST)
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
Subject: [PATCH v11 3/8] crash_core: serialize crash header preparation against hotplug
Date: Tue,  8 Dec 2026 10:49:27 +0800
Message-ID: <20261208024932.2843062-4-chenwandun1@gmail.com>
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

crash_prepare_headers() counts memory ranges before populating the
allocated crash_mem array. The weak implementation used by ARM64,
RISC-V and LoongArch walks memblock.memory, while x86 performs the
same two-pass operation over system RAM resources. Concurrent memory
hotplug can change range source between the two walks and make the
populate pass overflow cmem->ranges.

Take device_hotplug_lock when preparing crash headers during
kexec_file_load(). The x86/riscv memory hotplug path already takes
device_hotplug_lock, so call __crash_prepare_headers() directly
to avoid recursive locking.

Sashiko reported this issue in [1].

Fixes: 3751e728cef2 ("arm64: kexec_file: add crash dump support")
Fixes: 1bcca8620a91 ("LoongArch: Add crash dump support for kexec_file")
Fixes: 8acea455fafa ("RISC-V: Support for kexec_file on panic")
Fixes: dd5f726076cc ("kexec: support for kexec on panic using new system call")
Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Link: https://sashiko.dev/#/message/20260806101002.1F84E1F000E9@smtp.kernel.org [1]
Acked-by: Baoquan He <baoquan.he@linux.dev>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 arch/riscv/kernel/crash.c  |  2 +-
 arch/x86/kernel/crash.c    |  2 +-
 include/linux/crash_core.h |  2 ++
 kernel/crash_core.c        | 17 +++++++++++++++--
 4 files changed, 19 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/kernel/crash.c b/arch/riscv/kernel/crash.c
index fe5a4b306aae..ac8df2edf2a7 100644
--- a/arch/riscv/kernel/crash.c
+++ b/arch/riscv/kernel/crash.c
@@ -70,7 +70,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	 * Create the new elfcorehdr reflecting the changes to CPU and/or
 	 * memory resources.
 	 */
-	if (crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
+	if (__crash_prepare_headers(true, &elfbuf, &elfsz, NULL)) {
 		pr_err("unable to create new elfcorehdr");
 		goto out;
 	}
diff --git a/arch/x86/kernel/crash.c b/arch/x86/kernel/crash.c
index e6f23933a6df..bef008a0cb22 100644
--- a/arch/x86/kernel/crash.c
+++ b/arch/x86/kernel/crash.c
@@ -465,7 +465,7 @@ void arch_crash_handle_hotplug_event(struct kimage *image, void *arg)
 	 * Create the new elfcorehdr reflecting the changes to CPU and/or
 	 * memory resources.
 	 */
-	if (crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
+	if (__crash_prepare_headers(IS_ENABLED(CONFIG_X86_64), &elfbuf, &elfsz, NULL)) {
 		pr_err("unable to create new elfcorehdr");
 		goto out;
 	}
diff --git a/include/linux/crash_core.h b/include/linux/crash_core.h
index bc087124cd78..28e7a81cf263 100644
--- a/include/linux/crash_core.h
+++ b/include/linux/crash_core.h
@@ -61,6 +61,8 @@ extern int crash_prepare_elf64_headers(struct crash_mem *mem, int need_kernel_ma
 				       void **addr, unsigned long *sz);
 extern int crash_prepare_headers(int need_kernel_map, void **addr,
 				 unsigned long *sz, unsigned long *nr_mem_ranges);
+int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			    unsigned long *nr_mem_ranges);
 extern int crash_exclude_core_ranges(struct crash_mem **cmem);
 
 struct kimage;
diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index faa0f22dbb41..43c0bb0ddc8f 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -15,6 +15,7 @@
 #include <linux/memory.h>
 #include <linux/mm.h>
 #include <linux/cpuhotplug.h>
+#include <linux/device.h>
 #include <linux/memblock.h>
 #include <linux/kmemleak.h>
 #include <linux/crash_core.h>
@@ -344,8 +345,8 @@ int crash_exclude_core_ranges(struct crash_mem **cmem)
 	return 0;
 }
 
-int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
-			  unsigned long *nr_mem_ranges)
+int __crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			    unsigned long *nr_mem_ranges)
 {
 	unsigned int max_nr_ranges;
 	struct crash_mem *cmem;
@@ -382,6 +383,18 @@ int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
 	return ret;
 }
 
+int crash_prepare_headers(int need_kernel_map, void **addr, unsigned long *sz,
+			  unsigned long *nr_mem_ranges)
+{
+	int ret;
+
+	lock_device_hotplug();
+	ret = __crash_prepare_headers(need_kernel_map, addr, sz, nr_mem_ranges);
+	unlock_device_hotplug();
+
+	return ret;
+}
+
 /**
  * crash_exclude_mem_range - exclude a mem range for existing ranges
  * @mem: mem->range contains an array of ranges sorted in ascending order
-- 
2.43.0

