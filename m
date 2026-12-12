Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074570;
	b=gVLmqGOwjE659vbmFgIPqP81Mn2ib/rio8QxKMC/BGojSZmTWv+um6jqDnpmntDLimOB
	 7t5wd+ZVwNy8S1NopNxob2e+YFmn4tteREYMQiQQIcwphKVflvas0ZsJpLwRTuaFBzHOH
	 B5+A68rooZN+x/WDCR0hKC6kxOJ3t0a2PjmUOuHH/nlqUXCEIqTHlu7qPVe8oO1ci80HQ
	 497AH4QpteUnCWufFyhqSVssbCmRWpata0DaKUa8tAK7p+FqpUiRJuRwdeivk8Vw9vMkh
	 FezOX69p0FhybbfHrskAGscYriOCzLR8dhXhtHh4tzDqhSLOolhERu+g0vrK3HoseYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074570;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=KE7zR7QRf6KvGwnkfN0iNBNSEgj8PxRqyd4p7bVDq/4=;
	b=xal4up2fCyucYt1K/WaURSwwsFt4bmd+DkyYE9F521NadW8dbXVADOW90HKFx1gpd3SE
	 L0SrelQlgWW1W8KQycwCOiNwr88UOG/0ISs5qO9GzABVaeMHHBeWWDGRT79zXOi0Qo3sb
	 gBgpzU1RUTSSS1jMl4xaQlsjipqhDIS//qlmT7w3HVbZsNg3RtYcgXi43EoPZ6D2VfKxB
	 SLbnewV/5sQ+DFQKp2ppqf9FDauA7wKgg3GoiJdy+6/P3XBeaqmFPOjWI8nDR2OHH1puW
	 0L6zElR1j+xFr09QvwwURIJ80qCLkRLxtBIhwq4KKvH+Oss61ul4orcsyJs00e9Ax7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=icOKRyaO;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F3D606A31A;
	Sat, 12 Dec 2026 11:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=icOKRyaO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074569; x=1828610569;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KE7zR7QRf6KvGwnkfN0iNBNSEgj8PxRqyd4p7bVDq/4=;
  b=icOKRyaOAxL8jrZosaw+gevZyvuZZwMfATW9r/PAPrw/IMOjnw0QINY9
   Fg86mcwJaXnm6MiYzUV2agUsZueLqH5EyD3OrWUsxFpnE6qzrUT99aMHn
   mKzbja/ZOIUmdP6ghzfMwNzmx3pHvlG1KS0+OHj5Deyjay97QKxap/zbC
   0sQ1+GRe0BB0ty80Uffxmeaz9BrWPqlvdQI+cjXRl3/1+9Wc9DRZvF36U
   ZaF9WqUkQZlZjY4X7lM+LJaoTS4/6Eb/Zlq+87+nzTgVciu6bct/o4Dac
   jnWNWqEoAM8QIJNObLMlv2AQC7R2WQKGBl8ubHOiM647YS7K6Xv1d3R/N
   A==;
X-CSE-ConnectionGUID: WW/SWgvXSKOjTuGKZN1PNw==
X-CSE-MsgGUID: opVfJG5SSQWtjjJvpwhxwQ==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36560476"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:22:46 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:5476]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id 0eaf5760-8605-4726-bc37-a7e73b86f438; Sat, 12 Dec 2026 11:22:46 +0000 (UTC)
X-Farcaster-Flow-ID: 0eaf5760-8605-4726-bc37-a7e73b86f438
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:22:45 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:22:42 +0000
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
Subject: [PATCH v3 14/23] nitro_enclaves: Keep the CPU pool when the new CPU list does not parse
Date: Sat, 12 Dec 2026 11:14:04 +0000
Message-ID: <81e609b83ba66c8f5084c1241cad20a3c966d29a.1797067714.git.graf@amazon.com>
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

An admin who mistypes a CPU list into ne_cpus loses the pool that was
there, because ne_set_kernel_param() tears the pool down before
ne_setup_cpu_pool() parses the new value. The write fails, but the
pool's CPUs come back online and ne_cpus reads empty.

A list that parses but does not fit the 512 byte ne_cpus buffer fails
the same way, only later: param_set_copystring() refuses it at the end
of the replace, after the new pool is already in place, and the
teardown that follows destroys a pool a new enclave may already have
drawn threads from. A sysfs write takes a page, and a list of
single-CPU entries for 128 CPUs is over 600 bytes, so a valid list can
reach this.

Parse the list and check its length before the teardown and pass the
mask down. The other checks stay after the teardown, because they want
every CPU of the list online, and a list that extends the current pool
names offline CPUs.

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Refuse a list that does not fit ne_cpus before replacing the pool

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 77 ++++++++++++++---------
 1 file changed, 46 insertions(+), 31 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 03a1d066e366f..703b92e5d0d68 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -212,7 +212,7 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
  *			 or not using CPU 0, which should remain available for
  *			 the primary / parent VM. Offline the CPUs from the
  *			 pool after the checks passed.
- * @ne_cpu_list:	The CPU list used for setting NE CPU pool.
+ * @cpu_pool:	The CPU mask used for setting NE CPU pool.
  *
  * Context: Process context. No driver lock may be held: remove_cpu() and
  *	    add_cpu() take device_hotplug_lock. The pool mutex only guards the
@@ -221,11 +221,10 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
  * * 0 on success.
  * * Negative return value on failure.
  */
