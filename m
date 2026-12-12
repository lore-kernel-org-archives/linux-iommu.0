Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074602;
	b=k+cVUiFH29nl/y1LHXyInRsnN9DryL9ALqHgm4glC8ycQ6ZVmkLYpwPNjei9Zoeb8H26
	 3Bhg1OwoYVNUMwsSa7/SePs7HMDamXZXCCkcdYnIUPIcTn79q9xP3yIEOd4g2B1ZG/tOe
	 4M/bpI5xmIH15Zo6t3BXFlMYNpaSzJg5OrMGzlMsc8w5Gv/jKg8L0uB4obWn+qEZme/GU
	 +W9J0I8UsS8a8bq2RaP+x2WMGebSmcy9GKXNLfTpxxUhoFPvaZ5KojrdnfiKkGDf4Eklt
	 hrzlAK2j+3dq5LFDGaP8QJJEVPrBnTXWlJAOjagi6t35has9ditpiyU3WTnNHc/fFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074602;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YczgMDeexl0BOnXBYn6Skyh/UjVHq4sJL+YZqP7xU5E=;
	b=AgUpO2SNcleY0HfLDd5ejgzmS4SzZTaA9fubJDBemnzH8jwQ8OPGvtC8Klho8/JtjPtW
	 LMp/M1CspW3S25wkqhkkjmldnjdgI9XZOUEgozll9SVRRqjF+YMImATaSHTzBLZokJ6f4
	 g7u5G1EE1IoYck4rOhNYf05v1BU0CO3eiXHltiyn5Sn0j4U9LMqCmK+nxznTBoNmrAoqs
	 DNkz0O3zJtHYbAWP+6WmuUkDSNPcka6nVJ8DsN1zskkenOxvGCuNjd0Dgrtg7WqC6m0Ct
	 RkPOLUThwzZ63xcMZphc2UoYTqx4nW9XgHlaCH6svvQ7ddlyxTPXFF14sTfKvRE/ocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YsIAXpFi;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBED606A31A;
	Sat, 12 Dec 2026 11:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=YsIAXpFi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074601; x=1828610601;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=YczgMDeexl0BOnXBYn6Skyh/UjVHq4sJL+YZqP7xU5E=;
  b=YsIAXpFiaMwTpkUZARm1iXfPSSrKnrl6YihX/cpP+2OSH/2XlLZNuKpl
   TKaIVv2M+t3syciw7/xH3wt9MwWJyY4I3S9bQi6allyes0yN4szoQafYz
   iKPaajmBf+LuDgiq06yR2bCPQ7yxdp8cR2NevHWuxsBZuj0dhP2g+xPCF
   3zQRaoluapVWiws4vDFzJF0+wvsWqkVTFGE5TU/AtolbUt7g42LHCWocX
   ehHGoK3QXqPfDnEMMPX7HgqsrKIXviD83mWGQoQv5WSqqFg9Q+WsV+BzD
   Pbeg30cJjsGt8Uxgrhp9asqHH8P/8868WyKoaVZI6+czH7KNSbCsYXd+M
   A==;
X-CSE-ConnectionGUID: QZuwaDeKRkW3dKEK9UD4ZQ==
X-CSE-MsgGUID: iR2MuOd4TMeoCKnS3wYmnA==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36577432"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:23:21 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:24789]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.0.229:2525] with esmtp (Farcaster)
 id 695d8de5-b83f-48e2-b425-8fd30b5e5995; Sat, 12 Dec 2026 11:23:21 +0000 (UTC)
X-Farcaster-Flow-ID: 695d8de5-b83f-48e2-b425-8fd30b5e5995
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:23:20 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:23:17 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	<linux-kernel@vger.kernel.org>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>, Robin Murphy
	<robin.murphy@arm.com>, Andrew Morton <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, Mike Rapoport <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, <diapop@amazon.com>, <mancio@amazon.com>,
	<mknaust@amazon.com>, <nh-open-source@amazon.com>, <kvm@vger.kernel.org>,
	<virtualization@lists.linux.dev>, <iommu@lists.linux.dev>,
	<linux-mm@kvack.org>, <linux-doc@vger.kernel.org>
