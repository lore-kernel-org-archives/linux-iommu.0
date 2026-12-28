Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435110;
	b=aXkBBiq2L+7LQv69h8sVvIYN8/sqWES1F2cUUdAgb/Jggb9c8RSKzXnmQdr3YHnmNTqB
	 kzkZ5j5XYacvCO4uXjA3GuO2HIyWH7F8kalTfYHaCOzDwDkZcMqNJVpyqWN0/S3AR1QBw
	 VuUaHv8XkP5qBTkmzSrsZcUwE1WVfP+gMiPPhPHLnTfcBB8LKd2yccLuIGv629P9BB8gs
	 kxEYf0rOqI3WaDxQtYm1OoLrppyQw59u0ec/1o04/0iKyohazNH/L87O/XnCRjugqC7Ll
	 zGg3pqZ5xxnay2L6qxzXyV1IjyqahEISNjEzMjYqJeYluVdxSHMfBsXTVD5uCu5L6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435110;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=x/3WpzPC5K8CebjxxYabGSxixHHCw16B9IeN5gvpjHY=;
	b=wczLAlMMj7vJLMAOEyMGsucLaRm5gzzcTartCoT1lKf17RjCpDcUPEDTGbS1NCS0Q4mX
	 M3NMLczrN30ykWlfv4H3roG6m/Ljw1RN3M7FJzmFh+FgemSzYIg2GIN/pqxzdB4urq93b
	 WMJQDYnngXNcfIgginPxuDyXk/YHKNZ8Ii1OjPe2CE52F2Insp3KwpvuzlUZ1NfWfoDfW
	 lIgXW31AbD6ztbfxrUWjn2w3Nnyf01crukdZVKAjPvYu+tiiS+b34SeXhL8MDdSlz9aFh
	 BODTWfi/j9oIBWFbXhFgKhyTGG8bXOATJd8rLeUOKG6X4h0Z4jWMJtT+gpMQu/kKYog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lbf1dtbd;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BBA606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 05:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lbf1dtbd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798435110; x=1829971110;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=x/3WpzPC5K8CebjxxYabGSxixHHCw16B9IeN5gvpjHY=;
  b=Lbf1dtbdl3XcYhdC98bopYHk0TIcgKLT9P8IuOW+Y2Y3OMR3vcY5quA3
   jygWxtskH8JBd6Ox5pyJjEVkEXN8006S1uMpfRE60F+aLwRVYe9f8xi9G
   QwlNmyYfw/s19vXw1SOcwOwyFUEXqVQHgiL9b1EoQ5SsWohos+lCiCkt8
   I23V5cvFFjXka/638FIafWys6RgFuV9uw0iKuKIg7MYxfyMmyrfGMfLM/
   pT8ouKyO3ReS3sPqrA3XIlC0pb/vkCTWATncEL0QK87SlhPZDGexoszbd
   /uJXfWE7DJtQFrcC9JC2NItcOAOOaiZS15L1lks/Zmu48EGTtzeEamWtm
   g==;
X-CSE-ConnectionGUID: 63Pon5IhTiyA1lPyRUDAtg==
X-CSE-MsgGUID: WZbZjLp3SCKJMxe63HIr/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7231179"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7231179"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 21:18:29 -0800
X-CSE-ConnectionGUID: kKEwKPepROam1/jKswf4TQ==
X-CSE-MsgGUID: tu2BU8EsQvWpFPrM9rIOrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="20026755"
Received: from blu2-desk.sh.intel.com (HELO [10.239.156.26]) ([10.239.156.26])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 21:18:27 -0800
Message-ID: <aa3854dd-6272-4d4f-8713-7985fb04a801@linux.intel.com>
Date: Mon, 28 Dec 2026 13:18:24 +0800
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
Subject: Re: [PATCH] iommu: check group->default_domain under group lock in
 iommu_group_store_type()
To: John Garry <john.garry@arm.com>, joro@8bytes.org, will@kernel.org,
 robin.murphy@arm.com
Cc: jgg@ziepe.ca, iommu@lists.linux.dev, jacob.pan@linux.microsoft.com
References: <20261221094736.200413-1-john.garry@arm.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261221094736.200413-1-john.garry@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 17:47, John Garry wrote:
> The group->default_domain != NULL is not checked under the group mutex
> in iommu_group_store_type(). Then we later dereference the
> group->default_domain under the lock.
> 
> If all the devices are removed after checking the default_domain
> initially, then this pointer becomes NULL and we may try to dereference.
> 
> Move the check under the group lock.
> 
> Fixes: aa0958570f24 ("iommu: Add iommu_init/deinit_device() paired functions")
> Signed-off-by: John Garry<john.garry@arm.com>

Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
