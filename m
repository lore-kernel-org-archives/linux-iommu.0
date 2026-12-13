Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168592;
	b=KP2Z3AlTjPA3uIckqH07MAPZKT3mut9rQbId0EBpTdgIGRdSSn29hPP1sMmyPNDsu030
	 kle6qiQvpZQhQjPjMUqSXyQWeCM7/U+Ex725uCLJ23oTiojd+Gk2c9hBCFfvO3QUOV70F
	 ZD8KQ8xxUmq/p0cx1Jd/YTRL83OX+nzhEv2rZKTNbhxKFQKGvPQJxd/a4DNW5cjMVZoYn
	 /Xt30JLEHKIUT+kOdGmo6RWnQjEMOMxrIBe0w6f6cW5QwJoaIgqW6lxi5YUG8zSfyE5i+
	 C9syQKcX7waD/i5zuripVE2oeIwfk7WXoU23CqkanoG7n9oRKS4mZ9mYwjT22cMe76g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168592;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+Kc973iCUCMyexOSoHPeSPEI3ErEROuDUwJkH6EXf9U=;
	b=cvyUDV8hDpeN0rFACzKWCZHEqzAK3/3YTfjBqCL9LNghdrV9JM76pg7miuVFYetBBZ+i
	 lkNm9Db5Gbv41i3vtqrg4oiSItUiZkD6WapnkyBLV2v1QdnRE500LViRQLr9e6CVPGJII
	 jfTLl5AyqS1F32v4Be1+jyh8TksQSBK24R9hGTjrDlXkr9r2hBGfRcND98r0lzdYTs9Xh
	 r73glDgUJiMp26dSSrQ7gyc0KeByLOyj3Pet9l3OUSfmqunJj8m9cAU2CM3TrytDHvzE0
	 fht8J7Lt0LDz1E+LLw8bi1at+hcIN0qFl/BzUmBcI+xBvAJnJCv5WQaZDUVJ3OjCWvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FB+lsi1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A80F606A31D;
	Sun, 13 Dec 2026 13:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FB+lsi1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E1461F00936;
	Sun, 13 Dec 2026 13:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797168592;
	bh=+Kc973iCUCMyexOSoHPeSPEI3ErEROuDUwJkH6EXf9U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FB+lsi1zbHD6zAdfXqzPle6efVNV9rfrJ2UbUZv2E6T9iw6ccqhezsp99wpLgQfXC
	 8OTImB6/Yvh1YsHEV9en0OA6BlPcYBrpqfBDmNGTJLozyy3Ghv0HjOaUbfBpWLKvyb
	 3QSyD3L6vP1zc8nXGhkDaATIWkLn9rLhBEiRIzPM=
Date: Sun, 13 Dec 2026 14:15:16 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Alexander Graf <graf@amazon.com>
Cc: linux-kernel@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>, linux-doc@vger.kernel.org,
	iommu@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, nh-open-source@amazon.com,
	linux-mm@kvack.org, Jonathan Corbet <corbet@lwn.net>
Subject: Re: [PATCH 00/40] nitro_enclaves: Add support for Nitro Sandboxes
Message-ID: <2026121356-doubling-duplicity-97ed@gregkh>
References: <cover.1794300002.git.graf@amazon.com>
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
In-Reply-To: <cover.1794300002.git.graf@amazon.com>

On Wed, Nov 11, 2026 at 10:41:45PM +0000, Alexander Graf wrote:
> Nitro Sandboxes [1] are a new EC2 feature that build on top of the
> technical foundations of Nitro Enclaves - an EC2 feature that allows
> you to spawn a virtio-vsock-only VM sibling constructed out of resources
> donated by the VM you execute in.
> 
> Nitro Sandboxes build on that concept and the same hypervisor interface,
> but add the ability to implement virtio devices in the parent, run vCPUs
> oversubscribed, add device hotplug support and allow to spawn a sandbox
> without attestation, but shared memory. They also boot a full EC2-like VM
> that runs with a UEFI stack and executes the EIF-wrapped kernel as UEFI
> executable.
> 
> In combination, Nitro Sandboxes provide a way to create a confidential
> compute VM for almost all workloads, but without the biggest gaps that
> other confidential compute offerings have: The parent has no timing
> control and the parent also has no control over the base device model,
> such as timers, PCIe, UART, etc. All base devices are implemented in
> Nitro.
> 
> This series adds parent-side support for Nitro Sandboxes to the
> nitro_enclaves driver.
> 
> This supports adds a few non-obvious technical foundations:

Can you redo this series against your fixup one?

thanks,

greg k-h
