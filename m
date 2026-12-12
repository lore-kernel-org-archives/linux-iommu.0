Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048806;
	b=OZ8hKu3SWCDu/iw9aUEVpaUyJdVFXNKW7YnorNlGFY11ceF8Ut7SWCzDquE97VfQEr0x
	 jg7fD8NTUGGo+eXxsa69y+k32ANzAVO18cbkgcG+ajavlA4J0pZXoeCVp1DLBwPPM52dp
	 uExUN2IdmshzI/NEB/MTpWcZywzEE20/i6+3LJvLBRY0T4FRQ/ayQB059vMr23KPcPJ5C
	 CXOHQ2IAdmizKeuBCwzJqM/DSctyf4efFMt3n+hKoxvrJ57E0S9nCzS7AbtVGRFB6zsZG
	 /mw2iSowdoNMKIbNdEGTQHt3usZ5RP6MlqaVQUkAo4mL7mYVx66tq7El0cLZHY5uJaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048806;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W1Jned85vM+8bFkN4xTI2+AXu8seWLfeJD/s7WU3qaQ=;
	b=1WqTO1O/ja7g2TA/EDk69WOxgti7EnFr4FuL6/XwYvrnWE+OZCYnMlLtF12eybtsFN8G
	 iuzXQRo8vwR6kGMCG6DTNghKMeHLBretV90qLeiYbaLj99Cd4VfbEa6KMbfAsnWDByYP2
	 0y8JCqI4/5KOCGwyiRhWZc/jI1uZ7waBbzcrvl/LMOq3A5KBi9Gl74n2mIlBPLv1FDsBK
	 GvvKXRMDOBy0utQr9cWfzDYR7banN664eZx9idlzeYHrM5kIpjvMcPQAqCxHJgoF+maAA
	 RcWom/Ojh5i54p6anGcUr2qAcTQVGm+bIxQokbqJpgtdODXlwf8YhpqkLhmkUIF0eIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="P8gbk/Js";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3D2606A329;
	Sat, 12 Dec 2026 04:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3D2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P8gbk/Js
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797048806; x=1828584806;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=W1Jned85vM+8bFkN4xTI2+AXu8seWLfeJD/s7WU3qaQ=;
  b=P8gbk/JsKsDggLywqOauvQy20TCovtXtMqPwgbUatxhLw2icKPqAJn0s
   HneSIYyd/D6YRzGFZve7v9Nn6a1M9KcXQDyubmP+kOWX2Kt0CGKt2Ln5w
   58p2F5zN4qpqh09hKcyJr/TvDmaWyMXK2260zfkXrnYJ0L82uLKPmMPnR
   uBgzeh/sTJuqjxbCIXruU4JLBiWH0zMI7tDbm7NxteZhpSzgbAixhhkm8
   5VFZ6bYNRSLLdvDCog3MGQf/DCor3D3vsvvaNlKoEJRPgNGV7fO9qQg4W
   yXgWF5sBYkbBNOg5fXe+FJ9/la9lKN5gNSdjkaOH44cZyl4lwHRNay9lW
   w==;
X-CSE-ConnectionGUID: APbkNa9hT1O1JlDymfcBNQ==
X-CSE-MsgGUID: rzQX+ZA6RdiKd+R3EKkVSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6053180"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6053180"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 20:13:25 -0800
X-CSE-ConnectionGUID: wJom9/0ISEKHme9CXv9xeQ==
X-CSE-MsgGUID: MVIoX6YiTQqYKr5OmvCTnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16164296"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by fmviesa007.fm.intel.com with ESMTP; 11 Dec 2026 20:13:21 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: iommu@lists.linux.dev,
	x86@kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	yilun.xu@linux.intel.com,
	xiaoyao.li@intel.com,
	Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: [PATCH v4 4/6] x86/virt/tdx: Read global metadata for TDX Connect
Date: Sat, 12 Dec 2026 11:59:38 +0800
Message-ID: <20261212035940.504658-5-baolu.lu@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212035940.504658-1-baolu.lu@linux.intel.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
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

