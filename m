Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489476;
	b=yimvB6rBHi5Oes+RlhAMpG8Iaq1S6K4x5Q/GzLMkeXdhYA1zrpOJM/b4q03LRbVSSh/a
	 Ce4YrrKGSP193rk1D7BT5AmN5GZElgw3PuUhm8YueLqIPVLIDEQSpwHX+WAi0K3WAy6vY
	 kp5EViMqX/bPFN+kUZ1ZRNooIaHOHPEdP3j8/sg/ojyCFHW4iFrJxZ4ZposycjHdvVZ1i
	 evvY/Aa5t/0/C35uuONkvPicwJucA1tLv+bJaqr89SCghJQn+JSMLSIuiJRk7DfJjlg49
	 zTvNJtWmA5rwKpSzZuVKs/femkLvnxugiHgkxQvrMYyBm5e8tFS4U4GgzxhwsCQ6cbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=enUYWNRNhz6kNcMWqAD0vN8UdcKoMYoMdq1uq72rX3Y=;
	b=wrHgvBsX996KnsUoBm4Cb2DFZzrtgG+R5b9jMYNI6DNfqwpj21FuJT8rkpW5LBZzoHVs
	 E5J8BX3WbpGGQyniDGK5NXVyeiR4WdM12Fj70+1jKB9YvmFpcSWAxGDowFJNBO7YN7DxN
	 A2ftsovcfZ4jfzpazj20GLY3CIDi6r9Bcm+Jai3uPXuCeGEdzmeHcO7sKsrTGv9hHFFJO
	 ojU6np1KEBFVAUGmHnTwjShj6nEKCW/aEBfd85hA9p7aC90RWvajnfsz6sh48DupTqR4Z
	 Hbf6z4p2eMpVhWU4QCjCDKjkLUOrYvoDKl59HBWWnvcmXR1d9jvGhVJ2mH6nrLhuiTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MXLdqPjs;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A29606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 06:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MXLdqPjs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797489475; x=1829025475;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=enUYWNRNhz6kNcMWqAD0vN8UdcKoMYoMdq1uq72rX3Y=;
  b=MXLdqPjs9oNcyHOKuPgFNqJZ6MQVPAuP8PBfKPvt7Fc3+MmkVrzRvIjS
   u2WJE9/xmzFOk6kt9c6pRGA7Dnm/wSv9MxaEqQ1qr3m4xOhFvgznz63W8
   wscmRJUKxF2KcHvjdfVRLjp7QQPZRX+gmqNt0WzmgU3rS9yuuaRU36w70
   FxLXVWj55oTROQeN5L/KRoZLacdxvQ0e1r0aWnvzLnQXVW5w9H6lvVqTV
   /TBmpJNPWI3L3KI3dVLivuwz3aqd3VQ9Murg9qQLdWV3MKXxm+iI+Q2ko
   T8KCh//Ld9odu2kiI9DoV3iErJCn59pQUTE64TtYDIea9DRayzSRyK3BI
   A==;
X-CSE-ConnectionGUID: NEKCObxWTh+FZOGchKlz2g==
X-CSE-MsgGUID: L0PiN2hKRi2/9nCEg7AyNQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6478815"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6478815"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:37:54 -0800
X-CSE-ConnectionGUID: lw3pEpd4SUq3bbFdmTOwrA==
X-CSE-MsgGUID: XfV7PEn2Rv+5eOUuRYssIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17481114"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:37:45 -0800
Message-ID: <204fc4d1-2f45-4af9-8717-d6c7a5b657d6@linux.intel.com>
Date: Thu, 17 Dec 2026 14:37:43 +0800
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
Cc: baolu.lu@linux.intel.com, Ning Sun <ning.sun@intel.com>,
 Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>,
 x86@kernel.org, iommu@lists.linux.dev, tboot-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, Mateusz Mowka <mateusz.mowka@intel.com>,
 Adam Pawlicki <adamx.pawlicki@intel.com>,
 Pawel Randzio <pawel.randzio@intel.com>,
 Ranjan Dutta <ranjan.dutta@intel.com>,
 Periyakaruppan Kumaran Kalaiyappan
 <periyakaruppan.kumaran.kalaiyappan@intel.com>,
 Tian Teck Chong <tian.teck.chong@intel.com>, Lili Li <lili.li@intel.com>,
 Chun Yee Kong <chun.yee.kong@intel.com>,
 Stanislaw Remizowicz <stanislaw.remizowicz@intel.com>,
 Prabu Renganathan <prabu.renganathan@intel.com>,
 Ramanan Ganesan <ramanan.ganesan@intel.com>, Paul Mei <paul.mei@intel.com>,
 Baoli Zhang <baoli.zhang@intel.com>,
 Mirza S S Ilias <mirza.s.s.ilias@intel.com>,
 Rabindra Paikaray <rabindra.paikaray@intel.com>
