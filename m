Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874412;
	b=34OdOml7uulUThEFQoOWDWOAFJNohgcddY166SVnHSnNOnVOUX/1pgmyPYnH+daAUD9g
	 82MLA6dkTfgfLPGNtnjv8NznOxXDA1Sccj1e0+7PnRTWjCAHJK18mPKytS9DgcclF1hZq
	 hdY6O7IlbLxufqNAGY+D+oXOUk+f1S0PxqeTMIVjv6N0CLsx0a21t+RyDvRKkkrnsUv/Y
	 PhNGaVtofp/3AdCjBy+fesx2HPcIgX1S7HlXPlFq/fnUol8BMxgvc8ks3FbZw2xybReVJ
	 IjHm+WlvAMfh4lMg4uoq6bqPzYqwe+PedHsKZq//U0qmHvL8cAcJa/yVHDXyTSqepeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KnksGcePuc1Xjx0fvTqEoeuj8yPiRmDLV4f1LEZ/txY=;
	b=aq5UTHppUxVD+b8Cx35rnP7NMJlJR5/tuYd2vg7wQPIjKpyVfX343MWIhzi5Pur6agZf
	 WYWd2Z52a8SONyNngrVqfYCAZYz51n49wxuS/s+FQt4v/t2+Ywg+kgAduoNPCPF+LwbEJ
	 2svWFTgAb0RZQ9o+MPpWvu223mHeiLuvGfPU95j6KenpQZr5xtKS53oqoeTsDgzuHzGc3
	 UgrVVM8/9qUdIDafi0KRBaCAGOZ/IAhqDxeGZeDZv2kdafeIKQMfokmNDYjGfI1d1Lid2
	 E+zhNwYLZT9gOg8iCbmqeUy3Kytx4TcNqiS1yQ8sESKV/LBwTbX1FoKw3rhBIk8zCdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=An5yR8c3;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60F561142F1
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 17:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C60F561142F1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=An5yR8c3
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55eba406428so46952631cf.0
        for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 09:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797874411; x=1798479211; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KnksGcePuc1Xjx0fvTqEoeuj8yPiRmDLV4f1LEZ/txY=;
        b=An5yR8c3nZL0w1hBGrN7Z/w9r73wB9VTVA9rNL4RFMFZ5UUVpO9ar6SXCzQrDJ76t0
         FPKkQH8qM5iuqvgfHJOWBKFUFE4Rf4xFwL5zLiJFHT4i3MBDJobb8/DVMoS66scavSXE
         9BbWtHdMwcOPmEKh1rLU1YTRkeicrF8acx5KTAVyrjiQePaFutEAHUa7eTWi+t7Z2qlJ
         VkEgSgd12L9oK9UAhVS/d4QQp7g+ET/CekRjMPuVC3uxXb4LjCwGXsxp351nf8+pmynm
         5i8s3djRpgRXo1Z4QadqPGFvAEuNyIS+R2BX1IdeQQkJ5JuF+fpBpI7Mm69ciuoadW6+
         wwyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874411; x=1798479211;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KnksGcePuc1Xjx0fvTqEoeuj8yPiRmDLV4f1LEZ/txY=;
        b=Zfl1fw4ZWj/Iom70BGI9xdKqddaaTi2Pg8uwjGcPHPYS5aZOAwBFqXdNw/t//RYiaa
         IOqGpzoTIk62/kZRnvZJygcbn5wHZX0GywAP9m5DffLtK5AF6n7Zo+ARfUIXDTU9jI/M
         BI+JYlXuMasKPURkTix9NahVvjP3eL0DoR6gUF5ie8zJckVEbF+1rhuNEVl1IMFY/Twj
         0l41MTNff9tGiEu3GffhvrNpisSFChxgNe7Ps9G401PM+qXltkwlZj1J1trPljzmDoX9
         QRMriiMmugkzhZ9yq59H1IQc0cJhwdFucYj/sHSL+o8Jen/Yj+xiAvqrF/LBLs3lj6ag
         J5Qw==
X-Forwarded-Encrypted: i=1; AL+hErErDUuaalXd+zq91r+2rd8Fh/y4cezTAvlIO/SXsL+DJzGlkhEa5tp+4vCYiwxa3MVVkjZcRw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFU/SvcW+IJSt3akZSaVptMGxoBP912Z6Tl78XZD3MkGkPI1kCR
	2V0yC/bgpHvAFwRybRNT0WAN3cmKFiJ2rCz1o4DzQSj5CIXphQoFvpp2gOe6cEhc4CY=
