Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414972;
	b=g3qw71V7XAsC9UBk/NMjgn9Xen75MJW0Olhh+4f5C2GWS028LVfyur2amJ8oLxTaBafZ
	 5WQ3byTeBmnt8AtTRwZkerlLuNUO3rksJME9aw+1z+LZ0b4K+RpQHw+k6R27Mngq51+/h
	 hAg6hlIZQ0f1iIv0hubhwspDWeL+2C0/uTZAmqg6+AqVa80ZcF1khAVQrFtZicyFCUQyW
	 3orKRwdQaBiBaOzM/Ly9YtOdiOV32pTbYJtUP4h8v+nJn8TbIpcg1+upVzt2P3mr2Xptb
	 5Cc3q0a8I+vV5DpzkPlg5IE0E+SwoWA2HMC2bh/qnCQhOJypqNEoKUNMSC31BhHiVIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414972;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=b1sQR9b3SoBO2rLKHAJwQX3D/N02o9ofSnfHtkppKj0=;
	b=Xk+YTDW8uUhV6i9lesYmOUbj3clFwMk3MuWroE+iN0w0tqCin1iF+Ox3IFCjI2ck8piN
	 fMUP1jzA2WtaLYrIZon0IzU6Hf6NMxvRVLCJ8HI2OX1SVl71cwANf/wV9QnfUbuk+4U1K
	 TcjGo8UWcNXbR6WhSdOJBqfshGrBsnkX4dU/ucbMQk0DR6pTUbA23BCzQORHOXBPtKbc4
	 GYxv14Cablj2en/+tni2o6G+CV0yT3Z+bk++QPSX7BTaC9cDp8RHMGI7XR9dpabGvN5iz
	 TU+iaLZLR1kRZ3V7O5JA8kD8PJMLkc7t8vLM9VWQGiC0T9cYptF7mc0oNyFPvlSYWFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=UaRPRXOm;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1729606A31F;
	Wed, 16 Dec 2026 09:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1729606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=UaRPRXOm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797414971; x=1828950971;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=b1sQR9b3SoBO2rLKHAJwQX3D/N02o9ofSnfHtkppKj0=;
  b=UaRPRXOmOynM/Xmfkvb2BDRLXcYWf3iKAij4D9ZHV4j8jZsvg49bxmyK
   wyAVVPfvWMxhXJcQ1uIOhWzchYvOsxWn1x0KMerJgQs7qG7irk9n5OyyQ
   B0taCWH6H9P79ByJyuJ2JywXOPH7urP2y3CLiBbBrGmYgdFb6NYkpLOtD
   bvWpzUcq5ucPqnU2bNYDIwzr6h8Fpjeo0MAhmhs0IGIIf1NE2r/Mv8bl+
   Znj36zQwVaJnK62rteYVKWxJjrNVGwpPdZq0rcBPie2gZDsI1s9T9oaiy
   TMPRJoiz++WJyQDyvfcPloZJEFHudknT+N32VT753wd4EvLtpMy85zwr2
   Q==;
X-CSE-ConnectionGUID: fndUMCeCRpaEGuYOF6iMjA==
X-CSE-MsgGUID: uJWrhMr0R6qOlNNrRpBm/Q==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37052087"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:56:05 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:8245]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525] with esmtp (Farcaster)
 id 3d8cac35-fe1b-418e-b0eb-1246918b9037; Wed, 16 Dec 2026 09:56:04 +0000 (UTC)
X-Farcaster-Flow-ID: 3d8cac35-fe1b-418e-b0eb-1246918b9037
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:56:04 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 09:55:59 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<iommu@lists.linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Mike Rapoport <rppt@kernel.org>, <diapop@amazon.com>,
	<mancio@amazon.com>, <mknaust@amazon.com>, <nh-open-source@amazon.com>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, <linux-mm@kvack.org>
Subject: [PATCH v2 01/40] nitro_enclaves: Allow the CPU pool to span NUMA nodes
Date: Wed, 16 Dec 2026 09:54:37 +0000
Message-ID: <a9e41994a4e2ea6dc662c31f36bf72236b084723.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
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

