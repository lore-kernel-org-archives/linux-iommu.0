Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.83.148.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074497;
	b=zq50XO1+ruGdCJiW1IL6mxzIxPfurvR3pyGQ9Q9J8H93DKdSh5frkdpGag3soujFNLpU
	 E0m7/Isv84AUhd1W5a67Wqm/IwMRpLjDATOULOMZsJ5U2toPwcJlO3Fk5NKvAM/lo1UVD
	 4lYVN7UiuN7XADnuBu7N64G7m/T495H7Lyt+sJl5mH2E+cRt93HuEDZ+t4MdppJrwP/fw
	 MjfEXjviCxwSdzbxSjMnhevMQxUuLFg7GG1Ko8C5nZjZlntohUW0ZleIcMuTxDHJ1wHLn
	 /QsAR6+DTuq4VyHW8lzIaRwq0i+xLiRe7aWFeHx/LjO3TZ7DzOkas9JQdvd8WlDE8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074497;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=EBuCpx4qi0Rp99fwB79xEwqOZ1ApPoH48llexup3Oro=;
	b=TSbeISuH2/azKZZYHK47LloF+bw+C0hQFx46Y7fuG6JIwgIn1V0+FD8EitsJ1Ekk0Suu
	 2srZv4z7rtRClm84Qtq/OjthLUoTrd3FR2Q9Q1U8W/5fqKzxkG+0cQwAd3QWqna9gX0MX
	 QGwVWooAFYqHUi8ydVmDsFTaR4gxgsmu6GEwqoAxz5qb8hgafeb3odUvYH47q5li22yZS
	 x8CB0KmvBll13HU3VTmCB5qLIPU4ZvSXnIqRxW7W4rseV294gB+Ee7ugiYYxj1DHwMV/D
	 bVqktQp0h8OxNcVHI7rvA8GaXJ5oryet/W0XQziVZmiBULlBtCKHIuvzGBdSdCvwZ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cRNie4Lb;
	arc=none smtp.remote-ip=35.83.148.184
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC37606A31D;
	Sat, 12 Dec 2026 11:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cRNie4Lb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797074496; x=1828610496;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=EBuCpx4qi0Rp99fwB79xEwqOZ1ApPoH48llexup3Oro=;
  b=cRNie4LbPcKn1hTbeYeIaErKLHTp1SeMU6NeWpjXa4yU/RkjWbpQL/t/
   cNryp3Bd9FvqwMjhfAk8zMl1XxqcKU0091wUI4WWlShHDSXEEMaTgu7d4
   U0lZSMSnzGNTT/TuJ8MuBwlNlbT3NpRsUhRPun9iumFxAeb+g4B4nuS2C
   jR1NtJW7VtX1x2RDefE51ePSriuAH2krfzxImIZFCofZ39yzMn0XK8Go+
   bCd2y5EHdU3Oor9/iIZP/BR7bC/vEERvPTeeKkhs0jwzjlzAnjyFBzw+l
   ZitUylz8gbM3biG8qwuN2d8viKD/qsmE6i273IG5sM69faOAgxPqEFS2r
   w==;
X-CSE-ConnectionGUID: qS/KwwaUTNyDbi4smF3hxg==
X-CSE-MsgGUID: xYk5YQzvSWS1zhnMcbfaeg==
X-IronPort-AV: E=Sophos;i="6.29,96,1794873600"; 
   d="scan'208";a="36539029"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 11:21:36 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:18713]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.26.220:2525] with esmtp (Farcaster)
 id e617c713-e177-4d17-a670-75acad1e7040; Sat, 12 Dec 2026 11:21:36 +0000 (UTC)
X-Farcaster-Flow-ID: e617c713-e177-4d17-a670-75acad1e7040
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:21:35 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 12 Dec 2026 11:21:32 +0000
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
Subject: [PATCH v3 12/23] nitro_enclaves: Do not return enclave threads to a replaced CPU pool
Date: Sat, 12 Dec 2026 11:14:02 +0000
Message-ID: <a919fc6f8427b391c65b57d51ea5c761a75b0d26.1797067714.git.graf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

A write to ne_cpus checks that no enclave exists, drops
enclaves_list_mutex and then replaces the CPU pool, so an NE_CREATE_VM
in between gets an enclave whose release writes into the freed pool.
Hold the mutex across the check and take the pool out of the driver's
view before dropping it, and take it and ne_devs.lock killable, as the
ioctls do. An NE_CREATE_VM that runs while the pool is being replaced
then sees no pool and is refused, instead of caching the one that is
going away. The CPUs of the old and the new pool change state only once
the locks drop: remove_cpu() and add_cpu() take device_hotplug_lock,
which ACPI hotplug holds around the probe and remove callbacks that
take ne_devs.lock for writing.

