Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621738;
	b=FfjxTCaTHbkGDC6FLfSisT7nH7VYi4tvcHGArMRoQLFoY2hORRPsdlsEa3+Ime7/kp0M
	 6KYiv77KtgrXyeE6jhwHhQ/w67IVZcMbs+Z43TuNrLamezMMP0cBLGWndU/cT4IwW5MfT
	 qvIZTXcenexAlazwORod7jEkurabyRR6ApeRHhyusJpX0go/f4BYKUzigjHbFCQjPrwV/
	 0nSVYhbXKVvDUwU1qHKXB3Ncr6Y1dNnXbs6CSxDsn1Y9mAONwpZ9wxC9Lsj4x0Js9U5sh
	 USDDpAV1BnCB3rTnAeWlOy6UJ1uyD3dug64tdf0g11CRiPbtL0MpNLBvtZGJRcSDUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621738;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0MCFzzejDlhGUKCCn7MmQ4YtBRrnXVSa+Yvu2pmygrU=;
	b=13NX3kf5s3IWdEOhxXuDTCwkMR1qTh2QTQOOTaLdMfVUcP2Y5NRfBog7a4be4HADVWVM
	 fto9xyeHGFYAjLEytjATWKb27ExVmiJIPQLbCNIiZ+frh/OppxCk85X3YtJFgv/ZCeS1e
	 NZ2lrxGpL/oQl3tvbSrkhaNYv0jnVlyBimz0tFu7+DVal8TngSLMNvTvobsS/a7SFesXA
	 Z9IQKOiX4QfnZsJK6rKgG4dQtFk/MiCgAwO5yiN5Q5P7CoBSOtU/0UOy/UpS9xpG4VA+2
	 GHlicEC0DOKW6m9VcKl9Bi11mxhhhP6SP19UFVpv+6LFR0l/ndCSOOaP3jIR8eFXjgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kiNb/NCF";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E11A606A31D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 05:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E11A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kiNb/NCF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796621736; x=1828157736;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=0MCFzzejDlhGUKCCn7MmQ4YtBRrnXVSa+Yvu2pmygrU=;
  b=kiNb/NCF+7L9y2XytiD/h+BfqAbERwhUd7/wfLFNn1GgzOdcDgl9hmsG
   MycL1qCgWgoxSOLAg6IP7JlYKJWtcmXqgeSRaJ4VdzzNkfT0VRa3QNO8P
   ZUtvwYod0/pxF3+dVTX6F7Dbgpxg4AxQ/+cdTchHPwtPCiaQs+2B6JLxJ
   GmE7z0vb0yJySjph2JLSm1lSRf1Tqbmuua0U5z7oJIoIv1Ub21dLeljXm
   i61CYTO2wfiuqe3/umv9TnYd7q5bz9Sbn9rEWjIcRAxFslmE82rhwzr+I
   zf8rdDXHbPOVc0sPfZDaoN5qOZPVzulCEsOvsIYjmrEbl14PlAG9sEHGK
   w==;
X-CSE-ConnectionGUID: yqwIpi3gTOKmm6x9dYJivA==
X-CSE-MsgGUID: glTJEKNSSfW8IRdY7/nXwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5534623"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5534623"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 21:35:36 -0800
X-CSE-ConnectionGUID: HdPQpTy9TYGaEtBLc8UH9Q==
X-CSE-MsgGUID: /xfmECHRSpGUruIRNzzpHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14416828"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 21:35:34 -0800
Message-ID: <2fb0c882-09fd-4a34-b967-dd251e387eb8@linux.intel.com>
Date: Mon, 7 Dec 2026 13:35:31 +0800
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
Cc: baolu.lu@linux.intel.com, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
 nh-open-source@amazon.com, Anselm Busse <abusse@amazon.com>
Subject: Re: [PATCH v2] iommu/vt-d: Validate table addresses in
 dmar_fault_dump_ptes()
To: Ibrahim Elshahed <lshahed@amazon.de>,
 David Woodhouse <dwmw2@infradead.org>
