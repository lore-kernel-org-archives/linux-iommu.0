Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841657;
	b=2wNtxcr2iHSwrWbP76RvyntEAtPyT+VBpypz7V5swD71KliGMrmPmILHZAM7TvX1KMD4
	 m/ks4bNcFeXDsm6R0cjwYaxYOq80Q69c/k8Vc6F9W0ymvBcvaZEmE5HXyE1yzbRMmoi3i
	 Bs5+n8btYKeX6tApVdaoYqpAA9rBeVt/zuroFIZHnfyW5dJ0lesrCZYIiHgQo8S/9J0dp
	 8FGzdZTaYl+S5Ufgk+v2CcxdTJVgFWAnLbZwlJWZ0gmsSMymjstfEKJVXEl3jKyDChPAe
	 zEJ8wJEpuYl3bDcQ69sxk2TFS6rtx4yEtaFbj7lXAPziravp6bBynyfVCKoScrq1zGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841657;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wc5xPg/bMuah15NLU2wAOZDNFI0sv/Xm9826R4i9qrk=;
	b=cf0OIr+DZbHcpcyMzXbk2lE7U2A8iBzYGEvfTF2bBLScqrmGmrmqk9VDWYn61ZdTdjGC
	 GrWV98H9FvwERFfhY1MDOIJJThP4iz/AaYeFgzrIDWMVvmiY4I11pSmcnSe52eaMFBOBn
	 7498wiGZO3yXSfotr6grq5fHXHSP0YvTi7OExO5UDe/Z42IPXquzObVV+6y9cU5SsO4ol
	 GvJrw2gI/vi+ryuICsN23oPLMH1KDNXntE2NgRWbWECunHOZqpR6BoP1TeGNboLmtjWSn
	 dg2DQWNMSuEoHd8AwiQZCjH7fvJOxjnsi6IxnctfwpTNro8MqR+gLYNssBWfiDPMJGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ToKWlSP5;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395CA606A31A;
	Mon, 21 Dec 2026 08:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ToKWlSP5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797841656; x=1829377656;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=wc5xPg/bMuah15NLU2wAOZDNFI0sv/Xm9826R4i9qrk=;
  b=ToKWlSP5uR/Q6HzQwunTqU7XWVvJhT7jPeLHTronxTyzaYsUbI3SAL00
   0AtClwq2jM8LehybHkaRtBjviBeZM0i/0YEQYT3bJBGIBkwgqgwDdCmLz
   EBNxve13Unhr1zZ72ctLHvPmzyAzP4sCp/82Z88LKw68SJ2WSuV/2p/CA
   uJshuqn7zQ1e3Eew6Bb4roy6Od2EyB3sTodrMj01afnNSAGZ/P0HsPlcx
   pIa7qLOXoA8T2rStcO5ZKjHa5OPR6qPAkueIL8SWa4+XO//ohz3odU6F/
   4L14plWpljVj1R+RnnESpBXM/3Ryp5Y0zf7iHZL07hsW+YbbJMkEphuka
   g==;
X-CSE-ConnectionGUID: sYknCU7qQWmHu2G1VwTCsw==
X-CSE-MsgGUID: Avmx7aF0QiyWiRHrGLBbHg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6922589"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6922589"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 00:27:09 -0800
X-CSE-ConnectionGUID: Bi51Ib7nRIesppeVVaEl+w==
X-CSE-MsgGUID: jlZs4ozKQqm2CLXo60EWFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18383058"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 00:27:05 -0800
Message-ID: <e9a7f359-5a15-4eca-80cb-d6ec28f02496@linux.intel.com>
Date: Mon, 21 Dec 2026 16:27:02 +0800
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
Subject: Re: [PATCH v4 6/6] coco/tdx-host: Enable trusted DMA on IOMMUs on TSM
 connect
To: "Tian, Kevin" <kevin.tian@intel.com>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "x86@kernel.org" <x86@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-7-baolu.lu@linux.intel.com>
 <CO1PR11MB48350F2AD935055667E5BB3C8C5C2@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <CO1PR11MB48350F2AD935055667E5BB3C8C5C2@CO1PR11MB4835.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/2026 4:19 PM, Tian, Kevin wrote:
>> From: Lu Baolu <baolu.lu@linux.intel.com>
>> Sent: Saturday, December 12, 2026 12:00 PM
>>
>> Assigning a device to a TD for private memory access requires DMA from
>> that device to be translated by structures controlled by the TDX module.
>> An Intel IOMMU with trusted DMA support provides a parallel set of
>> translation and invalidation resources for this purpose, initialized
>> when TDH.IOMMU.SETUP puts the IOMMU into TDX mode while the host
>> keeps
>> the regular translation path.
>>
>> Issue TDH.IOMMU.SETUP on demand when the first device behind an
>> IOMMU
>> connects through the TSM, rather than for every capable IOMMU at probe
>> time, to avoid paying the resource cost (TDX metadata pages and half
>> of the domain ID space) for unused IOMMUs. A mutex serializes setup so
>> concurrent connects behind the same IOMMU set it up only once.
>>
>> Keep an IOMMU in TDX mode until tdx-host unregisters the TSM, then run
>> TDH.IOMMU.CLEAR for each configured IOMMU. Exiting TDX mode on the
>> last device disconnect could let the host allocate from the upper domain
>> ID range before a reconnect (such as after a link error), causing a
>> subsequent TDH.IOMMU.SETUP to fail.
>>
>> The IOMMU_MT parameter page lists two contiguous buffers for the
>> trusted invalidation queue, followed by the metadata pages. The TDX
>> module reports how many metadata pages it needs in its global metadata.
>> All of them are allocated as one physically contiguous block to keep
>> the bookkeeping simple. The parameter page itself is only read by
>> TDH.IOMMU.SETUP, so it is freed right after the SEAMCALL.
>>
>> If TDH.IOMMU.CLEAR fails, leave the IOMMU_MT pages allocated and keep
>> the IOMMU acquired in the VT-d driver since the TDX module may still
>> reference them; later setup attempts (including after module reload)
>> will fail with -EBUSY.
> 
> Patch3 describes the two commands related to I/O stack setup, but the
> entire description here is only about IOMMU.
> 
> btw the subject line "Enable trusted DMA" is incorrect. trusted DMA is
> only enabled after a complex sequence. Here is only about initialization
> or preparation of the I/O stack.

