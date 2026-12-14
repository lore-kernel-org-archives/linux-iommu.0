Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262329;
	b=cBsf5v0xWVdNeTErLVqPJrLEgVKAxJqwWWll/trNmwclKK9+BJk632Q76PulLuL9v99a
	 XZc0mRQ0v9jI5rL250kfnJCD60Jrne6xfa4sIjCLxFV7x1dmwuqVm6ciAK772Dd+UQlqL
	 o3gEBwv9yaSz4n9/sz8QXkLdZMqfbgxIuQyUOMBwL1WZYHjTv79OmI0k4+OJrDOvuMSk0
	 D6EjCy+L8KQJ6ivDrGG5R5FmX2ywQ7b+MwAhapTyNSFsUsdyr+uok8WbIWKecHVX2SBSJ
	 ePmi/neIXEZeIcFDmn2pU9eie+Q99C17wn5edbAHx8SnDfo8QrLEhNB0uC3C6km90nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
	b=28gWLgtFelmDd5CvOiCHrsyOtwDeG4as4wmDndYLY0rh+7qdcv1CLACsDuJAh8cm9PHh
	 cO2XKlWkBdaAT42xjxaqwlodZWGsk/YjWyUTwrnBgVuw1O7ER+W2NJ7JrMvz59TNPTqZ7
	 9lcHog/3riqZM7iZbfJC3T0rNlxabO8H/pCRa2ZQqjh5wUVr/Px/BTTe+Xpj26bLpbjXQ
	 +qwZp324tBtn9/d8AUdDI24RM9UCiuGHQM7Kr3FSY7zXZ3OPvJziKHjn/0LwcqpQDannb
	 T9RC5dYlTKO63vnIfJyDg8RU56k7WLz/Z8tw9lB9+TVdGTlYQaO/NnsmUcXiQs26OTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M9hKcYpR;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1835606A329
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 15:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1835606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M9hKcYpR
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd7ee932ffso39265e9.0
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 07:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797262327; x=1797867127; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
        b=M9hKcYpRFh6OCpmWkTbMGcoRnrF48SY/9WBIoEudyyIiu4STW8ngHOJm1fPi2ta7cK
         oEiY9FqoUD9j1QFt7X7OB/CcI1JDjqv6QdaO8/CeE7RU+Y5fe5iU539+677zpEKuS8iu
         qhZvkoQFy04l1lNmU3UPudAxGG4dspAcjZ8+SF83LrWVjqlH5ZYtY8GnQ5lbe6MQoNbx
         2uMc6wCU2KlT+9F7ra/suAw+4ObsypTD9oDtPn+iT5HDbRCsmrB5zPRPe7x3sb0iQD0L
         WwtPHnu8n1Ax96jKcn06X+OtLVzKAzyd5vJJlwXlR3UREjOJKlfA1+k6BBhFzu4L4iKg
         XOQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262327; x=1797867127;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ccl6O302Gf7Wxu6CszMK2g/1p93YQ2pJOpcSfXAMwsU=;
        b=Jw1PfpDnyw8dx6XsyAnJriTC3Yf4XUxnJQlgDtmoMselXwAk0YH5bwIxADj60ApBIe
         uTo7aADyeykqssUwCmxkMlPjIa3m6Y40hv210hs3+bZ9DLC44CgdiqQEVyfYUjDd0M2t
         +E8ojVCMM0RZ9t16b6GzCi0CAjm9EHqIFJGSZ5REubKrqUVTevIuUrJOteYwmkAbrcMH
         wLjgDwhkFrbjXnAi0lTsKB0B1GxdNmih5y60mxRJfjL2kVe5owY1ahwrvmOMkcMz9zrd
         LfBXaa6lLU/zhQ6I9XA46Pgu6qIhruhDZ2M6U06cPhRiqkChrPBfMusL/ckFQABMXydC
         jMaA==
X-Forwarded-Encrypted: i=1; AL+hErFc3L1de2HwwNrsoAch1mzxQ5E7Vl7uJ0ND6kOB4eMoq9N8gNO/Rtvlxb08WuKWzjKAEvsAGA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+kvdWGw/BXeSMqDTYeFql4yQ1XhRN2R3nkjqgMgZAQxLDjuh8N
	eXfYSDBO0OW5uO/OR6wVBo6WdXnWxsJWZ7wWGhmPnV1jlIjeoxIeVqlNwIpIsz9bBw==
