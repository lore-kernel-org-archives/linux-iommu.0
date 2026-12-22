Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931160;
	b=TKtHsgyUQIHyiW+OVsFcnOrT7N1/96ingZzO84BSHMrTFejmCNVmNCXrWjSLe/OjZ85Z
	 V1PtTfryKYD5VZpJ4RRy8KFQTwGiTFX4MdIjf87kH9SQb46SaQ1ed0yLOtEgkjNSRDiEP
	 i1tr2sg2LhtaJ1CvT+M7IuRfmE/4QBSXTRK/+YdywAJkSBrT01ADguk6ZEQObGx2CaVGs
	 ZwtCAR7ZqGvcq/49+SXzu0qGR6V3PiBR1c+KkokyBj210QgShcmemt4GybpEg+dqAi4q1
	 w0H+u2xvQfF9FrH9sRPwC66eNPUZMqPGlL+R8WfpVwqEyIfv1H7T3QmuaMZU4M33TVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931160;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=joQShbV+442s0IY+D58OqPY1hQctEbJ8GIg1uNDBYfs=;
	b=14yMA9vO4ngX6XZTISSW5wRlJRYBu2vHUvwG6dloS1Ed/fHQg+wkFdItajBg1uQGcKGK
	 UdTo/g2OfZAMYy0yRsM5KCv94kgNrhiBF7KrImm/ZDZdVBDAHVSmtpRi39klZWM/c1XbD
	 K0UQNP9wMddQR9DzrfnUFxTAuENT+XQgaJGdF/Fof3azZja/h+qK29ogCTBI1y3D3yxSS
	 13S4mYZLH5V+s8p8ykSyHVwqYaUR3fY5esrevLt13Q6r2xKKb/72C1BZ5EaDr4vu5yPPF
	 KRv5qr2R7Ky/YWbL5RyEZFSvAAcecD6ADDfCFTsr5Pdv0oDrFBM6PF+p2LmT8es2Ohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bsPRiV8t;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99CF606A333;
	Tue, 22 Dec 2026 09:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99CF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bsPRiV8t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797931160; x=1829467160;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=joQShbV+442s0IY+D58OqPY1hQctEbJ8GIg1uNDBYfs=;
  b=bsPRiV8t0FmFrVXdDlfimyIm2+6VQptzkkpQFjuQjDW67soRvrgTxvhb
   UgdlKhcAs+tohMqAahKStbgpbwrXbnqwqlpTPO/0JZT7roxQGoGAn9gh/
   R5XTr3eNNcfVxGR/R/AgYoCDPST3xvF46LjLL0Q/axSGBOa4ISb/WntUy
   lAqjqClXXK0OACDrHWF81TbX+U0PIScjj1I/L/tYszTGQ4sc+7QtbDkqK
   hZ6Yhbxk/l9ayPk5hZ6Op58/3A3gl5xnDhYLT6IKWLj4WA0zRC4vrS7et
   NhGLtzPXYdjLxUsRVJKA3QkI2K6jlOsqgoSdOk6BE03TdDtmV3ARSjRNw
   g==;
X-CSE-ConnectionGUID: KU2viglwQDWeKn0uVl0Qtg==
X-CSE-MsgGUID: bAh8eQBLR/KYxUdGCQ+s3w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6919423"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6919423"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:19:19 -0800
X-CSE-ConnectionGUID: gqYSYba5TpKSw45c+guhmg==
X-CSE-MsgGUID: NS0HvfAdSs6oW509oavubQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19282384"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa009.fm.intel.com with ESMTP; 22 Dec 2026 01:19:15 -0800
Date: Tue, 22 Dec 2026 17:05:31 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"Hansen, Dave" <dave.hansen@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"robin.murphy@arm.com" <robin.murphy@arm.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
	"mingo@redhat.com" <mingo@redhat.com>,
	"kas@kernel.org" <kas@kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"Tian, Kevin" <kevin.tian@intel.com>,
	"joro@8bytes.org" <joro@8bytes.org>,
	"will@kernel.org" <will@kernel.org>,
	"hpa@zytor.com" <hpa@zytor.com>,
	"tglx@kernel.org" <tglx@kernel.org>,
	"Gao, Chao" <chao.gao@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"jgg@ziepe.ca" <jgg@ziepe.ca>, "x86@kernel.org" <x86@kernel.org>
