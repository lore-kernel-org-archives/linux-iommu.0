Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905239;
	b=ZokwvgYoMtZl+Di+zS7XhEcwDZ5eyvKWya1WspImAxjKY4j7D8lwVePog3yrLHyR8PMq
	 usBR7ZMnYUTVuOrihXF380ekCRc7w4K24AVpLrJB8osqnmxzkITGNvcEdfG/4Eg9DXx29
	 QsPk/x8KZsqO7aLqVgwqFovOrxbBGzmxuHkLMADEOmNhmVhy55JNU7qe+lMg7LKlmqSWY
	 wAmKBZ1Jrz0Se/b1x3EmNZKtTkUTmzqvHiABkTc6nc4ZTqus/73Odfp0Pst4Q2hhGTXCK
	 RzqEHZZKa4G0eVqkhnzYy/hP/y/BtBfFmmHdX6NyfBHQtUyhaAfz0Sd/eYei+ztMAag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905239;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vhU43FLe5Zu/sQFintYEFwey3qgJt7szTFsCG74T8yc=;
	b=q7+uWNChbXQk9nclQHWMoe7buBxpttXYxYQVgSWJ2zSPsuSP2WGLX2mEj2J2/bOkiPug
	 aOcR2YugIxjUfV1ndb6IgSUD+1m85FizKAeKjFMH2rpuoWmTkOY7PUJ9praagNrqkP0fW
	 sH8pP3fkg1m/krBIjHtC+H0YN0kRAQVpSq+0oBaj6+H/FU3ky6upIKT4lUkZNpRr0/wGi
	 k9veAqHHjSGowV59GVOLguL49FTm9IGjKjKgZwqxSuVze/wXP1Fh9Mhb1dp2s63QzPsxF
	 3Jo42F6+lxSig93IRa2xNQWnj1BAsi2chAtr0morHYMBDOJyZIeYKlM/0XVM59J2BCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EfcPKPNJ;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C10A606A31A;
	Tue, 22 Dec 2026 02:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C10A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EfcPKPNJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797905239; x=1829441239;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=vhU43FLe5Zu/sQFintYEFwey3qgJt7szTFsCG74T8yc=;
  b=EfcPKPNJJR7u/uJnP6jmXrALQMoFppIDrh/k6u4OGNpAhztjx+LE/3iW
   JgteKWigQ/aMdr1zpGhF6enpDXpmYMcXBqFSqaVIsLnfREfbg2QpkY+y/
   jNLmW0Mo7sFy5kawgKAm/8ehfXNjr0wq92JtiHX7JJGHRjPjSYu2OP4Bs
   5UQc4GoTBwGWpIcNEWF5t7seVeriIPnj95MOyc9ofAmr0Ip6aDvx3YspG
   2nK7nCcGcNXxt7DoIVaIhRjBAFP/iLvrQ4Jtid70IuJSHAMklgrp7R/Af
   btculI5RyvAApL7xzM896QvntpiGOeN/Hv5YH/E2bcKLxyPa407haqIf3
   A==;
X-CSE-ConnectionGUID: K7JSyrnOTx2/SGVco9t6eQ==
X-CSE-MsgGUID: /JOPmZgfRjCgwHZsWscWaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7006319"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7006319"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:07:18 -0800
X-CSE-ConnectionGUID: RDmoKP3eQdWYb7146z7A6g==
X-CSE-MsgGUID: 8ic+5oM5SSK74/aPUmCudw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18959791"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:07:12 -0800
Message-ID: <fbc2dc00-ff1d-4a8e-86c4-a4be987bd1e4@linux.intel.com>
Date: Tue, 22 Dec 2026 10:07:10 +0800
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
Cc: baolu.lu@linux.intel.com, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "Li, Xiaoyao" <xiaoyao.li@intel.com>, "Hansen, Dave"
 <dave.hansen@intel.com>,
 "dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
 "robin.murphy@arm.com" <robin.murphy@arm.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
 "mingo@redhat.com" <mingo@redhat.com>, "kas@kernel.org" <kas@kernel.org>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "Tian, Kevin" <kevin.tian@intel.com>, "joro@8bytes.org" <joro@8bytes.org>,
 "will@kernel.org" <will@kernel.org>, "hpa@zytor.com" <hpa@zytor.com>,
 "tglx@kernel.org" <tglx@kernel.org>, "Gao, Chao" <chao.gao@intel.com>,
 "bp@alien8.de" <bp@alien8.de>, "jgg@ziepe.ca" <jgg@ziepe.ca>,
 "x86@kernel.org" <x86@kernel.org>
Subject: Re: [PATCH v4 3/6] x86/virt/tdx: Add SEAMCALL wrappers for TDX I/O
 stack setup
To: Xu Yilun <yilun.xu@linux.intel.com>,
 "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-4-baolu.lu@linux.intel.com>
 <9d40ceb0-d7e2-4705-a7b1-8f1ba607e30c@intel.com>
 <732aae60-24d7-4425-8580-3411437ce315@linux.intel.com>
 <d6f53817380cf149684937097cc8b4d527464031.camel@intel.com>
 <ayIMB+bbJw+jVQ4a@yilunxu-OptiPlex-7050>
 <51b1dbc373ef477cb65b57eec5aac6e458ac593b.camel@intel.com>
 <ayVz7vTG8lGPJsrp@yilunxu-OptiPlex-7050>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <ayVz7vTG8lGPJsrp@yilunxu-OptiPlex-7050>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/19/2026 1:57 AM, Xu Yilun wrote:
