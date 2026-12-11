Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972873;
	b=MQVGVptaPIs0By7Hq1I2yoFPd3ITjn433wGqgkghXSWFCYri5+Utxvbmv1SYmlMuwBn2
	 mk64g1kCwTnS2egVZxs2ZBXb9KXiqlFJm4hLDttgkwwAYZ6akVBz3a6BvHHqzND3D3jdb
	 Hem1FATuqzQgPQBaTD7GkEeEi9yOLHPoZwVo9VRvWVom7suqOjVMOfjVlDjnSfr0lCDCw
	 GCT0xtFE2Upr8sfIxPKDYQGsLHoOKROSWjya+QEFp7F7nitON1dE45fOPm5B3nxu6Os+4
	 Za/fBn02CDmBeknDvLTvxvwQTxaT5ge4WxsnF4RnqdaE76ZzuQuDpL/4GbRAcUXYDRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972873;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HOug1KxMe3yjsNPHfWqynYY4MTHd6k9sbjufGOxfd+c=;
	b=Od9K/dJ15lmYYIhjhr8DDNDjjCrGnuGufXuL0OoBpG14olGxGUQH/Ewz3D4WE5qpwxIl
	 K9usMQ+V+PTjVykBRD2A5bu6Xo2ucU3+d3VVXjC1mohIEm9TKuata496wSav/RN8+hNEZ
	 eOEiOzUUnYShfV/yikI6q8U5cWCaUi0btYe8h4X50OYSpHu+f9gCQzE1yaPln/z0YG7ri
	 1P68P88sdU6YsE7rCeypaK/LYcOjdZESibsyc58wGPBtdELxA94WRK9a0fA5RpjMFEjqM
	 4rkBhMfQABD1SnbixgtL01Gupmm8qxaZU2XeSgzfQ4v/4hHkG4uDI0nPw2WdnT8NF8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RPaM8zLE;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA64606A331;
	Fri, 11 Dec 2026 07:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA64606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RPaM8zLE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796972872; x=1828508872;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=HOug1KxMe3yjsNPHfWqynYY4MTHd6k9sbjufGOxfd+c=;
  b=RPaM8zLEvkvoS1Md/sZSliritgTLwwDNLptHs+IRoKJtkezcP1kX6DJL
   MILfvirHChT76tlai9hJomtfVw4KID4jduIwFBhSt0cpM521YJnTjW7tK
   8PwgfafZr/ykfO7x/KKivvfBQjKIrDgDJPVm0Jal123M4jvSMjzRIcGgi
   hmJsUJsH8ee/0CckHjleIuaSxfxW2HVYPUhY+sAbCVJ3Bud7aN0xofquE
   1RwlhI+Dfw0Sty366ZoRyH/jmxQxtqxNQSbjlraH0RXjPfInk8R0orAea
   e60TeWpIrBk31H5i/QUqpxzxaiqAm2At6aPREz17f8e2airfz+uFP0YJu
   Q==;
X-CSE-ConnectionGUID: /wAXSEc0QwmTZnJ5k7BOhg==
X-CSE-MsgGUID: cUlm4jRrRc+hngm5NcaAmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5967919"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5967919"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:07:51 -0800
X-CSE-ConnectionGUID: Z0cE4RjdS1eLu6VcbGnlPQ==
X-CSE-MsgGUID: vt1HxE4GQTCFA+0Vg+PD1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15678474"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 23:07:47 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbujI-000000008gJ-0ny4;
	Fri, 11 Dec 2026 07:07:44 +0000
Date: Fri, 11 Dec 2026 15:07:23 +0800
From: kernel test robot <lkp@intel.com>
To: Sven Schnelle <svens@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Hendrik Brueckner <brueckner@linux.ibm.com>,
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator
 driver
Message-ID: <20261211145945.UMqILlEU-lkp@intel.com>
References: <20261210144240.351272-4-svens@linux.ibm.com>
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
In-Reply-To: <20261210144240.351272-4-svens@linux.ibm.com>

Hi Sven,

kernel test robot noticed the following build errors:

[auto build test ERROR on linux-review/Arnd-Bergmann/arm64-kvm-save-and-restore-ACCDATA_EL1-if-used-by-host/20261203-105700]

url:    https://github.com/intel-lab-lkp/linux/commits/Sven-Schnelle/iommu-sva-allow-SVA-without-PASID/20261210-154235
base:   https://github.com/intel-lab-lkp/linux Arnd-Bergmann/arm64-kvm-save-and-restore-ACCDATA_EL1-if-used-by-host/20261203-105700
patch link:    https://lore.kernel.org/r/20261210144240.351272-4-svens%40linux.ibm.com
patch subject: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator driver
config: m68k-allmodconfig (https://download.01.org/0day-ci/archive/20261211/20261211145945.UMqILlEU-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211145945.UMqILlEU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211145945.UMqILlEU-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   In file included from arch/m68k/include/asm/mmu_context.h:5,
                    from include/linux/mmu_context.h:5,
                    from drivers/iommu/iommu-sva.c:5:
>> include/asm-generic/mm_hooks.h:10:40: warning: 'struct mm_struct' declared inside parameter list will not be visible outside of this definition or declaration
      10 | static inline int arch_dup_mmap(struct mm_struct *oldmm,
         |                                        ^~~~~~~~~
   include/asm-generic/mm_hooks.h:16:42: warning: 'struct mm_struct' declared inside parameter list will not be visible outside of this definition or declaration
      16 | static inline void arch_exit_mmap(struct mm_struct *mm)
         |                                          ^~~~~~~~~
>> include/asm-generic/mm_hooks.h:20:15: error: unknown type name 'bool'
      20 | static inline bool arch_vma_access_permitted(struct vm_area_struct *vma,
         |               ^~~~
   include/asm-generic/mm_hooks.h:1:1: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
     +++ |+#include <stdbool.h>
       1 | /* SPDX-License-Identifier: GPL-2.0 */
   include/asm-generic/mm_hooks.h:21:17: error: unknown type name 'bool'
      21 |                 bool write, bool execute, bool foreign)
         |                 ^~~~
   include/asm-generic/mm_hooks.h:21:17: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
   include/asm-generic/mm_hooks.h:21:29: error: unknown type name 'bool'
      21 |                 bool write, bool execute, bool foreign)
         |                             ^~~~
   include/asm-generic/mm_hooks.h:21:29: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
   include/asm-generic/mm_hooks.h:21:43: error: unknown type name 'bool'
      21 |                 bool write, bool execute, bool foreign)
         |                                           ^~~~
   include/asm-generic/mm_hooks.h:21:43: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'


vim +/bool +20 include/asm-generic/mm_hooks.h

d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02   9  
c10e83f598d0804 Thomas Gleixner     2017-12-14 @10  static inline int arch_dup_mmap(struct mm_struct *oldmm,
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  11  				struct mm_struct *mm)
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  12  {
c10e83f598d0804 Thomas Gleixner     2017-12-14  13  	return 0;
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  14  }
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  15  
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  16  static inline void arch_exit_mmap(struct mm_struct *mm)
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  17  {
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  18  }
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  19  
1b2ee1266ea6477 Dave Hansen         2016-02-12 @20  static inline bool arch_vma_access_permitted(struct vm_area_struct *vma,

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
