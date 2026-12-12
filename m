Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074778;
	b=PQmtELOD2sRvHhTdDpcUIvhyX7BhkY1Nlzbc6HQ/1SninVruPI+EzlhejCd2jeZTGhd4
	 fKQQ41ZF7gOFccTySLAYwR5sbwkIjwv/fkWPnhS0misA6wiVQlbx6s3uUpooi4X7GxvN0
	 Ny9oolCFtmoCUlXZXHdR1F8ueAwKEqp24j0BltgDf4jiTxjXJVS/syBeCHSkujISBMW2Q
	 kKEgO75USoY82qM+lKslgmnKs+8Cxm/8lyuWnEL9RLljRSbWrIluSOdgrb+W9NF5GcFrg
	 sUrBRj4kQKhQBPM9srwSejfKt4d1+N8YdoVtJEprERw9SPuh8R/ovLH8CVUeCEUVReg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074778;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=SKTfu7wsjbxtaKKEzLGbjaTVKb1Hi6QjZdU7PjUvKqc=;
	b=MsdzM/c4Cf4GeEiFsi1mfBt8+ZI1Uu8ldddSMyTo6FxLpkbu2BpQUsUG7XC7XVXsLgXa
	 9LkvVPdDMcme3UnYBshIOgQLfIhV7I2ceH2EK03hNdZx2Rn2zEBF5a2tyJr5vHA1e5Vjx
	 irlmrr1e2jmzARTZFc4ntQS3Krm2L1Qy3Rh0XOZYO0XPBUsOqKLmforVaS6Q4ZyggFbuA
	 sxK5e35Ctc0wgpFs/W26Q1YlRyFprv87bfwBpb9/uiIh4IXw6I80Wf3PwcfXDMf4gweuZ
	 cRlicFfOo8r8nQYjY+seC/GWYY5RddHsH8vDD9tzBDIPnn+gBSDacNuDV8N+y+q/dKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=eiayEekc;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA3D606A32D;
	Sat, 12 Dec 2026 11:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CA3D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=eiayEekc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074778; x=1828610778;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=SKTfu7wsjbxtaKKEzLGbjaTVKb1Hi6QjZdU7PjUvKqc=;
  b=eiayEekc+2x1f6EITwJbph/DTuyvE8XihG3tBAp1gglH/ZifwR+XWHDH
   1gKl/tZLgRWT3wZlfoS4AS/znWA/Ed0QJ/phibwBzS70hWuUMDCGZIc7P
   ClOBSNKabJJO6KDAgh2ZfhIV6CK8/clv7DAR8rrD8ENO0s36yUZOK32qH
   RoKws4FdlGkCCwVI1DInF4ghrIf4+kJTceGsmuaqJUEBmhCy6HBw7i333
   Wq6iHc9XvIqBT6lExYBRDXl7Ttd2SaVFSPXMrFQLv9+2R+imiTuIi9fBy
   jE3rbDZ3bY0MgW3HjwjnTjzI5YFCj5pSi2wUVfMl2ODwf6wCvfJCwAMAh
   A==;
X-CSE-ConnectionGUID: Gv6j4MHsQc6Ko7G98XqKsg==
X-CSE-MsgGUID: Boezd3ajTAeNU/ftQj+U+g==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36655102"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:26:16 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:28472]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.22.197:2525] with esmtp (Farcaster)
 id ea42912d-9c59-4cae-b054-479e956fdca9; Sat, 12 Dec 2026 11:26:16 +0000 (UTC)
X-Farcaster-Flow-ID: ea42912d-9c59-4cae-b054-479e956fdca9
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:26:15 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:26:12 +0000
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
Subject: [PATCH v3 20/23] nitro_enclaves: Set up the CPU pool under the CPU hotplug read lock
Date: Sat, 12 Dec 2026 11:14:10 +0000
Message-ID: <0a03a4bc024b21ea85e86998ce807dd931035e55.1797067714.git.graf@amazon.com>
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
index b132abda3aaa1..cce72df61955c 100644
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

