Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935280;
	b=Hly5/EDavnNAi6YV1/8qwbdpx691GnuYzd5/gf0rUKiv4BIO5vY2eoZDcnBn5RLH9jbc
	 kl6zVC0S8UYXBCFg7ZdcrnMq3Csh4qEp/PPk+tF8Bo9fpJ/Arbqz/g8Z+oThlm0+C5DKV
	 S6mI64J09v5NydVb87Rx78DFVZRvTpuiIbTcm0wYnTn1XoZDSuVGaYPz+Jubr66Ta0LKF
	 Elt2gtmFAtPNm7PW5tdhSm/CfVoOf0Dt86IMdd9pG15/yl0xasAXazPEQHagWXboBgFAs
	 okWfDCHbrtftQ/PTL6/yTHNzgjL3CJGc0dukAkeLcFafKPcw02TkqiVuvi4D0TgPV9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hVY4iyqNrPhdW+V/kGJDBbHMzlbkZ0xKk8yw8qXsi5s=;
	b=y1Of3nfB11eVNuRry5b5s9zUqbkJxGHkRztltYg0D8og848gsIm5AgNUpaqD2SjqBYqt
	 dSoNAC5LCakCwALJs19lNf38i+oHWYeudC4boXhMUTVP18drmScBjDNVjE8W7l6pSQDAy
	 8Nf9fMq1phw+mT4aS1YJUIAfxBN6Da2urMMH2Flh6yImpnb4dMQ43mWFuhEN4fRjboyR5
	 ApckqWt54i0ecJnChNK3zCy+7idglIHB1WUUKiB3diBNCFbcWdCBeRkqSTqWwXfYIHN5X
	 Flym5yuIftqs8qs5FAZPsjyttUIkYyz5NSLhuq4F6RIL5sFCOjyuUk5WijsPzOxNVxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1KNumPy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C73BE606A31A;
	Thu, 10 Dec 2026 20:41:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1KNumPy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB0F1F0092B;
	Thu, 10 Dec 2026 20:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935280;
	bh=hVY4iyqNrPhdW+V/kGJDBbHMzlbkZ0xKk8yw8qXsi5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d1KNumPyGJIHGGTE0XxhjuWubhDuR8dCI4I8QIXISl3ujCbLscTLFVNZYBkbwIEBn
	 z+53uOJ0naQXXFKyO3NxmPtg87yJ7MDE8TLdanVhVOLSl8O9JJ8LZp9hmqpccXHUbc
	 N3cHNsDExtC35Zm5+gkF5XvCsJaioXdTeZTNeKmIueRHXv+VZxUvXKceD5VBp06wRM
	 oARP3GpAePMdT1avgbVEoJIeeVomVPMlDcHlROibsGdIDWuWyKYbJvW8+VwQQqrQiR
	 uS8VC8KaiSWG4Y0lnAw0yLNysGsNL31h4/lGaJVT8ecMm/w/A8hbgpdCye7iUAwGRf
	 iB0SxlMn5cr/A==
Date: Thu, 10 Dec 2026 14:41:18 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Wandun Chen <chenwandun1@gmail.com>
Cc: linux-kernel@vger.kernel.org, chenhuacai@kernel.org, pjw@kernel.org,
	saravanak@kernel.org, will@kernel.org, devicetree@vger.kernel.org,
	dave.hansen@linux.intel.com, bp@alien8.de, pratyush@kernel.org,
	ruirui.yang@linux.dev, alex@ghiti.fr, kexec@lists.infradead.org,
	baoquan.he@linux.dev, x86@kernel.org, aou@eecs.berkeley.edu,
	akpm@linux-foundation.org, linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org, hpa@zytor.com,
	tglx@kernel.org, loongarch@lists.linux.dev, robin.murphy@arm.com,
	ruanjinjie@huawei.com, iommu@lists.linux.dev, rppt@kernel.org,
	mark.rutland@arm.com, palmer@dabbelt.com, pasha.tatashin@soleen.com,
	m.szyprowski@samsung.com, mingo@redhat.com, catalin.marinas@arm.com,
	kernel@xen0n.name, linux-riscv@lists.infradead.org
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
Message-ID: <179693527817.1877894.12938326880078839236.robh@kernel.org>
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-8-chenwandun1@gmail.com>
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
In-Reply-To: <20261208024932.2843062-8-chenwandun1@gmail.com>


On Tue, 08 Dec 2026 10:49:31 +0800, Wandun Chen wrote:
> From: Wandun Chen <chenwandun@lixiang.com>
> 
> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
> kdump can omit them from the vmcore.
> 
> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
> ELF headers do not pay the cost of splitting memblock.memory entries
> at NODUMP boundaries.
> 
> Mark the regions from an early initcall, after iomem resource
> registration, KASAN initialization, and arm64 pKVM setup have
> completed. This addresses the boot-time issues reported in [1].
> 
> The main reason to use early_initcall() instead of any other initcalls
> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
> as early as possible in the initcall sequence.
> 
> Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
> ---
>  drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