> On Wed, Dec 16, 2026 at 02:32:53PM +0000, Edgecombe, Rick P wrote:
>> On Wed, 2026-12-16 at 11:56 +0800, Xu Yilun wrote:
>>>>
>>>> So struct tdx_iommu_mt_param can be broken up into two registers that point
>>>> at
>>>> different page array lists.
>>>
>>> Compared to "x pages of 4K", does "x pages of order y" have much use
>>> cases?
>>
>> It was intended to address this tdx_iommu_mt_param, where the length is encoded
>> the page list elements. Basically it can cover the case of passing larger
>> physically contiguous chunks of variable length.
>>
>>>   At least the kernel doesn't have helpers of this kind. So I doubt
>>> if we really need to define an ABI like that.
>>>
>>> TDH.IOMMU.SETUP is the only case that requires 2 pages of order y. As
>>> the starter, can we just use 2 registers, instead of one register pointing
>>> to one container page?  something like:
>>>
>>> 	rdx:	invalidation queue,		a page of order y
>>> 	r8:	invalidation queue metadata,	a page of order y
>>> 	r9:	other IOMMU metadata,		HPA_LIST_INFO
>>
>> Hmm, yea that works too. But as a "one struct to meet every use case" thing, it
>> might be worth making it flexible. Or at least mark some bits reserved so we
>> could make it flexible in the future.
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

Agreed. That requires some small tweaks to the current HPA_LIST support:
moving struct tdx_hpa_list into asm/tdx.h so that users outside the TDX
core can build such lists, and adding tdx_hpa_list_entry() to encode an
entry with its page order.

What do you think of the following change?

diff --git a/arch/x86/include/asm/tdx.h b/arch/x86/include/asm/tdx.h
index 69ad796d13b3..c0b80bedd63b 100644
--- a/arch/x86/include/asm/tdx.h
+++ b/arch/x86/include/asm/tdx.h
@@ -163,6 +163,25 @@ struct tdx_td {
  	int tdcx_nr_pages;
  };

+#define TDX_HPA_LIST_MAX_NR_PAGES	(PAGE_SIZE / sizeof(u64))
+#define TDX_HPA_LIST_ENTRY_ORDER	GENMASK_U64(4, 0)
+
+/*
+ * TDX module in-memory ABI to specify the memory being added to the TDX
+ * module. An array of HPAs, each element points to a naturally aligned
+ * chunk of 2^order 4K pages, with the order in the low bits.
+ */
+struct tdx_hpa_list {
+	u64 phys[TDX_HPA_LIST_MAX_NR_PAGES];
+};
+
+static_assert(sizeof(struct tdx_hpa_list) == PAGE_SIZE);
+
+static inline u64 tdx_hpa_list_entry(phys_addr_t pa, unsigned int order)
+{
+	return pa | (order & TDX_HPA_LIST_ENTRY_ORDER);
+}
+
  #define TDX_IOMMU_MT_IQ_NR	2
  #define TDX_IOMMU_MT_MAX_PAGES	(PAGE_SIZE / sizeof(u64) - 
TDX_IOMMU_MT_IQ_NR)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 293a37041373..a55709015921 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -1218,28 +1218,16 @@ static __init int init_tdmrs(struct 
tdmr_info_list *tdmr_list)
  	return 0;
  }

-#define TDX_HPA_LIST_MAX_NR_PAGES	(PAGE_SIZE / sizeof(u64))
-
-/*
- * TDX module in-memory ABI to specify the memory being added to the TDX
- * module. An array of HPAs, each element points to a 4K page.
- */
-struct tdx_hpa_list {
-	u64 phys[TDX_HPA_LIST_MAX_NR_PAGES];
-};
-
-static_assert(sizeof(struct tdx_hpa_list) == PAGE_SIZE);
-
  #define HPA_LIST_INFO_FIRST_ENTRY	GENMASK_U64(11, 3)
  #define HPA_LIST_INFO_PFN		GENMASK_U64(51, 12)
  #define HPA_LIST_INFO_LAST_ENTRY	GENMASK_U64(63, 55)

-static __init u64 to_hpa_list_info(struct tdx_hpa_list *hpa_list,
-				   unsigned int nr_pages)
+static u64 to_hpa_list_info(struct tdx_hpa_list *hpa_list,
+			    unsigned int nr_entries)
  {
  	return FIELD_PREP(HPA_LIST_INFO_FIRST_ENTRY, 0) |
  	       FIELD_PREP(HPA_LIST_INFO_PFN, PFN_DOWN(__pa(hpa_list))) |
-	       FIELD_PREP(HPA_LIST_INFO_LAST_ENTRY, nr_pages - 1);
+	       FIELD_PREP(HPA_LIST_INFO_LAST_ENTRY, nr_entries - 1);
  }

  static __init int tdx_ext_mem_add(struct tdx_hpa_list *hpa_list,
@@ -1327,7 +1315,8 @@ static __init int tdx_ext_mem_setup(void)
  		unsigned int i;

  		for (i = 0; i < chunk_pages; i++)
-			hpa_list->phys[i] = page_to_phys(chunk + i);
+			hpa_list->phys[i] =
+				tdx_hpa_list_entry(page_to_phys(chunk + i), 0);

  		ret = tdx_ext_mem_add(hpa_list, chunk_pages);
  		if (ret) {
-- 
2.53.0

Thanks,
baolu