Subject: Re: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
Message-ID: <ayo9W7w2W2Yq9s0M@yilunxu-OptiPlex-7050>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-4-baolu.lu@linux.intel.com>
 <9d40ceb0-d7e2-4705-a7b1-8f1ba607e30c@intel.com>
 <732aae60-24d7-4425-8580-3411437ce315@linux.intel.com>
 <d6f53817380cf149684937097cc8b4d527464031.camel@intel.com>
 <ayIMB+bbJw+jVQ4a@yilunxu-OptiPlex-7050>
 <51b1dbc373ef477cb65b57eec5aac6e458ac593b.camel@intel.com>
 <ayVz7vTG8lGPJsrp@yilunxu-OptiPlex-7050>
 <fbc2dc00-ff1d-4a8e-86c4-a4be987bd1e4@linux.intel.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <fbc2dc00-ff1d-4a8e-86c4-a4be987bd1e4@linux.intel.com>

On Tue, Dec 22, 2026 at 10:07:10AM +0800, Baolu Lu wrote:
> On 12/19/2026 1:57 AM, Xu Yilun wrote:
> > On Wed, Dec 16, 2026 at 02:32:53PM +0000, Edgecombe, Rick P wrote:
> > > On Wed, 2026-12-16 at 11:56 +0800, Xu Yilun wrote:
> > > > > 
> > > > > So struct tdx_iommu_mt_param can be broken up into two registers that point
> > > > > at
> > > > > different page array lists.
> > > > 
> > > > Compared to "x pages of 4K", does "x pages of order y" have much use
> > > > cases?
> > > 
> > > It was intended to address this tdx_iommu_mt_param, where the length is encoded
> > > the page list elements. Basically it can cover the case of passing larger
> > > physically contiguous chunks of variable length.
> > > 
> > > >   At least the kernel doesn't have helpers of this kind. So I doubt
> > > > if we really need to define an ABI like that.
> > > > 
> > > > TDH.IOMMU.SETUP is the only case that requires 2 pages of order y. As
> > > > the starter, can we just use 2 registers, instead of one register pointing
> > > > to one container page?  something like:
> > > > 
> > > > 	rdx:	invalidation queue,		a page of order y
> > > > 	r8:	invalidation queue metadata,	a page of order y
> > > > 	r9:	other IOMMU metadata,		HPA_LIST_INFO
> > > 
> > > Hmm, yea that works too. But as a "one struct to meet every use case" thing, it
> > > might be worth making it flexible. Or at least mark some bits reserved so we
> > > could make it flexible in the future.
> > 
> > OK. I think we can extend the HPA_LIST_ENTRY. Define some
> > now-reserved0-bits to indicate the page order, so that it is a superset
> > of the current order-0 HPA_LIST_ENTRY, and can hold future ord-y pages.
> > 
> > The IOMMU_MT is already heading this way, but it defines the bits as
> > "number pages", not page-order:
> > 
> > 	HPA and size of the 1st contiguous buffer page:
> > 	Bits 0-11: NUM_PAGES
> > 	Bits 12-N: HPA
> > 
> > Change the NUM_PAGES fields to PAGE_ORDER (maybe 5 bits are enough),
> > make it the generic HPA_LIST_ENTRY definition. Then TDH.IOMMU.SETUP
> > could use HPA_LIST_INFO as the argument too.
> 
> Agreed. That requires some small tweaks to the current HPA_LIST support:
> moving struct tdx_hpa_list into asm/tdx.h so that users outside the TDX
> core can build such lists, and adding tdx_hpa_list_entry() to encode an
> entry with its page order.
> 
> What do you think of the following change?

Oh, there are some more unreleased patches to make the HPA_LIST_INFO
public and use it for more SEAMCALL leafs, mainly for SPDM/IDE. If the
IOMMU part requires the same structure, maybe we need some adjustment?

