Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796971897;
	b=xW3ENLfT9SQZIzttLLs7YwE5n7SNhSMXh0L4cp7RFuKN8McqS6wCtck5iVW/s3h7SE4e
	 PlqrDV+uCFhtRcJ2ebjplusZKtti8DYKEn52N+036Q+AfIA4LhknapdroO7gVoeV2OU5X
	 vhINMqE6+1p9q454XmN4ca2Izy2mwwMm33+mLxULPg11rmRPOopQs48D9JTUKcmaE9m8L
	 CAPRg80xiFt/D3aIy0ZMCyADoJnTcU56nicBCkwUUHeBto/wtqHYptuiShlQakroM4TXE
	 f/RmHnBwqFiirrU3D9cEud6IzznVdjyHpyLYbXM2Xw0bD6lg42WzBtK71maCU6qXdOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796971897;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=54cCgpoXM50KZfFoYI9PDkcudZpgNgdSI1u6WVQ6nAU=;
	b=qkUaObQ8MiRO00yReX7JI1ghuBDqWtf+DsRUt3RO6C/cJT3TBsVQ9afWiiXdQtjV9jYt
	 K6Kzg3n7mJUIEQsQ+dU+0S5IQJSKXXutO0bS/x+w/BHg+GkplrikkiXgxFiag6WKNAf6+
	 lLD/h3NHn53dg9OvAlNpsh+ufvTmtE8s75l4jC53foJmvC2SE2OZujwq8m/HPHR+MSrz0
	 OuueVPvk+8V5I4nwFFLWNCDt1y27K/xw/ffKk3kb6IDCxpMbbMHL785KWU/NwrkxGPswu
	 EyoS6Nuq2bM2HZPEe3odlIpgLRbpXMWg9IwCPoqf+tQDOkcOiOLWoldfP7HLyg/CMVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gsgXN29f;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E375E606A325;
	Fri, 11 Dec 2026 06:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E375E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gsgXN29f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796971897; x=1828507897;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=54cCgpoXM50KZfFoYI9PDkcudZpgNgdSI1u6WVQ6nAU=;
  b=gsgXN29fhDDx1uWNWf3LHx5tJKym3usdm5mK9zkuHrEP3EFGUs5R5InM
   19tVcyxd2+ATk9wKsp1p6rZykd15dGTsJVKrSKkEGnCp1ij+MhvOJthXx
   8t52lvi84eOYf5D6yFFvUkxXggPQ0S0WF4IkkQHbaXXn73mspDZnxBzsr
   wlYsg1p85ahfIr7GUlDcVG0aU2nBC+aj9/TsFg2Tspr0H7wzPiX1NMjXB
   J3wZHgkEw2ryIL3Aibpyc371Nf2GxF8/uewnulh7+HPFzWUWU11LVTV+5
   xFAQyyUf7mFzgi0PjSuP4O+b3q0pS0mRCzP0fOuS6Iekh7O+ClZE1B4e/
   g==;
X-CSE-ConnectionGUID: wdSLtKC6S0uAeD9rMw9xbg==
X-CSE-MsgGUID: gEIDD0FKQz6CX7yqTS7eBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5865440"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5865440"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:51:36 -0800
X-CSE-ConnectionGUID: +NxAhtdnRXyYaybIPa5kLw==
X-CSE-MsgGUID: Kov2HhYbSamIi8lTxA9nOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15675105"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 22:51:33 -0800
Message-ID: <2891434b-3cae-46c6-a649-7df042c6b437@linux.intel.com>
Date: Fri, 11 Dec 2026 14:51:31 +0800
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
Cc: baolu.lu@linux.intel.com, iommu@lists.linux.dev, x86@kernel.org,
 linux-coco@lists.linux.dev, kvm@vger.kernel.org,
 Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>,
 Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe
 <rick.p.edgecombe@intel.com>, xiaoyao.li@intel.com,
 Chao Gao <chao.gao@intel.com>, Binbin Wu <binbin.wu@linux.intel.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/9] x86/virt/tdx: Add SEAMCALL wrappers for IOMMU
 setup/clear
To: Xu Yilun <yilun.xu@linux.intel.com>
References: <20261112043054.2664857-1-baolu.lu@linux.intel.com>
 <20261112043054.2664857-2-baolu.lu@linux.intel.com>
 <axp59WQk/7q/TJkU@yilunxu-OptiPlex-7050>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <axp59WQk/7q/TJkU@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/2026 6:07 PM, Xu Yilun wrote:
