Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.12.53.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416255;
	b=LIkCX6tBhTHSEOQkdZ/5Ks1E07XjW800hGsuPEyvmV18MmY8Zua7ppfzBn5BEypeY/9g
	 H2fzkNjNVgUOFG3NXiluFGUvracaVbxEh0lyvyos0VMSgSTWJ/V3AmbpBxKH+ZH7UjJl8
	 Nfeb0m3tK0zW9yH4h/khrV3Z7xVZAo3I1L2Str0mfbWPUk6toMRVGUoRTE9YBLZGyIg/k
	 /X2CnB1SEiXI9aOShGwhjtPxvMeK0wbQGjYxFOyA2X7ZlUkDQRh/avAfYM0+XoASojk5u
	 frm7CMCaujqMzKV+qwcKUHJyHeVpJIzlTMwtn9jp21XFTYxdREHbZxcLyZ9RjB3YdkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416255;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=JoB91LZ5rL6l6K1TSW2rLD97KhnAt+sMPx8M09y2O68=;
	b=pCcw169NHhWvG6Pw5kb6ZYnSa46g5zNzSYw59rVjKDBJrr4jHBPVouC24sDN7TZugtku
	 BaTiSl+/IMQRtwIEfpr2mh2ODyQ+7drKqQJn+MiRRUTffsi3FynfSonRNmn5Q5YPLq6H3
	 OXaudkgEdDDmymY+93118QpVVXflOTJumSETiZUWM+0qbsfjplDT7Oi+VuQr5UKLuAosh
	 QnBXB7DYXHz5r/jMNpF+c+hWtVmYHZjcy2/l5bcUjg8yVexGeN+mIKt1TSfbtKsQW9cWp
	 FgbCqbbKRKY3bJn1M4PIm/KWVrVjy8C1sJiYf1TAukC2jRpqhTcJrNl6Drzw/ZZawLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=lp9fk0w0;
	arc=none smtp.remote-ip=52.12.53.23
Received: from pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.12.53.23])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D203606A31F;
	Wed, 16 Dec 2026 10:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D203606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=lp9fk0w0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797416255; x=1828952255;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=JoB91LZ5rL6l6K1TSW2rLD97KhnAt+sMPx8M09y2O68=;
  b=lp9fk0w0/jXP78KxxB0icxusnxTMakCtoA2fzRc/UargoWSVwmtpBbrA
   kyod5pUze52ZJVFt/Q0B3Feoay8r+/9lG4kLGcl6ONtDiCTRde93BqEgZ
   NsB323rIYTNcSqD3qWZHrtOM08gK0vrRjfF8yZ5UQ37345KYiy78VIyfj
   jGf8ACiK363VHDd+Vupp1NYEem5dq+RK1Hu7yLUDo+Lc/u+Y4nJRruNdU
   BigSxBPlFrPD231Hz3V9Qgd6zalnIvpdjAzEK++hZs+kt0GodmgtaoclT
   Ww4cMztn2cScER6/jXamOyh6Cffa76imzCbKURnZ/xF+FQ2MxquHDj9ps
   Q==;
X-CSE-ConnectionGUID: ehCpH+A2SlSMHyP1gPLXsA==
X-CSE-MsgGUID: uqqCJRu3RbaO09wjiGhW7g==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="36967893"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-010.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:17:34 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:1644]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id 66dfce45-cc40-496a-9816-b5d5481c8d08; Wed, 16 Dec 2026 10:17:34 +0000 (UTC)
X-Farcaster-Flow-ID: 66dfce45-cc40-496a-9816-b5d5481c8d08
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:17:33 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:17:28 +0000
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
Subject: [PATCH v2 37/40] nitro_enclaves: Add NE_ENCLAVE_CPU_OVERCOMMIT_MODE
Date: Wed, 16 Dec 2026 09:55:13 +0000
Message-ID: <4c23890bf614cdc762281af3a6fc6047da54e8a6.1797067768.git.graf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Nitro Sandboxes relax the dedicated-vCPU requirement and allow a sandbox
to opt-in to CPU overcommitment. When active, the hypervisor performs
vCPU scheduling of sandbox vCPUs (vCores really) on top of the parent's
vCPUs.

