Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010028;
	b=zm/ZmMVdP8ujoM3yS9VfxxdM3KOrWHjbaVUNr/0DSWc/GKdHK1QcvkGsK0enXg1ZZ/bN
	 fXtnA4vAb3Poy1BObXsuIJpWfnogi8fL7Ra6+xNKQPikErqNuQVPSlwTcqRncpdj0za8h
	 ngRDl1kbr2JHCotoZxVc/5XQwEnvKy6VNynwgqEmZCwoRL88Iwe0NE5+dGTS1GWAvKXRP
	 y5Fk8lGhg7EdphLHXbBkp8EjQoRvgbCKHuYrvUDYquJH5CQXFenICv/hE9j7XDbHps7kP
	 JmDBpDlKuPhfSzIG/n5aEcH07yuolHwMQ4LwseY1cbDzyoe7awyIwvHZ4YkQb6io4jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010028;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tr9GkDYtYy57kgbcP8L4YyxEEkTAoY0QE7m4YNvIfaA=;
	b=rLmVsEWB/6B+pjSiIibld1wWXxpK2w4IZ1+RmHDaDB5fwm9PcqVVurZgUT2E57bj8dme
	 2v8JOmTGWHO/bRW3E3Bv4rfa2JKN52DCtoezmCJSd4oNjcRsrhnbf/AGrcAAgrF0d/vEg
	 gYFgLpqp9epHb2KrhLWo6ptv77oyxm7+gB/qvFSLIWjLkGrWpg4pKugJW9IIQLyfXII7v
	 gw5F/g7UE4n/vO916JoCDYIoFNnDNzcbRA91AWzohVmfS+aOb0YmFiRzbxB35XJfdGM9G
	 /DFcB3v/b0aceryMGkISfviccmg9IhQPQ6sjK8c/jzzEeSh1ivJ6VZ97aaD+leolgxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=biPZBH6M;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4756C606A32D;
	Mon, 30 Nov 2026 03:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4756C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=biPZBH6M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796010028; x=1827546028;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=TXmnpGqPq3cJUs7XPjmxUnEexeW0EcDT1EilZmiwrPg=;
  b=biPZBH6McGQz7MFISVgjJTa79a/JvKi6WBJCPWOEVnsqiXyT6pvatB/v
   ncdsrJwNh8d9vAxjCWyN/s6paJNAVVal0unRGz7lZB2/ihEhL9Isj+AmV
   ftcs+NYzt7NTn/namt0CDsKt9bFVN5g0P3+ZcwxELrBZfVOtks0wT6dnQ
   KnzBHFJgcmTNrJ2liSxT+rXTN+oU0wVg5dmswIO6tgE5skykYgm+72PDO
   Krjkf7NaGS+MJ32RG5fj3KXEnQV5M7iorP4FqAcWLP64/rUgocusU1mw9
   FBXzH4cJKgDtweg26PyZJ2WaW0SahUjTQ/AzmuQ8k97MoiTVzj/9cg0wN
   g==;
X-CSE-ConnectionGUID: YjBgja9VTxulL1RlaId7Mg==
X-CSE-MsgGUID: EGANdlKdQweLMY9yR2KB+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4848249"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4848249"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 19:40:27 -0800
X-CSE-ConnectionGUID: cs3XxufqR7unruh8lxTR6A==
X-CSE-MsgGUID: Resk3fOFSXefZEkZHNoiiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12950999"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa005.fm.intel.com with ESMTP; 29 Nov 2026 19:40:19 -0800
From: Kris Pan <kris.pan@intel.com>
To: tglx@kernel.org,
	maz@kernel.org
Cc: mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	peterz@infradead.org,
	frederic@kernel.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	longman@redhat.com,
	tj@kernel.org,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	dwmw2@infradead.org,
	baolu.lu@linux.intel.com,
	vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com,
	iommu@lists.linux.dev,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	linux-hyperv@vger.kernel.org,
	bhelgaas@google.com,
	lpieralisi@kernel.org,
	linux-pci@vger.kernel.org,
	steve.wahl@hpe.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	linux-rt-devel@lists.linux.dev,
	radu@rendec.net,
	linux-kernel@vger.kernel.org,
	Kris Pan <kris.pan@intel.com>
Subject: [RFC PATCH 02/10] sched/isolation: Add runtime isolation helpers
Date: Mon, 30 Nov 2026 11:37:00 +0800
Message-ID: <20261130033709.2704805-3-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130033709.2704805-1-kris.pan@intel.com>
References: <20261130033709.2704805-1-kris.pan@intel.com>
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

