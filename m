Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629426;
	b=mq3rOpAOORG+HYhXqMmwToKj6drei0wORqshOn4Xcioe4Ssv4zdFjb/mPp/R9jbQzfBA
	 mxbsumGEsSEoFUh+cz/UsI0hCVeUIoT+CL4x0xgAXcWIskNe8snY545bbpU5F4kFBuGr3
	 QR0SGDzufbxtIWEAC4Si1UE4nwMFqROpvq/T3cfXZi8TK6+E9YMsno+/tWtKrxrnVBGaO
	 sr+ha3EOPeIFFXlcLeUjpwK2/vdrO8KHbjHWL1WE1h/kExBjJCYSej1/If+Jy/okCIZPh
	 s2gire2zyAfHMhmEyi7+0Qm46qmv0AGY/0nhcHwRW/ro/z8/GgWT5stFOohPYyXkvsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629426;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=T4QisMzmt2IvuPZtRQOoraOFn5GqtRGmZAM3DxNz15c=;
	b=2TzCMdiQV/apxzE3dajY1kPh7eCAZdKjLz45Y5J17jV474uMnswHeKaUGkjyrw8vWypI
	 9wvfvfhOv61rQ98alI9m5MxOqT6i8j3v7kmCHBpcLb/SmFoqijsPpcy0ksyj/y+MRrUV/
	 gLasj+vQXlAOVGUBuB4GWXJjtzhgp0z94lgkHrPEbvFKCUcz6/VQcn2RRyEYASWa/gK5x
	 6vc4W54Wcu5HIylJbfc6mAgo5lNMoHTtTk3rz0v6TRblDN1vfktWNk+Lze3MRO3qO+ZiU
	 k7cCZ5nRl7L4qz6dl4lwF6pg27k4R1Cw6rv5szXwMyw7jSNv8ceRmiJkNfL9+TdBNyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NJekOAEQ;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA85606A31D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 07:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NJekOAEQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796629426; x=1828165426;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=T4QisMzmt2IvuPZtRQOoraOFn5GqtRGmZAM3DxNz15c=;
  b=NJekOAEQ1Kf9i20gwqlFYg5wD7wD3nl5Ar8D5G/hDah8Y4efN6N3cW4f
   VQyEwdJFTsAQ+gkXPdK2kKe0CoZYSoc8+MtoIJY+ykWN+qi1gjAeOxa1B
   OhvMymlhRZwzAZF4A2eI6m5N3XQOyGJourobQWx9eqFKJf4V+b08asxsn
   A4XvTt2SIh5abQCUHxp6qYGMdE5aH8XbDYRTEiJllUAQq7WJpp999Mojt
   OLsj8aZyPpqIbbZOZYwAPqoaKWEX9PaSr58Xe0XC2PQclS4sF2go/g8Aa
   o6D479AG3YTqVgLTj2OrSqhgIyn3YZ42aMYsCMqiNxMkpotHh63FvZQLv
   w==;
X-CSE-ConnectionGUID: r54nINeDSDaVDjTbqKdnDw==
X-CSE-MsgGUID: 0NTMPQ0/R3aCD2uHgbQNzQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5542517"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5542517"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:43:12 -0800
X-CSE-ConnectionGUID: bTlgUl5nQO23gUFj4O5qSg==
X-CSE-MsgGUID: xjWcnDMmRyaJB3wUJ764AQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14672499"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:43:10 -0800
Message-ID: <c1f6ecef-1fae-473e-ba98-584409bfc32a@linux.intel.com>
Date: Mon, 7 Dec 2026 15:43:07 +0800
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
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <axZiiaVsQr4TJRRH@8bytes.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/2026 3:39 PM, Joerg Roedel wrote:
> Hi Baolu,
> 
> On Mon, Dec 07, 2026 at 03:26:06PM +0800, Baolu Lu wrote:
>> Sashiko reported two issues regarding this change:
>>
>> https://sashiko.dev/#/patchset/20261207063418.2193300-1- 
>> baolu.lu%40linux.intel.com
>>
>> Both of these are known issues that should be addressed in separate
>> patches. For instance, a potential fix is currently under discussion
>> here:
>>
>> https://lore.kernel.org/r/20261204113040.11660-1-catoipan@163.com
> Might wanna re-send with this fix included?

Not needed. This is a pre-existing issue, and we still need some time to
discuss it before merging.

Thanks,
baolu
