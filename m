Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868230;
	b=lKf+IA0DtgikclIEFkZuWjBTFZTd4gFo5rFRU1j9cSxv5S8gaFtGP8hJ3Coy1CLL6rQC
	 V0/MG0O/Jvwef8AkkPKiaephQ9HJsjx23n6P7hk3AXifBusTCGDE8wf6F6Zp7pWAvhhBB
	 f3fjJtFkpHQ+Anpq/oXxTFeSvTj7q8ee/YSebwOfJirVar1Ls85gs9TLf09QyJOiI2YAy
	 giw4CBq6jsdFg1QT2hQRn6mum4IkAjTrKwrG0PUmJdnD7FaFOCd6aAOlzzWoSYSCpCNzb
	 TOjs1j53G1IzyaH5DF31U4c8ArKJvnC1f+OG+mHNu75e0ukz40qDJVZrMOr6ATUrviw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Fl6edl/uxLL/9RgZjv60W+zI0nJwrZtEpyuz+vgVpu0=;
	b=aCDtbzz7gtmZuqJx0GQCpsYVBrkcxRrmp/myQF6jMkcvP2gDavmfcM0MGe7uyoaTQV1g
	 kjnOUsY7BQlSiEA5f4affnE1YxVTA0aQR6baAYOUoGTljOwgFAq5qAqFUSN4W6qs0EJib
	 Ytf8qChFZVf/mtsnSlbP0WZPRx3BdNYEAa5ieyxOfcs3Jkq9zVm24cettI5K+CxLswVzA
	 UR/TIm2uSw3zaxcJ4Y/Cur1+0JbjA7ER8u/cMg6keVyVc1L+lx9fB7Gw99xjqTzF+fQE4
	 mnfVzLw6lSTmy6sxYe7G3jRtH+KWBiqNXHDl/0eOuRl1WiHwF97kUnLMv0H1zwow+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=dpzwf4ma;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D662D606A333
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 15:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D662D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=dpzwf4ma
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56073bddeb9so2811921cf.0
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 07:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797868229; x=1798473029; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fl6edl/uxLL/9RgZjv60W+zI0nJwrZtEpyuz+vgVpu0=;
        b=dpzwf4maKHxXI9q8zPU80N8keBtFwY2gLM7A+q2tT+mR+/2jzP30cbC+IoGRo0x6B1
         nCAGhGw/98xCVq63dvWFLkDypX7oOy7R/4jlFpr79hGhSoAjw9x9S4Q7LSAZxfZeRfFZ
         WKMEJHJUpvq6dZkXRpc8ecnEB4c+hPVQk5mMncJcdXo6UpO73yuViK+NXLF+Mw5h+/pr
         5RP0jSwLT1RT6YxtoevTuTeusq2Xf3OmZr1bcVcUsWzGwAWllYIAYNRhABZepPnVNBAS
         WvQKrief+SV8MvWHbpIIBs+JZxLkHBoQXrFm8REWEZuX/s9bkAnAS2PHr8c8jVnNFs9Y
         eRcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868229; x=1798473029;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fl6edl/uxLL/9RgZjv60W+zI0nJwrZtEpyuz+vgVpu0=;
        b=yoyHLf7v5PzjOmVte5trxojySe+RkKPMnpUsY3GWox3TKS0yKU49spoiP7fhQJgFdh
         9m7lodzyHXnGpIZWG0e+j6BXAKokha0oFTsnGrLDKs9vKgJVwL6hBgl67OnRJoYDk95g
         QTJccjNcpAH06VnNVkAcB+uZUXObFXjmoyz9FzjFOokCcnohXbnQto13J5RMgyJbnCOB
         BJzlXD4Qc73yOy2HhEFLnKqfhW10B3BV9d8Pj9PTlyoy8HRvRkzmHPYOA8vzTK+zlM6J
         LCzdeE4U4Oxh52OZ4Q+qJT8DiUR7GCifkXZX2uPmviDK0GK8sXLyszK9PdMwTLcVcI4S
         hF7g==
X-Forwarded-Encrypted: i=1; AL+hErGJlbLvCEX0HaapVyp9ao8qF1ny0TPz5oZqulS6Tb32oXXQlauR+Bx+J3qcn1OoA5XX7PG1sQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFrGG6VGbspv+eWZ1q19siohFJSJdNwhSyjUCPbPTLBHsYbWsh5
	WW7H/62HS1sLOA2jd/Hhn0AZZwqSfdGtkq8DcLFcTIkfARpy/O05WZwVYmt8TFvfJmo=