X-Gm-Gg: AZFdTZdfgiR/kFg0QI1qNJRuZGcQY3O1PTR2inNtrZZFyM4M7oJMoXzxUM5/ueqD+ld
	f32WifUi0NhynD3WHnv2C7UopujZf0leeOaJ8iOwp/Amu6YCYKyHAbFOEreQndNsNoG3md7xiuu
	10BTyCpNY+Cseo4wklomubrlu3uf4bsR4Jq9wdhmJjr6pc/tFY5vHcLbUo3ZZwQ/LCpSrBWzA+5
	08Iw7K4VngD4x440FjcXFMn9U9C7MJidyg0sBvdkKF/NiNI5UUYVEvsVQriE0/lwjENA2ndL+k2
	Yvv3hC0E1WQXQCDf+TDF3fG0TydBW/8Xmv6Hkr8hHUit4QFuQDn0CIFTu6m7qHgPsAS+PREgtlw
	7rdZJg8ABpUxcjlX3rXxqa9xtGX0Y1S/7MolTu/VIpZGdA/R5pryqxph7LX8+MXgr58ok38vu8j
	L0gvHd9T269Tya3QYb+ATXIY3T6+cXvZSyuRNAJptlG3ueX7inO+pPwwCOcLXzisYDkuDO9ErZj
	gZr0gMgJDmQIF0WYfl2zSGnp+2K60LCwYnq/N0uoCjAuqIeFxLVOW866lPomefFf3eAtANZF1iv
	HyrQi4YgZyfxNfwQke1nVukCcaWb70nsRyGt8J6kxtniALM/yoOsYJoaTmDA6V2SZREpkRKMjo4
	QfIaA/jEdxaWoCqMb
X-Received: by 2002:a05:600c:2301:b0:4bd:83a8:a028 with SMTP id 5b1f17b1804b1-4bd83a8aaa0mr358755e9.3.1797262326812;
        Mon, 14 Dec 2026 07:32:06 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d97cfsm11007774f8f.27.2026.12.14.07.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:05 -0800 (PST)
Date: Mon, 14 Dec 2026 15:32:01 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Seongjun Hong <hsj0512@snu.ac.kr>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Tian <kevin.tian@intel.com>,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] iommu/io-pgtable-arm: align next walk address to
 large page size
Message-ID: <ayAL8U98ZlW3hDkT@google.com>
References: <20261026-iommu-arm-fix-missing-dirty-pages-v1-0-115b6b1cc0f5@snu.ac.kr>
 <20261026-iommu-arm-fix-missing-dirty-pages-v1-1-115b6b1cc0f5@snu.ac.kr>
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
In-Reply-To: <20261026-iommu-arm-fix-missing-dirty-pages-v1-1-115b6b1cc0f5@snu.ac.kr>

On Mon, Oct 26, 2026 at 01:36:43PM +0000, Seongjun Hong wrote:
> Align down walk_data->addr before the increment by page size to prevent
> the missing dirty pages on IOMMU_HWPT_GET_DIRTY_BITMAP ioctl.
> 
> As Commit e21952d72b47 ("iommufd/iova_bitmap: Ensure that iova_bitmap_set()
> handles the full IOVA") mentioned, the requested iova range can begin in
> the middle of the large page (e.g., 2MB page block). So incrementing walk
> address by large page size (e.g., 2M) could bypass next dirty'd small pages.
> 
> Fixes: 4fe88fd8b4ae ("iommu/io-pgtable-arm: Add read_and_clear_dirty() support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seongjun Hong <hsj0512@snu.ac.kr>

I believe the fix is correct, but I wonder if it is better to pass the
IOVA to the visit() function instead of computing it twice.

Otherwise:
Reviewed-by: Mostafa Saleh <smostafa@google.com>

Thanks,
Mostafa

> ---
>  drivers/iommu/io-pgtable-arm.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 476c0e25631a..01c3f9cd5d9c 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -821,7 +821,7 @@ static int io_pgtable_visit(struct arm_lpae_io_pgtable *data,
>  		return ret;
>  
>  	if (iopte_leaf(pte, lvl, iop->fmt)) {
> -		walk_data->addr += size;
> +		walk_data->addr = ALIGN_DOWN(walk_data->addr, size) + size;
>  		return 0;
>  	}
>  
> @@ -868,7 +868,9 @@ static int visit_dirty(struct io_pgtable_walk_data *walk_data, int lvl,
>  		return 0;
>  
>  	if (iopte_writeable_dirty(*ptep)) {
> -		iommu_dirty_bitmap_record(dirty, walk_data->addr, size);
> +		u64 iova = ALIGN_DOWN(walk_data->addr, size);
> +
> +		iommu_dirty_bitmap_record(dirty, iova, size);
>  		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR))
>  			iopte_set_writeable_clean(ptep);
>  	}
> 
> -- 
> 2.43.0
> 
