Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223258;
	b=q6e2QTafMLZ0dZjhhBLegf/eeCzI5oXrFyF9Z8vm1yGEGN5lVWnc1N7Rw+MDXOg4f6y4
	 VY8pUyL3ISElmu7SNDhCitPU+Ynji89NJDK3P+xi05o1Lb4zjUgH9hpoPaJfwLppaWdYh
	 JiV+idOs6nD8YdDMBXsywXMz+VKGG3rfclE7y9ykbAaAn2lPixwgrtGiduKzeeUNfES6K
	 9JLyzf4e4DzsoDj/Gy234NVJ/Kq1wkOOQ5vQ8pmbzbmhKEmgZduyeZRGfMZ66gpf/I7yK
	 wmfFsu2p5IfXXc0ykc8B+dekmZtIBIOMCrOjwAWC1ayscMPNEbD4NJzspXqd1rtFptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223258;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QdWGIt5KiC7dlKj8/2JFgormHqKvd1sK2NZlOWDNwOo=;
	b=jUjDDRHeBzcCClstiFNFiKm8ydgR0df7nLYvR32KIA6zxYk5ZG5dFDk9ZqxGY3k+DelC
	 jgTlSomF6TS4+QYeDq/+KNXb20RpUtSN9GVFQ/2mua8JFObvOX+mTvgyb8Mt19WCL8TuQ
	 5iy151tH3CjkOYxE/B5750TDNdU9EcnAGxX+EVSvJunmF6/PitAiMs0h6uF/fpUVPJ9YG
	 L97GDMOjzXlLXc1q4CKo3PTRwMQVqVj1r1eivnTBAGdrJP49Vu2gNnZ7gad9uQrmCR4yE
	 GwMWwHIn1T3AQA+PNTaIoM7Y8ICEemkpyNhfVQrPc65XEUhKxRefPJOMzuNxx9wp0KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="NC/NIpXv";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78FB606A329;
	Mon, 14 Dec 2026 04:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78FB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NC/NIpXv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797223257; x=1828759257;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QdWGIt5KiC7dlKj8/2JFgormHqKvd1sK2NZlOWDNwOo=;
  b=NC/NIpXvrMj4ef/mhvnMf06ouAWatabiwqcld2cWk5zAiczqzhH6URIy
   tuV4VbyHAL75oSvfxe0vStjlji0WSCIXexqgkC05+2uSIziGy6N9OEDVa
   bzdzkXNnL9PXQUFT73U+1FGqWlW9qOZBLLkTkwxBGHb1mSQniFS1MMZQF
   ICpTZGbCVRyT2pvvGH6XFJ6T/xfdZh5WzwmaDG/eO9oXAc2jHessgtHoJ
   Ynhq41swdoYJEY/U6i1wnD0szgOmGJdvFW/OfykA7nONWPP9Xr+OUkraj
   DAAtkeyLTG6tVd4vDC9hOnkd7zzfCIH0z6VvJc975M0c4deC9mZkSEg1/
   w==;
X-CSE-ConnectionGUID: hFCdnMliSlqb6Ufjd3OE7g==
X-CSE-MsgGUID: knyUejDYR++yrbyB2S3yuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6149111"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6149111"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 20:40:56 -0800
X-CSE-ConnectionGUID: IJvSZt9KRsKJITqy53idhw==
X-CSE-MsgGUID: dghu0cKBRrqgLM8tSO0Z2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16668436"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 13 Dec 2026 20:40:52 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcxrk-00000000G0d-3qxp;
	Mon, 14 Dec 2026 04:40:48 +0000
Date: Mon, 14 Dec 2026 12:40:44 +0800
From: kernel test robot <lkp@intel.com>
To: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>,
	Yong Wu <yong.wu@mediatek.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	phone-devel@vger.kernel.org,
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject: Re: [PATCH 4/4] iommu/mediatek: Add MT6983 support
Message-ID: <20261214123133.gn4E7eZ1-lkp@intel.com>
References: <20261213-aries-iommu-v1-4-707362ad3b10@yahoo.com>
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
In-Reply-To: <20261213-aries-iommu-v1-4-707362ad3b10@yahoo.com>

Hi Venkat,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b9e6e52465c9671bf006314041a9f8fd5277f9b1]

url:    https://github.com/intel-lab-lkp/linux/commits/Venkat-Yadlapati-via-B4-Relay/dt-bindings-memory-mediatek-smi-Add-MT6983/20261213-140409
base:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
patch link:    https://lore.kernel.org/r/20261213-aries-iommu-v1-4-707362ad3b10%40yahoo.com
patch subject: [PATCH 4/4] iommu/mediatek: Add MT6983 support
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261214/20261214123133.gn4E7eZ1-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214123133.gn4E7eZ1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214123133.gn4E7eZ1-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/iommu/mtk_iommu.c:2073:24: warning: conversion from 'long long unsigned int' to 'unsigned int' changes value from '4563402752' to '268435456' [-Woverflow]
    2073 |         { .iova_base = 0x110000000ULL, .size = SZ_512M },
         |                        ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2074:24: warning: conversion from 'long long unsigned int' to 'unsigned int' changes value from '5100273664' to '805306368' [-Woverflow]
    2074 |         { .iova_base = 0x130000000ULL, .size = SZ_512M },
         |                        ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2075:24: warning: conversion from 'long long unsigned int' to 'unsigned int' changes value from '5637144576' to '1342177280' [-Woverflow]
    2075 |         { .iova_base = 0x150000000ULL, .size = SZ_256M },
         |                        ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2076:24: warning: conversion from 'long long unsigned int' to 'unsigned int' changes value from '5905580032' to '1610612736' [-Woverflow]
    2076 |         { .iova_base = 0x160000000ULL, .size = SZ_256M },
         |                        ^~~~~~~~~~~~~~


vim +2073 drivers/iommu/mtk_iommu.c

  2070	
  2071	static const struct mtk_iommu_iova_region mt6983_mm_iova_regions[] = {
  2072		{ .iova_base = 0, .size = MTK_IOMMU_IOVA_SZ_4G },
> 2073		{ .iova_base = 0x110000000ULL, .size = SZ_512M },
  2074		{ .iova_base = 0x130000000ULL, .size = SZ_512M },
  2075		{ .iova_base = 0x150000000ULL, .size = SZ_256M },
  2076		{ .iova_base = 0x160000000ULL, .size = SZ_256M },
  2077		[MT6983_VDEC_REGION] = { .iova_base = 0x20000000, .size = 0x12c00000 },
  2078	};
  2079	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
