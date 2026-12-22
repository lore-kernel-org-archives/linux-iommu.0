Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797919027;
	b=T9lzU1AirXKYCo02d395tuNvcUUrduga41PEQ/Ic5aGJWLsPXgXOqJ4fjvUtckJC6krb
	 1iFlb8Ilf6JXkBCEn3Bc8aK7YzfBgIuOyTfr308ppKL+Rrz5ukBmf2fdOIA5QF7f0kCG4
	 GS75EvZNw0rYUpKYno6XN0eoKHn/WKfOJqdgJL/RCPQYOoA+g6OhTHxTpp5I8SQvnGbnP
	 sSSz1chTZLNZkUA5sUiO6F5E6oPk5kJhM8ejVta09GaR1YViMU5fqy5UXWu77RGb1yYnk
	 wX4NNzFxmBsqjNZx0Xx68SKR5I5mzM67VY3QQkzcM/PEG6eeY7NucoRV+Q7pNnmy3LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797919027;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4G5ePvb5g5/UMm/8mq445XE6yoidNFLQsXxEtPtkydE=;
	b=JYJqS/bBlOQISjqeCQ0FzRuN4S1KR25TKGp7WeEFdNhPU6V5TRJcaxcn/aMB+NXnx8pw
	 1YEmxZXoGWvQNuiFwiVKJsogdLLdV91AXFFpNt0wWbtKtgmPPXujcUIE5JMbrMH2Z+/Gz
	 XR5vQPws1/clL1RFoiFPM4e8IR7kMiPc77JcFZQfDrjglpsq9kfjjBDDdFBZhE6EAYvBH
	 esYbrEd80c0cfma2TQBqIO0b/FmJa8lnNdeSXjjZJ24al1t9sll8+tW8v08tGdQVN3inU
	 vJh7fG4CJHWdZa/bxEii8cdYjTnyHyLifDDuVtJEpHdZ8vU++Yqm1ZN19OjghllKgMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UhXSyqNO;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4C8606A31A;
	Tue, 22 Dec 2026 05:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A4C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UhXSyqNO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797919027; x=1829455027;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=4G5ePvb5g5/UMm/8mq445XE6yoidNFLQsXxEtPtkydE=;
  b=UhXSyqNOQ84Vhal8/YGJUOciZfiLTEGL1gHWjsN5G3AhWpmpSCaDzLTN
   xI7R+wlooaTjlgKeGlF41HW61d6ylhMMNUytg0smxPApVdxmibM1mEvEz
   MNeUGmgeKoPj6LNU3HI2n9qPRaaEspvdRy638fvEUtK7E8/RjVwlw+3m0
   8bQ/chiBDd2uNtXCoc8NBXCZETubTxCJEvb51UKR1KLy9d0xefMXFMs6v
   bqEFfQc1g0Qcsjg+hBgkctCDXsb1C0p9zeoiJWvpkm1zPVKDUAfIO5nST
   DGXz408Ft+nPlOBOQnjUNXkdayq2zV29gvR26OleA1YORvkra5eSfd0Ho
   w==;
X-CSE-ConnectionGUID: 6+Yb0438SKKYR46v5s/f+Q==
X-CSE-MsgGUID: M5KTZC7AQVST+rja/DV1AQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6918482"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6918482"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:56:57 -0800
X-CSE-ConnectionGUID: 7sgl7Ye3TkmtDI+jN7yVdg==
X-CSE-MsgGUID: BbmPSqlfQEKxjxSaphPiDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18849461"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:56:53 -0800
Message-ID: <bd457d58-8d65-4e2d-b6a5-0af5cb03dba7@linux.intel.com>
Date: Tue, 22 Dec 2026 13:56:50 +0800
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
Cc: baolu.lu@linux.intel.com, Jason Gunthorpe <jgg@ziepe.ca>,
 Kiryl Shutsemau <kas@kernel.org>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
 "yilun.xu@linux.intel.com" <yilun.xu@linux.intel.com>,
 "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Gao, Chao" <chao.gao@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>
