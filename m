Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514291;
	b=OqEQetAtvENxJhg7owzFtjqL/WOV2zrVqdlB2Rp9YMw2eK/BuqKFMjEsqCb/f2XtYLSd
	 C7iU7b3lr1b71MnqBvRolBxTw9AP3lW1DpkbcoHE6HGfsw5OWfLgLr741+TFk93ha77Ih
	 I8jTQAcLM24SyWq+pb1+avfqeepEMQ35h4y7WGK2vCFkkf/1sedYuWYZKoF9Qxg7iyb7S
	 uGVzbM7tkMH/6z9Wdtawa5SGyuZsyhuFflm+buUMxNHgBw7iMBB0NQw0DEMjssFE13UVj
	 Rw5DTWQMprZPK+5K+Nihu1J2z3XnwIQ/sHZWXQb4vAC3d1zS/bC4Sr2LSfuw5LsdYAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514291;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fOt3qtBDmorpTgwx0bZP+jjguftYzV4o8DEuq90PWtw=;
	b=Ihptj/jruntfC0b0GpxZ8/5Vn2imb9YTZd2EnAlYah1VV+gpPCeAXWr5JlUHe2+NLcEh
	 W3Imd5ZG8h4CCCyEWd0tPhyUm2knCTyEnhii+WR8Q3w6AJe9oQNHlPz3bIykJwVmalnnQ
	 RJRVAvfuVVfKur0P/FZkR0Bv1avU5XD1LuTm4ZBSWpw4MKabBSgAhMXyLsyfq1+8A2VNY
	 g5jBI4WTKU5wYXrmpT2Gs1A4RyIRSXZLW5mt8t5ZDj0XT66wQ//oUte5T+q1jx2vxQofp
	 lqTMQdwViX1pg8m980M6UPbW4kfVlZ1FQJuOSbxeWJX012xsTEJ5AxmFaEYXsIwhwyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XMMprIZj;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44058606A335
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 03:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44058606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XMMprIZj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798514291; x=1830050291;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=fOt3qtBDmorpTgwx0bZP+jjguftYzV4o8DEuq90PWtw=;
  b=XMMprIZjUJ3cKgRWIBUW2LkIc8vDew7PIlLW4CNAtlaV6ZOwPzlAYv8h
   MXF7Xxi5B631kuFcSjbaWKXXUiIqlIcqPA4Ph+PkGarwd2eJJCjTKuu8v
   NrYszCZQAweioV0BBIn+Q1mFwOWRsTd3kiCZRCCAPcN6XIHnyfW58ebYE
   iKlCH1fGYRLdqFuQhkjhqmlMSiKCif/TwZUU5aZXl6m5By36yrbXBj70F
   8aAmctwlhZF8rexImDxX/8qT+LPL5vG72DpoPVVZ4XA8bel0FVhYazE62
   aWJmBn8jvXI2/lmMK2VLWbMvHgPhRC74soNZxzTBH7ucl3r7TtQ+bqVmo
   Q==;
X-CSE-ConnectionGUID: RHAfaRy5SY2jgzzrxCLwAg==
X-CSE-MsgGUID: ezT0/rd8R4uYRL1BQOon+A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7486424"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7486424"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 19:18:10 -0800
X-CSE-ConnectionGUID: s2AmWY05T8izCD+rMyXV6g==
X-CSE-MsgGUID: IhqRbEAMQ7aEQASzxsebEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20527526"
Received: from blu2-desk.sh.intel.com (HELO [10.239.156.26]) ([10.239.156.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 19:18:06 -0800
Message-ID: <2ea52f94-abaa-45e6-9349-c5bd000a9496@linux.intel.com>
Date: Tue, 29 Dec 2026 11:18:03 +0800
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
Subject: Re: [PATCH v9 07/18] iommu/vt-d: Implement device and iommu
 preserve/unpreserve ops
To: Pasha Tatashin <tatashin@kernel.org>,
 Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Jason Gunthorpe <jgg@ziepe.ca>, David Woodhouse <dwmw2@infradead.org>,
 Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>,
 Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 David Matlack <dmatlack@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>,
 Ankit Soni <Ankit.Soni@amd.com>, Nicolin Chen <nicolinc@nvidia.com>,
 John Starks <dev@jstarks.net>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-8-skhawaja@google.com>
 <179790366835.2593083.9315688057886362367.b4-review@b4>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <179790366835.2593083.9315688057886362367.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 09:41, Pasha Tatashin wrote:
>> Add implementation of the device and iommu preservation in a separate
>> file. Also set the device and iommu preserve/unpreserve ops in the
>> struct iommu_ops.
>>
>> Preservation is refused for devices where ATS is supported. Carrying an
>> active ATS configuration across kexec would require adopting the ATS
>> state in the PCI core and in the context entries, and handling the
>> disable-to-enable, enable-to-disable and STU mismatch cases for a live
>> device.
>>
>> Note that the preserved iommu root table, context table and device pasid
>> table will need cleanup as devices do not go through the release flow
>> during kexec. So the stale entries need to be removed during shutdown.
>> This is done in the next commit.
>>
>> Signed-off-by: Samiullah Khawaja<skhawaja@google.com>
>> Reviewed-by: Lu Baolu<baolu.lu@linux.intel.com>
>> ---
>>   MAINTAINERS                      |   8 +
>>   drivers/iommu/intel/Makefile     |   1 +
>>   drivers/iommu/intel/iommu.c      |   9 +-
>>   drivers/iommu/intel/iommu.h      |  13 ++
>>   drivers/iommu/intel/liveupdate.c | 253 +++++++++++++++++++++++++++++++
>>   include/linux/kho/abi/iommu.h    |  29 ++++
>>   6 files changed, 311 insertions(+), 2 deletions(-)
>>   create mode 100644 drivers/iommu/intel/liveupdate.c
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index f4e578c99feb..b6cdab832bd9 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -13696,6 +13696,14 @@ S:	Supported
>>   T:	gitgit://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git
>>   F:	drivers/iommu/intel/
>>   
>> +INTEL IOMMU LIVEUPDATE (VT-d)
>> +M:	Samiullah Khawaja<skhawaja@google.com>
>> +M:	Lu Baolu<baolu.lu@linux.intel.com>
>> +L:	iommu@lists.linux.dev
>> +S:	Maintained
>> +T:	gitgit://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git
>> +F:	drivers/iommu/intel/liveupdate.c
> Add:
> L:liveupdate@lists.linux.dev, and also
> C:irc://irc.oftc.net/liveupdate
> 
> also, do we want changes to drivers/iommu/intel/liveupdate.c go through
> liveupdate tree or iommu?  I would prefer for them to go through
> liveupdate tree.

Please route driver-specific changes under drivers/iommu/intel/ through
the IOMMU tree. I also don't think there is a need to add a driver-
specific entry for IOMMU live update.

Thanks,
baolu