With Nitro Sandboxes, we allow users to span a sandbox across multiple
NUMA nodes and place their sandbox on a NUMA node different from 0.
Allow the ne_cpus= CPU pool to span NUMA nodes.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Adapt to the CPU pool fixes that build the pool before publishing it

 Documentation/virt/ne_overview.rst        |   3 +-
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 199 +++++++++++++++-------
 drivers/virt/nitro_enclaves/ne_misc_dev.h |   5 +-
 include/uapi/linux/nitro_enclaves.h       |  22 ++-
 samples/nitro_enclaves/ne_ioctl_sample.c  |  10 +-
 5 files changed, 164 insertions(+), 75 deletions(-)

diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_overview.rst
index 74c2f5919c886..aecd3704acaf5 100644
--- a/Documentation/virt/ne_overview.rst
+++ b/Documentation/virt/ne_overview.rst
@@ -47,7 +47,8 @@ The memory regions carved out of the primary VM and given to an enclave need to
 be aligned 2 MiB / 1 GiB physically contiguous memory regions (or multiple of
 this size e.g. 8 MiB). The memory can be allocated e.g. by using hugetlbfs from
 user space [2][3][7]. The memory size for an enclave needs to be at least
-64 MiB. The enclave memory and CPUs need to be from the same NUMA node.
+64 MiB. The enclave memory and CPUs need to be from the same NUMA node,
+unless the CPU pool spans several of them.
 
 An enclave runs on dedicated cores. CPU 0 and its CPU siblings need to remain
 available for the primary VM. A CPU pool has to be set for NE purposes by an
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 574439ef67de7..18521e68493bb 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -24,6 +24,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/nitro_enclaves.h>
+#include <linux/numa.h>
 #include <linux/pci.h>
 #include <linux/poll.h>
 #include <linux/range.h>
@@ -36,8 +37,8 @@
 
 /**
  * NE_CPUS_SIZE - Size for max 128 CPUs, for now, in a cpu-list string, comma
- *		  separated. The NE CPU pool includes CPUs from a single NUMA
- *		  node.
+ *		  separated. The NE CPU pool may include CPUs from more than
+ *		  one NUMA node.
  */
 #define NE_CPUS_SIZE		(512)
 
@@ -128,13 +129,27 @@ static const struct kernel_param *ne_cpus_kp;
  *				from the pool rather than derived from a thread
  *				count, so a machine whose cores do not all have
  *				the same number of threads is sized correctly.
