Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835999;
	b=F4Gdlx2S6g7IUN3DmaTyxfTN8HhPIHyRjsvI3t7riYfg5iG2w97wF4fOhlX0S/c5zSFV
	 vQWaKID76ZZ3ABl7v5KMpharvy1Drlg4k+6URjwj724k9Tfw9yC37UeMkXGRcLqZI6OGb
	 AIsBCPp9Dd4+Bcgwz+RKG4XTtOIScj529tW5WrR+Vf+A7zBnJG64RmFgsFogiK8s6ZR4F
	 TEjmrqf3gYXU+c2xTVvYDYIaH8Aai82H3Eaos9/QUyiv4lRR+ndkoYZ2HXitJXuqIpboB
	 s86e/qQ6C4nGzVVjOzPiAdI866NXVtmKke5BJ8H8UdfZw/u7eyzIT8t8S87yWXa+ATQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835999;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=j3ojQbpPhUHRFeg3dCWNXCOGrpoRyUzOQroFpGpGoas=;
	b=DAzzwbEYFUAVABQ1ZL43kUh6I3dND9YUhxLSnb9Tb31GfJkOpZ75ibpSdV8clGp5Xzid
	 xQesRmtfvfOPDphx5ejvFUwTR/t5ArDdFlVbEDw041uLwjsYy9nniJ+YlqXHJ0j9YxrF+
	 mRPVS7ECmL3O/YEYD7e3yLFSzNfTS7zkybfqBsn5uuN38aemUuVt2HkzG+/tYGSSkIN/B
	 /jhjClquoYqxp6z0iU8zOyF6DNLUkYl+3G4lcpbiAFA1pBAyR2ImaToCsHPamMwEmd9We
	 keZJxcc0n3pDU1z1Z7ZVfvrvF6uRXVAfVa73b/sgiFsOFAE6jLPVU6oGMRETCa+Fetw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bdEtIUp2;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8192F606A336;
	Mon, 21 Dec 2026 06:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8192F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bdEtIUp2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797835999; x=1829371999;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=j3ojQbpPhUHRFeg3dCWNXCOGrpoRyUzOQroFpGpGoas=;
  b=bdEtIUp2nWU4m0sI3JG7oeodLnSWLvSIh+/8cCVu5Y8Ql9kTRG6uYZBv
   pOlmRVaC4UP4jpwNld5jqyVRlgAMAiaPVJXNbT2Jem1urs0WQYmfo43zA
   F9BBGPkKRc9dWGAOtwmDrfMKfipb671Y3aC7Cd5x2zdWIbhzVgeH6kUqv
   9Xymup040y7WVax+HtYm8u144G8SIOGU8Ag16G3+PDFdd2mflrkqOTZvF
   u2MtMeJJo0IhXIs2Q49T34bIbJz4lt2uOLSYj0+TWWOL10eiue8VMx10E
   ZlSXdBV84hQNJHejaZYS6emyGxAcRCZmtNMhXzW6+6Chcm876a0gI8LPV
   g==;
X-CSE-ConnectionGUID: I7Qy6/SwR8CVRW2upDrR3g==
X-CSE-MsgGUID: k0bN+0z8RGOZnBFdqQ1YOg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6831199"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6831199"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 22:53:18 -0800
X-CSE-ConnectionGUID: UvukJK5JRba9HFK9ygaBEQ==
X-CSE-MsgGUID: GJjNZLmNSWa+mTw2cBAI1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20601047"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 22:53:13 -0800
Message-ID: <5cbd0f95-480f-4a54-a9f2-e985d75b5e10@linux.intel.com>
Date: Mon, 21 Dec 2026 14:53:11 +0800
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
Subject: Re: [PATCH v4 4/6] x86/virt/tdx: Read global metadata for TDX Connect
To: "Tian, Kevin" <kevin.tian@intel.com>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 "x86@kernel.org" <x86@kernel.org>,
 "linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>
References: <20261212035940.504658-1-baolu.lu@linux.intel.com>
 <20261212035940.504658-5-baolu.lu@linux.intel.com>
 <SA2PR11MB4844C0C6974F01E6947FAE298C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <SA2PR11MB4844C0C6974F01E6947FAE298C5C2@SA2PR11MB4844.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/2026 4:02 PM, Tian, Kevin wrote:
>> From: Lu Baolu <baolu.lu@linux.intel.com>
>> Sent: Saturday, December 12, 2026 12:00 PM
>>
>> Add support for reading the global metadata of TDX Connect, which
>> includes the information needed to put an Intel IOMMU into TDX mode.
>>
>> TDX Connect support is optionally enumerated via TDX_FEATURES0. Check
>> this feature bit before reading the metadata to avoid causing the entire
>> TDX initialization to fail on platforms that do not support it.
> 
> isn't it obvious?

I'll remove this paragraph.

> 
>>
>> The read value represents the number of pages required for the IOMMU
>> metadata. The host will allocate this count of pages and provide them to
>> the TDX module when it configures the IOMMU to operate in TDX mode
>> via the TDH.IOMMU.SETUP SEAMCALL.
> 
> remove the last sentence "The host will..."

Sure.

Thanks,
baolu
