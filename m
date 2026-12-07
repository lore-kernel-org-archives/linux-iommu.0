Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686118;
	b=atkXx0YxfpkZCj7htANoLOZ/EoTDgBTAsfVE4GOFn4rcSkJK0/HctiWDeFwaWa55Wmsu
	 obAirbZEnD3YV7e8wWnfyARTvgzwnSYEgZBx3ZRMMvylIkNBxT080QmXO2sVNT7qIAept
	 qQv2C1PdnOJeUeCjwqA80H+ZsP7W29bBasMAIY2X3DQLBuDhw72qXMzaovBbSjNi7Fdg1
	 RvZBPv15T/4RalPrtaQngEwWRFfEMHrvPX+342PJ56z714nV/wydsDq6rH00MHBvranU3
	 jfJ9jIaEk+EMWcA77CV0uMBsRKkgrjLWI9E6ju44UVrh9FeQFcLzfmx6N0IzngpgVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686118;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rAQ0NhiTmBCudPJ9rIW2btsZr4Gaq4wHTKgBYny9XdY=;
	b=l75qhXnFBDSUc37OpzAE996RE+gtHNLvGnFJxcko/y9bUDDNMp/LcXtIFa90ZRwVI51p
	 ylgJ0HdqX9H0j/5uCioglBeFG3f1fFWB7+4EMH2piRS0uRXeWbmsEmJu1JIA99igfbo0J
	 bhXmTwi6vBFlz2rtFs0D78QmaZAcy0A2hS3n2PQUKM81g+n/+nJum7jkVGG21YwnsUDur
	 fObJcEA4+vB0ZSXkOWHEyrezXWqhrmT8bBJUXosZ1O1hMEjqooOVj11C6pJSHaVdZOXUa
	 P5gfvCNpOPaGToZJcS2ZMvcZaK1G7V3ylohyHrQcQ5nrry7v91wsHmxNpuuxKVr7KLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ik2Ir4pi;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB93B606A32D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 23:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB93B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ik2Ir4pi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796686118; x=1828222118;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=rAQ0NhiTmBCudPJ9rIW2btsZr4Gaq4wHTKgBYny9XdY=;
  b=Ik2Ir4pirDq0CS+JKaSfpvqn11cg4aA0BvUq/0B8QVOl+LCFThLsfSGL
   aSxX7Ry15eO+mLuicnP9WetRMh/XcEtnyFc0++9KABUrwEbshsL5HBQxq
   9x2sl3RtW47CDgPHXgmTk9RzcRL9b3CXUNJz39jYL8SI2d1xOygCCfqKa
   KY2xSukeA/naJpG8AL0shMudUO59MvNksECf7u6xlM0xJ0qM2CSdLMEQ4
   D22lekV6RFxOMn8O+jG+2jkkj6vxMrESBf+SCiNMJW6DFe5cQgG7SOmkc
   34yG8IA2Iry2nRfC3FzanFAmd9mKtxGngPt0r/iEQcwS24jgW5PMrYOci
   A==;
X-CSE-ConnectionGUID: LMGlvMBOQR+5InUeeVZedw==
X-CSE-MsgGUID: V1WABH61S8e/AomLJsAQ0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5635267"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5635267"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:28:37 -0800
X-CSE-ConnectionGUID: EMqToZ6kROav+h9a94InqA==
X-CSE-MsgGUID: lpo+NSvOSpy3sX7T4lZJoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14948127"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:28:36 -0800
Message-ID: <f4380fcc-ff07-47ab-b34f-b8af4f0ee767@linux.intel.com>
Date: Tue, 8 Dec 2026 07:28:33 +0800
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
Cc: baolu.lu@linux.intel.com, Elkin Cruz <elkin@google.com>,
 Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
 Runyu Xiao <runyu.xiao@seu.edu.cn>, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/7] iommu/vt-d: Set up scalable mode context entries for
 DMA aliases
To: Joerg Roedel <joro@8bytes.org>
References: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
 <20261207063418.2193300-3-baolu.lu@linux.intel.com>
 <6daefcdf-7b16-480c-b650-70ab3d0bc45f@linux.intel.com>
 <axZiiaVsQr4TJRRH@8bytes.org>
 <c1f6ecef-1fae-473e-ba98-584409bfc32a@linux.intel.com>
 <axZrNOie95viMVPz@8bytes.org>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <axZrNOie95viMVPz@8bytes.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/2026 4:16 PM, Joerg Roedel wrote:
> On Mon, Dec 07, 2026 at 03:43:07PM +0800, Baolu Lu wrote:
>> Not needed. This is a pre-existing issue, and we still need some time to
>> discuss it before merging.
> Alright, these changes are now applied. Please send me the fix as soon as it is
> ready.

Sure. Thank you!

Thanks,
baolu
