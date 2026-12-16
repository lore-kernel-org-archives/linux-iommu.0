Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408523;
	b=swH2u0ysYdDs0rIu7U4bOnEzMFmCWzoC8PcQwNhMAfEWcBVfyM2wzQDF4LWbMKrmIPks
	 pHpm3u+aNmhCC1z8nmC5AIJW5IjdF17gs6wQ9s5QCkcTViQ1QtGv5FMqnaFPV+GnzRGKc
	 opv3dvwVrrB28jBwt0Tja+EahTE1lrP5yJr0bjm9Sf7O5UFnfx3GC+9w2wgMXkZ/1sVUk
	 R1vInBnwYBGNwvhtWJLNWlikCWfpKlrDcQgeYiP7HvvUo0CC6adlu66g1BkiUM1kbuK0p
	 OwXQ8AsUKKgLON0HG+ANZ53fVUOCUDBTf0DabEw4yxuneMSvykPcDFAmaf6kooMJwKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408523;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Eldp2auOEFkMmQFn2q7B28y5vlRZOlgJG4hQxWfP1XQ=;
	b=RtnBjphx6mp+YL+ySTiw/E76tiTePgFbRmJrtkIxWqiRZgBNkoMnPxNneriLmhcWS+i3
	 O8Ap0Pz/bqCYdTLzLWvvZLpr+aY3qUGY5Rcbfw8G6sNb2yw0Is310f0tX/tDGOMEnLDyO
	 AgoTf/TQL6liu8kAf7BiADr4iPgiYKeS9ApWiE923Hbl2uVw5XjhZflpOkr2tcLs4yi5c
	 wy2WLT7dO901lrRC5z8SzLdC2makLYc8B4d87hntG6DHmY9x6Sy1BOViOBFs4IHqob0Rl
	 ZWWt3r5k/wLmuy89fNA9OIjbnsjIaslls6/9VUQUyhBOS7dTnyK7p0KfvOk/Uy7tG3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E7mBFV6X;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41B4606A32E
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 08:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A41B4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E7mBFV6X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797408523; x=1828944523;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Eldp2auOEFkMmQFn2q7B28y5vlRZOlgJG4hQxWfP1XQ=;
  b=E7mBFV6XYUDTjDtaDevqJIR3sd1k/z0yfihYucezqkgWY7lYDfdgwMM9
   SpH+Q1r9aPMrfCFaCQ09Os1e/WKLxQ2WerfAzJYUTEZYioFpk8kgg+4dV
   EAgQlz+5+vM1Pl8r9q5mkYMwn1QO8CbE7hd+ajbUP7ujhR9AJ4bpQ4a8a
   BtmF/Lm8uQHHS7oWKq33Ziu35AD4pwAu29if42/ipsHAaKO8hMPQpHtuV
   idzWwjUMPPDZTPPIs4aDFynBTCKMh7dx+J7uowbhUkKiOhqeLlKbpCJbl
   2CoVLa3mg2mnf+bGnQozMjdgUTFEwJ3NH1HatQu9BnjMJCB66Zc10Bzha
   g==;
X-CSE-ConnectionGUID: Yao5bU17TPWyJCxSI6MJ+w==
X-CSE-MsgGUID: KvpV11aRTU6ako+wmf8cOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6440701"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6440701"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:08:35 -0800
X-CSE-ConnectionGUID: vKwipGpWQGK5CxPI7NsTbg==
X-CSE-MsgGUID: qbAI5lB0Rj+hxbfWW9AULw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17178644"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa003.jf.intel.com with ESMTP; 16 Dec 2026 00:08:33 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Peter Nouza <pe3cek@gmail.com>,
	Tobias Laas <tobias.laas@posteo.de>,
	Laurence Oberman <loberman@redhat.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3][PULL REQUEST] Intel IOMMU fixes for v7.5-rc1
Date: Wed, 16 Dec 2026 15:55:20 +0800
Message-ID: <20261216075524.2117895-1-baolu.lu@linux.intel.com>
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

Hi Joerg,

Three critical fixes are queued for v7.5-rc1. They aim to fix the following
issues:

- Shared root-bus PCI functions leaving RMRRs unreserved
- Haswell superpage faults when igfx is enabled
- VMD hot-remove dropping shared IOTLB cache tag

Please consider pulling this series into the iommu/vt-d branch.

Best regards,
baolu

Laurence Oberman (1):
  iommu/vt-d: Don't unassign cache tags for real DMA subdevices

Lu Baolu (1):
  iommu/vt-d: Share RMRRs among functions of a root-bus PCI device

Tobias Laas (1):
  iommu/vt-d: Disable superpages on Haswell when integrated graphics is
    enabled

 drivers/iommu/intel/iommu.c | 72 ++++++++++++++++++++++++++++++++++---
 1 file changed, 68 insertions(+), 4 deletions(-)

-- 
2.53.0

