Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018833;
	b=N/MmafY5VaylYW5zu9QN9P0yZ4ZUaZz4sER66p5ewgDvZCFTdDhMORVRVjScl1T9Hh8F
	 Ufvo29Y1jF4NpBXPLnBkR5Ty3LPVbejLDjQXwpeefrefQN6MsruNajjJ2/h8n1b8wU3Mq
	 da/y0UUdygnV71gw1/Z2BJVkeNU9Uyq4W1HO6aJNCiOVPQ6XLYjyfYxUgRr4NHdd4wlaQ
	 rma+QJFZsBYfV5AI5cjr+ElszXQRBv351nuIF0EiRpUg3jdL91HuVXqPsvKOtLRJYBCPh
	 3mNH7IitlrzzR7PaiLJfuwZIMQp1eyPpMKJc6m/RmNQMgBxCF2RvdmsB5MRmxcKwhoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018833;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=Lqw/vAf4UhavjQerkAEULrXqpQ0le/dBn4OzhpZfzaQ=;
	b=pHfq5hg3oyAn5PQJHfx0VbVdzdGBIr4dzaw5zdVBhfrF1OY5zwZM0siL9jqVfiaAmaU0
	 40+HK2Y/5fcOiPDyP3sshuOz5RYaf+vkl3btHx4JBDGHAL/3Py7g5QPQrcq7mwh1oyzLu
	 PZdEnuEj5V69LVuZdtT/JuEWVP43OwdYXB0G2YNRu7TGv4WwWgHrWzJMMTgL8lTmMWDnJ
	 Vi2lCta3rNkFQ6IjrJAPDn2d3Ur6OOAzhBA4jHEclpG+He77KSEyLqeu7YnSmIR66JemT
	 oksJuMNN+Snu65Lz1j9Rdts188bXNFXUnfpfvL4ocAAUUOAAcGyGlsmXPmeOaGNuHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c3jlhW9V;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8FD606A31A;
	Wed, 23 Dec 2026 09:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c3jlhW9V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798018833; x=1829554833;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Lqw/vAf4UhavjQerkAEULrXqpQ0le/dBn4OzhpZfzaQ=;
  b=c3jlhW9ViAJK1N+pY2kg9orIikJ0WZdZb61U9ZXmm6zfCNRUhMx8qAOe
   La2TbCTEThw29X5ObunPh1kAO+hdOZqmjB90eQUhdmaYh4HTVqIeCoUTD
   ixNeH4ulRrhPF+L15vutJUM1pcgJuqVHxXXl+Mo9fPNGN/h8u4beIcXCE
   JJUVmuImI8IMU2ZFmuW3F1rOjKFrTTBUKEbvQbHZKdPutRhOMrxQoO4RK
   JdVMeuAP3cNlFwzQu18wXtpWI2t01nJQYyHsGfvL38+c45DjHZmZfsvl1
   3gIzHmVWYF/6fr9fzeeAAqHFPrQpVFRZfUnpdRUQmMIiiDJ54/JLsbmlh
   A==;
X-CSE-ConnectionGUID: DvODN1KnQJycJa0ljJrPQw==
X-CSE-MsgGUID: MWDEZd+qS/26JIY/Nul9GQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7135047"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7135047"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 01:40:30 -0800
X-CSE-ConnectionGUID: STROlphOSiK5Gtvi8phKjQ==
X-CSE-MsgGUID: gfd6yFTLS9et+I+v4NkiIg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19576477"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by fmviesa007.fm.intel.com with ESMTP; 23 Dec 2026 01:40:25 -0800
Date: Wed, 23 Dec 2026 17:26:34 +0800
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
Message-ID: <ayuTyichM05fhZkq@yilunxu-OptiPlex-7050>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-4-baolu.lu@linux.intel.com>
 <9d40ceb0-d7e2-4705-a7b1-8f1ba607e30c@intel.com>
 <732aae60-24d7-4425-8580-3411437ce315@linux.intel.com>
 <d6f53817380cf149684937097cc8b4d527464031.camel@intel.com>
 <ayIMB+bbJw+jVQ4a@yilunxu-OptiPlex-7050>
 <51b1dbc373ef477cb65b57eec5aac6e458ac593b.camel@intel.com>
 <ayVz7vTG8lGPJsrp@yilunxu-OptiPlex-7050>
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
In-Reply-To: <ayVz7vTG8lGPJsrp@yilunxu-OptiPlex-7050>

