Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833061;
	b=MvhOZxyjJeGvtfgErbzSxryttpLCUQRQjUsDCVVE9UZO9ZIWTlqpUp2JwO3WZziXvMo0
	 HoGdyMcRTcFWUEFJOfVzOFhQqw8IDkOgAx+Q8qo7UxjJFrVvnDzu5p6+pcrx80DHYhdeb
	 6GWR3FSahXdGIYbQHMbTvIzYhOhFH3dDytN601NI62TVMMT17FzJp3/fj6Zy3JFmsWE93
	 GczOn1i7r96he4AJlAJtAdCj3TAoxnbWFnxBCg3561gY+D8Lvx5/WMq7kVhEEJfSacWhm
	 POOY3LM7ON4nB75OFVKkgDCPc3uagUMMFE3RNi0GguhCtscFoHrJsLQ24QM+q9HQaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833061;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=Hajatuh6o93rRkQubTSqseHkn8IAijY6VZaD62gUyjo=;
	b=3lKLUJU4l47mtMFCD19sOdqCLO5Qod/fcFF0qQ6v5R6IWtaV6bzW0iqr/z2zATWu2NO0
	 AUgjalysbsJuzgdUn6aAbmk/MwD7OFRsg5d/Gqf2YyThr1wcV+mul+LNdLn+cQnrTgJ4V
	 KNrn8hZ09+N6xVvuwKQQJKVcYqxKYJBWJ/YvagQF8DqK1kLtHks+wxjrIw85BvfIgklou
	 v5jJpXuxpzC5+97IyBzHBsD6PhQZ0hNLF4hWaN+V1qt+mOsIqlDr+h79/627TH2YjTYo8
	 wtPI2bPSu/ku4P9cg/+9gOnOusZwC2kTxwKEXxRyA9MHbwFE3ClHV7snGMl7xv5sOvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+nL0N90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA7B606A32D;
	Wed,  9 Dec 2026 16:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+nL0N90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F219E1F00A10;
	Wed,  9 Dec 2026 16:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833060;
	bh=Hajatuh6o93rRkQubTSqseHkn8IAijY6VZaD62gUyjo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=D+nL0N90o8OvVCa6WpuFxOagFLZ93eoAeA072I/alJsyjJmHG8PbJNaCnDvv9kveH
	 uFiZS3N6v+cJtf4RPgZE5C/ky2JohCjrz5Fxhrq1jD2PkK/BEMoRuMK9dmiq/hkwgM
	 FOyotZrQ+FINTP5KzvSGybGILVwa1cD4QIFP0sApbRLq/Z4/cPTGSdoTZ0fnfErNvq
	 Jm8np8EKWpI+V+KgJg99msZXmLAPbJRRfqErR4HwiGZCT44iaMmknUK4xI85lc1mOZ
	 9v/E5twiR852rhYv92Wk3eujNDvwoiGsEJhiRv8E1KzIAVQreHv3b5tby5nzdpLZK3
	 Wl1xG9pyCm0Sw==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Nicolin Chen <nicolinc@nvidia.com>,
	Jason Gunthorpe <jgg@nvidia.com>, joro@8bytes.org,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org, Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>,
	linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
	driver-core@lists.linux.dev, Sonang Patel <sonangp@nvidia.com>,
	Ankit Agrawal <ankita@nvidia.com>,
	shameerali.kolothum.thodi@huawei.com
Subject: Re: [PATCH v4 3/6] dma-mapping: Keep DMA memory private for capable
 devices
In-Reply-To: <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
Date: Wed, 09 Dec 2026 21:47:30 +0530
Message-ID: <yq5awlpisa1x.fsf@kernel.org>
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

Nicolin Chen <nicolinc@nvidia.com> writes:

> Architecture code can require devices to use unencrypted memory. This makes
> the DMA API use shared memory for coherent allocations and bounce streaming
> mappings through SWIOTLB.
>
> A device marked with DEV_FLAG_DMA_CC_PRIVATE is able to reach the private
> memory directly. Add dma_require_unencrypted() that combines the new flag
> with force_dma_unencrypted(), and use it in the generic DMA code. Also use
> "unencrypted" in the local variables that hold its result, to avoid mixing
> the "unencrypted" and "decrypted" terms.
>


I'm considering pulling this patch and the previous one into my TDISP
guest support series. Why not update force_dma_unencrypted() directly
instead of adding dma_require_unencrypted()? That is, why not do the
following?

bool force_dma_unencrypted(struct device *dev)
{
        if (dev_dma_cc_private(dev))
		return false;

	return is_realm_world() || is_protected_kvm_guest();
}


I assume there is a reason for adding the new API, but it is not clear
from the commit message.

-aneesh
