Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598204;
	b=tTNnnhLl9e5kRCL/KufvoWtDITTl+/Nii44+pUUo0RgUUDC3mKVKWbgdcWE+4Pi36VRv
	 tBMC1zI2hg8fbjSLm9+Mo6mCEjOs+mgOpKNo/zQkjMzP4jOWjmn7SxB4B5hQxzM0cGXu1
	 rMvZjlJVegualbmhlv+t7P4LOFNGx1ciWqyqVnqGyLlchfcrqYSSsfoS8SgE26PmYnBon
	 jykvyQ/A1cgFDVj+96cZaAkysS4TX6W4DOBcV+G0v516umyT0H6IlRcyQUdIbWFYgq/OG
	 q/f9FwedSuqL5dWngkFqhtDbheg5FI5gX7egKrS7y3Wmb14fgS4v/B8uvrPdAWegBMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598204;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=R1XRzpbyPrnrZmsv0bhrWN8/2vVjJg4iQ1APCdPaEmc=;
	b=rfSDkQhLurrfETiwN+70xSgBCzmFfPK5Ww1dz78HliQFL0uPwYoaVXcTmLZZbTTpeiy0
	 xYXZ8FF8anO2+6IQpwEavVfrmqfV22bLTKT2OQLO1HjjB4TK0QowCdjU9wEI9yYrrsjXu
	 A6SLOgR965Emw1KBBPhHwCi/3t/oa7EQRA6VeprMFOFuGDk2DKs9RyhLfY9r3iTusQ3Hf
	 g652Tkt2zW+IZGhskJtWJ/C39x6jU0xjDWRjRHy0DSavWZdkVrmv29hsGND8GDJvybMzQ
	 n81oaRFyuLMetL+DAwa/vElUSuKzTv/GrGxENKmLYvjYlWGIUPOjKnHuSgAfwyv4MMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kD5Rvqh/";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40634606A6AC;
	Fri, 18 Dec 2026 12:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40634606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kD5Rvqh/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797598202; x=1829134202;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=R1XRzpbyPrnrZmsv0bhrWN8/2vVjJg4iQ1APCdPaEmc=;
  b=kD5Rvqh/WNX/PGYLoO6xioLz6W2I9hyoSJ9W8eWAIIjKapAI+rZsoBPq
   ywPevul2DWVXsIN1IE++9/+w0hfCFH6BDseRUvVujIszkt9emOSdriS5H
   /DTF6uOtQk4mMUb0pnNyG73CW11aL0QhOf6Ay1wwEgXS/Rk+pSW4prcJF
   vi9Q0UD+KWefw5s0plFY6Tao7MwUSe57NHoj2H2Jw0pjG3EZHM15kLb0x
   6kfVqb0JP2bhcAkX0S2R4PMKxhanglmgU/3oBWreBrBrotCDQ7luSeoeI
   6sKLXm3CRR66Put9o0cJCiyOyLYwa4NIOIIntY4Eo6sKjSY1LCIqmcwKj
   g==;
X-CSE-ConnectionGUID: 23xJRFAlRAy9KuQu+uJ/Wg==
X-CSE-MsgGUID: ptzoEKXJSP2sWpSmHFIPcw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6661369"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6661369"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:50:02 -0800
X-CSE-ConnectionGUID: 28NPKv7LRAmPizKDtRDaVQ==
X-CSE-MsgGUID: 8bt/bf0nQdOtqtWGNApOcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19641309"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 18 Dec 2026 04:50:00 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeXPK-000000004cD-08nA;
	Fri, 18 Dec 2026 12:49:58 +0000
Date: Fri, 18 Dec 2026 13:49:54 +0100
From: kernel test robot <lkp@intel.com>
To: Roman Stingler <roman.stingler@gmail.com>,
	Joerg Roedel <joro@8bytes.org>, iommu@lists.linux.dev
Cc: oe-kbuild-all@lists.linux.dev, Robin Murphy <robin.murphy@arm.com>,
	Will Deacon <will@kernel.org>, linux-kernel@vger.kernel.org,
	Roman Stingler <roman.stingler@gmail.com>
Subject: Re: [PATCH] iommu/dma: honor lazy TLB invalidation in
 dma_iova_destroy()
Message-ID: <20261218134006.bt6ZQZAL-lkp@intel.com>
References: <20261217212441.12268-1-roman.stingler@gmail.com>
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
In-Reply-To: <20261217212441.12268-1-roman.stingler@gmail.com>

Hi Roman,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linus/master]
[also build test WARNING on v7.4-rc7]
[cannot apply to next-20261217]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Roman-Stingler/iommu-dma-honor-lazy-TLB-invalidation-in-dma_iova_destroy/20261217-222441
base:   linus/master
patch link:    https://lore.kernel.org/r/20261217212441.12268-1-roman.stingler%40gmail.com
patch subject: [PATCH] iommu/dma: honor lazy TLB invalidation in dma_iova_destroy()
config: arm64-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218134006.bt6ZQZAL-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218134006.bt6ZQZAL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218134006.bt6ZQZAL-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/iommu/dma-iommu.c:1873 function parameter 'gather' not described in '__dma_iova_free'
>> Warning: drivers/iommu/dma-iommu.c:1873 expecting prototype for dma_iova_free(). Prototype was for __dma_iova_free() instead
>> Warning: drivers/iommu/dma-iommu.c:2120 function parameter 'defer' not described in '__dma_iova_unlink'
>> Warning: drivers/iommu/dma-iommu.c:2120 function parameter 'iotlb_gather' not described in '__dma_iova_unlink'
>> Warning: drivers/iommu/dma-iommu.c:2120 expecting prototype for dma_iova_unlink(). Prototype was for __dma_iova_unlink() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
