Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897996;
	b=aRVctqD29btCO5hWPGLGWB5go2gxqdxukYOEnwoG1Q/ad9UVK7ZPS7YJ0mLJQcyETimH
	 tlU9jlYmPchX0jgfVrPqn5hOpHhfeIUaq8aS4RZFk+WuyQy4Sza6+iHoXtfBLv0fDq5nA
	 ARJsXzlBFaMLtbmzQYYCnaPC41TwBmsFiRSp7OaMS97AUBYMnr/s7heII+r0q9NUZ4ERH
	 Ps+x+SdvjFqMdoqeuDOanIFVmDHs7Uwl4t3gBxUo/VZIP/WdiXWItihfPMt5/qbisfkjI
	 u2K1CXRR43iDlTX81MbGruDRYtksT6LnO9igw0bYRdzZBYA30jg0lSvI+qhGVklYsbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897996;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=GfCnrRz06rYUKzom7xkOWmY1/gcsouur2Cs7QYj6LhQ=;
	b=homg8Avar4xglf/GjIjGCt9uAXkfjFKLqh5zbXbGG00WjPbagCvA4BoMXc6ZKVhl8vO8
	 mFzks7bLR5LgR2gaBWM28dBzN0Q4IfInnZI1T0lcTar++4Ids+V07yk3CscspXEF/a3BW
	 8D5Vm3QAWh5qNpNy8GF89wCmFOnbdxszvdxYdjVFmZsMt8cAXVcz+wJqDNLdZIpByXbI0
	 0f3WiOZrm627zrEd1I33tR6nCQMqsXmS6fAAZnMorvDocP0tlYH+vezwzxOokVPp8vBXr
	 V7M8t2O/WnSm4XGq9xjKjhY1oyYIFsySYyb4MUg8vSLZ02AFs+bQgZPfkZppRwjN8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="a8Lg/eaR";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD36606A685;
	Thu, 10 Dec 2026 10:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD36606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a8Lg/eaR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796897996; x=1828433996;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=GfCnrRz06rYUKzom7xkOWmY1/gcsouur2Cs7QYj6LhQ=;
  b=a8Lg/eaRDiR918NnzAS35SMfBQQRqCQ15w/aZYPLM/KD4LNhZL0bK35Q
   4hBnSjb88hTlaQL087MP1mHkpkrtD9rCyZqW/mRN7qHFHdTzoCN6bD/xA
   a+AVFU2b7jj45uTO8Ip7paP5Wf0qBiNQQJcFqQhyrbgwrAv8OFda5wkQ8
   wE8CDcKZwSzv9pZaKtBrLnKO0q48V1fKat7MLsyviImcdvAoPWdc0ujRe
   1m9i1vAErCwCSOJbQ7v/5G+ONSVDZA3jeYj2eCfl0cOeyppJHNGU3LN0F
   CMrGHFfBeNZVvCY0Rt4DfaNBAGG/9REjtdJeqwvLpBhZn22tMbyHX2bLQ
   A==;
X-CSE-ConnectionGUID: LDu5GY0LRNOfQe+5bszOLA==
X-CSE-MsgGUID: vmo8dIJtQVG/7MpmOR8uDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5759421"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5759421"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:19:55 -0800
X-CSE-ConnectionGUID: jXW3GFYMTxm5wgdZzoVeQQ==
X-CSE-MsgGUID: +JXRzmUKSL2vyOxzajZ/vQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15578855"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa005.fm.intel.com with ESMTP; 10 Dec 2026 02:19:52 -0800
Date: Thu, 10 Dec 2026 18:07:49 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Lu Baolu <baolu.lu@linux.intel.com>
Cc: iommu@lists.linux.dev, x86@kernel.org, linux-coco@lists.linux.dev,
	kvm@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>, Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>, xiaoyao.li@intel.com,
	Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/9] x86/virt/tdx: Add SEAMCALL wrappers for IOMMU
 setup/clear
Message-ID: <axp59WQk/7q/TJkU@yilunxu-OptiPlex-7050>
References: <20261112043054.2664857-1-baolu.lu@linux.intel.com>
 <20261112043054.2664857-2-baolu.lu@linux.intel.com>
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
In-Reply-To: <20261112043054.2664857-2-baolu.lu@linux.intel.com>

