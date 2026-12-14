Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264427;
	b=POKJWWqScYhERYh3T73OUU1Xqus0gzT6653Wtj5tIy9Zg4eyTAdXae+07iylEKJM/hKd
	 Q+1Z4OM7/hMCKmsPjgyf59G0GvtBDo/Sjaj2GkeCY2+RnYvros0wCE1qmJcXgu+lWCanR
	 vS4jRaDimKQEZJCyP9GkLYFszhWlwjmvXqM22XvMwXbKi3QUDPtxzRqn0XbWVrk2ZM4h+
	 Mblgo2aNUdLJEA2gfESzwkiaqpk/8rPwQeF+buFrx9qpEuJsS2UebzBWbKy9nizB011an
	 33iqd+6SdygyLhszyz+zTlqLcW3gH4/1EOPAVajlMVLXfTVdGMaGdw9+jAXhbJZwMaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264427;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jUNvVrKNx/2JjKkXcRclTBSZsUDdqAG5QAc5W+fq1uc=;
	b=5MSIs4RPIRbCidtVY1u28pP3C4LCCcAkvxJ/w261tATKuGifPADWCRcugvIYgYX2Kt14
	 A+22LFdXVY8Jy7K30MY+2hVMlwYk0Yf+HDcOgQzLsJJWSUrJK00Lvk6sXHpC/gYWLrSK4
	 4hxBv6fkadUNzE1ey+aCtVHungY5BMmKJTv9mtpdkwxwBvX1SUHYCaEXfJjk+CkHe4Uhv
	 wt/vz/Io4oLJ3utahRnSzmfHFSwz66rIll5VuAzeXS9V3Lj6lVl7GdEbuGlcDszFHOlOm
	 F2m20zRBFSv7NAtxa0jPJua3u10YGQ8BZSG2wP8I1d89/RnbR9R8m3BWmHFkD4eH2dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elxQF2To;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C33606A330;
	Mon, 14 Dec 2026 16:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elxQF2To
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB781F01565;
	Mon, 14 Dec 2026 16:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264427;
	bh=jUNvVrKNx/2JjKkXcRclTBSZsUDdqAG5QAc5W+fq1uc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=elxQF2TojaDQEPBgtGInE0GPq4zkLl0ZkoYWsNrvREO3vF287emtMeiqL8if1G+J7
	 saSp46KYF/bcTSljY732wmR8rPke6aQ9L9QtK9ip1fI39pgTzRZw+olZRuAp8A95yp
	 uMlEu7jEnCSVJCGQEom5XHnFtFInQmC3OIUmB59KMPVqheUi/1y52Z+AsLm3ybknYb
	 AkNxl8Ek5gvkFj1zdDb/hLfVasUNG9EnQy44JuAsI5/lh+79z2PL7fAMgDZ9dNaHw8
	 NfYmqfniBXAffdljGV8KChuLVW7JhcWwBHVRVHTSCtl33vnNAcZl2SxAbtmRNw2EYH
	 M7JsnJApS3NxQ==
Date: Mon, 14 Dec 2026 16:06:59 +0000
From: Will Deacon <will@kernel.org>
To: Cunyuan Liu <cunyuan.liu@cixtech.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com,
	liviu.dudau@arm.com, robin.murphy@arm.com, joro@8bytes.org,
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	gary.yang@cixtech.com, fugang.duan@cixtech.com,
	daniel.almeida@collabora.com, aliceryhl@google.com,
	p.zabel@pengutronix.de, daniel@fooishbar.org, akash.goel@arm.com,
	karunika.choo@arm.com, lukas.zapolskas@arm.com,
	chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org, cix-kernel-upstream@cixtech.com,
	robin.wang@cixtech.com
Subject: Re: [PATCH v4 1/6] iommu/io-pgtable-arm: Support PBHA bits for
 AArch64 stage-1 PTEs
Message-ID: <ayAUI5iDhXGD_vRi@willie-the-truck>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
 <20261208094420.1363742-2-cunyuan.liu@cixtech.com>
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
In-Reply-To: <20261208094420.1363742-2-cunyuan.liu@cixtech.com>

On Tue, Dec 08, 2026 at 05:44:15PM +0800, Cunyuan Liu wrote:
> ARMv8.2 AArch64 stage-1 page table entries provide a 4-bit Page-Based
> Hardware Attributes (PBHA) field in bits [62:59].
> 
> Mali CSF GPUs (drm/panthor) use ARM_64_LPAE_S1 page tables and can use
> PBHA together with GPU SYSC_PBHA_OVERRIDE registers to control the
> system-level cache (SLC) policy per mapping. On SoCs such as CIX Sky1,
> display and other bus masters cannot access the SLC, so GPU mappings of
> imported dma-bufs need to bypass the SLC while keeping GPU L2 caching
> enabled. Clearing IOMMU_CACHE would also disable GPU L2 caching, so
> PBHA is needed to override only the SLC policy.
> 
> Add IO_PGTABLE_QUIRK_ARM_PBHA for ARM_64_LPAE_S1 (rejecting it on
> ARM_32_LPAE_S1) and define IO_PGTABLE_ARM_PBHA() and
> IO_PGTABLE_ARM_PBHA_MASK in <linux/io-pgtable.h>. Reject non-zero PBHA
> bits in arm_lpae_map_pages() when IO_PGTABLE_QUIRK_ARM_PBHA is not set.
> Keep these definitions in <linux/io-pgtable.h> instead of
> <linux/iommu.h> because PBHA is an ARM-specific page table attribute
> used directly by io-pgtable users.
> 
> Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
> ---
>  drivers/iommu/io-pgtable-arm.c | 21 ++++++++++++++++++++-
>  include/linux/io-pgtable.h     | 13 +++++++++++++
>  2 files changed, 33 insertions(+), 1 deletion(-)

We can't really support PBHA, as we don't have a clue what the bits end
up doing and, even if we did, it would be an SoC-specific property that
would need to be described somehow by firmware.

Will
