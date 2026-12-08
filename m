Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759409;
	b=OC1woQgY93EtV4nMC10wJFK2fFR4CIw2LSmPL58hGIYhAZBgLIu3988flhoOlSyteZRM
	 Rw6ycKygHTy2b+g4odvA4ogB6tffSMZgaFuyjV14V6it7VlwHyueSQ4VId2sWMSVhuTqp
	 e2D4wVuvW7OAMGicLRGBo0o1DePdLxZaXdfL2RCFkYqmgbg7RkBk/ZbV/DaiaE7AbBWqy
	 pDV9eX/bbNp26nQR3hg0oSX4OROMQBHfCvhOdGBpENz9gkad8005xesOWnAFK6m8KRHbK
	 pkvP6imcZiCS/Og4Uku8NyOOs5AickKlZzrHjJXcNH2hd5hIcdFMhsYie8qpQs9RwaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=khfclrnM+TE5vPENkmg5Yy7jRzY0uQKF+bwYKCepu/s=;
	b=0R0MGIK/gGwZ99osLJKuNS777GWrL6xJm4IDSp9ZsxGWN+1m8na9VNse5VNluD2Arzpc
	 wYMKqzzv2vseddkX16D+8AbAcRr28N7HKSbLgtRGeFu4YsoHuYwalUVcJW5l7mX31+n42
	 23fFVKkupojLfAiT8Dph22sYw8wG9LdScp/ylCIqPJn9caSa/zJN8zdk+OVWtFCReMKsd
	 3CJ5OAwKWvnRDYq6ctEU5h09kMRo+ZnYEoGoONFyqzN6bZ1mPjzeXf/SboZc6HtUiq4j/
	 UAIOPIUgObqJfwBHrTgz0iFmRHlsASJyNesXCdYwzaQSeW0XvC9p8QDlnikPyzzfyEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=oW9uv3wi;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2289E606A31D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 19:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2289E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=oW9uv3wi
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-949680e6d83so22582985a.3
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 11:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796759408; x=1797364208; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khfclrnM+TE5vPENkmg5Yy7jRzY0uQKF+bwYKCepu/s=;
        b=oW9uv3wi+y9NRJgiwgh2pxjPjb0+VJrdtQEQg+DnVHwtoRt1cFGDGzG9nZt3zrSh/l
         CPk6T/Sx/wHsbiE13NLbUEIeomjvgw0sgZ1ICXNI1F3CrZ7ndl1OMX5jDrJ4MRbfkNN5
         K7tnEOfRVY4H5ZtVVtALoa0DWN5hPXjMctgj3VWV4L2I+enqeCm7j1XQuWD0Gi7wFC93
         sZIUvFC54lDM4LDgnRn+F9Yg8FZjcNSwonyqkcWJxPiynpZENtyVXlDNgJOvSn8ngcLi
         z7CBeQYNDV2w+wkQhUQZhfn6lKxorCWxp+mNIYc9kDsVsrxm/GSkXddUHWWmr+Kg4Skm
         kfgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759408; x=1797364208;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khfclrnM+TE5vPENkmg5Yy7jRzY0uQKF+bwYKCepu/s=;
        b=AD1WGScz+AjhNamZ/QjyzjhZbCYr3yRS0yreULp3X30QfBfPphnuJGQAz2dT3YRcOI
         HANR3w51+Z2Hq+2/TYuGLTVAUbAZYnY3CegpsCE3K+V0t9sARR7vUFHRwl9YSTZ024nB
         iCYfipkKMl1+Fx6d1+MLoAuh2DlMo8RwdMNE3dlTiHgwfeDrERcQIBk6ZTzvjRA3OA6Q
         2d/0r5s8P+X4pZ85g/GOdLKCdyNbNiGkAoBv7bTM6k1GaRimBdodVG5AsrrM/hQ+x9pR
         lrxcI49ulqM4KTB+XfuRGxLdBC9h5LT7/djBkNxfpma2PuawNbf8kJadsylD3/FgCtLo
         tXeQ==
X-Forwarded-Encrypted: i=1; AL+hErFa74CNc+rZkemyL4aWYYRpVbwag1nc7JHs5FDKhocBEE1o9ojyFcWEOJbT9A7xF6OlA8VAEA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8evZ21plqbbYaQ1ppceeUrdzpudEIPrE60b2clYG9de/X8rsKv
	qdcbQuCEffcb9r6WjaUE23VoTLfSW+b+2wTLBflC0203SBv8NaUpBuokZFln01zuis0=