X-Gm-Gg: AZFdTZe51+S/1kXXUuT8KRZ3lmvlknrUBjXqU8P8uBMR+34QtkqOg2CCEHJe0vy4gzi
	4RVYU709VOpWJX5NaGCLk1nG/z9iUMDMFt+PVkhkMjquo6UKfab3yHdV40q6tu0aXmtZ0Zqo0E2
	GiciuDZd/yyvKQDaKlA1KZpejFI/wde8S5113LTLW5hztY/cVUgng7RSGx4jViNl/Fm8x4wc9LM
	ACBJvkJC/ssaNTyGGejoHa3atRr7Ka4QzEOJ10YiS+fGO80hMP/Bn9cduDbXD4EQilPUmPEbe6p
	ukU/PjtDFztheYZjA2/gz+YgOw3mmIboQqTRMZYGdAzyXcMLj4Hz5NbXaKtAOjhNiLZ/dMtAjtA
	9CpssaunjGNFqTKEXwf0P9Wb3aj7JDxHh3GUdgCoX3z/1yMmG6VcqnDtkpk8dxNEEtPx+ZbbL7r
	3ULx5DrT1AXYjG5ZTjdbNcc82tuEGDNmj1gMl3K4ZmT/vtro5T5l41uil+7YUHXUHBF4PUizFe4
	UFIKXADEK5vGnLI91G49MwOwEJzQKjLzcykOzR5466FBrLTP356JtvV2H6V8mJ5vINy30QNr0EY
	45pEmit9AlWa7GSvqHm/U3bS4mVMlCa8S61HgcWpw+GblDfuAQIvQS0Plo+JFuy9paHHgmcCDo/
	3Sc/HxocEa3UspWtohFmIpPIChbOEBGM=
X-Received: by 2002:ac8:5dce:0:b0:560:25c4:4b33 with SMTP id d75a77b69052e-5608c93c112mr7561631cf.8.1797868228765;
        Mon, 21 Dec 2026 07:50:28 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92495da04ecsm14887426d6.26.2026.12.21.07.50.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:50:28 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xffed-00000000hN1-2nAe;
	Mon, 21 Dec 2026 11:50:27 -0400
Date: Mon, 21 Dec 2026 11:50:27 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Mostafa Saleh <smostafa@google.com>
Cc: Pranjal Shrivastava <praan@google.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Daniel Mentz <danielmentz@google.com>,
	Samiullah Khawaja <skhawaja@google.com>,
	Logan Odell <loganodell@google.com>, iommu@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/5] iommupt: Introduce IO page table shrinker
Message-ID: <20261221155027.GC134039@ziepe.ca>
References: <20261001230219.818128-1-praan@google.com>
 <20261002150844.GC3481470@ziepe.ca>
 <asMuigioXmHZmjO2@google.com>
 <avG97sxE2NFZFtvE@google.com>
 <20261109145250.GO663069@ziepe.ca>
 <aw2Xw-YHULUaP3Iy@google.com>
 <20261209144939.GD1074888@ziepe.ca>
 <ayLrAJhj2ox9qvj3@google.com>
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
In-Reply-To: <ayLrAJhj2ox9qvj3@google.com>

On Wed, Dec 16, 2026 at 07:48:16PM +0000, Mostafa Saleh wrote:
> On Wed, Dec 09, 2026 at 10:49:39AM -0400, Jason Gunthorpe wrote:
> > On Mon, Nov 30, 2026 at 03:35:31PM +0000, Pranjal Shrivastava wrote:
> > > On Mon, Nov 09, 2026 at 10:52:50AM -0400, Jason Gunthorpe wrote:
> > > > On Mon, Nov 09, 2026 at 12:34:54PM +0000, Mostafa Saleh wrote:
> > > > 
> > > > > I believe there is a value in supporting other users beyond IOMMUFD/VFIO
> > > > > (eg. DMA domains) or even outside of iommupt, I haven't investigated this,
> > > > > but it's worth looking into either integrating the "iommupt clean(gap)"
> > > > > idea in the IOVA allocator or more generally rely on refcounting +
> > > > > shrinker (or other method).
> > > > 
> > > > The main point is to avoid the refcounting because that is going to be a
> > > > perf negative for everyone..
> > > > 
> > > 
> > > IIUC, we are also wanting to avoid refcounting for observability, right?
> > 
> > Yes, I think we can lock and count just fine for that purpose. A new
> > iommufd ioctl to query what is under an IOVA range would be
> > appropriate.
> > 
> > We don't need to maintain live counters, IMHO.
> > 
> 
> I have been thinking about the way forward for the reclaim part for the
> DMA(or IOMMU) API case as it is important for mobile, and locking +
> IOCTLs wouldn't be re-used easily in that case.
> 
> So the path forward can be either:
> 1) Add a generic iommu_clean() helper, that can be called from the
>    IOVA allocator (while trying to avoid the fast path free_iova_fast()) or
>    unmanaged domains can do it themselves handling the locking.

This is what I was thinking, dma-iommu.c can lock its tree and clean
it the same way as iommufd can, it just keeps the locking of the
table in the caller which follows the general design of the
iommu_domain ops.

If the clean op is callable in an atomic context it should be pretty
easy to implement, though you need an algorithm to locate the gaps.

> And do we want to tie those together in one series or split them to
> not block the IOMMUFD work, (maybe we need to make one depend on the
> other)?

I would not try to do dma-iommu.c at the same time. Introduce things
in a way you can do it later

Jason