- * @numa_node:			NUMA node of the CPUs in the pool.
+ * @numa_node:			NUMA node of the CPUs in the pool, or
+ *				NUMA_NO_NODE if the pool spans multiple nodes or
+ *				no pool is set up.
+ * @core_nid:			The NUMA node of each core slot, indexed the
+ *				same way as @avail_threads_per_core. Every slot
+ *				holds a core, so every entry names a node. A slot
+ *				keeps its node after its core is handed to an
+ *				enclave, because ne_get_cpu_from_cpu_pool()
+ *				still reads it when it reuses a sibling of that
+ *				core. Read while
+ *				the pool CPUs are still online, before
+ *				ne_setup_cpu_pool() offlines them, because
+ *				cpu_to_node() is not documented to answer for an
+ *				offline CPU.
  */
 struct ne_cpu_pool {
 	cpumask_var_t	*avail_threads_per_core;
 	struct mutex	mutex;
 	unsigned int	nr_parent_vm_cores;
 	int		numa_node;
+	int		*core_nid;
 };
 
 static struct ne_cpu_pool ne_cpu_pool = {
@@ -155,21 +170,24 @@ struct ne_phys_contig_mem_regions {
  * ne_free_core_slots() - Free an array of cpumasks that holds the threads of
  *			  full CPU cores.
  * @threads_per_core:	The array with one cpumask per full CPU core.
- * @nr_cores:		The size of the array.
+ * @core_nid:		The array with the NUMA node of each core slot.
+ * @nr_cores:		The size of the arrays.
  *
  * Context: Process context.
  */
-static void ne_free_core_slots(cpumask_var_t *threads_per_core, unsigned int nr_cores)
+static void ne_free_core_slots(cpumask_var_t *threads_per_core, int *core_nid,
+			       unsigned int nr_cores)
 {
 	unsigned int i = 0;
 
-	if (!threads_per_core)
-		return;
+	if (threads_per_core) {
+		for (i = 0; i < nr_cores; i++)
+			free_cpumask_var(threads_per_core[i]);
 
-	for (i = 0; i < nr_cores; i++)
-		free_cpumask_var(threads_per_core[i]);
+		kfree(threads_per_core);
+	}
 
-	kfree(threads_per_core);
+	kfree(core_nid);
 }
 
 /**
@@ -198,23 +216,27 @@ static void ne_online_core_slots(cpumask_var_t *threads_per_core, unsigned int n
 /**
  * ne_detach_cpu_pool() - Take the CPU pool out of the driver's view.
  * @threads_per_core:	Returns the array with one cpumask per core of the pool.
- * @nr_cores:		Returns the size of the array.
+ * @core_nid:		Returns the array with the NUMA node of each core slot.
+ * @nr_cores:		Returns the size of both arrays.
  *
- * The caller owns the returned array: it onlines the CPUs and frees the array
- * once no reader can see the pool anymore.
+ * The caller owns the returned arrays: it onlines the CPUs and frees the
+ * arrays once no reader can see the pool anymore.
  *
  * Context: Process context.
  */
-static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *nr_cores)
+static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, int **core_nid,
+			       unsigned int *nr_cores)
 {
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	*threads_per_core = ne_cpu_pool.avail_threads_per_core;
+	*core_nid = ne_cpu_pool.core_nid;
 	*nr_cores = ne_cpu_pool.nr_parent_vm_cores;
 
 	ne_cpu_pool.avail_threads_per_core = NULL;
+	ne_cpu_pool.core_nid = NULL;
 	ne_cpu_pool.nr_parent_vm_cores = 0;
-	ne_cpu_pool.numa_node = -1;
+	ne_cpu_pool.numa_node = NUMA_NO_NODE;
 
 	mutex_unlock(&ne_cpu_pool.mutex);
 }
@@ -224,7 +246,8 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
  *			   a slot of the NE CPU pool arrays.
  * @cpu_pool:	The CPU pool as parsed out of the ne_cpus parameter.
  * @slots:	Returns the array with one cpumask per core of the pool.
- * @nr_cores:	Returns the size of the array.
+ * @nids:	Returns the array with the NUMA node of each core slot.
+ * @nr_cores:	Returns the size of both arrays.
  *
  * The slots preserve the CPU topology of the pool once its CPUs are offlined.
  * topology_core_id() is package-local on x86, so two cores in different
@@ -241,7 +264,8 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, unsigned int *n
  * * Negative return value on failure.
  */
 static int ne_build_core_slots(const struct cpumask *cpu_pool,
-			       cpumask_var_t **slots, unsigned int *nr_cores)
+			       cpumask_var_t **slots, int **nids,
+			       unsigned int *nr_cores)
 {
 	unsigned int cpu = 0;
 	unsigned int cpu_sibling = 0;
@@ -249,6 +273,7 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 	unsigned int next_core_idx = 0;
 	unsigned int nr = 0;
 	cpumask_var_t *threads_per_core = NULL;
+	int *core_nid = NULL;
 	cpumask_var_t processed;
 	int rc = -ENOMEM;
 
@@ -268,6 +293,10 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 	if (!threads_per_core)
 		goto free_processed;
 
+	core_nid = kmalloc_objs(*core_nid, nr);
+	if (!core_nid)
+		goto free_slots;
+
 	for (i = 0; i < nr; i++)
 		if (!zalloc_cpumask_var(&threads_per_core[i], GFP_KERNEL))
 			goto free_slots;
@@ -286,18 +315,21 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 			cpumask_set_cpu(cpu_sibling, processed);
 		}
 
+		core_nid[next_core_idx] = cpu_to_node(cpu);
+
 		next_core_idx++;
 	}
 
 	free_cpumask_var(processed);
 
 	*slots = threads_per_core;
+	*nids = core_nid;
 	*nr_cores = nr;
 
 	return 0;
 
 free_slots:
-	ne_free_core_slots(threads_per_core, nr);
+	ne_free_core_slots(threads_per_core, core_nid, nr);
 free_processed:
 	free_cpumask_var(processed);
 
