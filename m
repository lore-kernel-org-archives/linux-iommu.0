Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093961;
	b=IwFIySe8c0GOZ9k1uMm9BUKYThfURo4Iso2yeVQNmENEBSl+x/6p9b3WE91o+7ZdvWtJ
	 iLqCAFxFBA3zSZrbTCLUbgp2cyancHvIPCLq+g5jhk5heuKdR5BC9ApV9FNy5VJJVDybl
	 FR27qg2Ul1b3HsqC7gxLR33esdeTVw72wpb6+aYhDBMPkL+hPiH/o0faV21IAE51Q/Ih2
	 L0YpS6oBYkOXWadDM6CyEmI0znzmG+Jzho0DnhCXGt8c4vpPORxa/l5w7tadU5GS8zXJK
	 QKio/k06Mn6d6WYb2F9dirZsdLOq0E/OLm9zM+gzQCFCGw/gDNxnlpgCBb1Znt8JQYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093961;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=D2JiOr6mDz1zfA9ru6cqR0QKAwAw68fWgHRBS+xt/mY=;
	b=LOSHgWPNTrQn2d1dFP9VQ6qmv396Ie6OxscxwfHen+lW4n8l0GCCXmalGI7Vj/mXHvlI
	 fmOXVvbGbQo9dWvMqMxqVSjvcboCInV1DgVlHZYxA50fiorskbOdNM5BtzeRuh7CWnlq+
	 a89bfeJeWyQtupAqkPqyNkIG/R6lgMP6AeOrJPFc1DJFZBTCo8Buyyr+fFXI/Fo1833Js
	 nsqzIAx+Hn4t9KSoMjJiWJTSo7R4HqkmFwIqnLafH9pI+ftweN5/1o4KsgQrspixCKlsp
	 cVsgBeTxYrinqztyDvkL5P43Z6wTP8qPS0p/qxwyMb5iclPs5K9+YqH3wgTdv6TmReg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Jr55A8vA;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE50606A31A;
	Sat, 12 Dec 2026 16:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Jr55A8vA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=D2JiOr6mDz1zfA9ru6cqR0QKAwAw68fWgHRBS+xt/mY=; b=Jr55A8vAPD/JTELibhywxl7vPj
	uZYv03rpsPOpjmvcM/Fo9XSl/KjT6tqSLxiLLnfJ/ro/lDRjEAugOL/FXUP5I4OBq+2eP1Clga/mL
	iaQFRDV+ge+UFy4oS5ONwzXu4ud1GXA6iZ2XxCFK3O9KnAjWq4rUX267anE7O6JyYaaM=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xcQEP-004o23-2L; Sat, 12 Dec 2026 17:45:57 +0100
Date: Sat, 12 Dec 2026 17:45:57 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Alice Mikityanska <alice.kernel@fastmail.im>, bpf@vger.kernel.org,
	Tariq Toukan <tariqt@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	dtatulea@nvidia.com, noren@nvidia.com, netdev@vger.kernel.org,
	linux-pci@vger.kernel.org, iommu@lists.linux.dev,
	torvalds@linux-foundation.org, gregkh@linuxfoundation.org,
	Jakub Kicinski <kuba@kernel.org>, bhelgaas@google.com,
	robin.murphy@arm.com, Saeed Mahameed <saeedm@nvidia.com>,
	leonro@nvidia.com, Mark Bloch <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
Message-ID: <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-12-alexei.starovoitov@gmail.com>
 <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
 <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com>
 <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
 <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com>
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
In-Reply-To: <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com>

On Sat, Dec 12, 2026 at 02:13:41AM +0000, Alexei Starovoitov wrote:
> On Fri, Dec 11, 2026 at 04:08 PM Andrew Lunn <andrew@lunn.ch> wrote:
> >> things working. I recall few debates from the past where some
> >> people argued strongly that it's impossible or very hard to do
> >
> > If it is hard to do, why do most new drivers actually do it correctly?
> 
> It's not hard to write. It's hard to test when code runs only when
> an allocation fails.
> I don't recall drivers adopting fail_malloc hooks.
> 
> > I don't see why a BPF NIC should be any different.
> 
> The recovery after ENOMEM is easy.
> It's hard for the other failures. Like when the kernel cancels a bpf_nic op that
> faults in the arena or spins for too long. The driver cannot unwind, and the state
> of the card is unknown.
> Such scenario doesn't exist in normal NIC, since fault there is a kernel crash,
> but bpf_nic has to deal with it in a safer way,
> so it resets the card and starts the driver again with old config.

> There is no analogy to that in a traditional NIC.

Which is an interesting area to explore. Are you trading one set of
bugs for another, or are there less bugs overall? From the users
perspective, the kernel cancelling a bpf_nic op is a bug, even if it
does not cause a crash. The MAC stops working.

You will need a fuller coverage of the API calls in the MAC driver
before you can answer that, one that allows you to reconfigure the
rings, change the MTU, etc, which then gets you into the territory
where you can see an ENOMEM and need to do a role back.

      Andrew
