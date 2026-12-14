Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262562;
	b=zjQjEoC7opWHzIxxN/xr8OEmPGfaLewh1v0zaq49O/sINj7zYrrEcYFsf3ovXukBsfao
	 58C8sEcOI8/7eeChhiOTR3COBvxQAkSlmxKXOo8vPNHS3WzUqjHerFlDqtv4y7R6SmE86
	 W7e1K3lpGZwDUbrFy886JqdVrWoQI575nZcKskvnEypUeDhFK9O2X7gma1MJk4JZZtzT6
	 vpkhmxMwqQcbMAJzJjzrDlxGqbuWSgTT+e+yU9L5YO2p4ZNx/fqOPtsgTfwkL+r8lLyTB
	 yg/IgyxMD9iClF+Hq7Jc3vmEl2ahsnNKxUMKXrSxb22xq5sqSZY712OCKLYSL0xty+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
	b=gv5e+tgz2XtCAmZHnNBGmhrD+mBqTjkQqvrH0tJw+wZHbbn4mWHkC6utcNpFBqt8dz70
	 616driifqD6TmH4G+Tz2/dPNm6hFJeon93Yj3AwnIldUhwPjSoii/s7OSU4audck8wTp9
	 in6BeuKkcvHM30RwCmSY7EoNJ05sW/V7v+WgbYT1zPbAqrG4Vy+KxEw2+cVSD+sRbHjfX
	 TqrXUJYSpjNGT8JjnprQ80tyXtK68ZCU84G5MEXBL4nL6vnwgC2qFB1SUj7EvL8NPU798
	 kKlnAJ4Gyrzzx8PdCpxLa9udxX4Ts5putld19IXN/00aV78QVJPYN4Vq1PHwqWRslvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ioS8c8RM;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878B1606A31D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 15:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ioS8c8RM
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c3c149c535so12236a12.1
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 07:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797262560; x=1797867360; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
        b=ioS8c8RMEvjeAG6mdzzFUzw3FhZkecTj/SI7dG1drt0wEyE9lUu2O1+wm+5ahgZIBc
         8R3pKZK5rHXBlZQUNEv7nKkBMh0DM/9dZDj7eyYmaXQjUBzk7dNcO+BuTdCSxPneJKWW
         iyzfiyKvJ3HpyXFBPdyuB/M3ZfwzdIhvTQxGdYX2Xy2BuIa47HZm89ogHSRHLn36py5x
         VB+M3KfPMS+jYSDfgIl438xJIa8qqO1zeZqzlAyfnKxa5dmRTnv3Z3PwIru+6EdRLXgR
         YvOUpsQCb3QTdioDwBkZJLj9aHX6DRlRISbuyVD3jY5rlwdy0hlQv+jXcshdJsVtRsM/
         sBBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262560; x=1797867360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdHNDBI1mC0HGF8k1zShHj3CxcMycHPZCdjrLpHmxoI=;
        b=f3+pva23hxT3IL1tEgdn5n1M7JegyuLmJ4AUqgddDY9Dv92EDPPCg9C/dBUX5IPhRn
         edSUirO3jzLf9FCSUWKhzUlbJSq4k6t0MCK5+AdytccIRgMLhMCQuhR7Pgba+aTMJzrH
         9dsL3QCbOH0XM6XuHlNoSfHRHLfqGmYRLSX0YuIJnj4GESN9i50ygBK3KJNnpHdBJ7gM
         6DQ3YHU/Z1dkGsN0BMoTFeDLzKjD9P2imlAx4cWI7MegHV6NbP7g0YU3j2DozLen2RZM
         gHbN0jOtOTgJ9po275vDcefRvvGlTv7RZN+zQ+HWAHcx7ZzspcMs8Nxuuh1wovGoCnLi
         bRAg==
X-Forwarded-Encrypted: i=1; AL+hErGTf+IWBzz25LiUMnTt64r3FLQ1M/7or1Am0l80S/DrWz2vJf8R3VxqFUEE9UmOOCZttrlgnQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG3o0IWw6ozUOWKygXXI5sq9Hh1gBqA7WNQrAXQzbLEo90IzRbs
	I08fSG1+9BA3AqDuJmhl1WxW866mpIwtx0R/W/Z7cBMILdYaXN39sd9eoF0RH0dbFg==
X-Gm-Gg: AZFdTZfJJz1i0ACTenZ1dxPpipzctb7VUzpPrwiIlGzpIrswrG0x+A7d/XOk6KYt+3U
	oPaLH3mHA1lSzE4g6hC4bOFlA4iM7I5n/p6pCYK/4SkY8Ul7zFXuHKjQ1UyCz01STSGg2v2lqBb
	0nxrreW6HgCd9PH/Os52lD9ZQDn8NtE2SsDZoPUJgm+gCo5BZBspeKWZKSLrQ+Ufw+XoAYZL1KC
	p8IHRc66WC8Moz6BS8NpmjYHveNZ4mmNo/03dBKCr6AFI/J2TDM3ba508yrdfZ8ye/xjDpuWLhF
	wAknuiL/0lH+bXbSnfpl+9yNJaa/W8MZv5Ln/ADiqhrrXaXQk5fROyPQxklAHp8dTdWmXrqMPCi
	Ei77Gg2M6pEsbevajEiDckyJU6T98f+wkLP5mBXRrK0fZapApd2RC/9JIRD/hcFyg2SUhvH+urH
	+1+cbvoJIqMjsC2ehT4AkFKqgFnJ/1agd6+pKqJZXcqOmD3gLIeA0sF3ioRFyFWsxKuHLZy4EuU
	fskRqavf2eAkSt+hp6vwWJvWVE7EBprndl3x6v6zhzde5Bc+oxdxXIJHLAZAZLsccoYELpUPqpz
	q36nc8IeD9alF1M5Vz96qPpxKVMx3JYa9ry9yzKTaON+orWSBEwkq8V8rRCZGdd5QdCDYD078/q
	a+7lScvULo8NnHR9+
