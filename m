Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626055;
	b=KlBIwNFrpVyB/+RuQY4cJSgiZqsnt/i4VxH3q0btacRHjQ9AlujbDd+OxOk4FT31Dwr/
	 VDDGVimRXcwmlm0u5EQfm6DX5XeCk1tV2JvMVGA4o6EdIlxny5+jr2bIuaUa8Ui4whUA1
	 sBfT/LDVHOmGQiqIQJaKjtluBvYDHaQgMgqVL0vpZttBCuRCHnFY63aecyREcPIoT8z69
	 LgBHpP2rSCjPNLpGWAY3c/f1a752lVegwS5v4vLWihcUm5lOCkzMQjVAapXH2XDM5wQcB
	 N3smjQNmoTeg0NejCrUt5BOG+r9NzSjTslhXk9WBvBkiEULbRyNNKaNRXY2PipEVY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Asq8UZRf27e69dPzBAbqBDmFckDC8tcvguPya9yM9OQ=;
	b=Vf3O7/Q1YdE2aj+nxTVBWsJ2A44k07jVRiIy8ZCN7n2NjviSaVK0fuGIIGNezYLnoysT
	 OQiNcbJBmpoZ+evy2W18+HpLQIUD7k7Q/P7nn0V5ZENv6f9q8VJUUU5jnh8QKRMyIBweX
	 gX2Jr+7YUdoJIqg3NnvD5GF+6xBCRfz+VPllr6ZTueKN2HdUcHTo3bEzA+ykGKJlT1iGk
	 h2gDztTBl/v6RxsyJrk22z9Vxa/1BhzwKOYJwYm7vB7d5haG3He5uJrEVo8uZsm3Y/TpO
	 R7s2jWCKqfoSvPAfVadg5gvs7jF6bGBA5sd2+UoEEsgHXdTH7othj54cmY1wVa4FZ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LNbtUu9W;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1AB606A321
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 06:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1AB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LNbtUu9W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626055; x=1828162055;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Asq8UZRf27e69dPzBAbqBDmFckDC8tcvguPya9yM9OQ=;
  b=LNbtUu9WbOYKuinhKPOOHv1b5/sy5+eaLCcRgl0jVLL6VgS4+XP5ZiqQ
   p7ETrYBNTfqRGtUit7lVo5l0pALlOKOc6w6Kx2CK2wBCDeeTihBwxBLHm
   IujOlDmbGGmbvfmOgDaJvLyp1I/FhXFG7qerYfgiiPoQHBnvPYQ6X3UYO
   BCL2DcXL/4MWv5DXhH1fov4kO4tkdxsLVJUNSVtTIW5ZGA5TnN5gfG8UI
   e3WA5PNZ611f2RZgAyK2tiIGi/Q7KAsED/PBlE6A4fOclvVbc0tmux1TD
   UNmW0pDVW+exPfpyXaXCqftawVDb9ugYaxpN6nWq7PdktVYqaVcNwjpdI
   g==;
X-CSE-ConnectionGUID: 6MjMB6mIQYKZ6bGJ2vAhig==
X-CSE-MsgGUID: OQz3O1WARdiMNQOKcqCtsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5415184"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5415184"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:47:34 -0800
X-CSE-ConnectionGUID: w2VQWcvWSpmg1c8rwbblpA==
X-CSE-MsgGUID: vO5caSuTSMqO/HEs5wRCNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14641607"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 22:47:33 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Elkin Cruz <elkin@google.com>,
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/7][PULL REQUEST] Intel IOMMU updates for v7.5
Date: Mon,  7 Dec 2026 14:34:11 +0800
Message-ID: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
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

The following changes are queued for v7.5-rc1. These changes fix several
issues, including:

- Free the fault IRQ vector on request failure.
- Set up scalable-mode context entries for DMA aliases.
- Fix PASID teardown and SVA unbind races.
- Remove devices from the rbtree by membership.
- Block translation before removing the IOPF reference.
- Initialize PRQ completion before requesting the IRQ.

These patches are based on v7.4-rc6. The full series is also available
on GitHub:

https://github.com/LuBaolu/intel-iommu/commits/iommu/vt-d/next

Please consider pulling this series into the iommu/vt-d branch.

Best regards,
baolu

Ahmed Abdelfattah (1):
  iommu/vt-d: Set up scalable mode context entries for DMA aliases

Elkin Cruz (1):
  iommu/vt-d: Initialize prq_complete before requesting PRQ IRQ

Lu Baolu (4):
  iommu/vt-d: Set FPD when tearing down a PASID entry with fault_ignore
  iommu/vt-d: Serialize SVA unbind teardown with intel_mm_release()
  iommu/vt-d: Avoid relying on pci_ats_supported() for rbtree removal
  iommu/vt-d: Block translation before removing IOPF in blocking attach

Runyu Xiao (1):
  iommu/vt-d: Release IRQ vector after request failure

 drivers/iommu/intel/pasid.h | 11 +++++++++++
 drivers/iommu/intel/dmar.c  |  6 +++++-
 drivers/iommu/intel/iommu.c | 16 +++++++++++++---
 drivers/iommu/intel/pasid.c | 36 ++++++++++++------------------------
 drivers/iommu/intel/prq.c   |  4 ++--
 5 files changed, 43 insertions(+), 30 deletions(-)

-- 
2.53.0

