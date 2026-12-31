Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742841;
	b=45QT7KKZvO7WheXudWBj/+dUwcV0jppI8XnyPFtPaxGn3uOTwq9QljMFH27OZL/jczuQ
	 MNjOXmcCB/bDqONgn51BcRltFdnBDyfjSG54TIFMWy7nbLdkdAtQp4o1MnRz2zprHiJNY
	 /j2ZH7ZPp1FpXbdKaztqWcPf9XApiiSw8KEQYqjTFcABJCrOOpirEGlUjcRD/lkobly5O
	 v09G3/l1lLNwOl+XsgiwIdn9bFlAouAZ9XePP5l0cDPRcIM0+PkHMuM/dSKyVfduzS1Wh
	 LnUxC9jNee4rkbg7oz3jjG7jsMDgo2CVKNtDKE5dDSKl8V1fVx3cnLKo3W3dQjBGxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742841;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CzleqQ1ht1g3mKKqV8wT4Q7az8NbJBG73gAfLF7FeLY=;
	b=Hpd5duZniPsA5aQ3SqvWBJp/hxMgPB6vwDaXrLMFL6vuzFFOFI0yH5VEg0tqnqJxXQY+
	 Tqpc8d9b9ue8P3qMuFfJRXgNAuKl+6l8nHX8EpLLKYL6jHTDkQqRvfrwKHF6QbndvVAAU
	 tZoGzlAMPURQ2MjU5kBzuTirAWyvIwxZjCdYVLrPx1qIE0LXsOy2GAuxxdSDsFsDD6jCu
	 ZdjuzR3ZKh2d7umlp3LWQPRoZf9tRYSj9V9ToIoxdvYCwzAL78GQHc6kCaP/KryfRFiLt
	 MPwPfrRhSOWgRONKQr6/Zt60wAKh/47JehZQ6PT99uo86ZVJeld9owaqNCOPzP+yYfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WUo9rHhM;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA78606A687;
	Thu, 31 Dec 2026 18:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA78606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WUo9rHhM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798742842; x=1830278842;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CzleqQ1ht1g3mKKqV8wT4Q7az8NbJBG73gAfLF7FeLY=;
  b=WUo9rHhMO9Al4oJw7A8sI4VbgaBXHRqlsItvXLOeJyPb93t0oHK3sYU3
   lqK6jsmJcqOEbdzGg+/HpFMaNckxDFTdcyTnC3bZKfViHu18iBFjV8uyS
   4PAStmi3884Kf679jL65bXsa6UYZLOViUJk+Q3hSmMLWAfHSZ4e+NhzAa
   LzQNsoBppvJa3+ua2Fy/dtAah3XbutmTKPkEXr3H+E4qQKLjQe9nVusGx
   AApVL4gKg0AnpszaNF1eJFA7U03fgPFJmWkeah3V24zTfq7Gb6yvr72R5
   7R5MaIobLxn1mTmDwhg4Ra8/pI8aZEwPcbMQsHHnDe1UV0BznaEk5pfnF
   A==;
X-CSE-ConnectionGUID: Imxq+SkbRKGOC3rkIBFnJQ==
X-CSE-MsgGUID: fSZxRzXsTtWa0FuzI1tWtg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7557031"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7557031"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:47:21 -0800
X-CSE-ConnectionGUID: 7Xxf8FNXSlGJveUXB/hGVA==
X-CSE-MsgGUID: 55qgGTbHTEK4TvO+Y7sRmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="17737860"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 31 Dec 2026 10:47:18 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjLBD-000000000YR-2OyS;
	Thu, 31 Dec 2026 18:47:15 +0000
Date: Thu, 31 Dec 2026 19:46:56 +0100
From: kernel test robot <lkp@intel.com>
To: eltavine <me@eltavine.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Robin Murphy <robin.murphy@arm.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>, iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iommufd: Drop viommu refcount after unlocking in
 veventq destroy
Message-ID: <20261231194604.DOlHaw5o-lkp@intel.com>
References: <20261231044508.58439-1-me@eltavine.com>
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
In-Reply-To: <20261231044508.58439-1-me@eltavine.com>

Hi eltavine,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b9e6e52465c9671bf006314041a9f8fd5277f9b1]

url:    https://github.com/intel-lab-lkp/linux/commits/eltavine/iommufd-Drop-viommu-refcount-after-unlocking-in-veventq-destroy/20261231-124508
base:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
patch link:    https://lore.kernel.org/r/20261231044508.58439-1-me%40eltavine.com
patch subject: [PATCH v2] iommufd: Drop viommu refcount after unlocking in veventq destroy
config: i386-randconfig-r2111-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231194604.DOlHaw5o-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231194604.DOlHaw5o-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/iommu/iommufd/eventq.c:233:1-26: __iommufd_veventq_abort() asserts &veventq->viommu->veventqs_rwsem is held but lacks __must_hold(&veventq->viommu->veventqs_rwsem)

vim +233 drivers/iommu/iommufd/eventq.c

   227	
   228	static void __iommufd_veventq_abort(struct iommufd_veventq *veventq)
   229	{
   230		struct iommufd_eventq *eventq = &veventq->common;
   231		struct iommufd_vevent *cur, *next;
   232	
 > 233		lockdep_assert_held_write(&veventq->viommu->veventqs_rwsem);
   234	
   235		list_for_each_entry_safe(cur, next, &eventq->deliver, node) {
   236			list_del(&cur->node);
   237			if (cur != &veventq->lost_events_header)
   238				kfree(cur);
   239		}
   240	
   241		list_del(&veventq->node);
   242	}
   243	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
