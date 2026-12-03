Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316199;
	b=Xa0AB/dwgkMa82/V4vZRk2bO8zgVTOqm23DaCkURJeKpxVjyHsmkFdy0S1v7V92aVg12
	 KpW6oVr94nnne1tyfcdYpQAX6jEBome0LRDTLdJzhDsz1dL5OkOF6mLsO3bhfbvuxLdE2
	 PhYTkCoDRWfxFxKISXZ1hfqQwGTS0e+Ts6CteN7v9rfA2fJAFaGNZBHrux8XBVMIm+T2B
	 n8uZwiVlBiRJt9lHTLVI0pRd4yKk7rcJpKomlSk5qyK6G7NvDRnhAhJHAQS4lQTM7pZIM
	 Epz7rFrBEeTRXMgiUTo2tAJZi59VUCBNzK4XRf8QgKSigh/TRhLc3eawCoF0EWMQN5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316199;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=DqIYLrQ5jlEl1m/1YZiIvYDzCECkf2ftkSQ2n8VvkjA=;
	b=kWrdyCYkCrSF5UBh8qdquaRpnk9JpSPnVD5LwcgOCFLIbtTj+nPbUDaqnHY68LI+UUJT
	 DiokgSq3x0JL2gCyP2W6EzdElIqeEfqFhRdxsCL/pgMGlQ84pVKHWuXS0i8lFG2xp1F7F
	 FdvEDXh5InIotzke2dvUTf7UJJPqMPpS7US3PnEFJuAHJQ4WeKRf6MSW4bbNSIQDfDYH7
	 V4xsoZ2Vr92JHm8YDcbQYwlSs3KiNeZeJ4s3A0tt9CB5x2LnEFeIK0ZL11iU2InXWO7v6
	 rouFpIdmGQpWWLLh47cQlrl62ICXcCb6Ku0NIktxn9yS1FXBDmIN97PpQ3K8rb3T4/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C34TNRTo;
	arc=none smtp.remote-ip=95.215.58.71
Received: from mta1.migadu.com (out-71.mta1.migadu.com [95.215.58.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0D3606A322
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 16:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0D3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=C34TNRTo
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=FOPG9eGak3VncTM21EXn62EnDFzacGK8ZEppQGt/oCo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796316196; v=1; x=1796920996;
 b=C34TNRTootdt7rsl4wniEISPJ/3/OfWxlhpPqvUdylUQkcLrbp6gjEsXac/k71KBp+VHgJTk
 qGV7+ty8znLojIdkH9xr9ak5mGM+JFlndTxc4aRwbPdKKoUDEiq8LTMXot2zejRX52q9hHU7ZuM
 KbgUccEzKYARi/T5gs9nKFog=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 40732ca38cf372e4;
	Thu, 03 Dec 2026 16:43:16 +0000
X-Mizu-Trace-ID: 40732ca38cf372e4
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 17:42:28 +0100
From: Andrew Jones <andrew.jones@linux.dev>
To: Robin Murphy <robin.murphy@arm.com>
Cc: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>, 
	linux-riscv@lists.infradead.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, jgg@ziepe.ca, jgg@nvidia.com, will@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, anup@brainfault.org, tglx@kernel.org, kevin.tian@intel.com, 
	fangyu.yu@linux.alibaba.com, nutty.liu@hotmail.com
Subject: Re: [PATCH v7 0/5] iommu/riscv: Enable MSI remapping and IOMMU_DMA
Message-ID: <axGbeEXVZvpck_La@orel>
References: <20261022154603.1374754-1-andrew.jones@linux.dev>
 <awQC8jVJC1mQYUTQ@8bytes.org>
 <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <8e957984-0a63-4a3f-991e-836c911ff166@arm.com>

On Thu, Dec 03, 2026 at 04:27:42PM +0000, Robin Murphy wrote:
> On 2026-11-23 9:11 am, Jörg Rödel wrote:
> > Robin, can you please have a look at the iommu/dma changes?
> 
> I'm still convinced the internals could be even simpler - or rather, at
> least more aligned into the current mechanism so that VFIO MSI cookies can
> work too - but that's sent me down a rabbit hole of refactoring the existing
> code more than I planned time for... So if the rest is ready, I'm OK with
> landing this version for 7.5, and sending a follow-up proposal later.
>

I'll quickly address Jason's comments with a v8.

Thanks,
drew
