Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205577;
	b=1XHOGiJEm/gwZDdXS+gbgUW+rT7WcrnwaqbdEF4xTADFzH7Zl9F0AhDy+s6lJuO1F7qg
	 pQouXdetZJqoGDUGDhKzzrFwQBwoU9O4M7LqWElDXoOy+L+4jC2TkZ+BHOOVGBxGccuYj
	 FhVV0CoNAUDI7tMGZudXwmVlzOpt5vARaTHrv10zwaCQOZzt/2hMPeHQ86LU/lt57dAvX
	 SPV0AbjsqSXCQsGh+wXvbcJM689r5skWaRz8T8lGkAiL2jJCZ4Vi3fcRKrcJti4ibDbuC
	 dnAiX0gd+EbP08QFLXrBm5ry7sSWmpx/hGULBy5h841PbcnQD9TMEEXEj7yeotLTBXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
	b=B73g/cE9pdHOqzu7NDfirR+VnW6jDl0bfcVcuBsQSVxJZmmV0qRNKtD0sS7ggdfIUl9g
	 MjsDcEHH/yDCMUqcGMf1PDgKtL1vnLgPyg3Gspnxevj9f3viQH/iJG0CiNWsdjyIf94w/
	 g0Oh5s49ylqXxwBPm6kNdx4THBHqo/2ws7pnfgfXlPeubPEiHb/HPMP11/kwhEsBEtV60
	 tlPo438eZ6idRuz7q5YuBlhqWWOkNZKp2O1bYspc+rK7gCq5j1C+LJrbWLxoun0tcYuIo
	 IyeAcVS9G48YbDFeVt+ewIET1HVMr7aPwiasmNDKwnPTs8MtORXFOZ1iZsztDMkDJyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K9oyP6cF;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F482606A325
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 09:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F482606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K9oyP6cF
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso15471455a12.1
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 01:59:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205575; x=1796810375; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=K9oyP6cFonlp0VFxhzaSDzLu9KKyo3Re7xbZIvRZqUdgPu3UjV+gnzGf6Zager0rOP
         gsLvkzBgMwd/6hzxBmvu4vEfi83x2BUJ1UC8MLZIdvZTG7rFOt6xfGkjhC358VBuQcZ6
         EGJEI1MAMfqqn4mYeNE4HSXotvt5IlICkTu/O94xNjlyGjlV46NOh7vrpbd52jItYJ1h
         4ydjFnaASzxtpVdG5u1D55RXVfPeyuDjsQ0xOOXAPFDq5jLoMbEdzFRd5TTeF1s7VCaF
         ClvJr9LiqXDHT92U/tbbR7/oj95FhxHcr6rLXnFHR6Eg2sxg5crBR6HKWvUXs7QrxJPr
         zi3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205575; x=1796810375;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0l4Pp8yl2BrZNohp5nzeRYdCA8IyCX7ZKHkF9uaS9I=;
        b=s19FPzsNurxMcfhtd48pmTwOYInoTnr1vrfpmMJAaykJqJObP3XpUojMFwcpxgJV/t
         I/3brJRxPXAS6PE2UGSURfKNyLDCmZFmDWPUqGeWERM0ORKfKOKKZdQ7YPvD3bDP8L7T
         1dxalAkpd9/Vom+GiZbsy7waMPTAetEVW21w5izr7/fzS1tjSlcL4iWZAgT1652XoSXF
         GwvHI7PG6CtCvguQYLVjuuaoIbh5VgHHAYS86SyZ03QnVx4u65LOkSu3GSORVOGzPiQP
         0KXDx6ddnLvT5QI/9loGDtg+sOZ8NVe0TEoHu14Hca15tued8XXsy9Z0xcV8yxHqwd+k
         ZAxQ==
X-Forwarded-Encrypted: i=1; AL+hErFTjaI2jQ0Dt8N35qJi3GLedu8Sfa3SR5KC+qBKaPPY2tEbKdBHoSBmLermN3LYkDRpubiXnw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+LiSHTOtybfyuZfJ93iZdAzaC6YQhrI74Jgzu69XQl5HrU7PXb
	pPBTZu9CnOVVxGT4rQWAICm1LLjGTfDmU9yluoX3jVxJ8b5louIinNt/lSGTEMz+JQ==
