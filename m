Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977221;
	b=Cqq6apza/WLRj/3AarWjcv3DO+xqLRQwKFhHFcsy0s3gTrL8nUawWJWQM1/vHHQMuWq8
	 knqx1U7cOZEZifbVJMq08qIfTmUix3BBuGjjQ6URnKlrJerT49/18BGUK6lh+/VvYlMbH
	 KGV+4pmu0DwNBDyo0fD/Es4SkqjQxKeSBLjjSXtUrSpXgLn8lk4UF5Xo6X3bd++gR5RjB
	 Xp75hBAoR8pkJWenm4CU5lUr34OJl9Ysxs4Gy0jlhl1GMOthHYMzUZPsucLrsT6bTDhRO
	 uod6DmXMsvShNZz40nkwRJhp0sgc3zjGVIQ+SCMwIsvjrema1ws4sbmF1PD6/TfdyXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977221;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=q/Un5OmS6aGksv4+r/rman+S8m4hdjQEFvVvVvSQMj0=;
	b=yjy+Zwfbj0imiRVQij0ZGHfdJiUhr9xnn4PLAPUeA0CWV73gHgrOwYccW1zXRXnJdysY
	 bFxaqaBC5Gg6g4aszOuU2Rm1/AJO9I8LoLMh+X1SGvplIUE9KeUt/nums82IgESwpHq0E
	 7qIXVAz1Y1C2V1Q7LK1DCqRz5R+g5dlbwa+FHAiN2E21QRnUp3AO/FRITA5+xG6yccGLX
	 +FKZLojkXCG6qpM0RWoLegGHRL/qhEjJkrrH/lOJbKywK4Cf3441hs0PnjBLx+X2JONw0
	 V0Rl2zvmzzxAHuQB4pADiB+VawKk0wUk8eDFfF/ypxp0yckYYdmj9Lzd7bD906A12Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=U8V2ixTn;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E684D606A323;
	Sun, 29 Nov 2026 18:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E684D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=U8V2ixTn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1795977219; x=1827513219;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=q/Un5OmS6aGksv4+r/rman+S8m4hdjQEFvVvVvSQMj0=;
  b=U8V2ixTnfYDFhEYlL5KUDKqoHTxS2J7YwiX+ur43uPauIKt/BLDMlNs+
   PQjcc7CPnx1fSO3DRp5evrZ5giIwOYRzYn4hIMMqJmyxgNV3Ce7Uk/pHH
   B/3RJlQOXgI1PHCZ/WMjzr7uRJ3WrXQowrzkTSS9A4ajAFuZ3X3HGMPKY
   ZiwMEnxhM0b0U7lfnai0/dKCM+LzCPt5jjf5CdpnEuoPxKKO/WA7U9RqG
   gW8n9eiJqbC2WtztK26T0Ymvwwn8aMAAc10+f8TVTkdnSC4SaBVYifMdf
   QfZeWKm2LSrGy3mbpFLXYYspyNeKRhYvE7M2FrZQgkSnxAoHvZ9Ljy92J
   g==;
X-CSE-ConnectionGUID: RZyKFvIjTH28goFml/Elvw==
X-CSE-MsgGUID: Mg7bgYi4T56Mzpbh2K/zow==
X-IronPort-AV: E=Sophos;i="6.27,241,1787011200"; 
   d="scan'208";a="35140373"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:33:39 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.236:21055]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.230:2525] with esmtp (Farcaster)
 id 59f93640-e2e9-42c2-8ef2-229cad06dcd9; Sun, 29 Nov 2026 18:33:39 +0000 (UTC)
X-Farcaster-Flow-ID: 59f93640-e2e9-42c2-8ef2-229cad06dcd9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:33:38 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 29 Nov 2026 18:33:35 +0000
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
Subject: [PATCH v2 20/23] nitro_enclaves: Set up the CPU pool under the CPU hotplug read lock
Date: Sun, 29 Nov 2026 18:21:49 +0000
Message-ID: <d10c56aea437f18e430a9d36cdbd74ae81a112cc.1795965039.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1794820000.git.graf@amazon.com>
References: <cover.1794820000.git.graf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

