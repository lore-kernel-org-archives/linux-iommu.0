Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234240;
	b=NuZYjJByYYucVqQv4skSHyPP/xzPFGtzVFGk2OouKD0ZJC3WpTWA94wnMGXMc+UDaLVT
	 D7bjK/t97oAeQLP5s2kbcHhpuGD0KmId9UFlp3xjm9KvUwk3ANJYTEH3hG8a1FS4z7Xnq
	 FQffiKbEfPK0931zAtX5i2VB0tk/i2GQ2QJbnfxQPACSc1wmZQZ+SvqXoPSe5PTdLKzuE
	 XS2MgLf5zy4C33mmz0TSdEu942Ff1+QYXqpv+aZ3DPnN6PT1iqlPHj3pCnC3X6OmBC7fo
	 8yPqHR5Pw2FzP0YgCvsAWuJJX2LGhvO8fIxJrWiSWYxEqbXROp4rcMWpbToUHMTLUvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234240;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AE8ShWLix3Z+C68396OwyCvAtqgVG3ICGnotPOnzj2c=;
	b=cysnKGSL3/ExTMBCEA5aFYfekpoFzIU9XsH7fVtxwHiGbjN06KOYT00eR1gwRlwYXWA+
	 DCEvbFKUhzvIaIadq0Nom/JMs0OfP7+3U+zZTvYgu/jB4ohbGDuwCITeV44YsZdILFq+O
	 FX37C3yAfwUWDFxuT/1i9LV80XAX5NtjclCXGpOmJ2zMp9OGHQ54941i0rlbpXxZ9LjLY
	 VeMbUDZbu4NY1oNwlb634/iMBgPWhQe3cIKB+Fpww+Tlew7BD+CxBVGPwXc1VzEOR+SGA
	 JxQ69HTZxiy/EIKknX4T+KtSZBPErUAtgFseuETmj8i/loNcnHgrROohypUgFknckWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LmS90gji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 501C5606A31D;
	Mon, 14 Dec 2026 07:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LmS90gji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 497EA1F00936;
	Mon, 14 Dec 2026 07:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797234239;
	bh=AE8ShWLix3Z+C68396OwyCvAtqgVG3ICGnotPOnzj2c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LmS90gji+lYdtQKG5iv+AY1RBBbY2Q5fwPHA8xW0Vx2eOTOPpMhFB3ZvJMerZ/vib
	 7i+fNfDjvtO9tEvjA2SHCumXZOZt4pBG73fQMbkSFDU0M7SDGBtTpai/l7qiml9Yib
	 MFw1LuKUN8SmOSmdqSZVmJVy9ZwkPBaDBPT5xR58=
Date: Mon, 14 Dec 2026 08:39:24 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, bpf@vger.kernel.org,
	netdev@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, torvalds@linux-foundation.org,
	kuba@kernel.org, bhelgaas@google.com, robin.murphy@arm.com,
	saeedm@nvidia.com, leonro@nvidia.com, tariqt@nvidia.com,
	mbloch@nvidia.com
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Message-ID: <2026121448-octagon-guide-d87e@gregkh>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
 <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com>
 <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch>
 <DNJ8QPPJOSD4.JM1R6AHPUH9W@gmail.com>
 <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
 <DNJT7F7P195Y.2582RPGV96IVG@gmail.com>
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
In-Reply-To: <DNJT7F7P195Y.2582RPGV96IVG@gmail.com>

On Sun, Dec 13, 2026 at 06:17:07PM +0000, Alexei Starovoitov wrote:
> > The point is, you need to show the framework is not specific to one
> > class of device. A USB-dongle would show that message passing
> > transports including I2C, SPI, etc are possible. These are seen in
> > automotive networking.
> 
> No. The framework is generic. The ops are what every NIC driver does:
> probe, open, close, configure, xmit, poll.
> Rings, descriptors and buffers are up to the driver.
> igb is programmed through registers, mlx5 through messages to the
> firmware. Both run on the same ops.
> 
> This series has shim for PCI. USB or SPI would be similar shim and kfuncs.
> That's just a bit more code, not a differenet design.

Side-note, I would _LOVE_ to see USB drivers in bpf, and/or in rust, and
strongly support any efforts to do that going forward (and if you could
write them in rust and compile to bpf, that's even better!).  Especially
for USB nic drivers, there's been loads of issues with them over the
years...

thanks,

greg k-h
