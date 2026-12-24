Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129571;
	b=QNsMZNJcT6p0OpK/Cz4OKV4u+rpZe/GzcUfwOZitBBl7Ye//1QFEvJ86PqTpOLc5h0h4
	 6SPcd3PIKLvvK4WbBLqTg5iW9mDu3b83aQ9J1XjcpLuStzYYocH9DzntJa/RQlIvgiEMD
	 hxydYLmrEA2HfN13L3jxN8vujRX6LqoZBnyROAH0nvZ8HHbvs4kbvsd4jN4rxMTmUtVzg
	 N5kFHUrFTi98SZOGULumIhBRzD8A7k+3J0b1uACcr+2WqrgrudwHk3CFdbY2Nyh2c90aU
	 +xjs+lnqjW5DAOLE8BQOTqE1at/SV5pk4jrX7nZQuVBn0Yz8RAqAnBvS6ojYj3BwB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=V0CvceSGKw8k2CY3SIg13UdOF8yDDDzwFu33kI9SN9Q=;
	b=yCpP2bIySWhBiUy51qqN/FWtI32AaoBYD8JoAr5tu2qBskP+jFm910aJv2vpKzpe29re
	 YuTmGXr/GxQxIDDKrFcpt3HVUgKYLZmEd3d5Ttebm3+qUjki6Unq/EcgQwOkLkRXKfcvi
	 CyEqaVIAwQlJVYMuaWaqKRqFgoy7BuO0ZFDBjNgM9zLmsnRKbtGqYfOS8BFQL+HD/ERzo
	 /TD8/CyMgdk6FUwmajQrB9Yi1qa5WVjE91cg/3naKFNXCNvCUsfl0wrWJDUKJR0LBIc1/
	 faqyABKSQCz879U8p5I4yjAa33vBPH42UQeeeOno1Ep+3EA5df7u5qLHbdsc/Ho5MgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJbhwXpn;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5525606A31A;
	Thu, 24 Dec 2026 16:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5525606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EJbhwXpn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798129571; x=1829665571;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=V0CvceSGKw8k2CY3SIg13UdOF8yDDDzwFu33kI9SN9Q=;
  b=EJbhwXpnn3INdejrcid4nCp3F5467e4FzbhPwKFTUhvc4ihYCUtyq2wL
   Mpzny3vuiyzOg2euJHIBu74DGaHHO/Yp3qvrParKpswlAZdIVlS0Lin5u
   ASIZADpEmp2IV3ZFPFV/U9oraRhr3GN/a6v4bLSu1lnwLf53QgbFQOBCy
   IQNedTE1MwovPc+d2kC5755QoYFiZ68Ca/GZjSX73c1kcWuAfDlHZh4td
   +bafEGgf9cvvTwxGJ2v9QwP3F7c+pShDKnrCYzRjEh0S6a/Ajd0J5qvjV
   J1b2e5HsRnsczO+YMaEC8qNOTT4+kOumsCbMYtmhLBJkUOo8DWxvF0e4m
   g==;
X-CSE-ConnectionGUID: ERwuut4oRrmN8n2hoEO1jw==
X-CSE-MsgGUID: jSYp+ck2SAqkzff3BqLHCw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7264711"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7264711"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 08:26:10 -0800
X-CSE-ConnectionGUID: oA3qkopJRQSHsh9km0r/sg==
X-CSE-MsgGUID: KwKxQLZLTEGv6/g4Rz4GnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19733479"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 24 Dec 2026 08:26:06 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgldj-000000001th-00xj;
	Thu, 24 Dec 2026 16:26:03 +0000
Date: Thu, 24 Dec 2026 17:25:12 +0100
From: kernel test robot <lkp@intel.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
Cc: oe-kbuild-all@lists.linux.dev, bp@alien8.de,
	dave.hansen@linux.intel.com, hpa@zytor.com, iommu@lists.linux.dev,
	joro@8bytes.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
	mingo@redhat.com, pbonzini@redhat.com, robin.murphy@arm.com,
	seanjc@google.com, suravee.suthikulpanit@amd.com, tglx@kernel.org,
	vasant.hegde@amd.com, will@kernel.org, x86@kernel.org
Subject: Re: [PATCH v2 1/2] iommu/amd: Notify KVM when the guest APIC log
 overflows
Message-ID: <20261224172008.eYWmDCal-lkp@intel.com>
References: <20261224080719.180959-2-guanghuifeng@linux.alibaba.com>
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
In-Reply-To: <20261224080719.180959-2-guanghuifeng@linux.alibaba.com>

Hi Guanghui,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 204d9a62039b78714199e4e77b03d07618af1f3e]

url:    https://github.com/intel-lab-lkp/linux/commits/Guanghui-Feng/iommu-amd-Notify-KVM-when-the-guest-APIC-log-overflows/20261224-160718
base:   204d9a62039b78714199e4e77b03d07618af1f3e
patch link:    https://lore.kernel.org/r/20261224080719.180959-2-guanghuifeng%40linux.alibaba.com
patch subject: [PATCH v2 1/2] iommu/amd: Notify KVM when the guest APIC log overflows
config: x86_64-randconfig-2301-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224172008.eYWmDCal-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224172008.eYWmDCal-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224172008.eYWmDCal-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iommu/amd/iommu.c:1049:18: sparse: sparse: incorrect type in assignment (different modifiers) @@     expected void ( *notifier )( ... ) @@     got void ( [noderef] * )( ... ) @@
   drivers/iommu/amd/iommu.c:1049:18: sparse:     expected void ( *notifier )( ... )
   drivers/iommu/amd/iommu.c:1049:18: sparse:     got void ( [noderef] * )( ... )
   drivers/iommu/amd/iommu.c:1088:34: sparse: sparse: incorrect type in assignment (different modifiers) @@     expected int ( *notifier )( ... ) @@     got int ( [noderef] * )( ... ) @@
   drivers/iommu/amd/iommu.c:1088:34: sparse:     expected int ( *notifier )( ... )
   drivers/iommu/amd/iommu.c:1088:34: sparse:     got int ( [noderef] * )( ... )

vim +1049 drivers/iommu/amd/iommu.c

  1043	
  1044	static void iommu_notify_ga_log_overflow(void)
  1045	{
  1046		void (*notifier)(void);
  1047	
  1048		rcu_read_lock();
> 1049		notifier = rcu_dereference(iommu_ga_log_overflow_notifier);
  1050		if (notifier)
  1051			notifier();
  1052		rcu_read_unlock();
  1053	}
  1054	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
