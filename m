Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698295;
	b=SJywizcERIxb7wibONJKvjj4XQ2ueNs2NKQRSRWIn4eMdXAoPDMGy4iqpaAKl9DFmxrn
	 HeIBlNvpqUY+dSu93GNULFJTjfQGvux89g4YYL8QDoOP52HM/zKMXOJnu+jFfGqBFebae
	 PuPTP9JZEp0RhaPZH7zW1q4R3NoAwZ55ZlfoEuYcjXSL+XAjsVdLAu7xnB7ODIg4f9MoV
	 eGcdVL6Ypum5RNHcHv5VUP6Q9loRG7K3y3OVBB1at1mzOLPJ77ZnMzLvqURCz7jUWUE59
	 fV1k18eNNYZHSTnOvQCbTmnscQnT3aaeAHtSOB5ZDEY9SdFOj5EQc4av0NsZQRy4z/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
	b=VtizzdJIzXE5rU6iMO/dn6wRdaOH31EVqV3y5zZDoSYp/LEtoQsp6xCmpe/raHEYQ4A0
	 Jl04LaYDDDG66JNXFnaVJib/m8NVQvVxMOyttIp49zZpU0bsiJWW3o4289Cwl2JDhOlcr
	 Ze4veNqs8aFfGgg+T4uoIAYDIsMsh5+Sz4CbGYGY6c7wNtnuU8DN/L06Np3r/l9wjwyMd
	 PeR5Pw5Wb2Y5t2WPeheiChE5xgT5AEtPLS1XSchan5sOr7wxqZTmbLkRRpeyXG5lgTGlu
	 mDVOaOZ3CxA6wbyeixlQu9EDWaVWOdC7PeUbNV+ybyEBJrxaZPE9Efyecxi1KobqCMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0biOYz0r;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA6D606A330
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 02:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA6D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0biOYz0r
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so944327a91.0
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 18:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698294; x=1797303094; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=0biOYz0rNo5Z6iagObSKuJi1tbv7GtUf5PX0ac0HZfVjyahYZQFofNft4ICh4+RxTF
         KmONgVidZQJtxSrfgB6Erj0v3fUuuGrBDXsYoifB34kdnFu31Kv83e675+G06Bf5HtJW
         GEc7i3cOkmj2fHOYU7yqk7Mxd5DdFddenIqV/XlfM+yg+svGo4vlSWrqW73MMvjTkZmh
         Ep3e02taRwiTiS9CleZMLAELIdtJ7yb8Oj3Y1b1xpdAOwhfo4m2+0r0lzXqnBUNqtDoD
         KTb7nIIpxKX5qg9W/R7jYCU9sg9WgGo9LRucS71LJNyOy95RxlJIYpTfVnjj+5d6aqcu
         Ywww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698294; x=1797303094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=53F2uF5A3JUr1k9FdAInmIWxxLKUF++C+JgmrCes5GI=;
        b=uFSGYyUWcwR1vc0lupBO5gpLs0E+p/TaqCumriDqKaWezjKjO7yNLENNTp4kAM9f/+
         Vb9NnIc9sLn6nJtmFQTFU1a+B8U1vo2nDJR2cVRd78Fdvy2seTtZ81OaR5fhjJ7Chj8E
         T3U2BwWc3zMuTtdf4BUNEBdIIz3nMZh92SAE3P7ZNw6GS0DHMY0hSMoQUhHoc0cfVtQg
         Sx3iKVJabZfax3ZVm2ATeEWyPj5Ft1mIdmYo4pexJWhJSyd4kTKWlMn8AUnMqKj5JbZ8
         d6XIxD8/cQSdM0BjZQSBd4+12xTxxpL6N5LwG+zqpsHBN6xiwBYG7+bLtNzxPrLlCBY5
         Ml0w==