Subject: [PATCH v3 15/23] nitro_enclaves: Put the CPU pool back when the new CPU list is refused
Date: Sat, 12 Dec 2026 11:14:05 +0000
Message-ID: <19a3753fe19bf02bf60edced37cb71a0ac09bfda.1797067714.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062400.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

An admin who writes a CPU list that the driver refuses, for example one
that names CPU 0, leaves out a sibling or spans two NUMA nodes, loses
the pool that was there. The checks need every CPU of the list online
and a CPU the pool holds is offline, so they can only run after the old
pool is torn down.

Snapshot the CPUs of the pool before the teardown, and set the pool up
again from the snapshot when the new list is refused. Where that fails
as well, clear ne_cpus so that it does not name a pool that is gone.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 43 +++++++++++++++++++----
 1 file changed, 37 insertions(+), 6 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 703b92e5d0d68..6a5348eca9c60 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -427,6 +427,24 @@ static void ne_teardown_cpu_pool(void)
 	ne_free_core_slots(threads_per_core, nr_cores);
 }
 
+/**
+ * ne_snapshot_cpu_pool() - Copy out the CPUs the NE CPU pool holds.
+ * @cpu_pool:	CPU mask to fill in with the CPUs from the NE CPU pool.
+ *
+ * Context: Process context.
+ */
+static void ne_snapshot_cpu_pool(struct cpumask *cpu_pool)
+{
+	unsigned int i = 0;
+
+	mutex_lock(&ne_cpu_pool.mutex);
+
+	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
+		cpumask_or(cpu_pool, cpu_pool, ne_cpu_pool.avail_threads_per_core[i]);
+
+	mutex_unlock(&ne_cpu_pool.mutex);
+}
+
 /**
  * ne_set_kernel_param() - Set the NE CPU pool value via the NE kernel parameter.
  * @val:	NE CPU pool string value.
@@ -441,6 +459,7 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 {
 	char error_val[] = "";
 	cpumask_var_t cpu_pool;
+	cpumask_var_t old_pool;
 	struct ne_pci_dev *ne_pci_dev = NULL;
 	cpumask_var_t *threads_per_core = NULL;
 	unsigned int nr_cores = 0;
@@ -452,9 +471,15 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	if (!zalloc_cpumask_var(&cpu_pool, GFP_KERNEL))
 		return -ENOMEM;
 
+	if (!zalloc_cpumask_var(&old_pool, GFP_KERNEL)) {
+		free_cpumask_var(cpu_pool);
+
+		return -ENOMEM;
+	}
+
 	rc = down_read_killable(&ne_devs.lock);
 	if (rc)
-		goto free_cpumask;
+		goto free_cpumasks;
 
 	ne_pci_dev = ne_devs.ne_pci_dev;
 
@@ -512,6 +537,8 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	 * device_hotplug_lock, which ACPI hotplug holds around the probe and
 	 * remove callbacks, and those take ne_devs.lock.
 	 */
+	ne_snapshot_cpu_pool(old_pool);
+
 	ne_detach_cpu_pool(&threads_per_core, &nr_cores);
 
 	if (ne_pci_dev)
@@ -529,9 +556,10 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	if (rc < 0) {
 		pr_err("%s: Error in setup CPU pool [rc=%d]\n", ne_misc_dev.name, rc);
 
-		param_set_copystring(error_val, kp);
+		if (cpumask_empty(old_pool) || ne_setup_cpu_pool(old_pool) < 0)
+			param_set_copystring(error_val, kp);
 
-		goto free_cpumask;
+		goto free_cpumasks;
 	}
 
 	rc = param_set_copystring(val, kp);
@@ -540,10 +568,11 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 
 		ne_teardown_cpu_pool();
 
-		param_set_copystring(error_val, kp);
+		if (cpumask_empty(old_pool) || ne_setup_cpu_pool(old_pool) < 0)
+			param_set_copystring(error_val, kp);
 	}
 
-	goto free_cpumask;
+	goto free_cpumasks;
 
 unlock:
 	if (ne_pci_dev)
@@ -552,7 +581,9 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 unlock_devs:
 	up_read(&ne_devs.lock);
 
-free_cpumask:
+free_cpumasks:
+	free_cpumask_var(old_pool);
+
 	free_cpumask_var(cpu_pool);
 
 	return rc;
-- 
2.47.1