X-Gm-Gg: AZFdTZfQcg/fq2M3Ip57DgMmQCwijw/xvpUVON4aesoeVMo51oRd6lQ9ThGG6BqeT3C
	O9Iwvh0jSWHT3CBXA9R6eGYLs7CDzqMuRfijSvK8glcGYWpAv7xO4ZBbyD4Y/a0fIY6DtLpJp9O
	P7tlQx1PhM8Dr++7drfkOCmf0ILrXgy7KTGW4nreBShbt0opcoDI+zb6spXLqORPgZNGdanRkta
	tPSwdSNzBs6mHtNnLtqnOKlSHNfGoz8iQQYJEY+xNOLfCr3E4xvYdCOfJRaBh8u9hcruCljOFWZ
	FJpg6AR3UNaBdZfqssyCrK9dwgaMml4blSIXfTxs19GaU862+xAK/cCw6rB+Zah4IosPX3ZZhSP
	aTrlSkrf40dWlDDUWkpeM9ZtIcOy67rtTba9bb0YaDKxXcNzB8QHzchlZbE1zCwQUCQZuFkCrjG
	63yHqeX4anI6YNTR2u66MSuSlSBTy1sRl9KxT7j2LTEmjA5tcnIeXtKWyONhrFPdKPYPM8q3rG2
	V1QJFv/516uf58DsBRO/jdmWhCrgeUo0eQIlZq0K5D/8lRotDddK85HtvZom0RPyJLswwwOkuAo
	HafZFSx7yl4ga2lwjDVcrGxwCV0TrAbfdAl50G+7g4IS81q8I/EFqh6Rl4pVHGIiaeeDr+lAN5N
	CJdwnLbK2
X-Received: by 2002:a05:620a:410f:b0:949:77c5:a57f with SMTP id af79cd13be357-94ac2f55bdcmr108144785a.47.1796759407999;
        Tue, 08 Dec 2026 11:50:07 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43fcfd3sm4184985a.10.2026.12.08.11.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:50:07 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xb1CQ-00000004g4A-3Et1;
	Tue, 08 Dec 2026 15:50:06 -0400
Date: Tue, 8 Dec 2026 15:50:06 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Mostafa Saleh <smostafa@google.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>, iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Prakash Gupta <prakash.gupta@oss.qualcomm.com>, praan@google.com
Subject: Re: [PATCH RFC] iommu/arm-smmu: allow per-impl capability override
 and prot masking
Message-ID: <20261208195006.GA1074888@ziepe.ca>
References: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
 <axhZfqgvg8D2Enkn@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axhZfqgvg8D2Enkn@google.com>

On Tue, Dec 08, 2026 at 07:24:46PM +0000, Mostafa Saleh wrote:

> I have been looking into non-coherent device assignment with
> VFIO-platform, and AFAIU, we need 2 things:
> 1) VFIO/IOMMUFD DMA ioctls to handle this case:
>    There was a proposal on the list to do this [1] which basically
>    does CMOs before/after DMA_MAP/UNMAP ioctls.

Yeah, the issue is the CMOs. You can't allow any unflushed memory to
leak back into the kernel, that could be a security problem.

You can't let the DMA read an unsynchronized memory, that could be a
different security problem.

It is not useful to map/unmap after every DMA either..

So you need the CMOs at least at map/unmap, maybe more, and you need
new API to manually do the CMOs.

And we don't have any obvious way for VFIO to do that since it can't
run through the DMA API..

> 2) KVM hypervisor support:
>    Series [1] had patches for x86, for arm64 it should be much easier
>    as the hypervisor already does the required CMOs when FWB is not
>    used as the guest CPU can map memory as NC anyway, so you'd need a
>    change to disable FWB in that guest, based on
>    kvm_arch_register_noncoherent_dma() for example, or fully disable
>    FWB from the host [2].

You have to run without FWB at a minimum..
 
> >  drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 ++++++++++++++++
> >  drivers/iommu/arm/arm-smmu/arm-smmu.c      | 18 +++++++++++++++++-
> >  drivers/iommu/arm/arm-smmu/arm-smmu.h      | 24 ++++++++++++++++++++++++
> >  3 files changed, 57 insertions(+), 1 deletion(-)

Show how VFIO will work and manage the CMOs, the driver side is
not the hard part.

Jason