X-Gm-Gg: AZFdTZfdJx4gYB9eJJ6/kBqLagoYEoJZ6XAI4S8OZvLkRCNdCwEaWkIUoEn61QEAVF7
	PfA2EXHEHPTKJ8Iw0Roi712dkXOwa9Pq1JDjiU+5lro5PxjYP0C7TvN8a+26FYBT0x7Aa5HjEV8
	hB1Lz8Coud+RZLVph2H/Eja0mKq//TeggcRUrxfxF6pbnwLWu/5h0q4Q9Jt9AmqkBKVhHMHn/Z6
	du/DMx8mSkdRztBXOdYsaH/NF/k5XwfpWBFJiaowYRaOPWIiMDBtS1rR4xIR5Ou5d2P/f4l2xcU
	vvz5kMtsxlI2fUz74siFH5Toxx+fnuWqUrm4GH7JWlhGJdbemTSVUyQrhrF9mQD0bnTtyn6cPs+
	sR2CE+QBWvcqA5uMFzT4c1Ir042yJXFfq/CLxlgN0rk/r6jQIJO/vE7bJCDj+D+DslTjFn4vzPl
	dkX1ATNiUSL6Og7Zoy9q88VdVg3T7ZAMb47x7P9GPexM8pCqTnPSxuDS8uvz0BnXxF/7P6HmxeW
	gyacgeDmpazhAfCNnUvjHjHT4K1T/g/0NK4MFlHQOPqnGDm63HzNSFZyWSZgMwpN/b+IR/ZMSDb
	6UbOuH039MhCGwuJk0swvRSvchnyfTn6wj4BNYIyKuea9CuV1IWYtQwA5csNWZ3u+UGN4QDWkNr
	rThI59lgVXXLNbVcoRO2JrYC7wQ5xs0A=
X-Received: by 2002:a05:622a:650:b0:533:8f29:e5fd with SMTP id d75a77b69052e-5606c45695amr125555671cf.18.1797874410576;
        Mon, 21 Dec 2026 09:33:30 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm69621551cf.27.2026.12.21.09.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:33:30 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfhGL-00000000lxl-1z09;
	Mon, 21 Dec 2026 13:33:29 -0400
Date: Mon, 21 Dec 2026 13:33:29 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jingbo Fan <fanjingbo1@gmail.com>
Cc: Kevin Tian <kevin.tian@intel.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Shuah Khan <shuah@kernel.org>, Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] iommufd: Skip DMABUF areas during dirty tracking
Message-ID: <20261221173329.GD134039@ziepe.ca>
References: <20261221163702.61407-1-fanjingbo1@gmail.com>
 <20261221163702.61407-2-fanjingbo1@gmail.com>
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
In-Reply-To: <20261221163702.61407-2-fanjingbo1@gmail.com>

On Tue, Dec 22, 2026 at 12:37:01AM +0800, Jingbo Fan wrote:

> diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
> index 6118f1d10..40c736904 100644
> --- a/drivers/iommu/iommufd/io_pagetable.c
> +++ b/drivers/iommu/iommufd/io_pagetable.c
> @@ -560,8 +560,20 @@ static int __iommu_read_and_clear_dirty(struct iova_bitmap *bitmap,
>  	int ret;
>  
>  	iopt_for_each_contig_area(&iter, area, arg->iopt, iova, last_iova) {
> -		unsigned long last = min(last_iova, iopt_area_last_iova(area));
> +		unsigned long last;
> +
> +		/*
> +		 * DMABUF areas map revocable VFIO MMIO BARs and are unmapped
> +		 * asynchronously from iopt_revoke_notify() under pages->mutex
> +		 * without holding iova_rwsem. Skip them so dirty tracking
> +		 * neither walks nor clears DMABUF IOPTEs (whether active or
> +		 * revoked); pages->mutex cannot be taken around
> +		 * iova_bitmap_set(), which may acquire mmap_lock.
> +		 */
> +		if (iopt_is_dmabuf(area->pages))
> +			continue;

This is a userspace failure to ask for this, we should report an error
code back to userspace rather than silently malfunction.

Jason
