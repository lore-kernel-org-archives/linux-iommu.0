Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407502;
	b=T37ptAiO4TzoKQHqx06jlpOEvjoD0j4L1qnksnZkkUrccSP8V/b/bVzrUvwh84FMRvK0
	 aL2fe4TpLx1NoxmgTHsgr0fOoEFiiyLyeghCyi/H7FhNslMpOEP92IPN7atzvNmwlEY5G
	 VhIxfagIfqzpduzX9Y1dRRfQXOjYS0qUFy+vRzYNDBNtVRXp3nTQ8BbVX5MtjL7iGSU7d
	 FD5sBiP8xy3ZWutoMPNKG+yycjmNauQhw06t74Je5U2hsJ7yTyCMIL3EBYDeD7nyKz+e1
	 R9f5rA5MCj8MDr9Z9yEvniqbzl2IOL7gbMsikMGCrIbJ3l9eGcB2QbrCVEbBt5b7npQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4YWeJDWEwb+C64zNxGmyICWgCt03ZVdnIVS1W/SblKg=;
	b=EeMjAoyHlDgzPDlCHOuh8TxY8K3PeVubiqN+7xwoMMsT0A5wHKmHsSZcougjhWQZMyIr
	 Z/kGSYrMtbsZlfTGzUWmiytJAwVhOez1pidLjDsdx/ZDgMIPQw4PLYofLA7bci+jQ7ikq
	 wcYfuki51Nis5dcc8Ff3D6jB30w3oKWtk2+2JZDmo5yuMhsLaFyo6DdAYeW13GZrm3yIK
	 giaAcXYAb0jKhwzy7LF4HbswW4Iq0/oHxGxeu28LttH4RdMvoQ/tSC2eGdpVz6aTBqrHl
	 j8LjvT01ucQk9ztapCoh3iyAz1oSNXaArRZodeX8Fu0L1WiuWopwlPEapdgh+ZykchA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FdMzP3E4;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ADF9606A321
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 07:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ADF9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FdMzP3E4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797407501; x=1828943501;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=4YWeJDWEwb+C64zNxGmyICWgCt03ZVdnIVS1W/SblKg=;
  b=FdMzP3E4UEonb0RMf+SQWNDoMF1vRjMHEPvtAn0x+rLB8fMsvfYbXeXX
   cFasXSwYBPyxLuynvOcu6JLe07tuBsqt35R+vXQQl+AmHUNWm2uU9/YE4
   jkoHgUS3+P/4eJ/psJOPLIneFIdcDtn33TP9JopfFuerm9YbsB9t0O9/w
   YcR5ihV62IPok3QF/6jFOKUS53m5sSN/EcB/3s7MUnWpazMiOGaBjZYIB
   K6Gi31yJvYNqWjUUhk5ApCvlxUyQvzPdxto/uWGVJ7Ms964cFl32phJ3A
   qYpzKU/I5pf8sveD4UEItgx6Z+PW2F29FF+apuZvnUFpI8UzICTCJyqnD
   A==;
X-CSE-ConnectionGUID: r3cEKImuQYeOvVl8EHaj7g==
X-CSE-MsgGUID: UTo/Pl0cTkqWWPEFHBm3uA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6488358"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6488358"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:51:41 -0800
X-CSE-ConnectionGUID: L9QG0/z4RZGmBoR1aNPHqg==
X-CSE-MsgGUID: 9cyE/secQzy85lRvwHM+RA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="19257971"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:51:37 -0800
Message-ID: <675a799b-f205-4716-a9ab-b7a4e1f8efbb@linux.intel.com>
Date: Wed, 16 Dec 2026 15:51:35 +0800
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
Cc: baolu.lu@linux.intel.com, robin.murphy@arm.com, kevin.tian@intel.com,
 nirmal.patel@linux.intel.com, jonathan.derrick@linux.dev,
 iommu@lists.linux.dev, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, mlombard@redhat.com, stable@vger.kernel.org
Subject: Re: [PATCH] iommu/vt-d: Don't unassign cache tags for real DMA
 subdevices
To: Laurence Oberman <loberman@redhat.com>, dwmw2@infradead.org,
 joro@8bytes.org, will@kernel.org
References: <20261211141132.635286-1-loberman@redhat.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261211141132.635286-1-loberman@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/2026 10:11 PM, Laurence Oberman wrote:
> Devices behind Intel VMD are real DMA subdevices: their DMA carries the
> requester ID of the VMD endpoint, so they share the VMD endpoint's
> context entry and domain ID. dmar_domain_attach_device() returns early
> for them, before context and PASID setup. Since commit 041be2717b19
> ("iommu/vt-d: Fix missed device TLB cache tag") moved
> cache_tag_assign_domain() after ATS enabling, the assignment also sits
> after that early return, so a subdevice never holds a cache tag
> reference of its own.
> 
> device_block_translation() however calls cache_tag_unassign_domain()
> for every device, subdevices included. IOTLB cache tags are matched on
> domain ID, IOMMU and PASID only, not on the device. When a VMD subdevice
> is detached, for example on hot-remove where the blocking release domain
> is attached, the unassign matches the IOTLB tag taken by the VMD endpoint
> and drops its only reference. The tag is freed, and from then on
> cache_tag_flush_range() finds no tag for the domain: no IOTLB or
> paging-structure cache invalidation is issued for any unmap in the
> domain shared by every device behind the VMD. Re-adding the device does
> not restore the tag, since attach again returns before assigning one.
> 
> The devices behind the VMD then DMA through stale translations. Reads
> silently return wrong data, and DMA writes land in pages that have been
> unmapped and reused, corrupting host memory. When a stale
> paging-structure entry is hit instead, the result is a remapping fault
> and a failed controller probe:
> 
>    DMAR: [DMA Read NO_PASID] Request device [20:05.5] fault addr 0xee7a6000 [fault reason 0x06] PTE Read access is not set
>    nvme nvme1: I/O tag 28 (001c) QID 0 timeout, disable controller
>    nvme nvme1: Identify Controller failed (-4)
> 
> iommu.strict=1 does not help, as there is no tag left to flush.
> iommu=pt avoids the problem.
> 
> Reproduced on an HP Z6 G4 (Xeon Gold 6154, VT-d legacy mode) with four
> NVMe drives behind VMD 0000:20:05.5, using a software remove and rescan
> of one drive. After a single cycle, reads from all four drives returned
> wrong data, including the three that were never removed. With the
> intel_iommu tracepoints enabled, the remove shows:
> 
>    cache_tag_unassign: dmar1/dmar1 type iotlb did 2 pasid 0 ref 1
> 
> with no cache_tag_assign at rescan, and cache_tag_flush_range events for
> did 2 drop from 20005 before the unassign to 0 after it.
> 
> Skip the unassign for real DMA subdevices, mirroring the attach path.
> With this change the same test passes repeated remove/rescan cycles on
> all four drives, no cache_tag_unassign is traced, and flushes for the
> shared domain continue (44136 over three cycles).
> 
> An LLM was used to assist with troubeshooting and patch validation.
> 
> Fixes: 041be2717b19 ("iommu/vt-d: Fix missed device TLB cache tag")
> Cc:stable@vger.kernel.org # v6.10+
> Signed-off-by: Laurence Oberman<loberman@redhat.com>
> ---
>   drivers/iommu/intel/iommu.c | 7 ++++++-
>   1 file changed, 6 insertions(+), 1 deletion(-)

Queued for iommu/next. Thanks!
