Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797212248;
	b=viFOmRQNd1wgwaUDSbhDmj87YJ5Su5uDnmA6bsoUVhCm4ZxZ52cue9kwlYrIazUYPw8A
	 +c/wh9KztaQ4x+mHjutvX3pP07r90HAnndqkSSw45EqZRIbh7VFkkFW2cdo3y25ux0d/5
	 oFZbqiOB7Tixky6I8RRHDpuXervoB2KWpoi6i3ZBmPo3wvV7EeOMOTims0feHdunmQJ6v
	 WxUtTjqSNbleynbiXuGSbxJkUzMFZv5IeufkDoM0cB3CYY7a0jQ7k8wMC4+pzlLHHsaPD
	 kSHmoCgZaaIoXkgEQsBXkVEzZDdLZp0X7pX92xFR0RYucX5DrE4JBQXu/jxvIrgQipw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797212248;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=awEBTMOOuXLkM5PGtIrHASWjizkx2PlE/XAatpuXRwE=;
	b=c4XykT2PjVDM/azt1/a4TVYh68tbdk1gVYYINz7+f8aINiXWFGVifRT/LYjdef6KAL6O
	 MAKEcxbY2bE9mGotPYF8RaOsoBx7pwIJkNHYhYqyzvWjyuOcNgVg4ikjGbEeYVi6ciq+E
	 8lCgoh+c3QzHWHt7Nfn9jUZPtWNuCytTzK86AnJLe3nV3BIUvE5ttYkTx8sQf7su+Qr7m
	 BFi/BxUFeeG/0z1nukUC8sid7zl9BGXdif2foU+SxFEcjHS1Fv6ze9/A3I6t/OqSGuijW
	 /MOnSaDDDEEZfxh0B46j0prq4oUgqFNx1PCRWNl0PIoqFSMc/Gc1s77SMjD3Xy6R3vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fyiGuVv0;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB3C606A31D;
	Mon, 14 Dec 2026 01:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fyiGuVv0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797212247; x=1828748247;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=awEBTMOOuXLkM5PGtIrHASWjizkx2PlE/XAatpuXRwE=;
  b=fyiGuVv0jubNkWDdGibmPviRI5Okw9w7sYkISJ/yV1kigDQahSWy02th
   dvlX/kF9GTjaO2byjL4iVKdMdHIIp8LHJKfQE8dxxM4Gi6C0pxH5N+v9c
   SRS4xScDHRms11iqZVr0G1mmPUAhQ+W51/WilweWSJRRAFywi6U+Yo3aQ
   FrxiORx9ztQQnaq/vjNUtLNqUSXpI+5pAcDh8+Jyj6C5bXLe6Rd8iTGhq
   PSP54SWVEVJM78jO2ztViFYTOSFenlJNDF3RR+ukPpHfFiS0HpvhVeqD9
   2tSQz4ta8+Y7UDNtVJu2Bvh1u9VIfudkUYk6bPWfZfYDe7zemheEDdmhN
   w==;
X-CSE-ConnectionGUID: dzDnCdLKQ7iVIlbts0yncQ==
X-CSE-MsgGUID: qQOtBus4QoOcQS2ESvisGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6125676"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6125676"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 17:37:26 -0800
X-CSE-ConnectionGUID: ZM/cqTTFS1qO4swa/Ez7bA==
X-CSE-MsgGUID: yP7fj9hbRUmI6vaihhJR9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16938215"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 17:37:24 -0800
Message-ID: <4cdfd100-0c5e-41ce-ac5f-7c5407bc506a@linux.intel.com>
Date: Mon, 14 Dec 2026 09:37:21 +0800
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
Cc: baolu.lu@linux.intel.com, iommu@lists.linux.dev,
 David Woodhouse <dwmw2@infradead.org>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Damien Le Moal <dlemoal@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, regressions@lists.linux.dev,
 Jerry Snitselaar <jsnitsel@redhat.com>
Subject: Re: iommu/vt-d: data corruption, AHCI gets IOVAs inside its RMRR (HP
 Gen8)
To: Robin Murphy <robin.murphy@arm.com>, Pe3k <pe3cek@gmail.com>
References: <CAGvcwsDdKSZe0reeuT0eQabaSbM6+KAfwFimxiqhvKrjD2nQeg@mail.gmail.com>
 <3304e166-c2e6-4bda-bc75-46ca73f836e1@linux.intel.com>
 <CAGvcwsDMECLevqiy5iY2LOpPAoFknYVp+bJ+HDX8YemdzeUJCA@mail.gmail.com>
 <CAGvcwsBkQbYmHpMGHT3oRYKZDs+5VBJRFK9YJOGDJxh9WCtmZw@mail.gmail.com>
 <84d6edb4-b85c-405d-b22c-693d4ea5451a@arm.com>
 <CAGvcwsDGF5ZO+NFigkYcMemr5OmfeSkgvFFMdnSiX_R1sb19TA@mail.gmail.com>
 <4cf3ea0f-2aea-4d55-a460-2b16d9f20464@arm.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <4cf3ea0f-2aea-4d55-a460-2b16d9f20464@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Robin and Peter,

On 12/10/2026 12:19 AM, Robin Murphy wrote:
> On 09/12/2026 6:09 am, Pe3k wrote:
>> Hi Robin,
>>
>> Thanks for the explanation. Understood that the real fix is untangling
>> iommu_dma_init_domain() into its domain and device parts and hooking it
>> into iommu_setup_default_domain(), and that this is not a quick change.
>>
>> Since the current behaviour silently corrupts disk data on these
>> machines (since 5.11), would a minimal interim fix be acceptable for
>> mainline and stable until then? For example the one-line change, or a
>> variant limited to the boot-time probe path. Or is it better to wait
>> for the rework?
> 
> Yeah, we really should do something for stable, but having had a quick 
> play with trying to pass extra flags through the existing flow, it seems 
> hard to do something sufficiently simple from the iommu-dma end that 
> isn't also horribly sketchy and liable to attract dozens more patches 
> attempting to "fix" it further...
> 
> While it's still a pretty yucky option, given that it does seem to be 
> isolated to these particular HP systems, I wonder if a quirk in 
> intel_iommu might be the least-troublesome workaround for right now? It 
> seems that intel_iommu_get_resv_regions() already makes RMRRs common 
> among devices downstream of a conventional PCI bridge, so doing the same 
> thing for functions of a conventional PCI device on the root bus - which 
> according to the logs on the bugzilla appears to be what we have here - 
> seems like it could be simple and justifiable enough? Baolu, how much 
> would you hate that idea?

I don't hate this idea at all. In fact, I agree that an intel-iommu
specific workaround is the most practical approach right now, given that
the Intel VT-d community discourages expanding RMRR usage (it is
strictly treated as legacy compatibility), and the intel-iommu driver
already shares RMRRs across devices downstream of a conventional PCI
bridge.

We can keep this workaround tightly scoped: limit it to functions of a
multi-function device on the root bus that lack ACS isolation and
therefore share the same iommu group. We need Peter to confirm whether
this is indeed the case for the HP Gen8.

Peter, are you willing to submit a formal patch for discussion, or would
you like me to post one? I don't have a Gen8 machine handy, so either
way, we will need your help to verify it.

Thanks,
baolu
