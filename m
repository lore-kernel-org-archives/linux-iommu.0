Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224712;
	b=Aithx7jNTvv6GyHCaI4diTDKRSDwwzKmDAwDyLaqf+ccXC3YXZiFrgps81BgGP8s7UAl
	 rZOMr33qE2QSxQ/fDWTgiBHMRrE7j0AjWvScM2P1aHmEv+eLpdue0UmwEcFDSV1OxdMZW
	 i6/wBfPrKhKPTUHaB5rhURJ5su/qbw7QmTOW5ips9VJupQ2+WBo7aCGztFi0OCafRlgJc
	 2snoZbBRN71wg1kbpaZRppl+CjCM1dkxYOp1WlsUlT4DOWFGY2whU98rxM1BSoAohROT1
	 aXXHvotJK1AsxNzQ/+8Q//tSxa4ggbTskzAqRnHr9EJ0xSo2kLEyVKJoJDC1Yn16Gxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Lf8mMnWEm5R1banBpAv5i4++2SMCiIZ02QPZQfoivYg=;
	b=xOStWubtZ8Vdkcd5ja1OSaGkLGYBlIBxVnmgcad5I8JkkpOQYcbtuvhxL4WJYXol7km6
	 nY0laKRrukWcWbjOyVBocxtl2433annER6l15vBnQQZWP4bY+xobYDTcHD0ipnr5h1xj6
	 wMANbzObekLlXsRZP0ajcvq04LZnHJsB3Fv4jJeZr1BM3W+geFvon584XyBqRM9EGGY8M
	 w7daktqQ9+UWWwKItAa75yCF/4Lgcd/7l1LB3Al6l8USIjYPkJyXqzEJuC99+cQHkpe1H
	 Dy0jlN8rYjg1PY+ULlVc1wxdGGeMIxjrHoBL/tgk3HkCXIIFS3uWQeqVutO1iy5n26w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ver4zP7F;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4D8606A322
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 15:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F4D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ver4zP7F
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a594d313a3so8488920b3a.1
        for <iommu@lists.linux.dev>; Wed, 02 Dec 2026 07:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796224710; x=1796829510; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lf8mMnWEm5R1banBpAv5i4++2SMCiIZ02QPZQfoivYg=;
        b=Ver4zP7FFUFyOHVzUd3AzDPULt9GiJsO6cXtr7m7Hw/tWFPKN2KDatbNHz9YogJTwd
         5xcBz5OTj5I2C7rVPZm6QR6qV70chhSEG5PGz2nbfEsz1UNCCzg66aRLSJFRP6f1c6gI
         CA2+JVil9XXX2tmcJsP1+HN4IoZnwENcyEDkpuMlMo3ihlQpwdfF2wca0TyPmU4aGOCm
         LEsrFlHYfXblitk5Q+T/dmG8ovi3IuDAlg887wjJaE+ucUdt2Gh50i6dFQZAXNKqjgJ7
         m5BSZq3w9kGnA9b4/JaGtfBOhj/6chI9Q+Ss2LTff2z7V7ZMbBdIE1iLWisTFC5hDKsP
         8Mgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224710; x=1796829510;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lf8mMnWEm5R1banBpAv5i4++2SMCiIZ02QPZQfoivYg=;
        b=SrZPSuI+nWHuh1NJoxiI/ErDmhtUV7NICre1qlefT7YDIsJ+rloSfLU8cMboRtgkZ5
         Zweju6uz/2j34R0SqULKvJLjChCIRWQA4tyOoYazczB5s1qa/+elghiGGUNDp7XPhOco
         ttCQC9RC94+ALNcQ1HgHmIbBE9LYQI/INJmEpeTqGowLJyBnojKYxf6gXBJ9ZkDw5A4I
         djbomT1pc7LDYslVc53iW0b8ULTs94twoq1RpF3lJHvZib20XApeLyuurW0hMGon5lzU
         xGz3uNV54z+UVtZ5LMeHNaqkM/tKMhu/EbjH7n+jGlKNOhhgejeWPaYvb9p/cmYtSzm5
         E9RQ==