References: <20261204183842.3723-1-lshahed@amazon.de>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261204183842.3723-1-lshahed@amazon.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/2026 2:38 AM, Ibrahim Elshahed wrote:
> dmar_fault_dump_ptes() walks the root entry, context entry, PASID
> tables and page tables of a device that has just taken a DMA fault.
> It translates each page-table address found in those entries with
> phys_to_virt() and dereferences the result, without checking that the
> address is backed by memory in the direct map. The walk runs from the
> DMAR fault interrupt handler.
> 
> If an entry is corrupt and points at an address that has no struct
> page, such as one past the end of RAM, phys_to_virt() returns an
> unmapped virtual address and the dump faults in the interrupt handler.
> A recoverable device fault becomes a panic. Pointing a device's
> context entry past the end of RAM and letting the device DMA gives:
> 
>    DMAR: [DMA Read NO_PASID] Request device [0000:00:03.0] fault addr 0x100000 [fault reason 0x03] Invalid context entry
>    DMAR: Dump dmar0 table entries for IOVA 0x100000
>    DMAR: root entry: 0x0000000100e0e001
>    DMAR: context entry: hi 0x0000000000000502, low 0x0000000400000001
>    BUG: unable to handle page fault for address: ffff9fb940000000
>    #PF: supervisor read access in kernel mode
>    #PF: error_code(0x0000) - not-present page
>    Oops: Oops: 0000 [#1] SMP NOPTI
>    RIP: 0010:dmar_fault_dump_ptes+0x216/0x263
> 
> A struct page alone does not make the address safe either: a reserved
> page inside a RAM section has one but no direct-map entry, and reading
> it faults the same way.
> 
> Reject page-table addresses without a struct page before translating
> them, and read each page-table entry with get_kernel_nofault(), so a
> bad pointer ends the dump with a message instead of a crash. The root,
> context and PASID tables are allocated by the driver and are left as
> they are.
> 
> Fixes: 914ff7719e8a ("iommu/vt-d: Dump DMAR translation structure when DMA fault occurs")
> Co-developed-by: Anselm Busse<abusse@amazon.com>
> Signed-off-by: Anselm Busse<abusse@amazon.com>
> Signed-off-by: Ibrahim Elshahed<lshahed@amazon.de>
> ---
> v1:https://lore.kernel.org/all/20261128121255.66061-1-lshahed@amazon.de/
> 
> Changes in v2:
> - Read the page-table entries with get_kernel_nofault(); pfn_valid()
>    alone lets a reserved page that is not in the direct map through.
> - Leave the PASID directory and PASID table lookups as they were.
> - Reword the comment above dmar_fault_table_virt().
> - Drop Cc: stable.
> 
> Tested on iommu/next with a test-only hook that rewrites a device's
> context entry before the device DMAs, in QEMU (q35, intel-iommu, legacy
> mode) and on an Ice Lake bare-metal host. Without the patch a context
> entry pointing past the end of RAM, at the local APIC or at a reserved
> page oopses; with it the dump prints "legacy mode page table address is
> invalid" or "page table at level 4 is not readable" and the kernel does
> not oops.
> 
>   drivers/iommu/intel/iommu.c | 44 ++++++++++++++++++++++++++++++++-----
>   1 file changed, 38 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 5a2e705a2f2e..6a0a9dd05ce9 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -552,15 +552,34 @@ static void free_context_table(struct intel_iommu *iommu)
>   }
>   
>   #ifdef CONFIG_DMAR_DEBUG
> +/*
> + * A faulting device's page-table entries may hold garbage. Return NULL if
> + * @addr has no struct page.
> + */
> +static void *dmar_fault_table_virt(u64 addr)
> +{
> +	if (!pfn_valid(PHYS_PFN(addr)))
> +		return NULL;
> +
> +	return phys_to_virt(addr);
> +}

Could you please address the review comments from Shashiko?

https://sashiko.dev/#/patchset/20261204183842.3723-1-lshahed%40amazon.de

Thanks,
baolu
