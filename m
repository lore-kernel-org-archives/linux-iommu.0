Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180499;
	b=SvP9gMut6+28kqQBkNii9k1hUEamHvqxHp99hv5XAJG5tE1eUysY4aCHnGFO2GyeZ4BK
	 F2g0Th+iH7wR468d85hiV0hEeoGGLIiMjrZNX+ojduZdi/l5zjfTibC5PZadLr+rhxF7w
	 mNVz+eQMtK4aH+4KJiWCvcqqLQ2oktpUsqdmjZPiXhcYbzVBp+7pYhb/2eQVFHvnL5n37
	 a17eslYW2I3ypDyWwywV5jaK1HJgEWmh+Y2z8d7oeQ0DVkRqPwJoG7duDTbItMB6UHjQU
	 YbVPW7qAfAfyqcOjxtFkBY5jQOA2QXQ/PDShP3FN9K4J8jxxF8mCYBaVtie0DsjsM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180499;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=awUthwiSPgskDuBFV7XE95Jjhbtq2PSW4o6S3Q2KP0s=;
	b=h1Iwm+s0q0Lwal7C2a+6CDKenUiqjLfrSBBos9HTlo1u2QaKwY377Zj/G1Hlm/nnLe8f
	 dVomtWwMtQ0crAnby8UMPrXbqnYQjgQYqtUAhRdNq78XR8bSrP4pnklwXABhN6UmOULcs
	 58r5WDKLNYb0Ex1iy5gm7d6nWCPpgq8aoGQSBcJnIj4P3tlLea67uzhPfvWuRiCL09I/o
	 Sfy7FPEuMyXH4CnPwep4XNeHvaNgC+El6RriYN6EpAk7VJvBlWDhcpZQKO0Vxqu1+Tshk
	 PSbKowLJX//vasq3WDTiJ4jFe8sZ9YdqbbzcMNBNrAUhxZJJGxusMPpv/YpJY4eYNhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rp3JfRvs;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9002606A31A
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 03:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9002606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rp3JfRvs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796180499; x=1827716499;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=awUthwiSPgskDuBFV7XE95Jjhbtq2PSW4o6S3Q2KP0s=;
  b=Rp3JfRvszVxmLzPvKGtY6QyQyDx6Fsv3IMIigBYbc1fcbcWtKqvtel64
   RneVwnIGh3F3Gvb9wtDyTBplYSDj4acDEJv5MC8SnlVH0jXwTbVr3hI/f
   rkuiEpbWgOuN7XkYrW+twceCE1AYrRdJ2FVXybeq6jczHvXrx7ODZ4UC/
   i5mkPseS3X82FM/pfpd7BCNFEZJRp80an0bQkMVo/S4Pk/B2mGz5zLyPl
   AOVH22/RITAcpfdAQoOJXmFtK34+kmIB0F2ORJzGWUhHaiJ5a68Pbl64U
   zvf7XX1ElAY4SbG7WopwbFtWfWfPPSeXKjGyvGJb/4tkVmCQ8368weduh
   g==;
X-CSE-ConnectionGUID: KOXHw9WJTk2LxyWPZEFfJA==
X-CSE-MsgGUID: 0ImvcxgsSS++OO+8qDf5Fg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4999128"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4999128"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:01:39 -0800
X-CSE-ConnectionGUID: MWuQNND+QPejIRO+VhwYVw==
X-CSE-MsgGUID: Cmq7uuzmQJ+O7ITOss+dYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13371729"
Received: from blu2-desk.sh.intel.com (HELO [10.239.156.26]) ([10.239.156.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 19:01:37 -0800
Message-ID: <bfa62600-574a-4eb0-8943-ac4b8f087609@linux.intel.com>
Date: Wed, 2 Dec 2026 11:01:34 +0800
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
Subject: Re: [PATCH] iommu/vt-d: Set up scalable mode context entries for DMA
 aliases
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261109-iommu-vtd-sm-bridge-alias-v1-1-76704f658dc3@ahmedabdelfattah.dev>
 <010001a23237a5a4-49acd4c9-6364-4bb2-9399-86acf089e022-000000@email.amazonses.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <010001a23237a5a4-49acd4c9-6364-4bb2-9399-86acf089e022-000000@email.amazonses.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 23:27, Ahmed Abdelfattah wrote:
> On Mon, Nov 09, 2026 at 03:20:52PM +0200, Ahmed Abdelfattah wrote:
>> In scalable mode, devices behind a PCIe-to-PCI bridge can't do DMA at
>> all. Their requests carry the bridge's alias requester ID, and the
>> context entry for that ID is never written, so every request faults:
> Gentle ping. The check in pci_pasid_table_setup() is still there in
> v7.4-rc5 and in linux-next, and the patch still applies to both as is.
> 
> Is there anything you would like me to change?

No. I will queue this patch for iommu/next.

Thanks,
baolu