cpuset isolated partitions update HK_TYPE_DOMAIN at runtime.
HK_TYPE_DOMAIN_BOOT still reflects only boot-time isolcpus=domain
CPUs, so the difference is exactly the set isolated at runtime.

Expose housekeeping_runtime_isolated(), a scratch-free CPU test and a
runtime-only intersection helper in <linux/sched/isolation.h>.  The
helpers read the existing housekeeping masks under RCU and do not
change boot-time IRQ semantics.  RCU_LOCKDEP_WARN() catches a caller
which forgets the RCU read lock when CONFIG_PROVE_RCU is enabled.

Signed-off-by: Kris Pan <kris.pan@intel.com>
---
 include/linux/sched/isolation.h | 32 ++++++++++++++++++++++++++++++++
 kernel/sched/isolation.c        | 31 +++++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+)

diff --git a/include/linux/sched/isolation.h b/include/linux/sched/isolation.h
index ae5109450ac92..cec4e051dfab9 100644
--- a/include/linux/sched/isolation.h
+++ b/include/linux/sched/isolation.h
@@ -77,6 +77,38 @@ static inline void housekeeping_set_cpu(int cpu, enum hk_type type) { }
 static inline void housekeeping_init(void) { }
 #endif /* CONFIG_CPU_ISOLATION */
 
+#ifdef CONFIG_CPU_ISOLATION
+/*
+ * Runtime-only isolated CPUs.
+ *
+ * DOMAIN_BOOT excludes boot-time isolcpus=domain CPUs and DOMAIN further
+ * excludes runtime cpuset isolated CPUs.  The difference is therefore the
+ * runtime PRS_ISOLATED set, without changing boot IRQ semantics.
+ *
+ * All three helpers below must be called under RCU read lock.
+ */
+void housekeeping_runtime_isolated(struct cpumask *out);
+bool housekeeping_runtime_isolated_cpu(unsigned int cpu);
+bool housekeeping_runtime_isolated_intersects(const struct cpumask *mask);
+
+#else
+static inline void housekeeping_runtime_isolated(struct cpumask *out)
+{
+	cpumask_clear(out);
+}
+
+static inline bool housekeeping_runtime_isolated_cpu(unsigned int cpu)
+{
+	return false;
+}
+
+static inline bool
+housekeeping_runtime_isolated_intersects(const struct cpumask *mask)
+{
+	return false;
+}
+#endif /* CONFIG_CPU_ISOLATION */
+
 static inline bool housekeeping_cpu(int cpu, enum hk_type type)
 {
 #ifdef CONFIG_CPU_ISOLATION
diff --git a/kernel/sched/isolation.c b/kernel/sched/isolation.c
index c0c8b8862cbdc..418579766a364 100644
--- a/kernel/sched/isolation.c
+++ b/kernel/sched/isolation.c
@@ -131,6 +131,37 @@ void __init housekeeping_set_cpu(int cpu, enum hk_type type)
 		cpumask_set_cpu(cpu, housekeeping_cpumask_dereference(type));
 }
 
+void housekeeping_runtime_isolated(struct cpumask *out)
+{
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
+			 "runtime isolation mask needs RCU read lock");
+	cpumask_andnot(out, housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT),
+		       housekeeping_cpumask(HK_TYPE_DOMAIN));
+}
+
+bool housekeeping_runtime_isolated_cpu(unsigned int cpu)
+{
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
+			 "runtime isolation CPU test needs RCU read lock");
+	return cpumask_test_cpu(cpu, housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT)) &&
+	       !cpumask_test_cpu(cpu, housekeeping_cpumask(HK_TYPE_DOMAIN));
+}
+
+bool housekeeping_runtime_isolated_intersects(const struct cpumask *mask)
+{
+	const struct cpumask *boot = housekeeping_cpumask(HK_TYPE_DOMAIN_BOOT);
+	const struct cpumask *dom = housekeeping_cpumask(HK_TYPE_DOMAIN);
+	unsigned int cpu;
+
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
+			 "runtime isolation intersection needs RCU read lock");
+	for_each_cpu_and(cpu, mask, boot) {
+		if (!cpumask_test_cpu(cpu, dom))
+			return true;
+	}
+	return false;
+}
+
 int housekeeping_update(struct cpumask *isol_mask)
 {
 	struct cpumask *trial, *old = NULL;
-- 
2.43.0