X-Forwarded-Encrypted: i=1; AL+hErH0cQkQGUuMX4BKLYBEuSmY9jutbi59ZbZu8bpSOhy7Pfe+CPtUp7Pjn8Bqt0Gsi4plkZnoqw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHVng93TDbxKpBSDlB0qllfoV5IbQPrNRLE9GvHJLcwYzyddobF
	ha6X1YajVOGMcwr0EToL7rUr6wImnHsI6bta4xz9q/ZS0TJqQqXsGHye
X-Gm-Gg: AZFdTZfPtX0dZmFamKY3DPnw+EWSAFvt0/D3QNcW7p8Kr9GQ+yysZeCZXNL10EwEfuP
	hYWC1CNJHLxVawCvuAhnh8YgfH0QKV1JfXW1/BnaNIzLVqVvxSdSFbogesWwpXNHEV1czQjtOhl
	AGD+toEgVPp22JiRUjQeP9bsugNYyj9UtYSQmowYViGzv9dqGxvOM+2cAmv6dms2cm+71hO24MG
	N0/QrTCWBuZxkg2etM0j0f0BWoAzIEhUAA0f8cDLJ+Fkk+hmk/ZbFL3ShMKEFQrgNSA/9m1bGVW
	7SPCbQ2Zg4dxB1bEtlBFLkDxRfLsmIaJYLKcKbjr3zEltrLJlmnU2t3KU0HLP+f77afTz+LtgiR
	FjQDZAY7sRXkTFUQc5z84247lRw74l0tTmPFa3WYUysauRqgLkArNQZa8icnls5JJ5cMSfkq4S7
	LsbNaBOnc8htFbm8VHwtvyTeFynrGSgtIT8aKLZnVZNRvI7I1WHpLdQjtnjirRTY5uMqJ81q14d
	FHK0omQqV9axED8H8a/MjebVPE8jRD+RTFqKkXXTz50rUOcwYkX74LUyorVDsjPh11mxj3pEm/f
	dk9UiCeUIUXPVV3cmNtcvUYj1JRLfQPA989HHa6xew==
X-Received: by 2002:a17:90b:53ce:b0:3ad:eb15:aed9 with SMTP id 98e67ed59e1d1-3b5e0536f8bmr11213344a91.9.1796698294473;
        Mon, 07 Dec 2026 18:51:34 -0800 (PST)
Received: from intel.company.local ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f5d9b82sm648721a91.1.2026.12.07.18.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:51:33 -0800 (PST)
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
Subject: [PATCH v11 8/8] crash_core: skip MEMBLOCK_NODUMP regions when building vmcore ELF header
Date: Tue,  8 Dec 2026 10:49:32 +0800
Message-ID: <20261208024932.2843062-9-chenwandun1@gmail.com>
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

Reserve regions (for GPU, DSP, ...) carry no data useful for crash
analysis. Exclude MEMBLOCK_NODUMP regions from the vmcore ELF header to
reduce vmcore size and capture time. crash_should_skip_region() now also
returns true for MEMBLOCK_NODUMP.

Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
Tested-by: Meijing Zhao <zhaomeijing@lixiang.com>
Acked-by: Baoquan He <baoquan.he@linux.dev>
---
 kernel/crash_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/crash_core.c b/kernel/crash_core.c
index 394a0bbcd01e..edb3947fc313 100644
--- a/kernel/crash_core.c
+++ b/kernel/crash_core.c
@@ -283,10 +283,10 @@ static struct crash_mem *alloc_cmem(unsigned int nr_ranges)
 }
 
 #ifdef CONFIG_ARCH_KEEP_MEMBLOCK
-/* Exclude NOMAP regions from the vmcore. */
+/* Exclude NOMAP and NODUMP regions from the vmcore. */
 static bool crash_should_skip_region(struct memblock_region *reg)
 {
-	return memblock_is_nomap(reg);
+	return memblock_is_nomap(reg) || memblock_is_nodump(reg);
 }
 
 unsigned int __weak arch_get_system_nr_ranges(void)
-- 
2.43.0