Add the NE_ENCLAVE_CPU_OVERCOMMIT_MODE flag and relax the dedicated CPU
validation and pooling logic when the mode is active.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Adapt to the CPU pool fixes that build the pool before publishing it

 Documentation/virt/ne_overview.rst        |  15 +-
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 293 +++++++++++++++++++---
 drivers/virt/nitro_enclaves/ne_misc_dev.h |   1 +
 include/uapi/linux/nitro_enclaves.h       |  45 +++-
 4 files changed, 314 insertions(+), 40 deletions(-)

diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_overview.rst
index 5984fd32ec07a..3aa33d3f06cf2 100644
--- a/Documentation/virt/ne_overview.rst
+++ b/Documentation/virt/ne_overview.rst
@@ -113,10 +113,23 @@ each node in turn, and sets numa_node to NE_NUMA_ANY when it does not
 care. Both start from a free thread of a core the enclave already holds,
 and only take a new core once there is none.
 
+A slot allocated with NE_ENCLAVE_CPU_OVERCOMMIT_MODE has its vCPUs
+scheduled by the host alongside the parent's own and takes no core out of
+the pool, so the pool is not consulted for it. Both NE_ADD_VCPU and
+NE_ADD_ANY_VCPU choose an id the enclave does not hold yet, and the host
+schedules the vCPU alongside the parent CPU that id names, so the node
+NE_ADD_ANY_VCPU takes still places it, and a node with no free id left
+fails the request. Both prefer a free id whose SMT sibling the enclave
+already holds, so its vCPUs share cores as they do with a pool, and
+otherwise take the lowest free id. A parent that never set a pool up runs
+such an enclave.
+
 The node says where cores come from. NE_ALLOC_MEMORY takes its own node;
 see `Memory pool`_. An enclave built out of a pool that spans
 nodes has no node of its own, so the rule that its memory be on that node
-does not apply to it and its memory can come from any node.
+does not apply to it and its memory can come from any node. A slot
+allocated with NE_ENCLAVE_CPU_OVERCOMMIT_MODE holds no core at all, so it
+has no node of its own either.
 
 The pool occupancy is readable under
 /sys/devices/virtual/misc/nitro_enclaves/cpu_pool/, and per node under
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index c54a3aa1fd3be..b720f00971bf3 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -272,6 +272,12 @@ static const struct kernel_param *ne_cpus_kp;
  *				ne_setup_cpu_pool() offlines them, because
  *				cpu_to_node() is not documented to answer for an
  *				offline CPU.
+ * @core_cpus:			The threads of each core slot, indexed the same
+ *				way as @avail_threads_per_core. Unlike that
+ *				array it does not change while the pool is set
+ *				up, so it names the SMT siblings of a pool CPU
+ *				while the CPU is offline and
+ *				topology_sibling_cpumask() no longer names them.
  * @node_cpus:			The threads of the pool on each NUMA node, indexed
  *				by node id and sized by nr_node_ids. It partitions
  *				@total_cpus: a thread sits in the entry of the node
