Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796461037;
	b=SCFzpcLIbAFjVWmVEKUs7p1pnyjR86mCGXYubnkas8KkiSZ+AVY94rbQey8NkDnpvyXi
	 GsfJPWfGMbAENCqszCzFihSpu+AwA7mHJ0NegcNmcnVt4a0G2t/OCPosu92MsDKCt0OtO
	 5uH3bQKjPIRGmbSGDDHgnrBiT5U5mvmWvIzjhf4O0DzK5+suAo4KwEj1qMkghFPX1wqGB
	 iiFtGYfL6MnHJmgeRuxhoN6fUuzc0ClzkLbVXZ+wgfzDiYl73gjZ2rzAVWFRaBtMDiM5M
	 qjQibT8HtsoJ0mHiREAAXAAcS3H0/WFkinyjSFEQo672elfzEQFRgoLaI2NX+rFx82A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796461037;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=clZasyTQmgffVVj7YGDTGOhUMyRtLltGT/LijBv4DG4=;
	b=0e/ysvc/IdKdMeDB21l5ykp7h7Nzbcw6gIAfOk0YV8Edw3v2MyGwRY8l4DOr9xMIj18q
	 Owsel2DP9YQKv8GlspC1OsaDsTwUTxyWMnERGwfOWSDFhPIuS3CMpbUeaDteBjir/tbA2
	 GR1lEk74eLGLtSWhCyMtAIMbhGyx1TLg0xwcm92pc+4DAUHGEDPFVui/ntj6wODh+UiRl
	 uTEcRAmQU62fDoCP9NMD+RhZI27UHs2bUYJV4r1nD7ruA6vbCD/8/GKdGhaCHiQULdXCr
	 RcEKiDTaMU2haquBiSv7et/gkDm5ETx29nM9WxHFTCmsmlW1m/stLZhzm0pOPvz2bow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AeSa6ICr;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D31606A322
	for <iommu@lists.linux.dev>; Sat,  5 Dec 2026 08:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D31606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AeSa6ICr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796461036; x=1827997036;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=clZasyTQmgffVVj7YGDTGOhUMyRtLltGT/LijBv4DG4=;
  b=AeSa6ICrgO6Dv9N2NmUpwsqlQvPOy2Oo+CbyRR3luJeBIAjOM6Z6JxgN
   Y1Fsp+x7F3eKgyKBIErwX27GbWKjc6vQl+7HbyPdvtDYH7eQZUYfcczrC
   tLE1YkU+RDXMMdQMPOvQoeysY7zLcLpTQ+u4CX14jRFILJS31PVscE9M0
   iwHwOZ/G6OCOIXu19xe6VxV66Xexuyl58K8lMVcSYJVZpBvT2bJ+Tt27S
   vvBASUD7grJS9FgAQWOVNOSbpl3iwKVUgPxygkoQZWabwPl2CTYdxDTNd
   PDFtBcUhfMr3oGrFK2PUYkWEFjW+ZpvcCHG27lcbV+AnNfoedSw+60dtv
   g==;
X-CSE-ConnectionGUID: gSbPQ/cASTW+pf8Z2C56aQ==
X-CSE-MsgGUID: OHpcKlJkRcq8NsdzI5Xa+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5445341"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5445341"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 00:57:16 -0800
X-CSE-ConnectionGUID: Hq/+vHKjToSAM0YOWwfJ1w==
X-CSE-MsgGUID: 32fhokoLQyihXMy42+NCsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14308527"
Received: from blu2-mobl.ccr.corp.intel.com (HELO [10.124.249.52]) ([10.124.249.52])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 00:57:15 -0800
Message-ID: <f9b1b764-8276-4022-9fcf-93e4d2fb8ac4@linux.intel.com>
Date: Sat, 5 Dec 2026 16:57:11 +0800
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
Cc: baolu.lu@linux.intel.com, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 iommu@lists.linux.dev, catoipan <catoipan@tencent.com>
Subject: Re: [PATCH] iommu/vt-d: Add refcount for context entry
To: catoipan <catoipan@163.com>, David Woodhouse <dwmw2@infradead.org>
References: <20261204113040.11660-1-catoipan@163.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261204113040.11660-1-catoipan@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/2026 7:30 PM, catoipan wrote:
> From: catoipan<catoipan@tencent.com>
> 
> domain_context_clear() clears the context entries of every
> DMA alias of a device, so when unplugging one device, the
> remaining device with same DMA alias will hit translation
> faults for DMA request:
> 
>    1) enable DMA remapping for intel-iommu
>    2) unplug a device behind a PCIe-to-PCI bridge
>    3) the remaining device issues a DMA request -> DMAR fault
> 
> Add a refcount for each context entry. An entry is only cleared
> when its refcount drops to zero. The refcount is taken in
> domain_context_mapping_one() and context_setup_pass_through()
> before the context_present() check, and dropped in
> domain_context_clear_one().
> 
> A present entry is no longer reused blindly: when its translation
> type or domain ID differs from what is being programmed, it is
> rewritten. Without this, switching a group of alias-sharing devices
> between two domains would leave the shared entry pointing at the
> old domain, which becomes a use-after-free once that domain is freed.
> 
> This only affects the legacy (non-scalable) mode; in scalable mode
> the RID translation is programmed in the PASID table instead.

Did you encounter this on real hardware, or is this the result of code
inspection/static analysis?

I don't mean to say this is not an issue. I just wonder if it is
triggered in reality and whether we have a concrete real-world use case
for it.

If only the devices behind a PCIe-to-PCI bridge with intel iommu in
legacy mode matters, how about checking the alias device type before
clearing the context entry?

> Signed-off-by: catoipan<catoipan@tencent.com>
> ---
>   drivers/iommu/intel/iommu.c | 95 ++++++++++++++++++++++++++++++++-----
>   drivers/iommu/intel/iommu.h |  6 +++
>   2 files changed, 90 insertions(+), 11 deletions(-)

Thanks,
baolu
