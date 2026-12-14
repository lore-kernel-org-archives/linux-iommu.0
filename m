Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241085;
	b=tNms/N2axDpMsmps2B3KPJgD/gPg5lfxp+a/Sd/VeMn/CcWY/SLZfBTrYYpAhwxaDALG
	 atDdnUQdTx5qulDgx3sxMQB8A6rTMujDR9jhgphVN+74SzKO+OI5jl+Bd7e12NqnbF7bi
	 qpTbqjIIcAXeIQQ2sNZwXVb4vtXRyRW5vp9CG3RujGid3gaZtoGZ63qGvYVVbm1n0YVv4
	 QVpN2fjI0htGA3leNyB3A7Ht4X3/s+jzmV0Y8H8Jyb21pr/lKVz7XFHauIkeM9BdBtRo0
	 emJc7lHPeZ5vfVH0yuKbxgZrE06qaxwRHKQrQQMMh3yPwK6Z+n4SkgxozocFkXUvCDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241085;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2QCL0lo2+BwNZKZmP5+ZWqw9ON5HuWgEcu059pyHe+A=;
	b=eJbkVxe6LvRI+JlnZARaGPgc5vrAzt1yWm2+W5yprh6NR8QABcFtHeZ7oIvFF4FAACAc
	 3ir6qqIy00daC3oTMytunOvPtSz7/IY7XclzdBeCJ7f72aAjEAqqyoT7MqT15O8cYc86C
	 a3OU+/5gj9mUjkGawMaymxK6gaaj7CFPMrzEup7Ck1O+2g+uZazSu5Astwnd1T1Z8/PJV
	 8TUAfLUvhaQ6z9AqfM0BMdn0eYGXerbBoY/eUktYSX+kNpEDMjufuBCpW2dP9PtB95JIJ
	 bBUz9+kLr+ArR23bamdd9EK2aL7Bn9UkpKZCTnA8EAmDWh/KBu70UuKml72hKCbUfsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkJGEy9U;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CA5606A32E;
	Mon, 14 Dec 2026 09:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CA5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkJGEy9U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797241086; x=1828777086;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=2QCL0lo2+BwNZKZmP5+ZWqw9ON5HuWgEcu059pyHe+A=;
  b=OkJGEy9UAN4AXWAkZMNpDQ0fr/NbRdPFLeryill+fnmkmJKNVTcIdqR6
   o0wQP7tJlq9qj+Wxya+X2T/ua/mZVjnCs1aqpcOrqMDj2zSJIqBitOb0m
   vvgDBqFdfHG9dD0+DuGwdZRdqIg03zyoqZuM5uXoNpt7SMcCizLNPHzOQ
   pgO/MR/odgZR06nwu2amzQMXfcUgEblaqLvuzH3kyZbFLPVOga/67ox1v
   yEEqxHyUteCeNouOcJI3ZTWjjQH9H34W2tFm5disnk0gu97fBmKUMHQGb
   +bZ9N8VCJPLjGzeeJsjT2db0/HSp06yIBlm0URC9PV4pLnBwQWP4B25ze
   Q==;
X-CSE-ConnectionGUID: nFIzfFFXT/uGqD4P1WksFg==
X-CSE-MsgGUID: CDBz4HzkRI2PGIE/KwHkFw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6179628"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6179628"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 01:37:18 -0800
X-CSE-ConnectionGUID: 68JYQBBmQ9OkCkW/AVnijA==
X-CSE-MsgGUID: 9rou/oDvRAaBrUiEc48y1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16502378"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 14 Dec 2026 01:37:13 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd2UY-00000000GRH-2GOj;
	Mon, 14 Dec 2026 09:37:10 +0000
Date: Mon, 14 Dec 2026 17:36:58 +0800
From: kernel test robot <lkp@intel.com>
To: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>,
	Yong Wu <yong.wu@mediatek.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev, phone-devel@vger.kernel.org,
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject: Re: [PATCH 4/4] iommu/mediatek: Add MT6983 support
Message-ID: <20261214172627.OJICuau0-lkp@intel.com>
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
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261214/20261214172627.OJICuau0-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214172627.OJICuau0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214172627.OJICuau0-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/iommu/mtk_iommu.c:2076:17: warning: implicit conversion from 'unsigned long long' to 'dma_addr_t' (aka 'unsigned int') changes value from 5905580032 to 1610612736 [-Wconstant-conversion]
    2076 |         { .iova_base = 0x160000000ULL, .size = SZ_256M },
         |         ~              ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2075:17: warning: implicit conversion from 'unsigned long long' to 'dma_addr_t' (aka 'unsigned int') changes value from 5637144576 to 1342177280 [-Wconstant-conversion]
    2075 |         { .iova_base = 0x150000000ULL, .size = SZ_256M },
         |         ~              ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2074:17: warning: implicit conversion from 'unsigned long long' to 'dma_addr_t' (aka 'unsigned int') changes value from 5100273664 to 805306368 [-Wconstant-conversion]
    2074 |         { .iova_base = 0x130000000ULL, .size = SZ_512M },
         |         ~              ^~~~~~~~~~~~~~
   drivers/iommu/mtk_iommu.c:2073:17: warning: implicit conversion from 'unsigned long long' to 'dma_addr_t' (aka 'unsigned int') changes value from 4563402752 to 268435456 [-Wconstant-conversion]
    2073 |         { .iova_base = 0x110000000ULL, .size = SZ_512M },
         |         ~              ^~~~~~~~~~~~~~
   4 warnings generated.


vim +2076 drivers/iommu/mtk_iommu.c

  2070	
  2071	static const struct mtk_iommu_iova_region mt6983_mm_iova_regions[] = {
  2072		{ .iova_base = 0, .size = MTK_IOMMU_IOVA_SZ_4G },
  2073		{ .iova_base = 0x110000000ULL, .size = SZ_512M },
  2074		{ .iova_base = 0x130000000ULL, .size = SZ_512M },
  2075		{ .iova_base = 0x150000000ULL, .size = SZ_256M },
> 2076		{ .iova_base = 0x160000000ULL, .size = SZ_256M },
  2077		[MT6983_VDEC_REGION] = { .iova_base = 0x20000000, .size = 0x12c00000 },
  2078	};
  2079	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