Subject: Re: [PATCH v4 0/6] coco/tdx-host: Introduce trusted DMA
 initialization support
To: "Tian, Kevin" <kevin.tian@intel.com>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "x86@kernel.org" <x86@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <CO1PR11MB4835F27145693782DA1458638C58A@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <CO1PR11MB4835F27145693782DA1458638C58A@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/2026 10:49 AM, Tian, Kevin wrote:
>> From: Lu Baolu <baolu.lu@linux.intel.com>
>> Sent: Saturday, December 12, 2026 12:00 PM
>>
> [...]
>> TDX mode also prepares the IOMMU for trusted DMA. As described in the
>> TDX Connect architecture specification [2], VT-d provides:
>>
>>    1) A trusted DMA translation root table
>>       - A second root-table address register restricted to SEAM SAI.
>>       - The TDX module programs it with the root of the trusted DMA
>>         translation tables.
>>
>>    2) A trusted invalidation queue
>>       - A second invalidation-queue address register and dedicated
>>         head/tail registers, restricted to SEAM SAI.
>>
>>    3) IOTLB / DID isolation
>>       - The TDX module owns the half of the domain ID space with the
>>         MSB set. The host is confined to the lower half.
> 
> No need to talk about 1) and 2) as they are not touched by any code
> in this series. and nobody knows what SEAM SAI is.
> 
> let's just focus on the content necessary to help explain this series.

Sure. Done.

> 
>>
>> The intended TSM connect path initializes the I/O stack on the first
>> device connect behind an IOMMU. It then stays in TDX mode until TSM
>> teardown, avoiding repeated setup and clear operations on reconnect.
>>
>> While an IOMMU is acquired for TDX, the VT-d driver confines host domain
>> IDs to the lower half and blocks writes to its global command (GCMD)
>> and enhanced command (ECMD) interfaces. TDX guest and device flows will
>> be addressed in later series.
> 
> details like this can be left to the individual patches. otherwise there are
> too many knowledge points to be digested in the cover letter. this can
> just stay as a high level description about restricting the host accessing
> to certain registers when the IOMMU is put in the TDX mode.

Sure. Will do.

> 
>>
>> Known limitations
>> =================
> 
> it'd be good to split below into real limitations (due to architecture)
> and TODO items. Now they are mixed together.

Fair point. Will do.

> 
>>
>> - TDISP connect operations are not fully implemented yet. TSM registration
>> is
>>    currently disabled.
>>
>> - TDX TDISP is not supported when Dynamic PAMT is enabled.
>>
>> - DMAR hotplug of TDXCS-capable IOMMUs is not supported.
>>
>> - tdx-host now depends on CONFIG_PCI and CONFIG_INTEL_IOMMU.
>> Disabling either
>>    also disables its existing version reporting and runtime update services.
>>
>> - The VT-d syscore suspend guard does not cover hibernation-only
>>    configurations (e.g., CONFIG_SUSPEND=n, CONFIG_HIBERNATION=y).
>> Addressing
>>    this in a separate thread is planned.
>>
>> - A failed TDH.SYS.DISABLE may leave an IOMMU in TDX mode, causing a
>> kernel
>>    panic during shutdown. Refining the IOMMU shutdown path in a separate
>>    thread is planned.
>>
>> - Dropping VT-d PMU counters with inconsistent capabilities leaks their
>>    capability arrays. A separate fix patch is planned.
>>
>> - VT-d PMU overflow status may remain pending after unregistration. A
>>    separate patch clears this before the PMU is re-registered.
>>
>> - According to section 2.5 of the Intel TDX Connect Architecture Specification,
>>    certain PCIe Root Port and Root Complex registers are also locked by
>>    TDH.IOMMU.SETUP. Addressing this in a separate thread is planned.
>>

Thanks,
baolu