@@ -297,6 +303,7 @@ struct ne_cpu_pool {
 	unsigned int	nr_parent_vm_cores;
 	int		numa_node;
 	int		*core_nid;
+	cpumask_var_t	*core_cpus;
 	cpumask_var_t	*node_cpus;
 	struct cpumask	total_cpus;
 	struct cpumask	used_cpus;
@@ -645,12 +652,14 @@ struct ne_phys_contig_mem_regions {
  * @core_nid:		The array with the NUMA node of each core slot.
  * @node_cpus:		The array with the pool threads of each NUMA node, sized
  *			by nr_node_ids.
- * @nr_cores:		The size of the first two arrays.
+ * @core_cpus:		The array with all threads of each core slot.
+ * @nr_cores:		The size of the arrays not sized by nr_node_ids.
  *
  * Context: Process context.
  */
 static void ne_free_core_slots(cpumask_var_t *threads_per_core, int *core_nid,
-			       cpumask_var_t *node_cpus, unsigned int nr_cores)
+			       cpumask_var_t *node_cpus, cpumask_var_t *core_cpus,
+			       unsigned int nr_cores)
 {
 	unsigned int i = 0;
 	unsigned int nid = 0;
@@ -662,6 +671,13 @@ static void ne_free_core_slots(cpumask_var_t *threads_per_core, int *core_nid,
 		kfree(threads_per_core);
 	}
 
+	if (core_cpus) {
+		for (i = 0; i < nr_cores; i++)
+			free_cpumask_var(core_cpus[i]);
+
+		kfree(core_cpus);
+	}
+
 	if (node_cpus) {
 		for (nid = 0; nid < nr_node_ids; nid++)
 			free_cpumask_var(node_cpus[nid]);
@@ -700,7 +716,8 @@ static void ne_online_core_slots(cpumask_var_t *threads_per_core, unsigned int n
  * @threads_per_core:	Returns the array with one cpumask per core of the pool.
  * @core_nid:		Returns the array with the NUMA node of each core slot.
  * @node_cpus:		Returns the array with the pool threads of each NUMA node.
- * @nr_cores:		Returns the size of the first two arrays.
+ * @core_cpus:		Returns the array with all threads of each core slot.
+ * @nr_cores:		Returns the size of the arrays not sized by nr_node_ids.
  *
  * The caller owns the returned arrays: it onlines the CPUs and frees the
  * arrays once no reader can see the pool anymore.
@@ -708,18 +725,21 @@ static void ne_online_core_slots(cpumask_var_t *threads_per_core, unsigned int n
  * Context: Process context.
  */
 static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, int **core_nid,
-			       cpumask_var_t **node_cpus, unsigned int *nr_cores)
+			       cpumask_var_t **node_cpus, cpumask_var_t **core_cpus,
+			       unsigned int *nr_cores)
 {
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	*threads_per_core = ne_cpu_pool.avail_threads_per_core;
 	*core_nid = ne_cpu_pool.core_nid;
 	*node_cpus = ne_cpu_pool.node_cpus;
+	*core_cpus = ne_cpu_pool.core_cpus;
 	*nr_cores = ne_cpu_pool.nr_parent_vm_cores;
 
 	ne_cpu_pool.avail_threads_per_core = NULL;
 	ne_cpu_pool.core_nid = NULL;
 	ne_cpu_pool.node_cpus = NULL;
+	ne_cpu_pool.core_cpus = NULL;
 	ne_cpu_pool.nr_parent_vm_cores = 0;
 	ne_cpu_pool.numa_node = NUMA_NO_NODE;
 	cpumask_clear(&ne_cpu_pool.total_cpus);
@@ -735,7 +755,8 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, int **core_nid,
  * @slots:	Returns the array with one cpumask per core of the pool.
  * @nids:	Returns the array with the NUMA node of each core slot.
  * @nodes:	Returns the array with the pool threads of each NUMA node.
- * @nr_cores:	Returns the size of the first two arrays.
+ * @cores:	Returns the array with all threads of each core slot.
+ * @nr_cores:	Returns the size of the arrays not sized by nr_node_ids.
  *
  * The slots preserve the CPU topology of the pool once its CPUs are offlined.
  * topology_core_id() is package-local on x86, so two cores in different
@@ -753,7 +774,8 @@ static void ne_detach_cpu_pool(cpumask_var_t **threads_per_core, int **core_nid,
  */
 static int ne_build_core_slots(const struct cpumask *cpu_pool,
 			       cpumask_var_t **slots, int **nids,
-			       cpumask_var_t **nodes, unsigned int *nr_cores)
+			       cpumask_var_t **nodes, cpumask_var_t **cores,
+			       unsigned int *nr_cores)
 {
 	unsigned int cpu = 0;
 	unsigned int cpu_sibling = 0;
@@ -764,6 +786,7 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 	cpumask_var_t *threads_per_core = NULL;
 	int *core_nid = NULL;
 	cpumask_var_t *node_cpus = NULL;
+	cpumask_var_t *core_cpus = NULL;
 	cpumask_var_t processed;
 	int core_node = 0;
 	int rc = -ENOMEM;
@@ -788,6 +811,10 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 	if (!core_nid)
 		goto free_slots;
 
+	core_cpus = kzalloc_objs(*core_cpus, nr);
+	if (!core_cpus)
+		goto free_slots;
+
 	node_cpus = kzalloc_objs(*node_cpus, nr_node_ids);
 	if (!node_cpus)
 		goto free_slots;
@@ -797,7 +824,8 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 			goto free_slots;
 
 	for (i = 0; i < nr; i++)
-		if (!zalloc_cpumask_var(&threads_per_core[i], GFP_KERNEL))
+		if (!zalloc_cpumask_var(&threads_per_core[i], GFP_KERNEL) ||
+		    !zalloc_cpumask_var(&core_cpus[i], GFP_KERNEL))
 			goto free_slots;
 
 	cpumask_clear(processed);
@@ -814,6 +842,9 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 			cpumask_set_cpu(cpu_sibling, processed);
 		}
 
+		cpumask_copy(core_cpus[next_core_idx],
+			     threads_per_core[next_core_idx]);
+
 		core_node = cpu_to_node(cpu);
 
 		core_nid[next_core_idx] = core_node;
@@ -828,12 +859,13 @@ static int ne_build_core_slots(const struct cpumask *cpu_pool,
 	*slots = threads_per_core;
 	*nids = core_nid;
 	*nodes = node_cpus;
+	*cores = core_cpus;
 	*nr_cores = nr;
 
 	return 0;
 
 free_slots:
-	ne_free_core_slots(threads_per_core, core_nid, node_cpus, nr);
+	ne_free_core_slots(threads_per_core, core_nid, node_cpus, core_cpus, nr);
 free_processed:
 	free_cpumask_var(processed);
 
@@ -872,6 +904,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	cpumask_var_t *threads_per_core = NULL;
 	int *core_nid = NULL;
 	cpumask_var_t *node_cpus = NULL;
+	cpumask_var_t *core_cpus = NULL;
 
 	cpus_read_lock();
 
@@ -971,7 +1004,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	}
 
 	rc = ne_build_core_slots(cpu_pool, &threads_per_core, &core_nid,
-				 &node_cpus, &nr_parent_vm_cores);
+				 &node_cpus, &core_cpus, &nr_parent_vm_cores);
 	if (rc < 0)
 		goto unlock_hotplug;
 
@@ -1005,6 +1038,7 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 	ne_cpu_pool.avail_threads_per_core = threads_per_core;
 	ne_cpu_pool.core_nid = core_nid;
 	ne_cpu_pool.node_cpus = node_cpus;
+	ne_cpu_pool.core_cpus = core_cpus;
 	ne_cpu_pool.nr_parent_vm_cores = nr_parent_vm_cores;
 	cpumask_copy(&ne_cpu_pool.total_cpus, cpu_pool);
 	cpumask_clear(&ne_cpu_pool.used_cpus);
@@ -1017,7 +1051,8 @@ static int ne_setup_cpu_pool(const struct cpumask *cpu_pool)
 online_cpus:
 	for_each_cpu(cpu, cpu_pool)
 		add_cpu(cpu);
-	ne_free_core_slots(threads_per_core, core_nid, node_cpus, nr_parent_vm_cores);
+	ne_free_core_slots(threads_per_core, core_nid, node_cpus, core_cpus,
+			   nr_parent_vm_cores);
 
 	return rc;
 
@@ -1040,16 +1075,19 @@ static void ne_teardown_cpu_pool(void)
 	cpumask_var_t *threads_per_core = NULL;
 	int *core_nid = NULL;
 	cpumask_var_t *node_cpus = NULL;
+	cpumask_var_t *core_cpus = NULL;
 	unsigned int nr_cores = 0;
 
-	ne_detach_cpu_pool(&threads_per_core, &core_nid, &node_cpus, &nr_cores);
+	ne_detach_cpu_pool(&threads_per_core, &core_nid, &node_cpus, &core_cpus,
+			   &nr_cores);
 
 	if (!threads_per_core)
 		return;
 
 	ne_online_core_slots(threads_per_core, nr_cores);
 
-	ne_free_core_slots(threads_per_core, core_nid, node_cpus, nr_cores);
+	ne_free_core_slots(threads_per_core, core_nid, node_cpus, core_cpus,
+			   nr_cores);
 }
 
 /**
@@ -1089,6 +1127,7 @@ static int ne_replace_cpu_pool(const char *val, const struct kernel_param *kp)
 	cpumask_var_t *threads_per_core = NULL;
 	int *core_nid = NULL;
 	cpumask_var_t *node_cpus = NULL;
+	cpumask_var_t *core_cpus = NULL;
 	unsigned int nr_cores = 0;
 	unsigned int nr_enclaves = 0;
 	int rc = -EINVAL;
@@ -1168,7 +1207,8 @@ static int ne_replace_cpu_pool(const char *val, const struct kernel_param *kp)
 	 */
 	ne_snapshot_cpu_pool(old_pool);
 
-	ne_detach_cpu_pool(&threads_per_core, &core_nid, &node_cpus, &nr_cores);
+	ne_detach_cpu_pool(&threads_per_core, &core_nid, &node_cpus, &core_cpus,
+			   &nr_cores);
 
 	if (ne_pci_dev)
 		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
@@ -1178,7 +1218,8 @@ static int ne_replace_cpu_pool(const char *val, const struct kernel_param *kp)
 	if (threads_per_core) {
 		ne_online_core_slots(threads_per_core, nr_cores);
 
-		ne_free_core_slots(threads_per_core, core_nid, node_cpus, nr_cores);
+		ne_free_core_slots(threads_per_core, core_nid, node_cpus, core_cpus,
+				   nr_cores);
 	}
 
 	rc = ne_setup_cpu_pool(cpu_pool);
@@ -1286,6 +1327,118 @@ static bool ne_donated_cpu(struct ne_enclave *ne_enclave, unsigned int cpu)
 	return false;
 }
 
+/**
+ * ne_cpu_pool_core() - Find the core slot of a CPU in the NE CPU pool.
+ * @cpu:	CPU to look up.
+ *
+ * Context: Process context. This function is called with the ne_cpu_pool mutex
+ *	    held.
+ * Return:
+ * * Index of the core slot that holds @cpu.
+ * * -1 if @cpu is not in the pool.
+ */
+static int ne_cpu_pool_core(unsigned int cpu)
+{
+	unsigned int i = 0;
+
+	if (!cpumask_test_cpu(cpu, &ne_cpu_pool.total_cpus))
+		return -1;
+
+	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
+		if (cpumask_test_cpu(cpu, ne_cpu_pool.core_cpus[i]))
+			return i;
+
+	return -1;
+}
+
+/**
+ * ne_get_floating_vcpu_id() - Choose a vCPU id for a slot whose vCPUs the host
+ *				schedules.
+ * @ne_enclave :	Private data associated with the current enclave.
+ * @vcpu_id:		The chosen vCPU id, set on success.
+ * @lowest_id:		The lowest id the caller allows to be chosen.
+ * @nid:		The NUMA node the vCPU should land on, or NUMA_NO_NODE
+ *			for no preference.
+ *
+ * The host schedules such a vCPU wherever it schedules the parent's own
+ * threads, so no core is taken and there is no pool to take one out of. It
+ * reads the id as the parent CPU to schedule the vCPU alongside, so
+ * cpu_to_node() on the id says which node the vCPU lands on, and only a free
+ * id on @nid is chosen. A node with no free id fails instead of yielding an
+ * id on another node. Without NE_ENCLAVE_PCIE_NUMA_MODE the hypervisor
+ * refuses a slot whose vCPUs straddle nodes, and the caller would only learn
+ * that when it starts the enclave.
+ *
+ * A free id whose SMT sibling already holds one of the enclave's vCPUs comes
+ * first, so the vCPUs fill whole cores the way they do for a slot that takes
+ * its cores from the pool. Otherwise the lowest free id is chosen. The siblings
+ * and the node of a CPU in the NE CPU pool come from what the pool recorded
+ * while the CPU was online, because the pool may have taken it offline since.
+ * An id that is not a possible CPU names no host CPU and is only chosen when
+ * @nid is NUMA_NO_NODE.
+ *
+ * @lowest_id is 1 where the caller hands the id back in the same word it
+ * read the request from, since zero is the request there.
+ *
+ * Context: Process context. This function is called with the ne_enclave mutex held.
+ * Return:
+ * * 0 on success.
+ * * Negative return value on failure.
+ */
+static int ne_get_floating_vcpu_id(struct ne_enclave *ne_enclave, u32 *vcpu_id,
+				   unsigned int lowest_id, int nid)
+{
+	const struct cpumask *siblings;
+	unsigned int first = nr_cpu_ids;
+	unsigned int cpu;
+	int core;
+
+	mutex_lock(&ne_cpu_pool.mutex);
+
+	for (cpu = lowest_id; cpu < nr_cpu_ids; cpu++) {
+		if (cpumask_test_cpu(cpu, ne_enclave->vcpu_ids))
+			continue;
+
+		if (!cpu_possible(cpu)) {
+			if (nid != NUMA_NO_NODE)
+				continue;
+
+			if (first == nr_cpu_ids)
+				first = cpu;
+
+			continue;
+		}
+
+		core = ne_cpu_pool_core(cpu);
+		if (core >= 0)
+			siblings = ne_cpu_pool.core_cpus[core];
+		else
+			siblings = topology_sibling_cpumask(cpu);
+
+		if (nid != NUMA_NO_NODE &&
+		    (core >= 0 ? ne_cpu_pool.core_nid[core] : cpu_to_node(cpu)) != nid)
+			continue;
+
+		if (first == nr_cpu_ids)
+			first = cpu;
+
+		if (cpumask_intersects(ne_enclave->vcpu_ids, siblings))
+			break;
+	}
+
+	mutex_unlock(&ne_cpu_pool.mutex);
+
+	if (cpu >= nr_cpu_ids)
+		cpu = first;
+
+	if (cpu >= nr_cpu_ids)
+		return -NE_ERR_INVALID_VCPU;
+
+	*vcpu_id = cpu;
+
+	return 0;
+}
+
 /**
  * ne_get_unused_core_from_cpu_pool() - Get the id of a full core from the
  *					NE CPU pool.
@@ -2714,7 +2867,37 @@ static long ne_enclave_do_ioctl(struct file *file, unsigned int cmd, unsigned lo
 			return -NE_ERR_INVALID_VCPU;
 		}
 
-		if (!vcpu_id) {
+		if (ne_enclave->launch_flags & NE_ENCLAVE_CPU_OVERCOMMIT_MODE) {
+			/*
+			 * The pool hands out the parent VM cores a slot runs
+			 * its vCPUs on, and a slot the host schedules the vCPUs
+			 * of takes none, so the pool is not consulted for it.
+			 * An id of zero asks this kernel to choose, as it does
+			 * for any other slot; an enclave still cannot be given
+			 * the same id twice.
+			 */
+			if (!vcpu_id) {
+				rc = ne_get_floating_vcpu_id(ne_enclave, &vcpu_id,
+							     1, NUMA_NO_NODE);
+				if (rc < 0) {
+					dev_err_ratelimited(ne_misc_dev.this_device,
+							    "Error in choosing a vCPU id [rc=%d]\n",
+							    rc);
+
+					mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+					return rc;
+				}
+			} else if (ne_donated_cpu(ne_enclave, vcpu_id)) {
+				dev_err_ratelimited(ne_misc_dev.this_device,
+						    "CPU %d already used\n",
+						    vcpu_id);
+
+				mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+				return -NE_ERR_VCPU_ALREADY_USED;
+			}
+		} else if (!vcpu_id) {
 			/* Use the CPU pool for choosing a CPU for the enclave. */
 			rc = ne_get_cpu_from_cpu_pool(ne_enclave, &vcpu_id,
 						      NUMA_NO_NODE);
@@ -2959,15 +3142,38 @@ static long ne_enclave_do_ioctl(struct file *file, unsigned int cmd, unsigned lo
 			return -NE_ERR_NOT_IN_INIT_STATE;
 		}
 
-		rc = ne_get_cpu_from_cpu_pool(ne_enclave, &vcpu_id, args.numa_node);
-		if (rc < 0) {
-			dev_err_ratelimited(ne_misc_dev.this_device,
-					    "Error in get CPU from pool [rc=%d node=%d]\n",
-					    rc, args.numa_node);
+		if (ne_enclave->launch_flags & NE_ENCLAVE_CPU_OVERCOMMIT_MODE) {
+			/*
+			 * The host schedules the vCPUs of such a slot wherever
+			 * it schedules the parent's own threads, so the slot
+			 * takes no core out of the pool and the pool is not
+			 * consulted for it. It reads the id as the parent CPU
+			 * to schedule the vCPU alongside, so @numa_node still
+			 * says which node the vCPU lands on and the id is
+			 * chosen to match it.
+			 */
+			rc = ne_get_floating_vcpu_id(ne_enclave, &vcpu_id, 0,
+						     args.numa_node);
+			if (rc < 0) {
+				dev_err_ratelimited(ne_misc_dev.this_device,
+						    "Error in choosing a vCPU id [rc=%d]\n",
+						    rc);
 
-			mutex_unlock(&ne_enclave->enclave_info_mutex);
+				mutex_unlock(&ne_enclave->enclave_info_mutex);
 
-			return rc;
+				return rc;
+			}
+		} else {
+			rc = ne_get_cpu_from_cpu_pool(ne_enclave, &vcpu_id, args.numa_node);
+			if (rc < 0) {
+				dev_err_ratelimited(ne_misc_dev.this_device,
+						    "Error in get CPU from pool [rc=%d node=%d]\n",
+						    rc, args.numa_node);
+
+				mutex_unlock(&ne_enclave->enclave_info_mutex);
+
+				return rc;
+			}
 		}
 
 		rc = ne_add_vcpu_ioctl(ne_enclave, vcpu_id);
@@ -3581,22 +3787,31 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 flags,
 		slot_alloc_req.flags = flags;
 	}
 
-	mutex_lock(&ne_cpu_pool.mutex);
+	/*
+	 * The pool hands out the cores a slot runs its vCPUs on, and it has
+	 * none left once every core in it has had its threads taken, which is
+	 * also where a parent that never set one up starts. A slot the host
+	 * schedules the vCPUs of takes no core out of the pool, so what the
+	 * pool has left says nothing about it.
+	 */
+	if (!(flags & NE_ENCLAVE_CPU_OVERCOMMIT_MODE)) {
+		mutex_lock(&ne_cpu_pool.mutex);
 
-	for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
-		if (!cpumask_empty(ne_cpu_pool.avail_threads_per_core[i]))
-			break;
+		for (i = 0; i < ne_cpu_pool.nr_parent_vm_cores; i++)
+			if (!cpumask_empty(ne_cpu_pool.avail_threads_per_core[i]))
+				break;
 
-	if (i == ne_cpu_pool.nr_parent_vm_cores) {
-		dev_err_ratelimited(ne_misc_dev.this_device,
-				    "No CPUs available in CPU pool\n");
+		if (i == ne_cpu_pool.nr_parent_vm_cores) {
+			dev_err_ratelimited(ne_misc_dev.this_device,
+					    "No CPUs available in CPU pool\n");
 
-		mutex_unlock(&ne_cpu_pool.mutex);
+			mutex_unlock(&ne_cpu_pool.mutex);
 
-		return -NE_ERR_NO_CPUS_AVAIL_IN_POOL;
-	}
+			return -NE_ERR_NO_CPUS_AVAIL_IN_POOL;
+		}
 
-	mutex_unlock(&ne_cpu_pool.mutex);
+		mutex_unlock(&ne_cpu_pool.mutex);
+	}
 
 	ne_enclave = kzalloc_obj(*ne_enclave);
 	if (!ne_enclave)
@@ -3607,7 +3822,17 @@ static int ne_create_vm_ioctl(struct ne_pci_dev *ne_pci_dev, u64 flags,
 	mutex_lock(&ne_cpu_pool.mutex);
 
 	ne_enclave->nr_parent_vm_cores = ne_cpu_pool.nr_parent_vm_cores;
-	ne_enclave->numa_node = ne_cpu_pool.numa_node;
+
+	/*
+	 * The node an enclave takes its memory from is the node its cores
+	 * are on. A slot the host schedules the vCPUs of holds no core, so
+	 * it has no node of its own and its memory can come from any of
+	 * them.
+	 */
+	if (flags & NE_ENCLAVE_CPU_OVERCOMMIT_MODE)
+		ne_enclave->numa_node = NUMA_NO_NODE;
+	else
+		ne_enclave->numa_node = ne_cpu_pool.numa_node;
 
 	mutex_unlock(&ne_cpu_pool.mutex);
 
diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.h b/drivers/virt/nitro_enclaves/ne_misc_dev.h
index c8ec658553642..2c13a8cc7e5ec 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.h
@@ -27,6 +27,7 @@
 					 NE_ENCLAVE_PCIE_VSOCK_MODE | \
 					 NE_ENCLAVE_PCIE_VIRTIO_MODE | \
 					 NE_ENCLAVE_PCIE_HOTPLUG_MODE | \
+					 NE_ENCLAVE_CPU_OVERCOMMIT_MODE | \
 					 NE_ENCLAVE_PCIE_NUMA_MODE)
 
 struct cma;
diff --git a/include/uapi/linux/nitro_enclaves.h b/include/uapi/linux/nitro_enclaves.h
index bb4c53450eb03..fd56ac6d27629 100644
--- a/include/uapi/linux/nitro_enclaves.h
+++ b/include/uapi/linux/nitro_enclaves.h
@@ -96,6 +96,21 @@
  */
 #define NE_ENCLAVE_PCIE_HOTPLUG_MODE	(1u << 8)
 
+/**
+ * NE_ENCLAVE_CPU_OVERCOMMIT_MODE - Allocate a slot whose vCPUs the host
+ *				    schedules alongside the parent's own,
+ *				    instead of running them on cores taken out
+ *				    of the NE CPU pool. The pool is not consulted
+ *				    for such a slot: %NE_ADD_VCPU and
+ *				    %NE_ADD_ANY_VCPU both choose an id the enclave
+ *				    does not hold yet, and the host schedules the
+ *				    vCPU alongside the parent CPU that id names.
+ *				    Requires
+ *				    NE_ENCLAVE_PCIE_MODE and
+ *				    NE_ENCLAVE_PCIE_VIRTIO_MODE.
+ */
+#define NE_ENCLAVE_CPU_OVERCOMMIT_MODE	(1u << 11)
+
 /**
  * NE_ENCLAVE_PCIE_NUMA_MODE - Allocate a slot whose memory and vCPUs may come
  *			       from more than one host NUMA node. Without it the
@@ -162,7 +177,9 @@ struct ne_create_vm_args {
  * * ENOMEM				- Memory allocation failure for internal
  *					  bookkeeping variables.
  * * NE_ERR_NO_CPUS_AVAIL_IN_POOL	- No NE CPU pool set / no CPUs available
- *					  in the pool.
+ *					  in the pool, for a slot allocated
+ *					  without
+ *					  %NE_ENCLAVE_CPU_OVERCOMMIT_MODE.
  * * Error codes from get_unused_fd_flags() and anon_inode_getfile().
  * * Error codes from the NE PCI device request.
  */
@@ -177,7 +194,12 @@ struct ne_create_vm_args {
  *		 one enclave can be from different nodes.
  *		 The vCPU id is an input / output parameter. If its value is 0,
  *		 then a CPU is chosen from the enclave CPU pool and returned via
- *		 this parameter.
+ *		 this parameter. A slot allocated with
+ *		 %NE_ENCLAVE_CPU_OVERCOMMIT_MODE takes no CPU out of the pool,
+ *		 so the pool is not consulted for it: an id of 0 asks this
+ *		 kernel for one the enclave does not hold yet, preferring an
+ *		 id whose SMT sibling the enclave already holds, and the id
+ *		 it chooses is never 0.
  *		 The ioctl can be invoked on the enclave fd, before an enclave
  *		 is started.
  *
@@ -200,7 +222,9 @@ struct ne_create_vm_args {
  * * NE_ERR_NOT_IN_INIT_STATE		- The enclave is not in init state
  *					  (init = before being started).
  * * NE_ERR_INVALID_VCPU		- The provided vCPU is not in the available
- *					  CPUs range.
+ *					  CPUs range, or the slot was allocated
+ *					  with %NE_ENCLAVE_CPU_OVERCOMMIT_MODE and
+ *					  every id is taken.
  * * Error codes from the NE PCI device request.
  */
 #define NE_ADD_VCPU			_IOWR(0xAE, 0x21, __u32)
@@ -208,7 +232,9 @@ struct ne_create_vm_args {
 /**
  * struct ne_add_any_vcpu_args - Argument for %NE_ADD_ANY_VCPU.
  * @numa_node:	The NUMA node the vCPU has to come from, or %NE_NUMA_ANY for
- *		any node.
+ *		any node. For a slot allocated with
+ *		%NE_ENCLAVE_CPU_OVERCOMMIT_MODE it is the node the host
+ *		should schedule the vCPU on.
  * @vcpu_id:	The vCPU id the kernel chose, set on success. Ignored on
  *		input.
  */
@@ -231,7 +257,13 @@ struct ne_add_any_vcpu_args {
  *		     for each node in turn and stops when a node runs out.
  *		     @vcpu_id carries back the vCPU id the kernel chose, so
  *		     a caller collects the enclave's vCPU set as it builds
- *		     it.
+ *		     it. For a slot allocated with
+ *		     %NE_ENCLAVE_CPU_OVERCOMMIT_MODE the host schedules the
+ *		     vCPU rather than a core out of the pool running it, so
+ *		     the pool is not consulted and the chosen id is the
+ *		     parent CPU the host schedules it alongside. The kernel
+ *		     prefers an id whose SMT sibling the enclave already
+ *		     holds.
  *		     The ioctl can be invoked on the enclave fd, before an
  *		     enclave is started.
  *
@@ -251,6 +283,9 @@ struct ne_add_any_vcpu_args {
  *				  about and the excess is not all zero.
  * * NE_ERR_NOT_IN_INIT_STATE	- The enclave is not in init state (init =
  *				  before being started).
+ * * NE_ERR_INVALID_VCPU	- The slot was allocated with
+ *				  %NE_ENCLAVE_CPU_OVERCOMMIT_MODE and every id
+ *				  on @numa_node is taken.
  * * NE_ERR_NO_CPUS_AVAIL_IN_POOL - No CPUs available in the NE CPU pool on
  *				  @numa_node.
  * * NE_ERR_VCPU_INVALID_CPU_CORE - The core the pool handed back is outside
-- 
2.47.1