X-Received: by 2002:a05:6402:a594:20b0:6b1:aa31:a627 with SMTP id 4fb4d7f45d1cf-6c2e07ff70cmr94912a12.4.1797262559435;
        Mon, 14 Dec 2026 07:35:59 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm10018156f8f.40.2026.12.14.07.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:35:58 -0800 (PST)
Date: Mon, 14 Dec 2026 15:35:54 +0000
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
Subject: Re: [PATCH 2/2] iommu/io-pgtable-arm: invalidate iotlb on dirty pte
 read_and_clear
Message-ID: <ayAM2onIBKwhqd5C@google.com>
References: <20261026-iommu-arm-fix-missing-dirty-pages-v1-0-115b6b1cc0f5@snu.ac.kr>
 <20261026-iommu-arm-fix-missing-dirty-pages-v1-2-115b6b1cc0f5@snu.ac.kr>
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
In-Reply-To: <20261026-iommu-arm-fix-missing-dirty-pages-v1-2-115b6b1cc0f5@snu.ac.kr>

On Mon, Oct 26, 2026 at 01:36:44PM +0000, Seongjun Hong wrote:
> Use io_pgtable_tlb_add_page() instead of iommu_iotlb_gather_add_range()
> to prevent the undesirable case where iotlb invalidation cannot be executed
> because gather->pgsize is not updated before arm_smmu_iotlb_sync().
> 
> io_pgtable_tlb_add_page() leads to iommu_iotlb_gather_add_page(), which
> updates gather->pgsize. It prevents missing iotlb invalidation because
> arm_smmu_iotlb_sync() invalidates iotlb only when gather->pgsize is not
> zero.
> 
> Update gather iova range only when IOMMU_DIRTY_NO_CLEAR flag is not set,
> as record_dirty() does.
> 
> Since iommu_dirty_bitmap_record() becomes stale, discard it.

That will create an implicit dependency between io-pgtable-arm and
IOMMU_API, I guess that can break compiling is other configs.

Thanks,
Mostafa

> 
> Fixes: 4fe88fd8b4ae ("iommu/io-pgtable-arm: Add read_and_clear_dirty() support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seongjun Hong <hsj0512@snu.ac.kr>
> ---
>  drivers/iommu/io-pgtable-arm.c | 11 +++++++++--
>  include/linux/iommu.h          | 17 -----------------
>  2 files changed, 9 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 01c3f9cd5d9c..6513dac26e79 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -870,9 +870,16 @@ static int visit_dirty(struct io_pgtable_walk_data *walk_data, int lvl,
>  	if (iopte_writeable_dirty(*ptep)) {
>  		u64 iova = ALIGN_DOWN(walk_data->addr, size);
>  
> -		iommu_dirty_bitmap_record(dirty, iova, size);
> -		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR))
> +		if (dirty->bitmap)
> +			iova_bitmap_set(dirty->bitmap, iova, size);
> +
> +		if (!(walk_data->flags & IOMMU_DIRTY_NO_CLEAR)) {
>  			iopte_set_writeable_clean(ptep);
> +			if (dirty->gather)
> +				io_pgtable_tlb_add_page(walk_data->iop,
> +							dirty->gather, iova,
> +							size);
> +		}
>  	}
>  
>  	return 0;
> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a36..df57ead2cc3c 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -1106,17 +1106,6 @@ static inline void iommu_dirty_bitmap_init(struct iommu_dirty_bitmap *dirty,
>  	dirty->gather = gather;
>  }
>  
> -static inline void iommu_dirty_bitmap_record(struct iommu_dirty_bitmap *dirty,
> -					     unsigned long iova,
> -					     unsigned long length)
> -{
> -	if (dirty->bitmap)
> -		iova_bitmap_set(dirty->bitmap, iova, length);
> -
> -	if (dirty->gather)
> -		iommu_iotlb_gather_add_range(dirty->gather, iova, length);
> -}
> -
>  /* PCI device grouping function */
>  extern struct iommu_group *pci_device_group(struct device *dev);
>  /* Generic device grouping function */
> @@ -1449,12 +1438,6 @@ static inline void iommu_dirty_bitmap_init(struct iommu_dirty_bitmap *dirty,
>  {
>  }
>  
> -static inline void iommu_dirty_bitmap_record(struct iommu_dirty_bitmap *dirty,
> -					     unsigned long iova,
> -					     unsigned long length)
> -{
> -}
> -
>  static inline void iommu_device_unregister(struct iommu_device *iommu)
>  {
>  }
> 
> -- 
> 2.43.0
> 
