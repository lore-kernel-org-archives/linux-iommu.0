Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829492;
	b=A9gJmdU32hQnSshDMnpUHdroqn4g1zjvrfGFdpXbo2EPMdx8v42u56uaxwQW96/ujMbM
	 FIFSj5oY9k9TtgeRuzS7w7w1oYbNkeR/5S3Ghiyl8hrvFXyBTrW8QAlXgxr/BwSZ+3Vmu
	 Y3JonRTTp74FncB37mJ8pv+1Wfa2gwsZnjnpBlme68puTpJvtkIYorAmrxpgfu7/JpZ2n
	 AfS0+mg/Pz+zHWhqEa+RpF4lnuichBdC+UJQP0W0ngV5bW9F6WLMTtlxdJYRRSI0AbmFT
	 c2g4mcHi65IePaLeMrPfS14d9gFO3F7/Kuz9TSd+F/rqcULZ8p5sxlxjMqJOnUzrGeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829492;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=HyBIJV9sMmD7GLAxBvIJpi12H2zoE4H97q/ukAguTlI=;
	b=v/B2/RLrtwnJPEcMpoKCaSi2CId6RWVVmuIz+P0BN3NDNlsgmtOigxti0H/YvR00LyuQ
	 2+ts1wHRtQOXXT05CmRwE0WrAHzIOJZggnJ3jsxf2lx/xhSpuNmfAC8mdrEh+0ilM76CP
	 NxAMcGxzQCwL9CAbQM1Yp5Lb3ZQkOkVtK9W7xfkVs88FIJo1YB3A+i3dIBVLosW67N0ue
	 rrdIexdLEgCqYBfMZKcUMcKGRyIAbeOsD6WXY6fjyGjbJJss1/+egnQPXMe/nr8NFnaN0
	 0RA4rMSCcQte8pSZheEK0/wAjWiOdxCUu7QjX1/TefzozPutYia2fuCJietMj+UXEdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=loIW0kQr;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A26606A336;
	Mon, 21 Dec 2026 05:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A26606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=loIW0kQr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797829492; x=1829365492;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=HyBIJV9sMmD7GLAxBvIJpi12H2zoE4H97q/ukAguTlI=;
  b=loIW0kQrVeRRMlKe/GB/Ptn2WS5Ahd5LPp+LkVmuXDWucxriKtXJmsQX
   E2k+AQoPtD2hlb0FqC3E9bZPzOTg0jC6hesGP7MZpxvxY3rViH8Tm0I7S
   1GroZrbVd5BHetK0UecBOn5I71qSiT+Uei86fyxsImAeOWypjeGmSdMqq
   CpqNqyUFBwCyONRqyOMJ/Z5Aukif15ncli+ZsXp0BbrWpmHZLockfHPQ3
   CNiWDxreHeaGE2EXF4W9kce3+OS6V9FTjPGVioJAZXBhFGHiE37M+2WW9
   Isywe9V+reeTQkqWpkowQMvM+XHwosn+vyYT/MSiljgy9MYxplopUiyif
   g==;
X-CSE-ConnectionGUID: v5FWR3RFSf+AtDRexODpWw==
X-CSE-MsgGUID: 3cDtliduSdO5Oy8uD/EpgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6767309"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6767309"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:04:51 -0800
X-CSE-ConnectionGUID: w0+xvB8VTgq8YbNJ4qxkOw==
X-CSE-MsgGUID: t1K/yuvRQ7evtsQ8ffjamw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="20276917"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 21:04:46 -0800
Message-ID: <c4f98710-c9be-4837-b187-80ceccb69688@linux.intel.com>
Date: Mon, 21 Dec 2026 13:04:44 +0800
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
Subject: Re: [PATCH v4 2/6] iommu/vt-d: Block GCMD and ECMD writes while
 acquired for TDX mode
