Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074652;
	b=TUwmVgkFX3ESfoslwFY05hQR8Nj/TgiKeuw14ERF42IUW1rsyRmenrVJ6spBIlRVnXw6
	 tOt3bWX/O6oD+9mZU3uJt2Ly5Y5Evvh/Npxhmke7pqxPd2mzIkFHcyJG3l80Vw6xvURT6
	 Ouhy6xsMM0p+Btxv4dtoLJFGOfIgn/ZIwZcFoh7GdhDhxpzV23yPuGDqsoyprPOw9dYxl
	 q0/4Xo3ejH5f/68YU0n1Y4i118TMbFAWm4awVyMyduKjbdruWQggbuTwbZgctRYOoP1d8
	 +2OwggDkwrdd4ZA/NLOi0mlkgnkv169+0RO/rGQNHlwe5uyJaL5xj7tT6ptOde902Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074652;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KYYtFmvZpHX2qHYyTEInAV7IuHNtebUGEytP8xzhX90=;
	b=nauVd2fJPdUPSJsGi2q8+r6xzgsGYhuaJW/ehsIcUKXb6rKrC6J3Xm+J6RGXFi45CuUw
	 ZX9fb0Oj1QcZoARDdhwRAo7gjE6JebqHJk+x6rR/cd6Hz56p0yQoV4IvgCxktxrcGkNzH
	 9QFm8QTbajQtanPLMhDwZwrKB2hu19UxfZ4ryVQmEfF2So9UcLbAdDPnQjpXBhgPQgaBt
	 txUg4gloRT9YjW86mQzGRDhBcJmSOSCaXLzRTp31m6ZVnqlj0E9DcpEzikcqyvRiIdj3x
	 sSPJrzGN8iX6WS9MZGi75ePS+INWLDTrA4O7tJ/7SAaA9UabrItHZ8mG8VUGSC7vs7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f0+tPN8w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBD9606A31A;
	Sat, 12 Dec 2026 11:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f0+tPN8w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 578331F01564;
	Sat, 12 Dec 2026 11:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797074652;
	bh=KYYtFmvZpHX2qHYyTEInAV7IuHNtebUGEytP8xzhX90=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f0+tPN8w15rBHJ5/8qnB+9gr6dZQKe0C5dGhHoiYC9N8rzMM9oM4Svey0KIQAy1ep
	 527697UkwwajY8cbhDhaPacBOgrV4R8HcLnFd9MTmFnhLmOyP6iUiNLau/2mP4eJhv
	 ScIG5okCex5x1tCIRJ5eAFZ8sLhPOH44BZHY7pUM=
Date: Sat, 12 Dec 2026 12:24:07 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alexander Graf <graf@amazon.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	linux-kernel@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, diapop@amazon.com,
	mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	iommu@lists.linux.dev, linux-mm@kvack.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v3 00/23] nitro_enclaves: Fix enclave release, command
 retries and the CPU pool
Message-ID: <2026121242-robotics-snuff-4f0d@gregkh>
References: <cover.1797062400.git.graf@amazon.com>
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
In-Reply-To: <cover.1797062400.git.graf@amazon.com>

On Sat, Dec 12, 2026 at 11:13:50AM +0000, Alexander Graf wrote:
> While working with AI on the nitro_enclaves driver, it stumbled over a few
> issues in the code. None of them are out of the ordinary, but they all fix
> legit corner cases that are better to have fixed upstream.
> 
> While at it, I also realized that the MAINTAINERS file is outdated.
> Alexandru Ciobotaru no longer works on Nitro Enclaves. I'm taking over
> the maintainer role instead.

Does this replace this series from you:
	https://lore.kernel.org/r/cover.1794300002.git.graf@amazon.com
or is that still needed as well?

thanks,

greg k-h
