Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424853;
	b=5Hz/VuX3OkCMDabRCQLLK31R45S6tz+4WSS9Co+da9gjNdtHLwqqB664P77HVXC+w5T1
	 8+W75v5rGHeH8x27hobiIkWfQxEXpOj7mpDjpbGq0S7ELpJb2brs4E5VmxXOrmmpX6FLE
	 CALveOvPUVqoyUoq52BVyD+JsvTNaJj+iJstrkUw4lIGJCePYlaPZlNnn3nQgMJXb8xab
	 WZUPOIeoUhDaqTl4518nbwOkkM11BF0JQmKOftHcBREyPlBbJOfRX3cA7db4TKAG1afWO
	 tASGnVqGRsteAVQoyXHFWK2PCKJiV00vpZB6/Q2ZgacA3XMHdKWSKNOvPcyyxBh7vAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424853;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nEVKIlQd73E7dG+NEeaHr6OsMKiLURC04Ddgfj6wJqs=;
	b=KmqiZiemhVgbAXtKA7cFOIswZjUZmmYNmSBNPOtirINfF3BeTe+EUegfxFJhWCkSWMlF
	 5REYr15n39aWrs06gQkFgKXv96yyyUlkP7L0VuJw0wuJDY1Qkb2cpgBQ1wMl/cTnCh202
	 kWY2TJ8zNHsSgV5hs5SmgaPo3SBMRLeQGQcNlF49b10F3G4GwGQBXOxfOE8MAXBqCk6X4
	 n7IbdOZyp8/SDn56li3ni6pbzBoU5B124oBMKImJ5ZeiAC6e+8yBchu2JNqXysSEf5Xa+
	 SYmQbftIx1/+SdZULAGuGwEAXkGegkG806QiDEkNzICtwx0D7jK9mPafDutNuWLKaCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="W/Qof7KQ";
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59000606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 02:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59000606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W/Qof7KQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798424852; x=1829960852;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=fBpuvFDLw/FQyyXgYmZTM8MgUwoG/R+AJBTUXYWoQiI=;
  b=W/Qof7KQMVSYEVT52IWSQrUehMZ3tQ4mK7Ss4A9MimOBALq56YAZBisz
   g48GnVUTQhYCf+CCksf/Gv0KlZq6lW142/3E+097yAbROEm7jKo9RJbCX
   rwfZmg6AnQFOEe5aNtc0uZo6MFsZbrTrEDZ4YaSJsl1j4aoCUWhriJ6PH
   2XzNI9GkSPS77EjxTnzHyqw9YsS8Cm+KlB2L2xIR1eZCqiD+5wkxawDvV
   RLwy7Dacc4Xp6LhgFK4msUWn0nuJ1Sb3EGImpPpeDJimsQmMtVRqgbuU5
   hLythF1CW3OCkxbgMoQBkturcRMPyvu5OeglyeW0OOGZKpKrjdZwnKyMH
   g==;
X-CSE-ConnectionGUID: zEykiV5vTqS4hbOhhyjBdw==
X-CSE-MsgGUID: 3yVBYWeJTZypgiMVmTIsiA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="2117767"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="2117767"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 18:27:32 -0800
X-CSE-ConnectionGUID: KM8yOsNBS8eRnItRnwlvRA==
X-CSE-MsgGUID: ItAPdz07QKm4S4YJlRAqWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="16775533"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by fmviesa002.fm.intel.com with ESMTP; 27 Dec 2026 18:27:30 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Lu Baolu <baolu.lu@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/1] iommu/vt-d: Fix cntr_evcap leak when dropping PMU counters
Date: Mon, 28 Dec 2026 10:14:22 +0800
Message-ID: <20261228021422.3458036-1-baolu.lu@linux.intel.com>
X-Mailer: git-send-email 2.53.0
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

alloc_iommu_pmu() allocates a cntr_evcap[] array for every counter
reported by the PMU capability register. It then checks each counter's
capability and, if a counter has an inconsistent width or lacks
interrupt-on-overflow support, reduces iommu_pmu->num_cntr to that
counter's index so the remaining counters are dropped.

The arrays already allocated for the dropped counters are not freed.
free_iommu_pmu() only walks cntr_evcap[] up to the reduced num_cntr, so
those arrays leak each time the PMU is freed.

Also, the loop keeps going for the first dropped counter: it rewrites
that counter's cntr_evcap[] entry and ORs its per-counter events into
the global evcap[]. perf may then accept an event that only a dropped
counter supports, and fail it later when no counter can be assigned.

Free the arrays for the dropped counters when num_cntr is reduced, and
stop the capability scan there.

Fixes: a6a5006dad57 ("iommu/vt-d: Retrieve IOMMU perfmon capability information")
Cc: stable@vger.kernel.org
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/perfmon.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iommu/intel/perfmon.c b/drivers/iommu/intel/perfmon.c
index e40ed253eaa9..949780e7218a 100644
--- a/drivers/iommu/intel/perfmon.c
+++ b/drivers/iommu/intel/perfmon.c
@@ -664,9 +664,14 @@ int alloc_iommu_pmu(struct intel_iommu *iommu)
 		 */
 		if ((iommu_cntrcap_cw(cap) != iommu_pmu->cntr_width) ||
 		    !iommu_cntrcap_ios(cap)) {
+			for (j = i; j < iommu_pmu->num_cntr; j++) {
+				kfree(iommu_pmu->cntr_evcap[j]);
+				iommu_pmu->cntr_evcap[j] = NULL;
+			}
 			iommu_pmu->num_cntr = i;
 			pr_warn("PMU counter capability inconsistent, counter number reduced to %d\n",
 				iommu_pmu->num_cntr);
+			break;
 		}
 
 		/* Clear the pre-defined events group */
-- 
2.53.0