@@ -329,9 +361,12 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	unsigned int cpu = 0;
 	unsigned int cpu_sibling = 0;
 	unsigned int nr_parent_vm_cores = 0;
-	int numa_node = -1;
+	bool have_node = false;
+	bool multi_node = false;
+	int numa_node = NUMA_NO_NODE;
 	int rc = -EINVAL;
 	cpumask_var_t *threads_per_core = NULL;
+	int *core_nid = NULL;
 
 	cpus_read_lock();
 
@@ -359,29 +394,34 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 		}
 
 	/*
-	 * Check if the CPUs from the NE CPU pool are from the same NUMA node.
+	 * Determine the NUMA node of the CPUs in the pool. If the pool spans
+	 * multiple NUMA nodes, set numa_node to NUMA_NO_NODE; the pool is then
+	 * treated as node-agnostic for placement and memory-locality checks.
+	 * A CPU that reports no node at all is refused, because otherwise such
+	 * a CPU would join a single-node pool and turn it into a spanning one.
 	 */
-	for_each_cpu(cpu, cpu_pool)
-		if (numa_node < 0) {
-			numa_node = cpu_to_node(cpu);
-			if (numa_node < 0) {
-				pr_err("%s: Invalid NUMA node %d\n",
-				       ne_misc_dev.name, numa_node);
+	for_each_cpu(cpu, cpu_pool) {
+		int nid = cpu_to_node(cpu);
 
-				rc = -EINVAL;
+		if (nid < 0) {
+			pr_err("%s: CPU %d reports no NUMA node\n",
+			       ne_misc_dev.name, cpu);
 
-				goto unlock_hotplug;
-			}
-		} else {
-			if (numa_node != cpu_to_node(cpu)) {
-				pr_err("%s: CPUs with different NUMA nodes\n",
-				       ne_misc_dev.name);
+			rc = -EINVAL;
 
-				rc = -EINVAL;
+			goto unlock_hotplug;
+		}
 
-				goto unlock_hotplug;
-			}
+		if (!have_node) {
+			numa_node = nid;
+			have_node = true;
+		} else if (numa_node != nid) {
+			multi_node = true;
 		}
+	}
+
+	if (multi_node)
+		numa_node = NUMA_NO_NODE;
 
 	/*
 	 * Check if CPU 0 and its siblings are included in the provided CPU pool
@@ -424,7 +464,8 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 		}
 	}
 
-	rc = ne_build_core_slots(cpu_pool, &threads_per_core, &nr_parent_vm_cores);
+	rc = ne_build_core_slots(cpu_pool, &threads_per_core, &core_nid,
+				 &nr_parent_vm_cores);
 	if (rc < 0)
 		goto unlock_hotplug;
 
@@ -456,6 +497,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	ne_cpu_pool.avail_threads_per_core = threads_per_core;
+	ne_cpu_pool.core_nid = core_nid;
 	ne_cpu_pool.nr_parent_vm_cores = nr_parent_vm_cores;
 	ne_cpu_pool.numa_node = numa_node;
 
@@ -466,7 +508,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 online_cpus:
 	for_each_cpu(cpu, cpu_pool)
 		add_cpu(cpu);
-	ne_free_core_slots(threads_per_core, nr_parent_vm_cores);
+	ne_free_core_slots(threads_per_core, core_nid, nr_parent_vm_cores);
 
 	return rc;
 
@@ -487,16 +529,17 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 static void ne_teardown_cpu_pool(void)
 {
 	cpumask_var_t *threads_per_core = NULL;
+	int *core_nid = NULL;
 	unsigned int nr_cores = 0;
 
-	ne_detach_cpu_pool(&threads_per_core, &nr_cores);
+	ne_detach_cpu_pool(&threads_per_core, &core_nid, &nr_cores);
 
 	if (!threads_per_core)
 		return;
 
 	ne_online_core_slots(threads_per_core, nr_cores);
 
-	ne_free_core_slots(threads_per_core, nr_cores);
+	ne_free_core_slots(threads_per_core, core_nid, nr_cores);
 }
 
 /**
@@ -534,6 +577,7 @@ static int ne_replace_cpu_pool(const char *val, const struct kernel_param *kp)
 	cpumask_var_t old_pool;
 	struct ne_pci_dev *ne_pci_dev = NULL;
 	cpumask_var_t *threads_per_core = NULL;
+	int *core_nid = NULL;
 	unsigned int nr_cores = 0;
 	int rc = -EINVAL;
 
@@ -608,7 +652,7 @@ static int ne_replace_cpu_pool(const char *val, const struct kernel_param *kp)
 	 */
 	ne_snapshot_cpu_pool(old_pool);
 
-	ne_detach_cpu_pool(&threads_per_core, &nr_cores);
+	ne_detach_cpu_pool(&threads_per_core, &core_nid, &nr_cores);
 
 	if (ne_pci_dev)
 		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
@@ -618,7 +662,7 @@ static int ne_replace_cpu_pool(const char *val, const struct kernel_param *kp)
 	if (threads_per_core) {
 		ne_online_core_slots(threads_per_core, nr_cores);
 
-		ne_free_core_slots(threads_per_core, nr_cores);
+		ne_free_core_slots(threads_per_core, core_nid, nr_cores);
 	}
 
 	rc = ne_setup_cpu_pool(cpu_pool);
@@ -729,7 +773,13 @@ static bool ne_donated_cpu(struct ne_enclave *ne_enclave, unsigned int cpu)
 /**
  * ne_get_unused_core_from_cpu_pool() - Get the id of a full core from the
  *					NE CPU pool.
- * @void:	No parameters provided.
+ * @nid:	Required NUMA node for the core, or NUMA_NO_NODE for no
+ *		node constraint.
+ *
+ * When @nid names a specific node, only a free core whose CPUs are
+ * on that node is returned; if none is available the function returns -1
+ * rather than spilling onto another node. When @nid is NUMA_NO_NODE, any
+ * free core is returned.
  *
  * Context: Process context. This function is called with the ne_enclave and
  *	    ne_cpu_pool mutexes held.
@@ -737,19 +787,19 @@ static bool ne_donated_cpu(struct ne_enclave *ne_enclave, unsigned int cpu)
  * * Core id.
  * * -1 if no CPU core available in the pool.
  */
-static int ne_get_unused_core_from_cpu_pool(void)
+static int ne_get_unused_core_from_cpu_pool(int nid)
 {
-	int core_id = -1;
 	unsigned int i = 0;
 
-	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
-		if (!cpumask_empty(ne_cpu_pool.avail_threads_per_core[i])) {
-			core_id = i;
-
-			break;
-		}
+	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++) {
+		if (cpumask_empty(ne_cpu_pool.avail_threads_per_core[i]))
+			continue;
+		if (nid != NUMA_NO_NODE && ne_cpu_pool.core_nid[i] != nid)
+			continue;
+		return i;
+	}
 
-	return core_id;
+	return -1;
 }
 
 /**
@@ -806,39 +856,62 @@ static int ne_set_enclave_threads_per_core(struct ne_enclave *ne_enclave,
  *				sibling of a new CPU core.
  * @ne_enclave :	Private data associated with the current enclave.
  * @vcpu_id:		vCPU to get from the NE CPU pool.
+ * @nid:		Required NUMA node for a newly taken core, or
+ *			NUMA_NO_NODE for no node constraint. A core already
+ *			held by the enclave is subject to the same
+ *			constraint, so that a run of requests for one node
+ *			does not hand back a sibling on another.
  *
- * Context: Process context. This function is called with the ne_enclave mutex held.
+ * The sibling walk reads ne_enclave->threads_per_core[] and
+ * ne_cpu_pool.core_nid[] at the same index, and stays below the smaller of
+ * their two lengths.
+ *
+ * Context: Process context. This function is called with the ne_enclave mutex
+ *	    held, and takes the ne_cpu_pool mutex over the sibling walk and the
+ *	    new-core path.
  * Return:
  * * 0 on success.
  * * Negative return value on failure.
  */