X-Gm-Gg: AZFdTZd736BxuKUoYNIV017WHdIyryHacqMENeqBYrA488jsINTUCXg69tS99m0bxtb
	4IEN7oUIKy0C0R81eLFBe0l11X8w5bPppMAoyy2GTra/H6QXQUJIffrrMSrsm3s3gvEhNI9mOs7
	WZM/zQR8YATK8260rydWBHdYY2IRVVjT4RyadgNF6Kaf7nMwVvuuuD1KD0jik9qNVlNz6gUEjGT
	dVxZg+AweXlE78pQMow+dOeefINkhWIQ82GC+NxbMuGpPaHYQeqC5kNHm7mN6Py/9bgvGV61Nz+
	uiNV6uzNGl4AOVxXS+CXJfHmMtIj1C47zSpXPS4ckpkOB5Lzz28YN/ayF8fiDFHiNHEIDC6CEsI
	0fal+FhdfUPz+2c4gcF+oB9hkDrofZtaNgwqwwvTbQ/OqimBQ4jaifefPS/Kg0RN3pFmjlLNUlB
	a03p2Wi+IR/CxD+VxDFE4+DcXD4CAOlKr0WH4QvJPlnz/yn//k4hugQdH/zRyWdhbeU5TuEKVUi
	UH5q4w0gAiGcVkYMJD9oeEhdMowK+Jbo4lku8sLMHcOC04u+HxnAgnenWFclvIsjvhTfaA9e3ot
	g4u+QwvsLs81W6n+Nk/AQRNtxUAiNCPudONglPX6uvXT2jHOSw675Vr/BVFx1qP0iANk04voBj6
	sf0Lk8IuBv3NM+RVTFazF
X-Received: by 2002:aa7:df08:0:b0:6bc:5f9e:cf15 with SMTP id 4fb4d7f45d1cf-6bc5f9ed382mr1125037a12.32.1796205574973;
        Wed, 02 Dec 2026 01:59:34 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm14341535a12.30.2026.12.02.01.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:33 -0800 (PST)
Date: Wed, 2 Dec 2026 09:59:30 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Sumit Garg <sumit.garg@kernel.org>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org,
	akpm@linux-foundation.org, m.szyprowski@samsung.com,
	jenswi@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, mark.rutland@arm.com, robin.murphy@arm.com,
	hch@lst.de, ryan.roberts@arm.com, sudeep.holla@kernel.org,
	ardb@kernel.org, thierry.reding@kernel.org, david@kernel.org,
	danielmentz@google.com, linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org, iommu@lists.linux.dev,
	op-tee@lists.trustedfirmware.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/8] arm64: Unmap FF-A lent memory from direct map
Message-ID: <aw_sAlZK4LKIF2BN@google.com>
References: <20261111110738.872947-1-vdonnefort@google.com>
 <179578166371.172025.10770561998032628043.b4-review@b4>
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
In-Reply-To: <179578166371.172025.10770561998032628043.b4-review@b4>

On Fri, Nov 27, 2026 at 05:44:23PM +0530, Sumit Garg wrote:
> > This series is a follow-up to the discussion that has started here [1].
> > 
> > When memory is lent to the Secure world via FF-A, CPU speculative
> > accesses from NS to the lent pages can still occur as long as it retains
> > a cacheable mapping to it.
> 
> One thing I forgot to ask during last review, in case of hypervisor
> support like pKVM how are going to handle unmap from stage-2? As I can
> see from code pKVM doesn't support FF-A lend calls to unmap pages from
> stage-2.
> 
> I think overall it is important to unmap memory from both stage-1 and
> stage-2 to avoid CPU speculative accesses from NS when memory is lent to
> the secure world. Is there plan to support stage-2 unmapping like in
> case of pKVM?

Unmapping from the stage-1 is enough to protect against speculative accesses.

Android's pKVM has an option to unmap from the stage-2 and getting rid of it was
the original intent for this series. The hypervisor really isn't the place to do
the unmapping. The platform should be able to work without the need for a
hypervisor.

-- 
Vincent

> 
> -Sumit
> 
> -- 
> Sumit Garg <sumit.garg@kernel.org>