On Sat, Dec 19, 2026 at 01:57:02AM +0800, Xu Yilun wrote:
> On Wed, Dec 16, 2026 at 02:32:53PM +0000, Edgecombe, Rick P wrote:
> > On Wed, 2026-12-16 at 11:56 +0800, Xu Yilun wrote:
> > > > 
> > > > So struct tdx_iommu_mt_param can be broken up into two registers that point
> > > > at
> > > > different page array lists.
> > > 
> > > Compared to "x pages of 4K", does "x pages of order y" have much use
> > > cases?
> > 
> > It was intended to address this tdx_iommu_mt_param, where the length is encoded
> > the page list elements. Basically it can cover the case of passing larger
> > physically contiguous chunks of variable length.
> > 
> > >  At least the kernel doesn't have helpers of this kind. So I doubt
> > > if we really need to define an ABI like that.
> > > 
> > > TDH.IOMMU.SETUP is the only case that requires 2 pages of order y. As
> > > the starter, can we just use 2 registers, instead of one register pointing
> > > to one container page?  something like:
> > > 
> > > 	rdx:	invalidation queue,		a page of order y
> > > 	r8:	invalidation queue metadata,	a page of order y
> > > 	r9:	other IOMMU metadata,		HPA_LIST_INFO
> > 
> > Hmm, yea that works too. But as a "one struct to meet every use case" thing, it
> > might be worth making it flexible. Or at least mark some bits reserved so we
> > could make it flexible in the future.
> 
> OK. I think we can extend the HPA_LIST_ENTRY. Define some
> now-reserved0-bits to indicate the page order, so that it is a superset
> of the current order-0 HPA_LIST_ENTRY, and can hold future ord-y pages.
> 
> The IOMMU_MT is already heading this way, but it defines the bits as
> "number pages", not page-order:
> 
> 	HPA and size of the 1st contiguous buffer page:
> 	Bits 0-11: NUM_PAGES
> 	Bits 12-N: HPA
> 
> Change the NUM_PAGES fields to PAGE_ORDER (maybe 5 bits are enough),
> make it the generic HPA_LIST_ENTRY definition. Then TDH.IOMMU.SETUP
> could use HPA_LIST_INFO as the argument too.
> 

I'm also thinking of extending the HPA_LIST_INFO structure to include
the order field, to indicate that all pages in the list are of that
order. Making a list of contiguous chunks of variable orders, such as,

  HPA_LIST_INFO -> HPA_LIST_ENTRYs
		    entry0: order-2
		    entry1: order-3
		    entry2: order-1
		    ...

requires complex inputs and setup flow. Without much use cases, it is
over engineering. Defining the order argument in HPA_LIST_INFO prevents
people from creating such over-carefully packed ABIs.

But the existing HPA_LIST_INFO is running out of bits, according to
SPEC:

  HPA_LIST_INFO
  Bits 2:0	FORMAT: Reserved 0
  Bits 11:3	First entry
  Bits 51:12	HPA to a list of HPA_LIST_ENTRYs
  Bits 54:52	Reserved 0
  Bits 63:55	Last entry

We have only 2 (or only 1?) separate 3-bits fields to use. Not good
enough to hold the order.

So seems the only chance is still to extend the HPA_LIST_ENTRY:
For example, an order-2 page list has to be:

  HPA_LIST_INFO -> HPA_LIST_ENTRYs
		    entry0: order-2
		    entry1: order-2
		    entry2: order-2
		    ...

Try not to create ABIs that contain various ordered pages.

Again the IOMMU_MT could be:

	rdx:	invalidation queue memory	order-y HPA_LIST_INFO (2 order-y entries)
	r8:	other IOMMU metadata,		order-0 HPA_LIST_INFO

or
	rdx:	invalidation queue,		a page of order y (a HPA_LIST_ENTRY struct)
	r8:	invalidation queue metadata,	a page of order y (a HPA_LIST_ENTRY struct)
	r9:	other IOMMU metadata,		order-0 HPA_LIST_INFO