Fixes: 9c8eb50fe9e2 ("nitro_enclaves: Add logic for terminating an enclave")
Signed-off-by: Alexander Graf <graf@amazon.com>
---
v1 -> v2:

  - Drop the driver locks before onlining or offlining CPUs (Sashiko)
  - Refuse an NE_CREATE_VM that races a replace instead of blocking it

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 93 +++++++++++++----------
 1 file changed, 53 insertions(+), 40 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index 9582ebdd1e351..f25e69ef3479f 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -137,41 +137,6 @@ struct ne_phys_contig_mem_regions {
 	struct range  *regions;
 };
 
-/**
- * ne_check_enclaves_created() - Verify if at least one enclave has been created.
- * @void:	No parameters provided.
- *
- * Context: Process context.
- * Return:
- * * 1 if at least one enclave is created.
- * * 0 otherwise.
- * * Negative return value if a fatal signal interrupted the wait.
- */
-static int ne_check_enclaves_created(void)
-{
-	struct ne_pci_dev *ne_pci_dev = NULL;
-	int rc;
-
-	rc = down_read_killable(&ne_devs.lock);
-	if (rc)
-		return rc;
-
-	ne_pci_dev = ne_devs.ne_pci_dev;
-	if (ne_pci_dev) {
-		/* A release can hold the list mutex for as long as a slot free takes. */
-		rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
-		if (!rc) {
-			rc = !list_empty(&ne_pci_dev->enclaves_list);
-
-			mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
-		}
-	}
-
-	up_read(&ne_devs.lock);
-
-	return rc;
-}
-
 /**
  * ne_free_core_slots() - Free an array of cpumasks that holds the threads of
  *			  full CPU cores.
@@ -487,22 +452,61 @@ static void ne_teardown_cpu_pool(void)
 static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 {
 	char error_val[] = "";
+	struct ne_pci_dev *ne_pci_dev = NULL;
+	cpumask_var_t *threads_per_core = NULL;
+	unsigned int nr_cores = 0;
 	int rc = -EINVAL;
 
 	if (!capable(CAP_SYS_ADMIN))
 		return -EPERM;
 
-	rc = ne_check_enclaves_created();
-	if (rc < 0)
+	rc = down_read_killable(&ne_devs.lock);
+	if (rc)
 		return rc;
 
-	if (rc) {
+	ne_pci_dev = ne_devs.ne_pci_dev;
+
+	/*
+	 * Keep the enclave list from gaining an entry while the pool is being
+	 * replaced, so that no enclave ends up holding a core count that
+	 * describes a pool that is already gone. The list lives in the PCI
+	 * device, which is not bound yet when this runs for a value given on
+	 * the kernel command line; nothing can create an enclave then either.
+	 */
+	if (ne_pci_dev) {
+		rc = mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
+		if (rc)
+			goto unlock_devs;
+	}
+
+	if (ne_pci_dev && !list_empty(&ne_pci_dev->enclaves_list)) {
 		pr_err("%s: The CPU pool is used by enclave(s)\n", ne_misc_dev.name);
 
-		return -EPERM;
+		rc = -EPERM;
+
+		goto unlock;
 	}
 
-	ne_teardown_cpu_pool();
+	/*
+	 * Take the pool out of the driver's view while the enclave list is
+	 * still locked, so an enclave created once the locks drop sees no pool
+	 * instead of the one that is going away. The CPUs change state only
+	 * after the locks drop: remove_cpu() and add_cpu() take
+	 * device_hotplug_lock, which ACPI hotplug holds around the probe and
+	 * remove callbacks, and those take ne_devs.lock.
+	 */
+	ne_detach_cpu_pool(&threads_per_core, &nr_cores);
+
+	if (ne_pci_dev)
+		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+
+	up_read(&ne_devs.lock);
+
+	if (threads_per_core) {
+		ne_online_core_slots(threads_per_core, nr_cores);
+
+		ne_free_core_slots(threads_per_core, nr_cores);
+	}
 
 	rc = ne_setup_cpu_pool(val);
 	if (rc < 0) {
@@ -525,6 +529,15 @@ static int ne_set_kernel_param(const char *val, const struct kernel_param *kp)
 	}
 
 	return 0;
+
+unlock:
+	if (ne_pci_dev)
+		mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
+
+unlock_devs:
+	up_read(&ne_devs.lock);
+
+	return rc;
 }
 
 /**
-- 
2.47.1

