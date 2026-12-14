Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264414;
	b=ljLkdt58TSEzlM0CulGBRvPSf8bLOYUMKCjBBNikTBqOcmtEUfKLBoNmydSh0qLR/WD0
	 buKlQwDF2P9BNLaq+Iem4o6yIg+ym1ljQAZGjMDb0nC9jIbSXgIfMWqonpjsx3S7xti1f
	 AX2ftMh+cKIzETl2iW8SR3Co8bQKEv/ol0rAFePUMvY7PM6BNm5V6aaRHk0atJvd49krq
	 QOyXRW3mHCcZgP5+N1n1TCu4wfCYejh7lAVflTiIKd5gsozyP8J3zRHa7U1eiVp5pRMJH
	 05jYaBDz/w9PRUycZhrn4wm4H2BO3T5ik6ZPZIb5++sO2S2hkqd2EYZ63GL5zFqnNGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264414;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=H7Uj2zftozmG3SIP+uHPFecgXX9mhJKcpl12Z4gWynM=;
	b=B4xTh8FHiLxGPrS7BUEkBZxPND4BbF6HGj88w+grdm6Ij9kJCKZhW9k20yfJCOnv6zit
	 Gxqx7iFnk6Zb0nKpZ3t/kggo+/gigvj6lgWQbReyXWV973gvdXk4V737PIigcuq2LICp5
	 flEK8++VtuibYGBlCz922WH0wJndC4wqOylOxAewIp4+UHBTUBFNNDExutJwnHBJjvEjG
	 8EAP5ZdWhhYdoCnOmhAsusHBp1h0xDdjnQ/wyY/ogZErqT2nN8jfL6qTMQIw3pbHGmE2Q
	 X2cRxY8PanJRdrsZ6jBsB8ACyVTzE7Qi1DHxVMJFxuyM1MshuIDmPioVRJVKi4sQluw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d3BF/Dpj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A2B606A31D;
	Mon, 14 Dec 2026 16:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3BF/Dpj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECBF91F01565;
	Mon, 14 Dec 2026 16:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264414;
	bh=H7Uj2zftozmG3SIP+uHPFecgXX9mhJKcpl12Z4gWynM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d3BF/DpjH42Oxg92TvZfJNyHuMlEdAw1yOGStBviKXxMl79osF7W6xuHfR8AuEIwM
	 /tCHHAbjGsxBVDRnqMx9zJ/girrknlsMrGX7Nx8MDDG3LFeLMFxLSZLnz0oqqFY1gb
	 FxNdDLyyDDSsfxqcp8GkB/41/m1aPWZWuAA0iFp3C60LtQIwwn2yAsoRW393upzYI7
	 irRv5IVLMYYERf3aqnxHhk4i6LpkUMSz3WpDeCzvwgvHi6taDnGkAu7ddwzwJhT5q/
	 EEzBaSD5BrT9c/xopz0OP7pL+wGjjSmrJhxhs2O31y5fVRcxIjNPiYulDexR57L5AD
	 BDlKsU/kQvH5A==
Date: Mon, 14 Dec 2026 16:06:49 +0000
From: Will Deacon <will@kernel.org>
To: Mostafa Saleh <smostafa@google.com>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org, joro@8bytes.org,
	robin.murphy@arm.com
Subject: Re: [PATCH v3 0/3] iommu: debug-pagealloc: Small fixes for corner
 cases
Message-ID: <ayAUGUp6sZXZdB5u@willie-the-truck>
References: <20261208173247.2014377-1-smostafa@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261208173247.2014377-1-smostafa@google.com>

On Tue, Dec 08, 2026 at 05:32:43PM +0000, Mostafa Saleh wrote:
> Small fixes for iommu-debug-pagealloc, for overflow checks and
> a corner case with physical address of 0.
> 
> The first one flagged by Sashiko in
> https://sashiko.dev/#/patchset/20261111185931.94882-1-griffoul%40gmail.com
> The second one was found by AI while reviewing the first change.
> 
> The third one is suggested by Jörg on v2.
> 
> v1: https://lore.kernel.org/all/20261130164628.3170884-1-smostafa@google.com/
> v2: https://lore.kernel.org/all/20261202112047.509228-1-smostafa@google.com/
> 
> Mostafa Saleh (3):
>   iommu: debug-pagealloc: Fix overflow checks
>   iommu: debug-pagealloc: Fix mappings starting at phys 0
>   iommu: debug-pagealloc: Reject unaligned ranges
> 
>  drivers/iommu/iommu-debug-pagealloc.c | 23 ++++++++++++++++++-----
>  1 file changed, 18 insertions(+), 5 deletions(-)

For the series:

Acked-by: Will Deacon <will@kernel.org>

Will