-static int ne_get_cpu_from_cpu_pool(struct ne_enclave *ne_enclave, u32 *vcpu_id)
+static int ne_get_cpu_from_cpu_pool(struct ne_enclave *ne_enclave, u32 *vcpu_id,
+				    int nid)
 {
+	unsigned int nr_cores = 0;
 	int core_id = -1;
 	unsigned int cpu = 0;
 	unsigned int i = 0;
 	int rc = -EINVAL;
 
+	mutex_lock(&ne_cpu_pool.mutex);
+
+	nr_cores = min(ne_enclave->nr_parent_vm_cores,
+		       ne_cpu_pool.nr_parent_vm_cores);
+
 	/*
 	 * If previously allocated a thread of a core to this enclave, first
 	 * check remaining sibling(s) for new CPU allocations, so that full
-	 * CPU cores are used for the enclave.
+	 * CPU cores are used for the enclave. Cores on a node other than the
+	 * requested one are skipped, so a run of requests for one node does
+	 * not hand back a sibling on another.
 	 */
-	for (i = 0; i < ne_enclave->nr_parent_vm_cores; i++)
+	for (i = 0; i < nr_cores; i++) {
+		if (nid != NUMA_NO_NODE && ne_cpu_pool.core_nid[i] != nid)
+			continue;
+
 		for_each_cpu(cpu, ne_enclave->threads_per_core[i])
 			if (!ne_donated_cpu(ne_enclave, cpu)) {
 				*vcpu_id = cpu;
+				rc = 0;
 
-				return 0;
+				goto unlock_mutex;
 			}
-
-	mutex_lock(&ne_cpu_pool.mutex);
+	}
 
 	/*
 	 * If no remaining siblings, get a core from the NE CPU pool and keep
 	 * track of all the threads in the enclave threads per core data structure.
 	 */
-	core_id = ne_get_unused_core_from_cpu_pool();
+	core_id = ne_get_unused_core_from_cpu_pool(nid);
 
 	rc = ne_set_enclave_threads_per_core(ne_enclave, core_id, *vcpu_id);
 	if (rc < 0)
@@ -1066,7 +1139,8 @@ static int ne_sanity_check_user_mem_region_page(struct ne_enclave *ne_enclave,
 		return -NE_ERR_INVALID_PAGE_SIZE;
 	}
 
-	if (ne_enclave->numa_node != page_to_nid(mem_region_page)) {
+	if (ne_enclave->numa_node != NUMA_NO_NODE &&
+	    ne_enclave->numa_node != page_to_nid(mem_region_page)) {
 		dev_err_ratelimited(ne_misc_dev.this_device,
 				    "Page is not from NUMA node %d\n",
 				    ne_enclave->numa_node);
@@ -1434,7 +1508,8 @@ static long ne_enclave_do_ioctl(struct file *file, unsigned int cmd, unsigned lo
 
 		if (!vcpu_id) {
 			/* Use the CPU pool for choosing a CPU for the enclave. */
-			rc = ne_get_cpu_from_cpu_pool(ne_enclave, &vcpu_id);
+			rc = ne_get_cpu_from_cpu_pool(ne_enclave, &vcpu_id,
+						      NUMA_NO_NODE);
 			if (rc < 0) {
 				dev_err_ratelimited(ne_misc_dev.this_device,
 						    "Error in get CPU from pool [rc=%d]\n",
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index 283c17558f2a3..23a783bab3d2f 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -54,7 +54,10 @@ struct ne_mem_region {
  *				per full CPU core in the NE CPU pool the enclave
  *				was created from.
  * @nr_vcpus:			Number of vcpus associated with the enclave.
- * @numa_node:			NUMA node of the enclave memory and CPUs.
+ * @numa_node:			NUMA node of the enclave memory and CPUs, or
+ *				NUMA_NO_NODE if the CPU pool it was created from
+ *				spans nodes, in which case its memory is not held
+ *				to a node.
  * @slot_uid:			Slot unique id mapped to the enclave.
  * @state:			Enclave state, updated during enclave lifetime.
  * @threads_per_core:		Enclave full CPU cores array. Each cpumask in the
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index e808f5ba124d4..206546f24748e 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -26,8 +26,8 @@
  *		  https://www.kernel.org/doc/html/latest/admin-guide/kernel-parameters.html
  *		  CPU 0 and its siblings have to remain available for the
  *		  primary / parent VM, so they cannot be set for enclaves. Full
- *		  CPU core(s), from the same NUMA node, need(s) to be included
- *		  in the CPU pool.
+ *		  CPU core(s) need(s) to be included in the CPU pool. The
+ *		  pool may span NUMA nodes.
  *
  * Context: Process context.
  * Return:
@@ -50,8 +50,9 @@
  * NE_ADD_VCPU - The command is used to set a vCPU for an enclave. The vCPU can
  *		 be auto-chosen from the NE CPU pool or it can be set by the
  *		 caller, with the note that it needs to be available in the NE
- *		 CPU pool. Full CPU core(s), from the same NUMA node, need(s) to
- *		 be associated with an enclave.
+ *		 CPU pool. Full CPU core(s) need(s) to be associated with an
+ *		 enclave. When the CPU pool spans NUMA nodes, the cores of
+ *		 one enclave can be from different nodes.
  *		 The vCPU id is an input / output parameter. If its value is 0,
  *		 then a CPU is chosen from the enclave CPU pool and returned via
  *		 this parameter.
@@ -108,8 +109,11 @@
 /**
  * NE_SET_USER_MEMORY_REGION - The command is used to set a memory region for an
  *			       enclave, given the allocated memory from the
- *			       userspace. Enclave memory needs to be from the
- *			       same NUMA node as the enclave CPUs.
+ *			       userspace. When the CPU pool sits on one
+ *			       NUMA node, enclave memory needs to be from
+ *			       that node. An enclave built out of a pool
+ *			       that spans nodes has no node of its own, and
+ *			       its memory can come from any node.
  *			       The user memory region is an input parameter. It
  *			       includes info provided by the caller - flags,
  *			       memory size and userspace address.
@@ -138,7 +142,9 @@
  * * NE_ERR_MEM_NOT_HUGE_PAGE		- The memory region is not backed by
  *					  huge pages.
  * * NE_ERR_MEM_DIFFERENT_NUMA_NODE	- The memory region is not from the same
- *					  NUMA node as the CPUs.
+ *					  NUMA node as the CPUs. Not returned
+ *					  for an enclave whose CPU pool spans
+ *					  nodes.
  * * NE_ERR_MEM_MAX_REGIONS		- The number of memory regions set for
  *					  the enclave reached maximum.
  * * NE_ERR_INVALID_PAGE_SIZE		- The memory region is not backed by
@@ -223,6 +229,8 @@
 /**
  * NE_ERR_MEM_DIFFERENT_NUMA_NODE - The user space memory region is backed by
  *				    pages from different NUMA nodes than the CPUs.
+ *				    Not returned for an enclave whose CPU pool
+ *				    spans nodes.
  */
 #define NE_ERR_MEM_DIFFERENT_NUMA_NODE		(264)
 /**
diff --git a/samples/nitro_enclaves/ne_ioctl_sample.c b/samples/nitro_enclaves/ne_ioctl_sample.c
index 765b131c73190..84caf5e66fcbd 100644
--- a/samples/nitro_enclaves/ne_ioctl_sample.c
+++ b/samples/nitro_enclaves/ne_ioctl_sample.c
@@ -11,9 +11,10 @@
  * -----
  *
  * Load the nitro_enclaves module, setting also the enclave CPU pool. The
- * enclave CPUs need to be full cores from the same NUMA node. CPU 0 and its
- * siblings have to remain available for the primary / parent VM, so they
- * cannot be included in the enclave CPU pool.
+ * enclave CPUs need to be full cores. They come from the same NUMA node
+ * unless the CPU pool spans several of them. CPU 0 and its siblings have to
+ * remain available for the primary / parent VM, so they cannot be included
+ * in the enclave CPU pool.
  *
  * See the cpu list section from the kernel documentation.
  * https://www.kernel.org/doc/html/latest/admin-guide/kernel-parameters.html#cpu-lists
@@ -41,7 +42,8 @@
  *	dmesg
  *
  * Setup hugetlbfs huge pages. The memory needs to be from the same NUMA node as
- * the enclave CPUs.
+ * the enclave CPUs, unless the CPU pool spans nodes, in which case the enclave
+ * is not held to a node and its memory can come from any of them.
  *
  * https://www.kernel.org/doc/html/latest/admin-guide/mm/hugetlbpage.html
  *
-- 
2.47.1