X-Forwarded-Encrypted: i=1; AL+hErFg/hhvLxX12RtOcB/AQ6wWNtUmDnXMNaeK4t2VMewntScV6aWp1shbnMEmbh2tQ9aqKo9JrA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+ILJBsguT0unmcEwVecFilpgFPnncXNh91n0JAcCzjjdEnd38Y
	p57KDTCuWSK791ttJx8ju2Kh2Y3ZhS4UmAoCHN/K0mxsZfh3Wn7hZsY48qE4p6/2yPoleO21sAv
	L/I8I
X-Gm-Gg: AZFdTZfSxMJLjisi9uFbbe/RCz7VjcL2Cokm6rM5izDj0ry4uQd0UrPZX5/YvXCOzak
	pP8zG2Tumj8EH9mert5aQ/PkVcmHNlOesBLBdAoNmv4PI08lJjB9lL7R4SdXeZPlSouJmrOGl6x
	0tdLGwc2fY1qMix8J0vOTMmjBMaGBcujuV1NA36GFbm5G0ZMNLFBn79zmwqVaqboF4X0ZW5TGxC
	STYWOTqTXdfIegQKyyL9m99HzdIjlhcCq+xYEgjIAWVhi77++m0OISMR+vArGbvNKsdxHuAk24X
	+NjYt341VaXp3qyKxuZjzJuwQOSZTQGgk66cHQXYJdRwM2bP3xmPAUXzPJuWHVA0TXm/BHIFsng
	WeXRzKpSIsCRhTfo0YwBPoNEIEWqnJ4KxCQQHNUwipyP6P66nGBBJPOxN9TymrwFG8keRKWekpH
	rXFM1Cn5J88MNt2XaZjWlXrcGS02YS33oDi+clPo1gBNpUWBbQt2F5B2Iy+4s7wp/9cu/Vv+q1q
	NqmCclBrtJpQaNasZmQfoX0ZwDD8VbvzCZt/wXm91W/D5TdZyIRw1dF6F1eLpL04wfY5I/4cxL+
	8eBMW3eKpZGGcycLV7+/bR6LfWcicqh6vcqswU/wgg==
X-Received: by 2002:a05:6a00:1c95:b0:89e:a661:ef5e with SMTP id d2e1a72fcca58-8c87d805b41mr40156906b3a.55.1796224710526;
        Wed, 02 Dec 2026 07:18:30 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:73::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c263sm22146751b3a.11.2026.12.02.07.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:18:29 -0800 (PST)
Date: Wed, 2 Dec 2026 07:18:28 -0800
From: Joe Damato <joe@dama.to>
To: Robin Murphy <robin.murphy@arm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] iommu/dma: Add helper for coherent devs without
 swiotlb
Message-ID: <axA2xIjFB42bhYbD@devvm20253.cco0.facebook.com>
References: <20261106175745.3362057-1-joe@dama.to>
 <20261106175745.3362057-2-joe@dama.to>
 <2ca7331a-68b0-4751-a014-f430782e34ca@arm.com>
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
In-Reply-To: <2ca7331a-68b0-4751-a014-f430782e34ca@arm.com>

On Tue, Dec 01, 2026 at 08:30:38PM +0000, Robin Murphy wrote:
> On 2026-11-06 5:57 pm, Joe Damato wrote:
> > Factor out some repeated logic which checks if a device is coherent and
> > if there is a swiotlb.
> > 
> > Replace repeated instances of this logic with a call to the helper
> > instead.
> 
> dev_use_swiotlb() itself already contains a frankly confusing number of
> levels of indirection. I guess I can buy the argument for patch #2, but
> please just make it the trivial 2-liner that doesn't obfuscate the
> conditions (and thus correlates even more clearly to those same
> conditions in the map path) i.e.:
> 
> @@ -1280,7 +1280,8 @@ void iommu_dma_unmap_phys(struct device *dev, dma_addr_t dma_handle,
>  {
>  	phys_addr_t phys;
> -	if (attrs & (DMA_ATTR_MMIO | DMA_ATTR_REQUIRE_COHERENT)) {
> +	if ((attrs & (DMA_ATTR_MMIO | DMA_ATTR_REQUIRE_COHERENT)) ||
> +	    (dev_is_dma_coherent(dev) && !dev_use_swiotlb(dev, size, dir))) {
>  		__iommu_dma_unmap(dev, dma_handle, size);
>  		return;
>  	}

OK, will do. I'll respin this as a single patch. Thanks a lot for the review,
I appreciate your time!