On Thu, Nov 12, 2026 at 12:30:46PM +0800, Lu Baolu wrote:
> Intel VT-d hardware gains a second set of DMA translation structures,

First of all, I really think we should start with why the "IOMMU setup"
should be the first part of PCIe link encryption. Actually for this
x86 patch, I prefer the log emphasize more on the link encryption
support, less on the DMA translation.

> managed by the TDX module and used only for devices assigned to TDs.
> Each IOMMU has a trusted root-table address register and a trusted
> invalidation queue, both accessible only from SEAM. The existing
> untrusted DMA translation path of the IOMMU stays under host control.
> 
> Before trusted DMA can be used through an IOMMU, the TDX module must
> initialize these resources. TDH.IOMMU.SETUP does this: it puts the
> IOMMU into Secure TDX Mode, programs the trusted root table and the
> trusted invalidation queue, and protects the related I/O resources
> from further untrusted host access.

These details are about how trusted/legacy DMA is going to work. They
will be attactive when enabling Trusted DMA, but here I don't suggest
we talk too much. The only exception is the Invalidation Queue pages,
they are explicitly named in ABI and in your code, so make a brief
introduction.

But it's good to me that you explain these details in vt-d patches in
this series.

I'm trying to write some draft for your reference. Some of the content
does not belong to this patch, I just try to make a complete story that
x86 cares:

------
PCIe link encryption for TDX involves multiple host side I/O components,
such as the IOMMU, and the IDE Key Configuration Unit and the root ports
associated with the IOMMU. This per-IOMMU I/O stack is allowed to be
configured by the host OS after a clean boot (though no kernel support
yet). However, when enabling TDX-based link encryption, it must be
transitioned into a mode where only the TDX module can access its secure
configurations. Subsequent link encryption operations must be executed
in this "TDX mode".

The TDX module manages the per-IOMMU I/O stack in the same way as a TD
or a vCPU: Each has SEAMCALLs to create and delete it, and the TDX
module keeps its state for the object in memory provided by the host.

TDH.IOMMU.SETUP sets up the TDX mode for one I/O stack. Note that the
TDX mode is not just for link encryption but also for the following
Trusted I/O, so this SEAMCALL leaf also does some per-IOMMU
configurations for Trusted DMA translation. For example, it needs
contiguous pages of memory to set up a trusted invalidation queue. TDX
module defines a dedicated in-memory-ABI (called IOMMU_MT) to specify
the HPA and the page order of each donated memory block.

Query TDX module how much memory needed, allocate it, populate the
IOMMU_MT, add the memory to the TDX module when setting up the TDX mode,
get it back when exit the mode via TDH.IOMMU.CLEAR.
------

When writing this, I feel it may be better to re-organize the x86
patches.

We have not been using independent patches to add global metadata &
seamcall wrappers for a long time. We add necessary wrappers when we use
them. Rick's DPAMT, Chao's TD preserving, my TDX module extensions all
follow the same pattern. That solves an annoying problem: The wrappers
can't support a complete story on their own, so when you introduce these
wrappers, you need to explain why/how to use these wrappers all by text,
you need to ramp up the background and the workflow that can't be
reflected by the code. Eventually in the patch that uses them, you
repeat all these things again. That makes the changelog difficult to
write and revise.

I'm not trying to challenge the splitting of seamcall wrapper & SPDM/IDE
series, the splitting has merit when the whole series is large. But since
we present the IOMMU patches as an entire series. Maybe the re-organization
make our x86-log-writing easier.

I revisited the last patch that uses the wrappers, and have some quick
idea that splits it into 3:

 1. Find the iommu params, inform legacy iommu driver to prepare/unprepared
    for TDX mode. We use the previously introduced IOMMU kAPIs immediately.
 2. Emulate the iommu_mt memory amount, allocate the memory, populate the
    memory layout. Metadata reading could be included in this patch.
 3. Enter/exit TDX mode via tdx_iommu_setup/clear. SEAMCALL wrapper could be
    included in this patch.

Thanks
