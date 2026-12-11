Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006110;
	b=HyvODY7kHCUdIZiTKqhyGo0oiKnpkMskhT5TwRxWwu0h/OapF3A0lZuwTyDVhsktLKAj
	 tw8hdyULQCErA7h1YMuaKtxNhsCmrgfablMvUG4YfflslvvhAGMLZzAf1KoT6BxekZjj6
	 Zl8nvk7FciYrMk48BSIhGW/FgAOWdGyP2kKw9lxIcA3oPMu8fVAOgiYtwU3NyD1GcFnyp
	 avXqDCEUT0DSVBTygRpfJBp1Ghr+uJvKn4PiHKWwC36Tb0K1Ru7LQSCcRjHArXecMoGVD
	 PL312fxAaloIjMmxPOqN40JVRHXsFMTXsYvCLn4h4IXwOYeXS9qr2ZcmJGanRiTewog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
	b=Ne35+mK7urOXbAMnCIepr4HihLL+7/2NX2w2gpnvVpBVHBIRTgsNO4fWxBlY34WI7BqY
	 fDvb+vlOG7cCZARxuH7sS9XaXFc9zcbPxAPd312oI7XO/LYPz2EV2HaTR/z6GpVY8CH+V
	 nZkwY4ZJhrKlmpIyh4AxtASBHdMeHvlF36jsGcm2SM0hi0GSBkPzbopi8tTHbHkhGhM+i
	 RmqLEUzd8OzMj8DoF4qH6QJlCkRzdK106szz7NhQv4+YpgOFXmdWvRPy2uJIotthloD4M
	 a3L4nN2UQGG8uApoHXqoYZgx0AcED8kZDkTfz5TnQ0lu3XmO6vkZRf0fiWFuHd8EKgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=avxYhYbw;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F46606A329
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F46606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=avxYhYbw
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso2995e9.1
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797006108; x=1797610908; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
        b=avxYhYbwm+Xtbo61DyHTIXUTLQkNbJi+CKHYxtkgGWLWd5aBntoLnDleQO9aaup5Lr
         ynwz8R/XLSOx0jamCVUU0fTpgXRl3PZ8SJvdF3//dVTwbMCDiDuUQztRd2TZ5fBDUWfi
         T+oPbfh+7SEbfgW+OY2mV88r+wbkYbWqlVU4rrpTJYCWNnrhg+4/+Br28z27b6Ov2KCt
         uiq70C/qsv1PaZGRU03aUFHscndUI/J4AAOpa6doN1Xnz+AmZ0Y8OIANSGSoFRiyt/OH
         lUXuiaI7QVY4Agn+zrr5xdTzRSxj6C1ebx8rsJVM1eayLnNPoACWL/U1YiEIr/IFg1tn
         VS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006108; x=1797610908;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
        b=zBXdL/1jDn3D8FQ95erdGivpiQmGEXgCdmcayZivmN0bRcQs4skTqHxDJeTrusMgml
         8m9dcRACAfoewK7SyrzenkTfImO6huybwHugkdpyIdG8vw5EzL2TRs+67XF9uhuLbhId
         gIqW0RBtKtfqtmTVwzi/xTSPTOt+7Rm6MmhCNXfTL30Mv78HlWtSrW53tRGKPKQCiyFp
         mrPR0hTrDjMX3x5vNdvcZTrwc1k+fdf8t5ftM+xy1uERtwNYWxs90rYCnutkRjeRb6Xu
         wNcU1BXEcTBUPGh1lgOfDQqhrL/+8xrhJyY20MgHnIqyPfQz7bTJoCa5DvXarVROBD+y
         dIjA==
X-Forwarded-Encrypted: i=1; AL+hErGZLK/bheIG531Y7rvMDTIl8IhUJI46eYISyspKfUHd4KLhoGBecUAQ6itzbqotziYibGblbA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+/T9oFpqwNoO9N41RPqtjVopXsKkE6k1JuEuScCRbj6BWFSkN0
	9HOi5ktmXfLVtGLCTCN19DbYOFMfxtLXALQj0PCBtj54X7C+/2MPbt1MDE2qTzyEYA==