An admin who writes a CPU list to ne_cpus while a CPU goes offline can
get a pool built from the topology before and after that CPU went.
ne_setup_cpu_pool() reads cpu_is_offline(), cpu_to_node() and
topology_sibling_cpumask() for the list without the CPU hotplug lock.

Take cpus_read_lock() over those reads, and drop it before the CPUs are
offlined, because remove_cpu() takes the write side. The failure paths
before the drop share one cpus_read_unlock().

Fixes: ff8a4d3e3a99 ("nitro_enclaves: Add logic for setting an enclave vCPU")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Adapt to the pool setup that offlines the CPUs with no lock held
  - Unwind failures before the lock drop with one cpus_read_unlock()

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 31 +++++++++++++++++------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index ed7af30f69afa..7fc6b0bb5dbc6 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -226,6 +226,11 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
  *			 pool after the checks passed.
  * @cpu_pool:	The CPU mask used for setting NE CPU pool.
  *
+ * The topology of the pool - online state, sibling masks, core ids - is read
+ * under the CPU hotplug read lock. The lock is dropped before the pool CPUs are
+ * offlined, because remove_cpu() takes the write side of the same percpu-rwsem.
+ * Nothing reads topology after the drop.
+ *
  * Context: Process context. No driver lock may be held: remove_cpu() and
  *	    add_cpu() take device_hotplug_lock. The pool mutex only guards the
  *	    publish of the finished pool.
@@ -245,13 +250,15 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	int rc = -EINVAL;
 	cpumask_var_t *threads_per_core = NULL;
 
+	cpus_read_lock();
+
 	cpu = cpumask_any(cpu_pool);
 	if (cpu >= nr_cpu_ids) {
 		pr_err("%s: No CPUs available in CPU pool\n", ne_misc_dev.name);
 
 		rc = -EINVAL;
 
-		goto free_cores_cpumask;
+		goto unlock_hotplug;
 	}
 
 	/*
@@ -265,7 +272,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 			rc = -EINVAL;
 
-			goto free_cores_cpumask;
+			goto unlock_hotplug;
 		}
 
 	/*
@@ -280,7 +287,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 				rc = -EINVAL;
 
-				goto free_cores_cpumask;
+				goto unlock_hotplug;
 			}
 		} else {
 			if (numa_node != cpu_to_node(cpu)) {
@@ -289,7 +296,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 				rc = -EINVAL;
 
-				goto free_cores_cpumask;
+				goto unlock_hotplug;
 			}
 		}
 
@@ -302,7 +309,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 		rc = -EINVAL;
 
-		goto free_cores_cpumask;
+		goto unlock_hotplug;
 	}
 
 	for_each_cpu(cpu_sibling, topology_sibling_cpumask(0)) {
@@ -312,7 +319,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 			rc = -EINVAL;
 
-			goto free_cores_cpumask;
+			goto unlock_hotplug;
 		}
 	}
 
@@ -329,7 +336,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 
 				rc = -EINVAL;
 
-				goto free_cores_cpumask;
+				goto unlock_hotplug;
 			}
 		}
 	}
@@ -345,7 +352,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	if (!threads_per_core) {
 		rc = -ENOMEM;
 
-		goto free_cores_cpumask;
+		goto unlock_hotplug;
 	}
 
 	for (i = 0; i < nr_parent_vm_cores; i++)
@@ -373,6 +380,8 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 		cpumask_set_cpu(cpu, threads_per_core[core_id]);
 	}
 
+	cpus_read_unlock();
+
 	/*
 	 * CPUs that are given to enclave(s) should not be considered online
 	 * by Linux anymore, as the hypervisor will degrade them to floating.
@@ -410,8 +419,14 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 online_cpus:
 	for_each_cpu(cpu, cpu_pool)
 		add_cpu(cpu);
+	ne_free_core_slots(threads_per_core, nr_parent_vm_cores);
+
+	return rc;
+
 free_cores_cpumask:
 	ne_free_core_slots(threads_per_core, nr_parent_vm_cores);
+unlock_hotplug:
+	cpus_read_unlock();
 
 	return rc;
 }
-- 
2.47.1