Agreed on both. The subject is now "coco/tdx-host: Initialize the TDX
I/O stack on first TSM connect", and the description is reworked to be
consistent with patch 3.

> 
>>
>> Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
>> ---
>>   drivers/virt/coco/tdx-host/Kconfig    |   1 +
>>   drivers/virt/coco/tdx-host/tdx-host.c | 209 ++++++++++++++++++++++++++
>>   2 files changed, 210 insertions(+)
>>
>> diff --git a/drivers/virt/coco/tdx-host/Kconfig b/drivers/virt/coco/tdx-
>> host/Kconfig
>> index f8c8cc29d46c..285c36e0c68e 100644
>> --- a/drivers/virt/coco/tdx-host/Kconfig
>> +++ b/drivers/virt/coco/tdx-host/Kconfig
>> @@ -2,6 +2,7 @@ config TDX_HOST_SERVICES
>>   	tristate
>>   	depends on INTEL_TDX_HOST
>>   	depends on PCI
>> +	depends on INTEL_IOMMU
> 
> this means firmware update is disabled once CONFIG_INTEL_IOMMU=n.
> 
> consider splitting new changes to a new file and conditionally compiled
> against CONFIG_INTEL_IOMMU?

I will drop the dependency. The intel-iommu tdx interface now has stubs
for !CONFIG_INTEL_IOMMU, and tdx-host simply doesn't register the link
tsm in that case, so firmware update keeps working.

> 
>> +struct tdx_iommu {
>> +	struct list_head node;
>> +	struct dmar_tdx_params params;
>> +	u64 tdx_iommu_id;
> 
> s/tdx_iommu_id/id/
> 
>> +
>> +/* Serializes setup so concurrent connects can't set up an IOMMU twice. */
>> +static DEFINE_MUTEX(tdx_iommu_lock);
> 
> the tsm core already serializes concurrent connects via pci_tsm_rwsem

I intend to keep this local lock for tdx_iommu_list. It's tdx-host's own
internal state, and tdx_iommu_disable_all() walks this list outside of
any tsm callback.

pci_tsm_rwsem is private to the pci tsm core, and tdx-host can't assert
that it's held. Therefore, there is no guarantee that upcoming
operations like bind and unbind will hold pci_tsm_rwsem for writing, and
they'll probably also need to look up the per-iommu state.

I'll update the comment to clearly explain what this local lock
protects.

> 
>> +/* Allocate the IOMMU_MT pages and issue TDH.IOMMU.SETUP. */
>> +static int tdx_iommu_setup(struct tdx_iommu *tiommu)
>> +{
>> +	const struct tdx_sys_info *sysinfo = tdx_get_sysinfo();
>> +	struct dmar_tdx_params *params = &tiommu->params;
>> +	struct tdx_iommu_mt_param *mt_param;
>> +	unsigned int nr_mt_pages;
>> +	unsigned int mt_order;
>> +	struct page *page;
>> +	void *mt_pages;
>> +	int ret;
>> +	u64 r;
>> +
>> +	if (!sysinfo)
>> +		return -ENXIO;
>> +
>> +	nr_mt_pages = sysinfo->tdx_connect.iommu_mt_page_count;
>> +	if (!nr_mt_pages || nr_mt_pages > TDX_IOMMU_MT_MAX_PAGES)
>> +		return -EINVAL;
>> +
>> +	/* Only read by TDH.IOMMU.SETUP; the TDX module doesn't keep it.
>> */
> 
> what does it try to convey?

The parameter page is only an input to TDH.IOMMU.SETUP and can be freed
right after it.

I reworded the comment to say that.

> 
>> +	mt_param = kzalloc_obj(*mt_param);
>> +	if (!mt_param)
>> +		return -ENOMEM;
>> +
>> +	/* IOMMU_MT is only a few pages, so a single block is enough. */
>> +	mt_order = get_order(TDX_IOMMU_MT_IQ_NR * IQ_BUFFER_SIZE +
>> +			     nr_mt_pages * SZ_4K);
>> +	page = alloc_pages_node(params->node, GFP_KERNEL | __GFP_ZERO,
>> mt_order);
> 
> probably give an example on the number of pages in the typical case

Done. On the tested platform it's 4 IQ pages + 4 metadata pages, i.e. an
order-3 allocation.

Thanks,
baolu