> On Thu, Nov 12, 2026 at 12:30:46PM +0800, Lu Baolu wrote:
>> Intel VT-d hardware gains a second set of DMA translation structures,
> 
> First of all, I really think we should start with why the "IOMMU setup"
> should be the first part of PCIe link encryption. Actually for this
> x86 patch, I prefer the log emphasize more on the link encryption
> support, less on the DMA translation.

Fair point.

> 
>> managed by the TDX module and used only for devices assigned to TDs.
>> Each IOMMU has a trusted root-table address register and a trusted
>> invalidation queue, both accessible only from SEAM. The existing
>> untrusted DMA translation path of the IOMMU stays under host control.
>>
>> Before trusted DMA can be used through an IOMMU, the TDX module must
>> initialize these resources. TDH.IOMMU.SETUP does this: it puts the
>> IOMMU into Secure TDX Mode, programs the trusted root table and the
>> trusted invalidation queue, and protects the related I/O resources
>> from further untrusted host access.
> 
> These details are about how trusted/legacy DMA is going to work. They
> will be attactive when enabling Trusted DMA, but here I don't suggest
> we talk too much. The only exception is the Invalidation Queue pages,
> they are explicitly named in ABI and in your code, so make a brief
> introduction.
> 
> But it's good to me that you explain these details in vt-d patches in
> this series.
> 
> I'm trying to write some draft for your reference. Some of the content
> does not belong to this patch, I just try to make a complete story that
> x86 cares:
> 
> ------
> PCIe link encryption for TDX involves multiple host side I/O components,
> such as the IOMMU, and the IDE Key Configuration Unit and the root ports
> associated with the IOMMU. This per-IOMMU I/O stack is allowed to be
> configured by the host OS after a clean boot (though no kernel support
> yet). However, when enabling TDX-based link encryption, it must be
> transitioned into a mode where only the TDX module can access its secure
> configurations. Subsequent link encryption operations must be executed
> in this "TDX mode".
> 
> The TDX module manages the per-IOMMU I/O stack in the same way as a TD
> or a vCPU: Each has SEAMCALLs to create and delete it, and the TDX
> module keeps its state for the object in memory provided by the host.
> 
> TDH.IOMMU.SETUP sets up the TDX mode for one I/O stack. Note that the
> TDX mode is not just for link encryption but also for the following
> Trusted I/O, so this SEAMCALL leaf also does some per-IOMMU
> configurations for Trusted DMA translation. For example, it needs
> contiguous pages of memory to set up a trusted invalidation queue. TDX
> module defines a dedicated in-memory-ABI (called IOMMU_MT) to specify
> the HPA and the page order of each donated memory block.
> 
> Query TDX module how much memory needed, allocate it, populate the
> IOMMU_MT, add the memory to the TDX module when setting up the TDX mode,
> get it back when exit the mode via TDH.IOMMU.CLEAR.

Thanks for putting this together. It's much better from an x86
perspective. I will adapt this into the commit message for v4.

> ------
> 
> When writing this, I feel it may be better to re-organize the x86
> patches.
> 
> We have not been using independent patches to add global metadata &
> seamcall wrappers for a long time. We add necessary wrappers when we use
> them. Rick's DPAMT, Chao's TD preserving, my TDX module extensions all
> follow the same pattern. That solves an annoying problem: The wrappers
> can't support a complete story on their own, so when you introduce these
> wrappers, you need to explain why/how to use these wrappers all by text,
> you need to ramp up the background and the workflow that can't be
> reflected by the code. Eventually in the patch that uses them, you
> repeat all these things again. That makes the changelog difficult to
> write and revise.
> 
> I'm not trying to challenge the splitting of seamcall wrapper & SPDM/IDE
> series, the splitting has merit when the whole series is large. But since
> we present the IOMMU patches as an entire series. Maybe the re-organization
> make our x86-log-writing easier.
> 
> I revisited the last patch that uses the wrappers, and have some quick
> idea that splits it into 3:
> 
>   1. Find the iommu params, inform legacy iommu driver to prepare/unprepared
>      for TDX mode. We use the previously introduced IOMMU kAPIs immediately.
>   2. Emulate the iommu_mt memory amount, allocate the memory, populate the
>      memory layout. Metadata reading could be included in this patch.
>   3. Enter/exit TDX mode via tdx_iommu_setup/clear. SEAMCALL wrapper could be
>      included in this patch.

Good ideas. I already have some patch re-org planned for v4, although
without going as far as merging those two patches. Let's discuss this
further based on that.

Thanks,
baolu