Subject: Re: [PATCH v8 2/2] iommu/vt-d: Disable TXT TPRs before enabling
 queued invalidation
To: Michal Camacho Romero <michal.camacho.romero@linux.intel.com>
References: <20261029134149.3498677-1-michal.camacho.romero@intel.com>
 <c7c6a9e88e0ce6ef0e4bf868b87e1f388b04bc9e.1793357321.git.michal.camacho.romero@linux.intel.com>
 <5c1bbc21-d148-4d56-b540-28ff32d67035@linux.intel.com>
 <20261215102528.672366-1-michal.camacho.romero@linux.intel.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261215102528.672366-1-michal.camacho.romero@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/15/2026 6:25 PM, Michal Camacho Romero wrote:
> Hi Baolu,

Hi Michal,

> 
> Thank you for reviewing "iommu/vt-d: Disable TXT TPRs before enabling
> queued invalidation" [1].
> 
> I'm aware that memory wouldn't be protected from DMA attacks between the
> TPR teardown in parse_dmar_table() and the point where intel_iommu_init()
> enables DMA translation. Unfortunately, this gap can't be closed the way it is
> for the PMRs. The PMRs never block the IOMMU itself: per the VT-d spec, it can
> always reach its own remapping structures, even inside a protected region.
> The TPRs have no such exception and block the IOMMU just like any other device.
> If the TPRs are still active, the first QI submission in
> intel_setup_irq_remapping() -> dmar_enable_qi() fails with an Invalidation
> Queue Error and the boot hangs. We reproduced this on platforms that support
> only Intel TPRs.
> 
> We looked for another way to keep memory protected from that point, until DMA
> translation is enabled. Our team isn't familiar with the IOMMU driver internal
> code, so we used an AI coding assistant to analyze the driver and propose a
> potential solution. It suggested using abort DMA mode. The current VT-d spec
> (Intel® Virtualization Technology for Directed I/O Architecture Specification
> Revision 5.20, section 3.4.4) recommends this mode for protecting memory during
> DMA remapping initialization and the spec names it as the replacement for the
> PMRs. The v10 2/2 patch below implements the following features:
> 
> - dmar_take_over_tpr_protection() function, which puts every DMAR unit into
>    abort DMA mode with DMA remapping enabled and only then disables the TPRs
>    through tboot_disable_tprs(). It is called from parse_dmar_table(), after a
>    successful parse. In this mode the hardware aborts all DMA requests without
>    reading any structure in memory, so no translation tables are needed yet.
> 
> - iommu_enable_abort_dma() switches each IOMMU engine into abort DMA mode,
>    following the flow recommended in VT-d spec section 3.4.4. It sets the Root
>    Table Address Register to abort DMA mode (TTM = 11b), applies it with the Set
>    Root Table Pointer command and then enables translation. From that moment the
>    engine aborts every inbound DMA request.
> 
> - intel_iommu_init() now installs the real root table, after DMA translation is
>    enabled, which takes the units out of abort DMA mode. If DMA remapping ends
>    up not being used, it disables translation again, so DMA isn't blocked
>    forever.
> 
> The handoff requires every IOMMU to support:
>    - abort DMA mode (ECAP.ADMS);
>    - enhanced SRTP (CAP.ESRTPS), so the driver can later leave
>      abort DMA mode without turning translation off
>    - scalable mode (ECAP.SMTS), since only then does the driver use the 256-bit
>      invalidation descriptors that abort DMA mode requires.
> 
> The handoff is also not possible when the DMAR table reports RMRRs. Devices
> that use them may still need DMA to their reserved memory during boot and
> abort DMA mode would block it.
> 
> If the handoff can't be done, dmar_table_init() fails before QI is enabled.
> A forced TBOOT launch then stops with a panic in intel_iommu_init(), rather
> than hanging on the first QI submission. With intel_iommu=tboot_noforce, the
> user has opted for weaker DMA protection, so the TPRs are disabled without the
> handoff.
> 
> Could you please take a look and let me know whether this direction is
> acceptable for the IOMMU driver? If you'd rather implement the handoff
> differently on the IOMMU side, I'm glad to keep patch 1/2
> (x86/tboot: Add support for parsing DTPR table and disabling TPRs) as the
> TBOOT part, so that the IOMMU driver only needs to call its hooks at
> the right point.
> 
> 
> [1]https://lore.kernel.org/all/5c1bbc21-d148-4d56- 
> b540-28ff32d67035@linux.intel.com/
Overall, this direction looks promising. However, since this would be
the first time the Intel iommu driver enables abort dma mode, it needs
careful review of the details - particularly around hardware capability
checks, cache consistency across mode switches, compatibility with the
existing boot flow, and even RMRR handling.

Because of that, I'd suggest splitting the Intel iommu changes out of
this mixed (x86 and iommu) series. That way, we can take the abort dma
mode support first, and then build the TXT TPR handoff on top of it.

> Thanks,
> Michal

Thanks,
baolu
