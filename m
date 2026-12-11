Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987318;
	b=vnOMJuRKTajT2nDXRQ2YcjZ3vzR28PeCDINZt/U20LFU//x7gkuCJTxc/Hdj9MwTuMUU
	 b/h3fHFTKMmPo0jXui1lAvnjluAxlbH/LTVp8x00V1Wp48NniemzN6BKUS47DO710hQUi
	 jnSmy98q1OFZXZYwJsIzyefs/mv7PRqpXs9e98Kx+gS5BTEpYcL8AYvMZbUgekjbpOp8p
	 wmpsvHzMxJZEPNpgrc/E1Uo2sQ6JpEidH5YvAY5hgm5yGlxeLz1LNPFw8FEnrnZBzP/Ji
	 Vck97Ri9Kpx+DsFPPh7kMl+vn82R/WqcuLQzx68GLyvJCztUuC8vwwekhOquDJAzW/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987318;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V7nAOadO7vbBsMJcc+JUTSPWUSlpno1/mjsCdBgtG3U=;
	b=tVFWNidQqV4dM1jjCam6+mIlrjYDtbelyOaQbbRKSKFGNlqSMm86PgWkfiP1BSnnHWou
	 WUZ38iPVDz6uVbwzzS7Bal9HTb1GlbqXliJgKJwvXcpraO25LQDiV7L4AZkbcFxc9BCb7
	 Mi9IRYGsZAPcn5ojLnimvKATzJQeKgXjy4QDbH9Y/gv+y17pBWOB3EGkm9LZ3jbPji/LR
	 3ucKLmIc/7P65wbjD1IlHsGB5ryFjviR9EfAJ0SQ6u1zLwjqCwrMyV9HiCQmpp9e5DG32
	 SSMTeIB2pdEKHyrz1T6tUrvDegdmAu/EWnIDRWs6E4hsmIZT/WN6rCQJNksM53/ibTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aXjy0ifD;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46104606A31D
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 11:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46104606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aXjy0ifD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796987317; x=1828523317;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=V7nAOadO7vbBsMJcc+JUTSPWUSlpno1/mjsCdBgtG3U=;
  b=aXjy0ifDnV8FVzPJieiqlkAvwaeie3JAn4OwTc//f5H9AeaSQUagwNuv
   l/+nuz8j+/+I/JZytyXon3pC8qjZJHYP9E6tsL+tRODnHnZhelboipeeL
   I9lCUoD/ipmbCGlpzLNvsNa2u3Zz3/9wnzT0b1/hgmlf0UfAj0sxVNZzC
   fTkaDg+1Bp3KFokp6tunq0h768hZm0yh18RrqgozlK00GYJWBXrvATM4x
   G47tc8IyByCEKpW9Pn70xZ/GoJsdIjs0dRbda/XwqhcoCCCGlhD4L/69W
   OP1bOwcmR0haJSkR4SahFYnHzIKB3uV8FoNWnXQOz0WuC4qekIh6gcHNO
   w==;
X-CSE-ConnectionGUID: WD1gnAwfRzmqqmmsnQXkYQ==
X-CSE-MsgGUID: EGmyLz16RmypK5t22ir5AQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6021849"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6021849"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:08:35 -0800
X-CSE-ConnectionGUID: RSTcCJOZQaS3NjscvwUAQw==
X-CSE-MsgGUID: YMa1azKEQ5C+oAuHxETmJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15723828"
Received: from pankris-x299-ud4-pro.bj.intel.com ([10.238.152.122])
  by fmviesa004.fm.intel.com with ESMTP; 11 Dec 2026 03:08:28 -0800
From: Kris Pan <kris.pan@intel.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: kris.pan@intel.com,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Waiman Long <longman@redhat.com>,
	Michal Koutny <mkoutny@suse.com>,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	netdev@vger.kernel.org,
	Radu Rendec <radu@rendec.net>,
	Joerg Roedel <joro@8bytes.org>,
	Steve Wahl <steve.wahl@hpe.com>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Will Deacon <will@kernel.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev,
	linux-hyperv@vger.kernel.org,
	Florian Bezdeka <florian.bezdeka@siemens.com>,
	John Ogness <john.ogness@linutronix.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: Re: [RFC PATCH 4/8] x86/apic: Support runtime IRQ isolation
Date: Fri, 11 Dec 2026 19:05:40 +0800
Message-ID: <20261211110540.3338896-1-kris.pan@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87mrqei5u8.ffs@fw13>
References: <20261208064413.1613273-1-kris.pan@intel.com> <20261208064413.1613273-5-kris.pan@intel.com> <87mrqei5u8.ffs@fw13>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 9 Dec 2026 20:58:39 +0100, Thomas Gleixner wrote:
> That said this whole series wants to be put aside and this all needs to
> be redone from scratch.

[...]

> With that the selection mechanism for non-managed interrupts becomes:
>
>      av_mask = vector_available_mask & hk_mask
>
>      if not empty(av_mask)
>
>         result = requested_mask & av_mask
>         if not empty(result)
>            return result
>
>         // Let the vector domain sort it out
>         return av_mask
>
>     else
>
>         return requested_mask
>
> No loops, no node handling, no widening or whatever. It's a simple and
> straight forward cpumask check.
>
> No?

Yes.  Exposing the available-vector cpumask from the matrix allocator
and pairing it with an opt-in activate_with_affinity() callback gets rid
of the entire fallback/widening maze and the per-chip flags cleanly.

Thank you for taking the time to lay out the full sequence.  I will put
this RFC aside, send the standalone fixes from step 1 first, and work
through the rest of the refactoring and integration in the order you
outlined.

Thanks,
Kris