-static int ne_setup_cpu_pool(const char *ne_cpu_list)
+static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 {
 	int core_id = -1;
 	unsigned int cpu = 0;
-	cpumask_var_t cpu_pool;
 	unsigned int cpu_sibling = 0;
 	unsigned int i = 0;
 	unsigned int nr_parent_vm_cores = 0;
@@ -234,23 +233,13 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 	int rc = -EINVAL;
 	cpumask_var_t *threads_per_core = NULL;
 
-	if (!zalloc_cpumask_var(&cpu_pool, GFP_KERNEL))
-		return -ENOMEM;
-
-	rc = cpulist_parse(ne_cpu_list, cpu_pool);
-	if (rc < 0) {
-		pr_err("%s: Error in cpulist parse [rc=%d]\n", ne_misc_dev.name, rc);
-
-		goto free_pool_cpumask;
-	}
-
 	cpu = cpumask_any(cpu_pool);
 	if (cpu >= nr_cpu_ids) {
 		pr_err("%s: No CPUs available in CPU pool\n", ne_misc_dev.name);
 
 		rc = -EINVAL;
 
-		goto free_pool_cpumask;
+		goto free_cores_cpumask;
 	}
 
 	/*
@@ -264,7 +253,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 			rc = -EINVAL;
 
-			goto free_pool_cpumask;
+			goto free_cores_cpumask;
 		}
 
 	/*
@@ -279,7 +268,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 				rc = -EINVAL;
 
-				goto free_pool_cpumask;
+				goto free_cores_cpumask;
 			}
 		} else {
 			if (numa_node != cpu_to_node(cpu)) {
@@ -288,7 +277,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 				rc = -EINVAL;
 
-				goto free_pool_cpumask;
+				goto free_cores_cpumask;
 			}
 		}
 
@@ -301,7 +290,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 		rc = -EINVAL;
 
-		goto free_pool_cpumask;
+		goto free_cores_cpumask;
 	}
 
 	for_each_cpu(cpu_sibling, topology_sibling_cpumask(0)) {
@@ -311,7 +300,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 			rc = -EINVAL;
 
-			goto free_pool_cpumask;
+			goto free_cores_cpumask;
 		}
 	}
 
@@ -328,7 +317,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 
 				rc = -EINVAL;
 
-				goto free_pool_cpumask;
+				goto free_cores_cpumask;
 			}
 		}
 	}
@@ -344,7 +333,7 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 	if (!threads_per_core) {
 		rc = -ENOMEM;
 
-		goto free_pool_cpumask;
+		goto free_cores_cpumask;
 	}
 
 	for (i = 0; i < nr_parent_vm_cores; i++)
@@ -395,8 +384,6 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 		}
 	}
 
-	free_cpumask_var(cpu_pool);
-
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	ne_cpu_pool.avail_threads_per_core = threads_per_core;
@@ -413,8 +400,6 @@ static int ne_setup_cpu_pool(const char *ne_cpu_list)
 		add_cpu(cpu);
 free_cores_cpumask:
 	ne_free_core_slots(threads_per_core, nr_parent_vm_cores);
-free_pool_cpumask:
-	free_cpumask_var(cpu_pool);
 
 	return rc;
 }
@@ -455,6 +440,7 @@ static void ne_teardown_cpu_pool(void)
 static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 {
 	char error_val[] = "";
+	cpumask_var_t cpu_pool;
 	struct ne_pci_dev *ne_pci_dev = NULL;
 	cpumask_var_t *threads_per_core = NULL;
 	unsigned int nr_cores = 0;
@@ -463,9 +449,12 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
+	if (!zalloc_cpumask_var(&cpu_pool, GFP_KERNEL))
+		return -ENOMEM;
+
 	rc = down_read_killable(&ne_devs.lock);
 	if (rc)
-		return rc;
+		goto free_cpumask;
 
 	ne_pci_dev = ne_devs.ne_pci_dev;
 
@@ -490,6 +479,31 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 		goto unlock;
 	}
 
+	/*
+	 * Refuse a list the parameter buffer cannot hold before the detach
+	 * below, so that the copy at the end of the replace cannot fail
+	 * once the new pool is in place.
+	 */
+	if (strlen(val) >= NE_CPUS_SIZE) {
+		pr_err("%s: The CPU list does not fit ne_cpus\n", ne_misc_dev.name);
+
+		rc = -ENOSPC;
+
+		goto unlock;
+	}
+
+	/*
+	 * Parse the list before the detach below takes the pool out of the
+	 * driver's view, so that a value that does not parse leaves it in
+	 * place.
+	 */
+	rc = cpulist_parse(val, cpu_pool);
+	if (rc < 0) {
+		pr_err("%s: Error in cpulist parse [rc=%d]\n", ne_misc_dev.name, rc);
+
+		goto unlock;
+	}
+
 	/*
 	 * Take the pool out of the driver's view while the enclave list is
 	 * still locked, so an enclave created once the locks drop sees no pool
@@ -511,13 +525,13 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 		ne_free_core_slots(threads_per_core, nr_cores);
 	}
 
-	rc = ne_setup_cpu_pool(val);
+	rc = ne_setup_cpu_pool(cpu_pool);
 	if (rc < 0) {
 		pr_err("%s: Error in setup CPU pool [rc=%d]\n", ne_misc_dev.name, rc);
 
 		param_set_copystring(error_val, kp);
 
-		return rc;
+		goto free_cpumask;
 	}
 
 	rc = param_set_copystring(val, kp);
@@ -527,11 +541,9 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 		ne_teardown_cpu_pool();
 
 		param_set_copystring(error_val, kp);
-
-		return rc;
 	}
 
-	return 0;
+	goto free_cpumask;
 
 unlock:
 	if (ne_pci_dev)
@@ -540,6 +552,9 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 unlock_devs:
 	up_read(&ne_devs.lock);
 
+free_cpumask:
+	free_cpumask_var(cpu_pool);
+
 	return rc;
 }
 
-- 
2.47.1

