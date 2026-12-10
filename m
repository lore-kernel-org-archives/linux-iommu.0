Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891658;
	b=L6P56noP4e/U1CxPmjJgD/0njmKXOdSLiMij1dAoaqqeHlDb5jPwfDK97N2aYC2t+0sc
	 jJCLKFT5ZXNm8+uEIVgrRl4k2CFtI0l/Cm/Qi7u6Fbd7AoGqf3I9f6s3NLpEEZV1B+k5i
	 y5TUhMUyMXyJybhJ2B1dsUD0aE3uT90L4/LsRC5g05GV2qs5/6S1VVfg6lrDLKWi4JzbQ
	 fFp6vYWcjESFPY6dAF6fgoNg35lLIvzhETq4q70kgXUWNbk+fXLsVgtJRxB1jt0gtxk3m
	 2LnlX6kAlnqIgetz3l52rBrqr1zMN4RdsxHVK0kcQZfPAc17WSLOv7R5QgcKhZfL51g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891658;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=Zy7wCdzvJD2fxfZUlIhLvjnUlgTYpHq4g97S01VqlwA=;
	b=V6DlzhpP9yhXxPad9ysTRt/7fX1jKhukcdX/7xk+g2XTvkesScG9noMxS+YqmcKaB6H4
	 ITdIxKoGiHqoAuq/pJ0VTfYd/izNY8S8jhjTpoTqgfqEQfkqW56aIqXO1pSv6LzdsEf5Z
	 C8vECIhonbah7PtrFI5mFWMjVGRlqv2OzjFGTgaqmTZ5jPXPEsZ/sbKtF9oloAyq50/ok
	 yioAj+zIzfzY7dHcNLKSqzoGXtNSe0QD84OUf4DMMNDA3YQDtGc4D6mD/N46/C9P+ygOK
	 8K6RPL/DguSv9JjKwSlUuFVo5C20kimpiI6nL2/FOCBMAUENBjKWyoqmw+DJ+U/FeKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFiK+FyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677B3606A31A;
	Thu, 10 Dec 2026 08:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFiK+FyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC95C1F0092B;
	Thu, 10 Dec 2026 08:34:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891658;
	bh=Zy7wCdzvJD2fxfZUlIhLvjnUlgTYpHq4g97S01VqlwA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WFiK+FyG7NwY6/zILU6g8Y05/MOk9oBpQgIpw2lscp/TrkKx+JQOz8gI8Vvx89llU
	 T4Ps5M0notDJIUUNwf1AcPX2b49dbmvimY47At07905h2ECBAdXnxZJgVxIWirqQi1
	 tBhNAotp8RHqi56AUM8O8/iLPAdydODEI6ZzEl0j3ogridO9iR2AKGjHTp3PeEOoDU
	 D3u7P9l3qLQrqNFPxj5NF6mb5VXUOuo2Roisg+wo7Y7EuYJRhonwD8LYg1RiwglZJP
	 fKI41or7mi1abPqHpblGSweuC3xg34dvjBjLXSgJBxVVji8tWUDb8MtztLS0u0VlTR
	 nQa3bxJWwekzg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Nicolin Chen <nicolinc@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org, Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	driver-core@lists.linux.dev, Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 3/6] dma-mapping: Keep DMA memory private for capable
 devices
In-Reply-To: <20261209162338.GA1712763@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
 <yq5awlpisa1x.fsf@kernel.org> <20261209162338.GA1712763@nvidia.com>
Date: Thu, 10 Dec 2026 14:04:09 +0530
Message-ID: <yq5atsklsfem.fsf@kernel.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Jason Gunthorpe <jgg@nvidia.com> writes:

> On Wed, Dec 09, 2026 at 09:47:30PM +0530, Aneesh Kumar K.V wrote:
>> Nicolin Chen <nicolinc@nvidia.com> writes:
>> 

 [ ... 22 lines skipped ... ] 

>> bool force_dma_unencrypted(struct device *dev)
>> {
>>         if (dev_dma_cc_private(dev))
>> 		return false;
>> 
>> 	return is_realm_world() || is_protected_kvm_guest();
>> }
>
> force_dma_unencrypted is badly named, it is an arch hook, it should be
> arch_(). Arch hooks are to implement arch overrides, not common
> code. We should not open code the same thing into every arch hook.
>

Should we then rename force_dma_unencrypted() to
arch_dma_requires_unencrypted(dev)?

-aneesh