Add support for reading the global metadata of TDX Connect, which
includes the information needed to put an Intel IOMMU into TDX mode.

TDX Connect support is optionally enumerated via TDX_FEATURES0. Check
this feature bit before reading the metadata to avoid causing the entire
TDX initialization to fail on platforms that do not support it.

The read value represents the number of pages required for the IOMMU
metadata. The host will allocate this count of pages and provide them to
the TDX module when it configures the IOMMU to operate in TDX mode
via the TDH.IOMMU.SETUP SEAMCALL.

Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 arch/x86/include/asm/tdx.h                  |  1 +
 arch/x86/include/asm/tdx_global_metadata.h  |  5 +++++
 arch/x86/virt/vmx/tdx/tdx_global_metadata.c | 20 ++++++++++++++++++++
 3 files changed, 26 insertions(+)

diff --git a/arch/x86/include/asm/tdx.h b/arch/x86/include/asm/tdx.h
index 5667c5c98c1d..69ad796d13b3 100644
--- a/arch/x86/include/asm/tdx.h
+++ b/arch/x86/include/asm/tdx.h
@@ -35,6 +35,7 @@
 
 /* Bit definitions of TDX_FEATURES0 metadata field */
 #define TDX_FEATURES0_TD_PRESERVING	BIT_ULL(1)
+#define TDX_FEATURES0_TDXCONNECT	BIT_ULL(6)
 #define TDX_FEATURES0_NO_RBP_MOD	BIT_ULL(18)
 #define TDX_FEATURES0_DYNAMIC_PAMT	BIT_ULL(36)
 #define TDX_FEATURES0_EXT		BIT_ULL(39)
diff --git a/arch/x86/include/asm/tdx_global_metadata.h b/arch/x86/include/asm/tdx_global_metadata.h
index f18e63b671c2..e5e54159ad36 100644
--- a/arch/x86/include/asm/tdx_global_metadata.h
+++ b/arch/x86/include/asm/tdx_global_metadata.h
@@ -51,12 +51,17 @@ struct tdx_sys_info_ext {
 	u32 required_pages;
 };
 
+struct tdx_sys_info_connect {
+	u16 iommu_mt_page_count;
+};
+
 struct tdx_sys_info {
 	struct tdx_sys_info_version version;
 	struct tdx_sys_info_features features;
 	struct tdx_sys_info_tdmr tdmr;
 	struct tdx_sys_info_td_ctrl td_ctrl;
 	struct tdx_sys_info_td_conf td_conf;
+	struct tdx_sys_info_connect tdx_connect;
 };
 
 #endif
diff --git a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
index 9ab4d021017f..9b46f34cb469 100644
--- a/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
+++ b/arch/x86/virt/vmx/tdx/tdx_global_metadata.c
@@ -139,6 +139,20 @@ static __init int get_tdx_sys_info_ext(struct tdx_sys_info_ext *sysinfo_ext)
 	return 0;
 }
 
+static __init int get_tdx_sys_info_connect(struct tdx_sys_info_connect *sysinfo_connect)
+{
+	int ret;
+	u64 val;
+
+	ret = read_sys_metadata_field(0x3000000100000003, &val);
+	if (ret)
+		return ret;
+
+	sysinfo_connect->iommu_mt_page_count = val;
+
+	return 0;
+}
+
 static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 {
 	int ret = 0;
@@ -164,5 +178,11 @@ static __init int get_tdx_sys_info(struct tdx_sys_info *sysinfo)
 	if (!ret && tdx_supports_dynamic_pamt(sysinfo))
 		ret = get_tdx_sys_info_tdmr_dpamt(&sysinfo->tdmr);
 
+	if (ret)
+		return ret;
+
+	if (sysinfo->features.tdx_features0 & TDX_FEATURES0_TDXCONNECT)
+		ret = get_tdx_sys_info_connect(&sysinfo->tdx_connect);
+
 	return ret;
 }
-- 
2.53.0

