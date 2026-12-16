Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384423;
	b=5UQPkm1rzH7q7yy/KVDhMTmoPIBk2HmP5Minqlk9xNsBpVdT4ccGXdthlTZlsDQWmq4d
	 HHLKHsKa1GzjQiiWUwMD5JzpO0hwqy2Svgnn4aVYkIs1Z2qlyreR8oXgDPOYgQhnYBgO6
	 TaS4y03YVYt3ct9H1LcgmPcBVMHwd1bU/a/fV0olO3RCD7LgEvTXoKdaMrseEC7b2qioL
	 Yzxlw6gXR5uQ1PHwjtaXP/7yUX02CD1P2PMP/0XdRwH7ybr3gA3ZYrJWsCejhyWQ7v+f+
	 IpmEwcPRLpJS4o+JZkhrjba6hEiAhy/3r2ergeTC0h0c3pBoWqTksPwhfNQx5v0PE3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384423;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=VLl/s5yNifzAg6epSwpkFZMs8rYxMbHcW7S1G7H/1kQ=;
	b=jUHaEybx0jrOF/zT0nW7hDPaFI7kF9DdTaLbrd4VOII9b78xhX2Zjsp3VmF34U0fSBOH
	 8BXEAtaCEftJFTETKnHPdeVd7b6WbVy8Mtpw8h+3d/ooHgYJoH47wuPYFg+jKAbuYjGUv
	 DOg16Ludd1DwB0RWkZjbrp/TVJbHhX3CCdba3hV00XEIIVLQIsE/IG6uf2YnTs8X59I7e
	 Sk4yBrUCOQyKrahBVEnTROg5fJ3ZMdDIoz7wP1qRPX0bNOvt3xWJDk6ptvXRAR6RNqOw5
	 RozLDc0KLpVbtxfBNdOS4AQsc2P0wSvgOQDD/94jcpHnUmD4tL2j64sbyIrBJtk3tyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyInYwqd;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC469606A31D;
	Wed, 16 Dec 2026 01:27:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC469606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyInYwqd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797384423; x=1828920423;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=VLl/s5yNifzAg6epSwpkFZMs8rYxMbHcW7S1G7H/1kQ=;
  b=GyInYwqdfNdBfGJV8G87RWsGoxQsfVJ1APyfjAD0m68Ot7GrzfB4rjC1
   Vudo7C3Ngp42qjwflgDPkedLICZU/Q89gO5YLoRN1mU9IoPtL32Gv1ZL4
   9jQxEJ0cQz2+kXX1u1Ix3ONJOiBG28upomeCsHj1iuFHSpSwvPLba+Dj9
   /YqJkly6Wk1zqjz2P3rPcGhhp1TjZ7hsn1I/c5Y7QtXi+DVRg7XlI6Ak/
   ioqp5+IfX4Fwvx3H4vNasfr6PpJk0f/hYMCN5ghknTJ3CwckQ4xkgGiC9
   eoipifj2QzpGBHNj4N/Iy3Gu38Qce6JAy4jOns9nAENgtogGY6yrGo/yg
   g==;
X-CSE-ConnectionGUID: TxMftMyeTaqWeHvec5iaCQ==
X-CSE-MsgGUID: KTylq9iwTBqqXnhb8B+HyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6381971"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6381971"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:27:03 -0800
X-CSE-ConnectionGUID: HDGQP+RHTqaETirRhwjzSw==
X-CSE-MsgGUID: TnHp3vvXQ4uu7BfxMY0PiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="16956669"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 17:26:58 -0800
Message-ID: <732aae60-24d7-4425-8580-3411437ce315@linux.intel.com>
Date: Wed, 16 Dec 2026 09:26:56 +0800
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
 Kevin Tian <kevin.tian@intel.com>, Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, yilun.xu@linux.intel.com,
 xiaoyao.li@intel.com, Chao Gao <chao.gao@intel.com>,
 Binbin Wu <binbin.wu@linux.intel.com>, linux-kernel@vger.kernel.org,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H . Peter Anvin" <hpa@zytor.com>
Subject: Re: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
To: Dave Hansen <dave.hansen@intel.com>, iommu@lists.linux.dev,
 x86@kernel.org, linux-coco@lists.linux.dev, kvm@vger.kernel.org
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-4-baolu.lu@linux.intel.com>
 <9d40ceb0-d7e2-4705-a7b1-8f1ba607e30c@intel.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <9d40ceb0-d7e2-4705-a7b1-8f1ba607e30c@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Dave,

Thanks for looking at this.

On 12/15/2026 3:14 AM, Dave Hansen wrote:
> On 12/11/26 19:59, Lu Baolu wrote:
>> +#define TDX_IOMMU_MT_IQ_NR	2
>> +#define TDX_IOMMU_MT_MAX_PAGES	(PAGE_SIZE / sizeof(u64) - TDX_IOMMU_MT_IQ_NR)
>> +
>> +/* IOMMU_MT parameter page for TDH.IOMMU.SETUP (ABI spec Table 3.35). */
>> +struct tdx_iommu_mt_param {
>> +	u64 iq[TDX_IOMMU_MT_IQ_NR];	/* HPA | number of 4K pages */
>> +	u64 mt[TDX_IOMMU_MT_MAX_PAGES];	/* HPA of each metadata page */
>> +};
>> +
>> +static_assert(sizeof(struct tdx_iommu_mt_param) == PAGE_SIZE);
> 
> Wait a sec. Is this just a host "gift" of memory for the TDX module? We
> have an interface for that, no? Why does this need to be yet another one
> but IOMMU specific?

Yes, conceptually it is the same thing: the host gives pages to the TDX
module. The existing interface, HPA_LIST_INFO, describes discrete 4K
pages, while IOMMU_MT describes memory for one IOMMU using a different
format.

- HPA_LIST_INFO is a plain array of HPAs, one 4K page per entry. The
   kernel packs the list page's PFN and the first and last entry indexes
   into a register value.

- IOMMU_MT is a page with fixed slots. The first two entries describe
   the trusted invalidation queue buffers as "HPA | number of 4K pages",
   so they require physically contiguous memory. The remaining entries
   are HPAs of the metadata pages.

In an earlier version, we tried a common helper to build an HPA list in
a page. It was dropped because the different formats and encodings added
extra complexity.

I agree that the kernel-friendly fix belongs in the ABI rather than in a
kernel helper that papers over the two formats. It could be valuable for
the TDX ABI to evolve toward a generic interface for handing pages to
the TDX module.

Thanks,
Baolu
