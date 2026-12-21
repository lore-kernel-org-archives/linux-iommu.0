Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839891;
	b=UGqFGUjfhCBE2zayFniGVEP4bTxeXH3sEAUdKV6LB/yo10FSkJtKQfE28VyNCUlmQLNC
	 AHZm+8+C73c9dHSarWSkMgl87beIeBZMjxLYcxTO/zcK0YI7XGknKoK883ru1PW1FbzI9
	 lZAhB34WZ+3Mem1OoJ4l6sk5+d8BV3sbdETynnJrd4EUGDeUZisxOgbqb5Ag5osoHjyKB
	 Xz+S4FmOESHeLynSM6qIUc/SdDcYkTvPEfx6KmDt8i++UvWRWdoQxNg4Kr3nBvDeC9Bat
	 sxyWmgAhnjaFrlFXU9nWrqLQz1ADGN+VCcrcsMwFtE2YIqCfe5bS5WxSJIQ12Sbg5+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839891;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ba81qljUfuvJTz919v86vmXzBIJ6jYMnn+bVbM+GB6Y=;
	b=xzu5WaBqFZnjt+hbKGpejEl4Pr+SWZNPyiV04IB1sav79ZStf+AaUXsaH9mFbfo77bkq
	 aaJlXnP756zapVElukqf5ZKhVCaFSKT+7e3PiYY2Ib76NkLLo5IKf4FnVAS3qJ6R0bD5n
	 GYWs2aP2lO2BRq93MLvRFW88blvX2BZpxSr2qIcx/Z/op8G0GO3Q0WEbdzIXiqNBzKUMl
	 bP4vaK9361wqTVfG2B+Zes8k0qmSt7ncvLhAKd1iNZy8LUBrV2NAb99fSGNkoi0ZMOHR1
	 DdXFj6N73CeJGmOGEwPnAzDMWluxyz6ee5kctbgiX+98UNoByUs4k1iTuV+s72LYBfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i849BKF8;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E910606A685;
	Mon, 21 Dec 2026 07:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E910606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i849BKF8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797839891; x=1829375891;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Ba81qljUfuvJTz919v86vmXzBIJ6jYMnn+bVbM+GB6Y=;
  b=i849BKF8ErwVXKicvbiCh9sSos/4Wtsm7dNJsC++u0YQSgxQ/qPNb7aI
   ffyKAI6/FanNb61qE31V4nCKdH3V17/RqB4pKDJt+PPia2LpDMoU4WRl5
   fx/gszeSdq4jSDoabp76Ov/nPRd2AUKUhfVb7IGQ0okSWZ+HH4BYfCMzN
   45LYJZYL8/cJDoLlw1cRXv+kxWcLrHzrzdK3SPDXiEnFltQZ3if1l7Im3
   g6gqEF1+bEhxk+dkcdMZ7DsKsd5bM+g47BfJ5XmczKSTDqYBvjYqeXcvy
   fNnNlRIbB4BEeGIkc7w1cAHHzaxbJdaoH/LvsbMvPYxk2HpfccDgjQYcG
   w==;
X-CSE-ConnectionGUID: 1wRXURmmQAeTksd0OqpGgg==
X-CSE-MsgGUID: HwT9j2nkSa2V4luRMzTxRg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6882112"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6882112"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 23:58:11 -0800
X-CSE-ConnectionGUID: t7E/qDpWRMWnaeH7/HzU7A==
X-CSE-MsgGUID: umF7NSSVSvyzJB7brr4b6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18557449"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 20 Dec 2026 23:58:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfYHU-000000000M7-2jyJ;
	Mon, 21 Dec 2026 07:58:04 +0000
Date: Mon, 21 Dec 2026 08:57:13 +0100
From: kernel test robot <lkp@intel.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>, seanjc@google.com,
	pbonzini@redhat.com, tglx@kernel.org, mingo@redhat.com,
	bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com,
	joro@8bytes.org, vasant.hegde@amd.com,
	suravee.suthikulpanit@amd.com, will@kernel.org,
	robin.murphy@arm.com
Cc: oe-kbuild-all@lists.linux.dev, x86@kernel.org, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>
Subject: Re: [PATCH 1/2] iommu/amd: Notify KVM when the guest APIC log
 overflows
Message-ID: <20261221084717.BuFCDnXS-lkp@intel.com>
References: <20261217144344.508071-2-guanghuifeng@linux.alibaba.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217144344.508071-2-guanghuifeng@linux.alibaba.com>

Hi Guanghui,

kernel test robot noticed the following build warnings:

[auto build test WARNING on d74658b96e25068f71203c4be3d2c2c827f8b10c]

url:    https://github.com/intel-lab-lkp/linux/commits/Guanghui-Feng/iommu-amd-Notify-KVM-when-the-guest-APIC-log-overflows/20261217-224343
base:   d74658b96e25068f71203c4be3d2c2c827f8b10c
patch link:    https://lore.kernel.org/r/20261217144344.508071-2-guanghuifeng%40linux.alibaba.com
patch subject: [PATCH 1/2] iommu/amd: Notify KVM when the guest APIC log overflows
config: x86_64-randconfig-2300-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221084717.BuFCDnXS-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261221/20261221084717.BuFCDnXS-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261221084717.BuFCDnXS-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iommu/amd/iommu.c:1061:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   drivers/iommu/amd/iommu.c:1061:9: sparse:    void ( [noderef] __rcu * )( ... )
   drivers/iommu/amd/iommu.c:1061:9: sparse:    void ( * )( ... )
>> drivers/iommu/amd/iommu.c:1072:20: sparse: sparse: cast removes address space '__rcu' of expression
   drivers/iommu/amd/iommu.c:1072:20: sparse: sparse: incompatible types in comparison expression (different address spaces):
   drivers/iommu/amd/iommu.c:1072:20: sparse:    void ( [noderef] __rcu * )( ... )
   drivers/iommu/amd/iommu.c:1072:20: sparse:    void ( * )( ... )

vim +1061 drivers/iommu/amd/iommu.c

  1058	
  1059	void amd_iommu_register_ga_log_overflow_notifier(void (*notifier)(void))
  1060	{
> 1061		rcu_assign_pointer(iommu_ga_log_overflow_notifier, notifier);
  1062		if (!notifier)
  1063			synchronize_rcu();
  1064	}
  1065	EXPORT_SYMBOL_GPL(amd_iommu_register_ga_log_overflow_notifier);
  1066	
  1067	static void iommu_notify_ga_log_overflow(void)
  1068	{
  1069		void (*notifier)(void);
  1070	
  1071		rcu_read_lock();
> 1072		notifier = rcu_dereference(iommu_ga_log_overflow_notifier);
  1073		if (notifier)
  1074			notifier();
  1075		rcu_read_unlock();
  1076	}
  1077	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
