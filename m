Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617422;
	b=M+85kINKdkaCj0nbl1seqsLDTQhfxYetkbNWwTssbiC+OUsMKsT9pzDP6cPlflAwOx9m
	 sVSltt7qvlivRhvpzu+SoWZ8jjsQbARXwvYpC/EfSIqiJFX/ynUp8MObSI4WErJZa9AWR
	 CCOfR/u7Y/G9aNg/4cSmOvKXLlKJlvHadotZI1KXqK6vIEKCzXO7bPct8CRbED6s+T6wh
	 M7wmtD8zq0joMMGmWcByrx8q5UErTS7X4N5FFJM2xQDZKjlE9AkX6o0RUcMzATSpmuE1D
	 vs0syOH3xykVgI2OJsSAfmmpI/cEnirdEAND2HLQKoJ/DnYlRWci/gAQrG+S2HCYF+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=k9ukoLGI1SBaWyox8HcnZD4gsLJisVi1NTZYu41IF9A=;
	b=ivpF01XltYMLV10gg/2yGRxFQqw6taQC0mCNo/JLY3g50ZlPxRSnWqlv9FmheT4S7LIT
	 A5W7VL5f7z+t5mSKP9gU5wf2ynnjxuMW6J5LXE0kl/t/mKY2ZrT0jeTCT0QPpcRLSw942
	 Anlxngy0eMHpTJDDL0uMkKKTHzsM79zBGagImdwAR77x3tjX9BDlhi7Cui791JfRvRKoa
	 P9x7XtdQaxQqlyCa3yu8GNOpJIgwOAof+3KwL0YUcQPb6J5pvibOsvK9SaWGpULAcrhOE
	 ZGqvjkaAXHEO2ZrT1Zh2IXEkERPK+lC5bVwrtG9wJaj1VrTscb2CbJCEfNgQeeBX6Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dhSmPpUL;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1F6606A32E;
	Fri, 18 Dec 2026 18:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1F6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dhSmPpUL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797617422; x=1829153422;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=k9ukoLGI1SBaWyox8HcnZD4gsLJisVi1NTZYu41IF9A=;
  b=dhSmPpULJcEALRfJ+Iz82vTjwTPr0zrvJIAP253eSTayiTwOrvIhD/sP
   doIFoNT/b2SrVnp+WIGBwBRRzOwlOcu/wxBesSM70EGeMGoNGLL+7BFe5
   sb2ml29FfCTh+j6oLe0poQeJiipOw1N91wkuDrZl7VeD6WTGPxMvdAkbo
   3TOoPijhmUHfos9j/u/MXGXdIZXVNQLx3VSPju/AlIdF6zGcdAZqHDd9E
   7eI/KnDHvpJ16CquU+JNCHpYcXtAVlT+nJJ6twjbABV718i/ZK5VT8KR3
   kwAOaalW16IdwmJxvb2J8KuGJkbK7SMZDhbns+U7zrLhrBWwgp5DzVakJ
   Q==;
X-CSE-ConnectionGUID: t2fIQvhuQFKHoSI7FgB4JQ==
X-CSE-MsgGUID: 9cxhAvNJThWpxW2Zi9yA4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6676576"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6676576"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 10:10:21 -0800
X-CSE-ConnectionGUID: kMxY6hPgQAyrQjietM1kng==
X-CSE-MsgGUID: 9dVtJhu/TI6A0+NCv9hCCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="18003176"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa008.fm.intel.com with ESMTP; 18 Dec 2026 10:10:14 -0800
Date: Sat, 19 Dec 2026 01:57:02 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
Cc: "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	"Li, Xiaoyao" <xiaoyao.li@intel.com>,
	"Hansen, Dave" <dave.hansen@intel.com>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"robin.murphy@arm.com" <robin.murphy@arm.com>,
	"baolu.lu@linux.intel.com" <baolu.lu@linux.intel.com>,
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
Message-ID: <ayVz7vTG8lGPJsrp@yilunxu-OptiPlex-7050>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-4-baolu.lu@linux.intel.com>
 <9d40ceb0-d7e2-4705-a7b1-8f1ba607e30c@intel.com>
 <732aae60-24d7-4425-8580-3411437ce315@linux.intel.com>
 <d6f53817380cf149684937097cc8b4d527464031.camel@intel.com>
 <ayIMB+bbJw+jVQ4a@yilunxu-OptiPlex-7050>
 <51b1dbc373ef477cb65b57eec5aac6e458ac593b.camel@intel.com>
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
In-Reply-To: <51b1dbc373ef477cb65b57eec5aac6e458ac593b.camel@intel.com>

On Wed, Dec 16, 2026 at 02:32:53PM +0000, Edgecombe, Rick P wrote:
> On Wed, 2026-12-16 at 11:56 +0800, Xu Yilun wrote:
> > > 
> > > So struct tdx_iommu_mt_param can be broken up into two registers that point
> > > at
> > > different page array lists.
> > 
> > Compared to "x pages of 4K", does "x pages of order y" have much use
> > cases?
> 
> It was intended to address this tdx_iommu_mt_param, where the length is encoded
> the page list elements. Basically it can cover the case of passing larger
> physically contiguous chunks of variable length.
> 
> >  At least the kernel doesn't have helpers of this kind. So I doubt
> > if we really need to define an ABI like that.
> > 
> > TDH.IOMMU.SETUP is the only case that requires 2 pages of order y. As
> > the starter, can we just use 2 registers, instead of one register pointing
> > to one container page?  something like:
> > 
> > 	rdx:	invalidation queue,		a page of order y
> > 	r8:	invalidation queue metadata,	a page of order y
> > 	r9:	other IOMMU metadata,		HPA_LIST_INFO
> 
> Hmm, yea that works too. But as a "one struct to meet every use case" thing, it
> might be worth making it flexible. Or at least mark some bits reserved so we
> could make it flexible in the future.

OK. I think we can extend the HPA_LIST_ENTRY. Define some
now-reserved0-bits to indicate the page order, so that it is a superset
of the current order-0 HPA_LIST_ENTRY, and can hold future ord-y pages.

The IOMMU_MT is already heading this way, but it defines the bits as
"number pages", not page-order:

	HPA and size of the 1st contiguous buffer page:
	Bits 0-11: NUM_PAGES
	Bits 12-N: HPA

Change the NUM_PAGES fields to PAGE_ORDER (maybe 5 bits are enough),
make it the generic HPA_LIST_ENTRY definition. Then TDH.IOMMU.SETUP
could use HPA_LIST_INFO as the argument too.
