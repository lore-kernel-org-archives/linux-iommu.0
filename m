Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516505;
	b=Jvt5Phv4c5aKwJ7Anbvm8u9avi5Yq0eabqwwzzIDcNm6jVI0nI5lmeGJAXNGP7Qhnl4+
	 JE3vKk6wAbE/SZYc7kl6NyBWxnE4aiYtCYOLhtICe35orT6FWKIeyZ6cZyJL/mMy3JMEW
	 7FjYPafC47sPdT9Y/G0cU0+9hD23poRhMueo10/f/AMCOPj8zXHNiUhQ1MqfG/kCeLYQG
	 uCFOkXLfNIMjIMHnXu+VIAjlsh1jmGqEic1bcLiYC+FY9zuiDntRy+LCnbSq30J9SiEBQ
	 DOiemh+ATyi0EdWDVDeMMBepNURfu4BCn8e5IDDzCcLdy4rRe3BwERGSt8J8szGBwjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516505;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=V1ywPJoRigY3F3nESdP0kkzLnep8kY8OrB4oy6TR910=;
	b=Ko22Km1xW4/rbhY6i12kjxvZ3S+35qSECTzE2c0ogccXtQhBYwgBxZdUXQv0PkU8Y5eh
	 YK0JCU0stT5KZUYq8F/MEzkdTinF4WSp43oiCv24GvOcIE/CKgu3AGGMQE1/813jx6u4E
	 RizNmFDtGShS8iq5NSgGXApTCQXv+0Qg/lFnM2kX4Mi34iHf4vHjILnKgHIkciVZfJxtG
	 mepYDelm+6UccpaiaLA5w0KgKlBcEixmzAlowXSi90dHDpvWAhtnnFgq+fPZGqCduKq22
	 iOAhGUAvxy3HOjUdasHjTRQJxTF9J9F+Gt3uSJMCjHuq1qB58aEmIUb5upSRGBC7nzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H6P6gXDj;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75AB606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C75AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H6P6gXDj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797516505; x=1829052505;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Xu1Z37zZnaS+rgeKACXlinLm26yGgw2wLK5FjchF5yM=;
  b=H6P6gXDjYXMQKXm3JBBqi6hmXeutiI3GBfdmJy3a5wLDI8qTbzAXEWHW
   fqaNW88aw6/91f2wcpn+tdDReRRxWXS5pydzoKUo8gfCEjepWbhELXflv
   hia6zLLW9mrFItu6/jOSWIkp4rtS5BDQf5qDNIDwhi4GITs124O7+SIwi
   0WVEDh16hgthaFBCnNqvNmFguXgzsIC5UeqkJ0392DUXhGr/9aVOcHgE3
   HINRYOzEsbmrGihPAisl8CPim836LJ/j0Nf8jeVpUGzUfQT+J+2I1Afbc
   BoxEcLk/o4rrH1GSfj/R+unTpXQurZG68m3rATpFnT44YBYQ5yWpVlsTr
   g==;
X-CSE-ConnectionGUID: YfQ+y9k6QC+fygN4rzjhIg==
X-CSE-MsgGUID: aJcpQ/HSTzi75kg94zlFPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="790765"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="790765"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 06:08:24 -0800
X-CSE-ConnectionGUID: 7yTuk9GPQSCf/Mm1c+3L9A==
X-CSE-MsgGUID: hcAmg7U6Q0+zefRi8dWTXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18384096"
Received: from gklab-096-123.igk.intel.com ([10.91.96.123])
  by fmviesa010.fm.intel.com with ESMTP; 17 Dec 2026 06:08:17 -0800
From: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Ning Sun <ning.sun@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	x86@kernel.org,
	iommu@lists.linux.dev,
	tboot-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Mateusz Mowka <mateusz.mowka@intel.com>,
	Adam Pawlicki <adamx.pawlicki@intel.com>,
	Pawel Randzio <pawel.randzio@intel.com>,
	Ranjan Dutta <ranjan.dutta@intel.com>,
	Periyakaruppan Kumaran Kalaiyappan <periyakaruppan.kumaran.kalaiyappan@intel.com>,
	Tian Teck Chong <tian.teck.chong@intel.com>,
	Lili Li <lili.li@intel.com>,
	Chun Yee Kong <chun.yee.kong@intel.com>,
	Stanislaw Remizowicz <stanislaw.remizowicz@intel.com>,
	Prabu Renganathan <prabu.renganathan@intel.com>,
	Ramanan Ganesan <ramanan.ganesan@intel.com>,
	Paul Mei <paul.mei@intel.com>,
	Baoli Zhang <baoli.zhang@intel.com>,
	Mirza S S Ilias <mirza.s.s.ilias@intel.com>,
	Rabindra Paikaray <rabindra.paikaray@intel.com>
Subject: Re: [PATCH v8 2/2] iommu/vt-d: Disable TXT TPRs before enabling queued invalidation
Date: Thu, 17 Dec 2026 15:04:30 +0100
Message-ID: <20261217140430.700075-1-michal.camacho.romero@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <204fc4d1-2f45-4af9-8717-d6c7a5b657d6@linux.intel.com>
References: <20261029134149.3498677-1-michal.camacho.romero@intel.com> <c7c6a9e88e0ce6ef0e4bf868b87e1f388b04bc9e.1793357321.git.michal.camacho.romero@linux.intel.com> <5c1bbc21-d148-4d56-b540-28ff32d67035@linux.intel.com> <20261215102528.672366-1-michal.camacho.romero@linux.intel.com> <204fc4d1-2f45-4af9-8717-d6c7a5b657d6@linux.intel.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Baolu,

On 12/17/2026 2:37 PM, Baolu Lu wrote:
> Overall, this direction looks promising. However, since this would be
> the first time the Intel iommu driver enables abort dma mode, it needs
> careful review of the details - particularly around hardware capability
> checks, cache consistency across mode switches, compatibility with the
> existing boot flow, and even RMRR handling.
>
> Because of that, I'd suggest splitting the Intel iommu changes out of
> this mixed (x86 and iommu) series. That way, we can take the abort dma
> mode support first, and then build the TXT TPR handoff on top of it.

Thank you for the review. I agree, and I will split the work into three
parts:

1. The TBOOT patch ("x86/tboot: Add support for parsing DTPR table and
   disabling TPRs") goes upstream on its own, without the IOMMU part.

2. Abort-dma mode support for the Intel IOMMU driver becomes a new,
   separate patch with no TBOOT dependency. I will send it to the IOMMU
   list for its own review.

3. Once abort-dma mode support is merged, I will send the last patch,
   which uses the abort-dma mode functions to keep DMA protected after
   the TPRs are disabled.

Neither I nor anyone on my team knows the IOMMU driver well. Could you
and your team help us with the development and validation of part 2, in
particular in the areas you listed above?

Thanks,
Michal
