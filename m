Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953599;
	b=nTPJUazrxVIYxucqRGFs65Z2zMIXCsLHPu0XOZJyFynvuFNgoj1KOULKxhf4KtkGwYR7
	 GPe9ReTKGHlJiUeXi4HhjJ2tbZbuHR5ZvDM4XpzaIHl3eYUWlHRc8izM175F/nR1Qwr9A
	 a5AZS5qCkHwQx++lDueCloJKEO/LjlVDLJPTyxkTyx0H3OprFUNglIRKdPMu2UtCrQ+Uf
	 LSGbga9uZY0wwJypNUNbbaviTeCS60zySkwSnhU0lI9YM7IZi2Faucr6NhHZ+qcos+tr+
	 prvzAjG899Sxw6W5SS5zT7hsX9vfyx/2Pix71dvDzoWLQe0gbEY94cHyVRe9PrXuwiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953599;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=5C8Y8GAZ0qdJcXc0RTZIfsQ+GoHKj+BZdu9iZIegmuU=;
	b=hwzVpAJlpT4DBjPm23o8lsgRwJKuDPCgIBAeLjWmS2guomD9QweP90QbdCeDHyTwq+9O
	 YJIlV5hhxKawsechZpu7SEfzJSaCXd1ccMlzpT5WS1cjAXkReCSVUCGQiHqRavGS4PPWY
	 xXX3svUu5hIgh3bUqJHNZmoOXReerfR7EHtBVC39b8dHkWIZiRDFvcIvcD6npDza1kF3+
	 p/H5bXlOl6qLaFirhNLlqJV+EXrbDVdF2rLJmMvl7/Sw22YRRXti6aCCHKk3wzWdHEFXO
	 RBxKZZ9KfTnCoGRldCj3C53J8LsQArik3oBUzYk/ZZuspVSOwjgz5VchqD1RIBX0qbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bfy3Ra7A;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62D0E606A31A
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 01:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bfy3Ra7A
Received: from mrdev.corp.microsoft.com (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 77EDF20B7189;
	Thu, 10 Dec 2026 17:46:30 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 77EDF20B7189
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796953591;
	bh=5C8Y8GAZ0qdJcXc0RTZIfsQ+GoHKj+BZdu9iZIegmuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bfy3Ra7Aw6jYKvqqv+tHPCzkt1ejFY6hd5fg0T/35hB1li3cJG3FUKi33GSFT07Vj
	 A0C63viMTKZYPpFJCfyOm4wuGF3WmaQVf/UJ6uHoUdR8gHSjqZJ8Fbg9j4yNgXa48g
	 /r6NeKWAf/lo3wN5TydXrswSYg8twbNB6Gn2ZPwE=
From: Mukesh R <mrathor@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arch@vger.kernel.org
Cc: jgg@nvidia.com,
	jacob.pan@linux.microsoft.com,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	hpa@zytor.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	arnd@arndb.de,
	mrathor@linux.microsoft.com
Subject: [PATCH V5 4/5] iommu/hyperv: Only call pviommu init on non-root VMs
Date: Thu, 10 Dec 2026 17:45:55 -0800
Message-ID: <20261211014556.972667-5-mrathor@linux.microsoft.com>
X-Mailer: git-send-email 2.51.2.vfs.0.1
In-Reply-To: <20261211014556.972667-1-mrathor@linux.microsoft.com>
References: <20261211014556.972667-1-mrathor@linux.microsoft.com>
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

Next patch introduces root iommu init. Since both can co-exist, set
x86 iommu_init to pviommu init only on non-root VMs. Also, rename
hv_iommu_init() to hv_pviommu_init().

Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
Reviewed-by: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
---
 arch/x86/hyperv/hv_init.c             | 3 ++-
 arch/x86/include/asm/mshyperv.h       | 2 +-
 drivers/iommu/hyperv/hv-iommu-guest.c | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/x86/hyperv/hv_init.c b/arch/x86/hyperv/hv_init.c
index b90e6f487533..ea50708c3ae6 100644
--- a/arch/x86/hyperv/hv_init.c
+++ b/arch/x86/hyperv/hv_init.c
@@ -580,7 +580,8 @@ void __init hyperv_init(void)
 	x86_init.timers.setup_percpu_clockev = hv_stimer_setup_percpu_clockev;
 
 #ifdef CONFIG_HYPERV_PVIOMMU
-	x86_init.iommu.iommu_init = hv_iommu_init;
+	if (!hv_root_partition())
+		x86_init.iommu.iommu_init = hv_pviommu_init;
 #endif
 
 	hv_apic_init();
diff --git a/arch/x86/include/asm/mshyperv.h b/arch/x86/include/asm/mshyperv.h
index 24b19cd28a05..c95d75ae645e 100644
--- a/arch/x86/include/asm/mshyperv.h
+++ b/arch/x86/include/asm/mshyperv.h
@@ -320,7 +320,7 @@ static inline void __mshv_vtl_return_call(struct mshv_vtl_cpu_context *vtl0) {}
 #endif
 
 #ifdef CONFIG_HYPERV_PVIOMMU
-int __init hv_iommu_init(void);
+int __init hv_pviommu_init(void);
 #endif
 
 #include <asm-generic/mshyperv.h>
diff --git a/drivers/iommu/hyperv/hv-iommu-guest.c b/drivers/iommu/hyperv/hv-iommu-guest.c
index 0110a1529a23..18816beabf15 100644
--- a/drivers/iommu/hyperv/hv-iommu-guest.c
+++ b/drivers/iommu/hyperv/hv-iommu-guest.c
@@ -623,7 +623,7 @@ hv_init_iommu_device(struct hv_iommu_dev *hv_iommu,
 	hv_iommu_device = hv_iommu;
 }
 
-int __init hv_iommu_init(void)
+int __init hv_pviommu_init(void)
 {
 	u64 status;
 	int ret = 0;
-- 
2.51.2.vfs.0.1

