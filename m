Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506538;
	b=C6T4L0Xh3R7ScKzHfbg3fKPoFodEgMdLidIbNX312KSu9odKgejwIeXoiR5kHLG88MAJ
	 UkO8okFHc/fxTF1bhTFSmrbSy8HIWMdoCgQHZuIO1C88h6ErFP4YopGtxFVpPIcOIFLhu
	 8DeN/h8STJgOpu7ZJbsj6DMbq++HZ8sAW4qyEvKlaUS0pEq0wvIUiAiGCYnhe2VatPnju
	 AQOTOlr/M9bvfAucdOwB3x4t2J23IPe3d/7L5hmw3049XZfds0ez0GuDyvxMSGQBdTGVA
	 DtVfjwlcPGE1TpJ72MgWGratkKqoR78jzqZtKZ41LNSYgyltYxBz7DvfKNsCdhhheew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TXRQBAU8Rj458VyDEW4GQCAUyGJEprClM3pR60PoTtQ=;
	b=wyFKw9FgI0qr6a+CuQPk//eyXxtRRANRi+RaobdyR8R7BKnhjtO86h83G72U6Q+8UQ4J
	 k6XJnGMToWpTxKvNwQjs3h8ZPgG3K6ayl9D4iqT00+gECiMQjfMX9qh/xlq7vBU4dImuW
	 nrdaoPu4sGR6Sn8FNpZa5MPW6e8Yq1QIaXEjPOALg83yO1p1bEn/dtS6hUxjC3IZR+xpi
	 OfFk7WpoA0m37CbvMk4mz5yqJsubU/YMlpFAlvkhuRTOOkQKCnxM7JXS73K0NZNYiMcgF
	 rcaob2tjxJJnB+LN5mZ0YOzSAbmASqJ5rSCqyUTYfi4IO8GFG4xQbKy9SlQA3O5cQpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b3Q5ACLg;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1A6606A31F
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 01:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED1A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b3Q5ACLg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798506538; x=1830042538;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=TXRQBAU8Rj458VyDEW4GQCAUyGJEprClM3pR60PoTtQ=;
  b=b3Q5ACLg+zTFYRQte8jljEcGwkNLX0r+qe+Qtp8d0itwbCA+chR3kE2g
   3vpIiFQHe1UcLFxIKoJ4slGNmtldYh1uJxNIjNEQ57nCGx9WNp1F5dSa7
   b1Os/+VYbe2CNqdDtBUYX8RWUO0hKs3IPicOlmX3LjwS3LjGucCJ7xhqf
   ApWbXQSPKITncPmOSc5sdpIG7cu3NljLaBny31rL0v4rQQ6sB7eLjWKm9
   9TMtA1GY+Wu0fEbCdNSg6Lum8HsGJFygO6eVGoJq1zWi9otl88y9NG74F
   WuG4KTXkWj30MaBqLzYmhL/MMUOLDoHZRefi+1s3AsMCSV6gvUms2nQHj
   Q==;
X-CSE-ConnectionGUID: aVnm9UuYSpSh3ML85As4Vw==
X-CSE-MsgGUID: EpeUlZ1hT+eTF9qOKv0gmw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7307694"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7307694"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 17:08:57 -0800
X-CSE-ConnectionGUID: jmqvk+AfTnuXV99es/M41Q==
X-CSE-MsgGUID: llRrmT4tShCSRdtObQ8Ttg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20649994"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 17:08:55 -0800
Message-ID: <4bed1fc3-c5d9-48de-bf62-b7fde78ac20f@linux.intel.com>
Date: Tue, 29 Dec 2026 09:08:52 +0800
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
Cc: baolu.lu@linux.intel.com, joro@8bytes.org, will@kernel.org,
 robin.murphy@arm.com, kevin.tian@intel.com, zhenzhong.duan@intel.com,
 yi.l.liu@intel.com, julia.lawall@inria.fr, lkp@intel.com
Subject: Re: [PATCH] iommu/vt-d: Annotate lock requirements for context and
 domain helpers
To: zengwenzheng <zengwenzheng@ncti-gba.cn>, iommu@lists.linux.dev,
 dwmw2@infradead.org
References: <20261228183148.1715174-1-zengwenzheng@ncti-gba.cn>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261228183148.1715174-1-zengwenzheng@ncti-gba.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/29/2026 2:31 AM, zengwenzheng wrote:
> Coccinelle reports that domain_set_dirty_tracking() asserts that
> domain->lock is held but lacks a corresponding __must_hold annotation.

None of the scripts under scripts/coccinelle/ checks for __must_hold, so
this can't be reproduced from the tree. Or not?

> The same check flags domain_support_force_snooping() for domain->lock
> and copied_context_tear_down() for iommu->lock.
> 
> All callers already hold the respective lock.  Annotate the three
> helpers so that context analysis can check the locking requirements

That's only true when the driver opts in with "CONTEXT_ANALYSIS := y",
right? drivers/iommu/intel doesn't opt in today, so these annotations
have no effect.

> at call sites.  Keep the existing runtime assertions.
> 
> OpenAI Codex assisted with analysis, the patch, the commit message
> and testing.
> 
> Fixes: 922e2598a40f ("iommu/vt-d: Rename device_set_dirty_tracking() and pass dmar_domain pointer")

The "Fixes:" tag is wrong. No bug is being fixed, as the commit message
says, "All callers already hold the respective lock".

> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/20261228103747.VToMWwIl-lkp@intel.com/
> Reported-by: Julia Lawall <julia.lawall@inria.fr>
> Link: https://lore.kernel.org/r/28691899-3848-3ff1-5ffa-37d4d49fac49@inria.fr/
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
> ---
>   drivers/iommu/intel/iommu.c | 3 +++
>   1 file changed, 3 insertions(+)
Thanks,
baolu