To: "Tian, Kevin" <kevin.tian@intel.com>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "x86@kernel.org" <x86@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-3-baolu.lu@linux.intel.com>
 <SA2PR11MB48440989E5BC99CC756177D08C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <SA2PR11MB48440989E5BC99CC756177D08C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/2026 3:42 PM, Tian, Kevin wrote:
>> From: Lu Baolu <baolu.lu@linux.intel.com>
>> Sent: Saturday, December 12, 2026 12:00 PM
>> Subject: [PATCH v4 2/6] iommu/vt-d: Block GCMD and ECMD writes while
>> acquired for TDX mode
> 
> "Block certain host-side operations in TDX mode"

Taken as is.

> 
>>
>> Once an IOMMU is in TDX mode, hardware ignores host writes to GCMD and
>> ECMD, so waiting for command completion would hang. Block GCMD and
>> ECMD
>> writes while an IOMMU is acquired for TDX mode.
> 
> let's list all locked registers then explain why some need special treatment
> while others don't.

Sure. I will explain it in this way:

TDH.IOMMU.SETUP requires the following IOMMU register configuration and
locks it while the IOMMU is in TDX mode:

- GCMD: Translation and queued invalidation must be enabled, and can't
   be disabled.
- RTADDR: The root table must be in scalable mode with no TDX KeyID in
   its address, and can't be changed.
- PMEN, PLMBASE/PLMLIMIT, PHMBASE/PHMLIMIT: Protected memory regions
   must be disabled, and can't be enabled.
- ECMD: No command may be in progress. All ECMD writes, including
   performance monitoring commands, are ignored afterwards.

intel_iommu_tdx_acquire() already checks that translation, queued
invalidation and scalable mode are enabled. The root table is only set
up during boot and never changes afterwards. Protected memory regions
are disabled when the intel-iommu driver takes over the IOMMU and are
never used afterwards, so they always stay disabled in TDX mode. So
RTADDR, PMEN and the PMR base/limit registers need no handling.

GCMD and ECMD need special handling. The driver waits for hardware to
complete each GCMD and ECMD write, which never happens when the write is
ignored.

...

> 
>>
>> Use register_lock to serialize GCMD/ECMD writes with tdx_acquired state
>> changes, blocking GCMD writes whenever tdx_acquired is set:
>>
>> - Write-buffer flushing is the only GCMD write on the runtime DMA map
>>    path, and only old hardware needs it. Reject acquisition in
>>    dmar_tdx_acquire() when write-buffer flushing is needed instead of
>>    checking on the runtime map path.
>>
>> - intel_iommu_shutdown() is an exception: normal shutdown and kexec exit
>>    TDX mode earlier via syscore_shutdown() and TDX shutdown, so clear
>>    tdx_acquired there to let translation shut down.
>>
>> - TDX disables S3 after syscore suspend runs, so iommu_suspend() can
>>    still be reached; return -EBUSY early if any IOMMU is acquired so
>>    syscore_suspend() aborts before touching hardware.
>>
>> - Other GCMD writes only occur during init or hotplug, neither of which
>>    can run while an IOMMU is acquired. Guard those paths with
>>    WARN_ON_ONCE().
>>
>> The IOMMU PMU is the only ECMD user and issues enhanced commands
>> from
>> perf callbacks that cannot fail. Simply rejecting ECMD calls once TDX
>> mode is active could leave active events stuck or unstoppable. Instead,
>> dmar_tdx_acquire() unregisters and frees the PMU before
>> TDH.IOMMU.SETUP (detaching any live events), and ecmd_submit_sync()
>> guards against unexpected calls with WARN_ON_ONCE() and -EBUSY.
> 
> this should really be split into multiple patches with each fixing a
> single path, with a clear explanation for each.
> 
> after all violating paths are fixed then come with the rest of this patch
> to warn on undesired operations.

Sure. I will split it into the following patches:

- Reject TDX mode if write-buffer flushing is required
- Remove the IOMMU PMU while in TDX mode
- Fail suspend while an IOMMU is in TDX mode
- Clear TDX acquired state on shutdown
- Block certain register writes in TDX mode

Thanks,
baolu
