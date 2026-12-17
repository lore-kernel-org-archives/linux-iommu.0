Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531209;
	b=jTqNdmpM1iqRvmHrSmf3YT6HCvSLVS/bzjvvA/WBXwfOfNp0CzYMFNTr/848pdmlAxLX
	 LbV8h/lGCHZIfYtcj3q+tczSy+8CZISv2zEOpVV5W2x0MrFpIS35qc2YIdUaRxy22SZDg
	 eGMknF05b6fRf09+6jQJMA1wP7ll5MllgQ/gXPJdUmHV+2UyPurpkPch0hmKD/1qLPzwa
	 402HT4fSCiWFkSUsXen02DZhSwUyvez0G6BT8GnKFcjgsVIKTuGxhZVrPpbVnfE+B/EfH
	 uqOi1Eyb+M1gQBVgabeuP70hbCcdLxpvEj9xZP2IIcr+c5qZU5C5kJrUEAWuTG9kOuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jHV2Dq3cYwY4v7nnwp8kOdjUYBp1rh/0zya1+DULYSs=;
	b=yPS2aackDHkh2dCIo+PVu7eZR6RUgilujmUmjECOFPHnnje5CShHSlN/uAi+2yizrRO/
	 h7tII/DQsh8B6AxuHJGIu9w+14aakl5tYEbKXpSNL+ZQvGlhGa4RyS4wYjmBu4ub178u/
	 fGZ2snac6PuhdCR+iH8XEYixbt/lgddwz+aYB63kFNVg3MjBAAY6SeQV0tJr83P4TI3W3
	 8jAcGNUDeib57CJEh3zoCtlJPXZsfI6QvF1k3p7KxP7c5jFweRUybz2PGybj/ha2N3jIP
	 igshliTC7Y2ONZ5kKxVv3QPC0QellB9HHIReGr92AxsmardYP0rsg0sdg3HBN/SrXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HtAaqEaO;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9F03606A323
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 18:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9F03606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HtAaqEaO
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f146d5607aso13375ad.0
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 10:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531208; x=1798136008; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHV2Dq3cYwY4v7nnwp8kOdjUYBp1rh/0zya1+DULYSs=;
        b=HtAaqEaOldv7j5N/SWb/ptjYdiw2yXNRQRGUUKjQkGZFm65MsJ/nccCHDjwfeP/PkI
         JeiKPORn7ixvEZz9u3EVRsY6/qXY5//J4jSKVXcoxFwYhV4emUqNTUGycxM4clQyqedN
         ZfiMcksSALdxRYYiNbEz8qmU/MS9iL1DkZ5iDWh9p++VW/+MiHGmXsZBz9KtuBZ2sXKg
         Sbp2D3CZYfvSFVviLYIpsMAu2gjzRQ2JE4ADMTmQn04pjL2tnFYrFY6FU49DMGgFbzr2
         xpjobyodMCc51fNTppmXDkvAUsOuWt9EcLy6BTz0Ohg0DW198aQPj7quM9+X3ASFtW05
         jSbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531208; x=1798136008;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHV2Dq3cYwY4v7nnwp8kOdjUYBp1rh/0zya1+DULYSs=;
        b=pPzIehm/sxs0aojT9jNbA8uPPzdfqRe8Y2bvV+QSQ9D78wVsAdw8qYKf6vD5/lYttI
         q5mlmtgvnTt7uELZU6l8RR4soTLLHkqV5yL1shgeb48/JLdOHS0mRtXX5xD/t7SZsNz6
         pHsxtO6YJGrcP6HH3q2LeuueCYIPjTPQ4nbzluvKrocnhB3Mqi/CxyVhiJmWGTsouN9s
         lhc/xFXDoXIisBfM0xo6xPXsP03N0VSUWyDpTvFPDt1v9qISJAjNT8hGY83vbGhjMJnv
         Ls+Xp9Lk93Ab+8h8LPRKCgC/kw9ZKcf/2Lx2YutCLj7Nm395Mhb9hjGVD6/rNwKKxm23
         TBnA==
X-Forwarded-Encrypted: i=1; AL+hErFqordAcdxw0v4CBM861ACfsf58suHDfqaUDz4D1rtODkrzV2J0kZQMxo8nujaZ2Mn2fWm3Vg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFSp65pm/5uALLgpO2ZviNm3YHG1mRyWjUStMPWtXZQRH5Oe0zg
	/WATUXYZ1Ahmk3/JqPthSYArcJNNQ5BvxgVOQ2tsGWouftwQXqbcvswxkIwAptDNdg==
