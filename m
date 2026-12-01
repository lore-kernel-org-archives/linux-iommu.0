Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106520;
	b=c0ucrNo/Lbbuk4wzQ0enXwm4JxGUrzsYGbpAbH7ecYS+ve1+kXnCTSk4k8+XrCWUUwjY
	 mzTpfyz1rsO8ga9VVQxqd6l/GKJMLsc3MwC+vwc4FKKJnC/Aghek1305Ft19hRZYTGw/k
	 2PWWvVpGW1DKPxNjDfsWG+ajI/MdouEhWNoF+gDKs9ewgPeSo7+bVIQCsXt2qyKCnvIhd
	 ogwNFZh6qWjv4NfBrF5hWfCZVdBiGlJDPY/MvxSI9rujEx19wKgoWgJ3USSn54fbMsQQ9
	 UFx6xnA3brLGAirasmdmDJ+en2L87AkJ36I+yNFvJ/2XDoODubig+k7rB45OhgkCe0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=GJfOLVO+DgOhNKwxNYFq9pDw3nUOSJmj2E+GMndQa4A=;
	b=yeJVq3YdzMjErKXelXHXgQJLBg6YhMfhPpusPMnX86c19fnMT7P3I3Il3X0SU3QW0gIH
	 UOvGV/HiSYCVuL+JRcTLHLFezrzsIhtobAdspFvCT3u/M47Xj2bUw3opM3Vyvx/nHMt7z
	 z/yrBj9ufHvO1H0kiYvH64Ec+1WVa1vpL1aCDft+zOFzqkjKjeJx8Ivts3nKqif5HVF5k
	 LCph8eG5i226Bep5gyPPblXTHIKiDFQHluMPqJLRLQZ2kmEfhoDawGjSYQhsF9GMwS11k
	 xcgwoMDwtQ3fSRIaKCrOpVg6BuVTlLOJeHzK4tQW4LQEH1CWIPenFt209kGKiQe0LzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8zXuZ9w;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07DA606A31A;
	Tue,  1 Dec 2026 06:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07DA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c8zXuZ9w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796106520; x=1827642520;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=GJfOLVO+DgOhNKwxNYFq9pDw3nUOSJmj2E+GMndQa4A=;
  b=c8zXuZ9wnhpoLI5i/19lW3KzRj5v4jL1XOEGUucgAN/UxZZ4emvZ6YL4
   htiyMtbnirFd6YS6gGwsnXv2v184pNhAo6vCWNe04e+e8Yn54TXqEicep
   vLxtvL8lT2N0fxzIhN4mpBkXUx9qe/pPnhWVclPCxfeidRiZNLfIUVclm
   DTh+096QeLEoc50rvMXPFAQeUefymZPI+II3uDUkCp0A2hv9Svx6EGE0u
   p+w8S1T1z1nbQJtslSdaegGw6Re2LbLwPmGQSeDf+J/F+r5md7/aQD+az
   F0DhxzC5ffsZgDZ06EfXGZGDFYaYV10UdDoFInbRV8ZhK9DPuCYi9Mhfg
   A==;
X-CSE-ConnectionGUID: GBEvpZ3bTvaTg1VvDzQSFQ==
X-CSE-MsgGUID: mnsXjOBES2CAy+mrcwmFZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5034319"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5034319"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:28:39 -0800
X-CSE-ConnectionGUID: obRTGsrFSAqw2LJq6HNtDA==
X-CSE-MsgGUID: FsN0UU9ZQr2Ii456QCNv1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="14796039"
Received: from blu2-desk.sh.intel.com (HELO [10.239.156.26]) ([10.239.156.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:28:35 -0800
Message-ID: <7e6c65cd-e6d9-4095-b828-baff9da73200@linux.intel.com>
Date: Tue, 1 Dec 2026 14:28:33 +0800
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since
 "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
To: Laurence Oberman <loberman@redhat.com>,
 Tobias Laas <tobias.laas@posteo.de>,
 Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Niklas Cassel <cassel@kernel.org>, Damien Le Moal <dlemoal@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev,
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 David Woodhouse <dwmw2@infradead.org>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de>
 <awSs5Cw3hFkf4O4T@ryzen>
 <7eb28c6334a655eb5bfbf3035cf1f1ff1041bb3e.camel@redhat.com>
 <ea064dc05dbf146814f1495adad4d39e@posteo.de>
 <8bb1bdab536b9f727b00e6b6d2246f44d5ff8567.camel@redhat.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <8bb1bdab536b9f727b00e6b6d2246f44d5ff8567.camel@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 20:45, Laurence Oberman wrote:
> Lu, is there a known Haswell erratum here? If so, a platform quirk
> that disables superpages (or restores the common-denominator rule)

No, I haven't seen any erratum on this. A quirk for the affected
platforms seems to be a right approach.

> when the igfx DRHD lacks superpage support seems like the right fix,
> along the lines of the earlier Geminilake igfx superpage quirk,
> rather than limiting max_sectors in libata.

Thanks,
baolu