X-Gm-Gg: AZFdTZcbQmvCU3Yr3fZDrBwIgvlbnEb4IuMnH+6yXdTIJdk0PkzfL0dADA/7x5n+NBZ
	1CBrZC1gt5SUajuJqRlisB4C5pfsAWzpAu0QnIMjxSA2nVrtnVEJJOlwozxkht4UqT5rzTay3Vw
	wf7xHegFCOnsOXV2Fw1eoq0U3fMxF/qMtDpI3dezuGLnn+gIfvrpjVoeMsWbd6X3PUNXweFjsz8
	M72I8dDF52KbkjWD+01Av8apOM95dC5MeF6PvinDhZLZKVzqRGU5jYoiAsPMHAoR8Q3D2BTTHup
	ZhGFVFnu+Axx3DcmIoPMJMYYU1ms1ZuXPj5zYWm/mYotPxmDn8dDSdVYPGxH1h68xZVaKd3PgPI
	fFWbjD4dRyDeqEly4uWu4/CiAdKhAcRJEMwvo4tFOMDhfyB8jfJvpplF1xFbQQjyxJ1LKTgUfgi
	0g96G7Oq8aU5ERI0zbjtAt6QchJ2NnSQjoHqLLIL70DSZROZC5U5viJcGoOCBzb0PX0W5LCmmWm
	5Sjzl1xC1uUusiOjY+XFBKhdNJD89ViEnq22kooVm8rqObz/mMyw1yhSXUbQzcguDqClxsT67eQ
	Yodhoomb0gEPSRyRj6SHGw9RYTRTo7eRAkjkF/6LlnTPQBs4lG2QFa/oSxC/+SxexWHhHgHs7+6
	7HM4YzJf5s8xQqCZ8
X-Received: by 2002:a05:600c:4012:b0:4bb:eafe:2c7b with SMTP id 5b1f17b1804b1-4bc2e1d32ccmr175725e9.33.1797006107750;
        Fri, 11 Dec 2026 08:21:47 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bd69c2sm31178475e9.1.2026.12.11.08.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:21:47 -0800 (PST)
Date: Fri, 11 Dec 2026 16:21:42 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Robin Murphy <robin.murphy@arm.com>, Fred Griffoul <griffoul@gmail.com>,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
	alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
	kevin.tian@intel.com, kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com,
	mripard@kernel.org, oliver.yang@linux.alibaba.com, robh@kernel.org,
	shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
	suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com, will@kernel.org,
	xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <axwjFu_nRV1CAh5K@google.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
 <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
 <20261208194411.GZ1074888@ziepe.ca>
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
In-Reply-To: <20261208194411.GZ1074888@ziepe.ca>

On Tue, Dec 08, 2026 at 03:44:11PM -0400, Jason Gunthorpe wrote:
> On Tue, Dec 08, 2026 at 06:54:07PM +0000, Robin Murphy wrote:
> 
> > There's a further idea I had in mind but didn't mention, but chatting with
> > Mostafa earlier apparently he's been thinking about too, is that for
> > iommu_dma_unmap() and probably various other "do the thing for every PA we
> > want to unmap" cases we'd rather not have an extra walk at all, if only we
> > could give this same "walk" callback to iommu_unmap() itself, to call for
> > each PTE as it's removed. Plus that starts to look quite attractive for all
> > those partial-unmap-failure handling cases to be able to inherently know
> > that they have definitely done the thing for whatever was unmapped, and not
> > done it for what wasn't...
> 
> So Fred was working on this:
> 
> https://patch.msgid.link/20261111185931.94882-1-griffoul@gmail.com    
> 
> Should we try and focus on that instead?

Yes, that is very similar to what I was thinking of as I replied to
thread.
I think that would be the more suitable direction here also, the main
benefit of iommu_iova_to_phys_length() is that it can distinguish
phys 0 from a failure, but not sure if worth it.


Thanks,
Mostafa

> 
> Guanghui, I forget your motivation, does Fred's approach help you too?
> 
> I think the API design here is a useful one to offer from the core
> 
> +extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
> +					     dma_addr_t iova,
> +					     dma_addr_t last_iova,
> +					     size_t *mapped_length);
> 
> But with Fred's version you wouldn't need this.
> 
> The upside here compared to Fred's series is that it is much easier to
> retrofit iommu_iova_to_phys_length() into older drivers and to provide a
> helper that uses existing drivers.
> 
> Jason