X-Gm-Gg: AZFdTZelluOXFUHZQ+vxFGedqpSyEcZ431La5+mc4qcR5yslvR2TdYmFdPqrfcmBR+R
	FtnssTDCz8liUB8ejWP4NiMWkxGLiQ5FSAD+6OK4EkqLDQXzmwGv8S16HSHwIHbi6l5myrazfM4
	vaAWJfgiXUIrCi7YtvHc8pUX6iJGO/J+EvbSvbvgY4cpYESdJoeUVxpqv2kToFBVUa0O/xVxq0C
	3paRjaXm62HF6WieV5pDFcQLCugXR8CC/hKDMbQ8ubzy8imYuynqitY0dEFY0+fSd8hCp45baP5
	rH4qK1/fyGocZEgl8GVwMks7tMcHTHsq5wgoFlnk2MxQAvNgA4GurPxYYrQHPY4LPvdwTKIJRtR
	toY26SgEhrMoc7TD8XbIRG5GhDYLoP+30kZHcXa/T6tx6NDl+L4CoHn/Jq7SS/W+Ge22e81bBu8
	BwwkgQoyYIukAOCw1xu2ohv2bnr/Iv/djRESqBiPdEvBggk/oJbI7GtPlMc1fPqHPzQKSqvygav
	fonHedQ1zoiMbYO5jahp1QYdX19WtgXKSd5aT3hujJEOrcpwaoneZIhgBOsBx0mpE3/T3bx3JDs
	aaXG5O/YV9UY3Cad4NFfHq6xcCKUI27F4Q/5UjZFfvBhDTtZJaz6zzDpVWDU4wEXdObKs2bnHZ3
	zqX7Lh55z62DE0TN1qBXMWVvkY3DKfW+Gqzk73V2IDtk=
X-Received: by 2002:a17:903:98c:b0:2f5:4e50:8228 with SMTP id d9443c01a7336-2f5676159ecmr336765ad.7.1797531207684;
        Thu, 17 Dec 2026 10:13:27 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm85196965ad.47.2026.12.17.10.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:13:26 -0800 (PST)
Date: Thu, 17 Dec 2026 18:13:24 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Sasha Levin <sashal@kernel.org>
Cc: David Woodhouse <dwmw2@infradead.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, Dan Carpenter <error27@gmail.com>, 
	Ethan Zhao <haifeng.zhao@linux.intel.com>, iommu@lists.linux.dev
Subject: Re: [PATCH] iommu/vt-d: Make device_rbtree_lock a raw spinlock
Message-ID: <ayQmJ0hmk2Jd3u1o@google.com>
References: <20261217130414.2741342-1-sashal@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261217130414.2741342-1-sashal@kernel.org>

On Thu, Dec 17, 2026 at 08:04:14AM -0500, Sasha Levin wrote:
>When a device-TLB invalidation times out, for example because an ATS
>device was surprise removed while it still had DMA mappings,
>qi_check_fault() looks up the device by the ITE source ID to see if it
>is still present. It does this from qi_submit_sync() with the raw
>q_lock held and interrupts disabled, and device_rbtree_find() takes
>device_rbtree_lock, which is a spinlock_t.
>
>On PREEMPT_RT a spinlock_t is a sleeping lock, so this takes a sleeping
>lock in atomic context. On other kernels lockdep with
>CONFIG_PROVE_RAW_LOCK_NESTING, which is on by default on x86, reports
>an invalid wait context. Any user whose DMA leads to a device-TLB
>invalidation can hit this on hardware that reports the time-out source
>ID, once the device stops answering.
>
>All sections under device_rbtree_lock are a single rb-tree lookup,
>insert or erase, so make it a raw_spinlock_t.
>
>Found with slockdep.
>
>Fixes: 80a9b50c0b9e ("iommu/vt-d: Improve ITE fault handling if target device isn't present")
>Signed-off-by: Sasha Levin <sashal@kernel.org>
>---
> drivers/iommu/intel/dmar.c  |  2 +-
> drivers/iommu/intel/iommu.c | 12 ++++++------
> drivers/iommu/intel/iommu.h |  2 +-
> 3 files changed, 8 insertions(+), 8 deletions(-)
>

Reviewed-by: Samiullah Khawaja <skhawaja@google.com>

Thanks,
Sami