> 
> diff --git a/arch/x86/include/asm/tdx.h b/arch/x86/include/asm/tdx.h
> index 69ad796d13b3..c0b80bedd63b 100644
> --- a/arch/x86/include/asm/tdx.h
> +++ b/arch/x86/include/asm/tdx.h
> @@ -163,6 +163,25 @@ struct tdx_td {
>  	int tdcx_nr_pages;
>  };
> 
> +#define TDX_HPA_LIST_MAX_NR_PAGES	(PAGE_SIZE / sizeof(u64))
> +#define TDX_HPA_LIST_ENTRY_ORDER	GENMASK_U64(4, 0)
> +
> +/*
> + * TDX module in-memory ABI to specify the memory being added to the TDX
> + * module. An array of HPAs, each element points to a naturally aligned
> + * chunk of 2^order 4K pages, with the order in the low bits.
> + */
> +struct tdx_hpa_list {
> +	u64 phys[TDX_HPA_LIST_MAX_NR_PAGES];
> +};
> +
> +static_assert(sizeof(struct tdx_hpa_list) == PAGE_SIZE);
> +
> +static inline u64 tdx_hpa_list_entry(phys_addr_t pa, unsigned int order)
> +{
> +	return pa | (order & TDX_HPA_LIST_ENTRY_ORDER);
> +}
> +
>  #define TDX_IOMMU_MT_IQ_NR	2
>  #define TDX_IOMMU_MT_MAX_PAGES	(PAGE_SIZE / sizeof(u64) -
> TDX_IOMMU_MT_IQ_NR)
> 
> diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
> index 293a37041373..a55709015921 100644
> --- a/arch/x86/virt/vmx/tdx/tdx.c
> +++ b/arch/x86/virt/vmx/tdx/tdx.c
> @@ -1218,28 +1218,16 @@ static __init int init_tdmrs(struct tdmr_info_list
> *tdmr_list)
>  	return 0;
>  }
> 
> -#define TDX_HPA_LIST_MAX_NR_PAGES	(PAGE_SIZE / sizeof(u64))
> -
> -/*
> - * TDX module in-memory ABI to specify the memory being added to the TDX
> - * module. An array of HPAs, each element points to a 4K page.
> - */
> -struct tdx_hpa_list {
> -	u64 phys[TDX_HPA_LIST_MAX_NR_PAGES];
> -};
> -
> -static_assert(sizeof(struct tdx_hpa_list) == PAGE_SIZE);
> -
>  #define HPA_LIST_INFO_FIRST_ENTRY	GENMASK_U64(11, 3)
>  #define HPA_LIST_INFO_PFN		GENMASK_U64(51, 12)
>  #define HPA_LIST_INFO_LAST_ENTRY	GENMASK_U64(63, 55)
> 
> -static __init u64 to_hpa_list_info(struct tdx_hpa_list *hpa_list,
> -				   unsigned int nr_pages)
> +static u64 to_hpa_list_info(struct tdx_hpa_list *hpa_list,
> +			    unsigned int nr_entries)
>  {
>  	return FIELD_PREP(HPA_LIST_INFO_FIRST_ENTRY, 0) |
>  	       FIELD_PREP(HPA_LIST_INFO_PFN, PFN_DOWN(__pa(hpa_list))) |
> -	       FIELD_PREP(HPA_LIST_INFO_LAST_ENTRY, nr_pages - 1);
> +	       FIELD_PREP(HPA_LIST_INFO_LAST_ENTRY, nr_entries - 1);
>  }
> 
>  static __init int tdx_ext_mem_add(struct tdx_hpa_list *hpa_list,
> @@ -1327,7 +1315,8 @@ static __init int tdx_ext_mem_setup(void)
>  		unsigned int i;
> 
>  		for (i = 0; i < chunk_pages; i++)
> -			hpa_list->phys[i] = page_to_phys(chunk + i);
> +			hpa_list->phys[i] =
> +				tdx_hpa_list_entry(page_to_phys(chunk + i), 0);
> 
>  		ret = tdx_ext_mem_add(hpa_list, chunk_pages);
>  		if (ret) {
> -- 
> 2.53.0
> 
> Thanks,
> baolu
