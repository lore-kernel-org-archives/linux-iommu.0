Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034109;
	b=cg0QIQ1r3hLVHagbHP6hiV1JC3OuqbyrzeCcDqCBVdUZ1amkNzC4Q4bA12U1hnKE02gt
	 05NPDVh6jKciNcqlVE/DrJlPQyBOB/8P4evPb/1PgEnj0dlodcsU6vBM4S7UfxLVYP96i
	 R7CplogiPWYrsEcKgyg5Vz5hqs1+OXFtLs8e3UstUlb3BbmrREPruV3QAdAPhMSNXAlpJ
	 Qsrw7EnOGbU1uGiz8JbWSDvD4cLYiXoIweWsizsMn5pVQiTdSjhNiAF7j0DfNp3BFNtsO
	 kWZDVHwSKIAB/Sn5GIatGc8MerfXdOCkb8urY2lKb+3TW4jHeP2CHyp4m+fLcGBFO+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034109;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=4vlar+lhtAWJZdVm6MvRgA8XHL8Wi3s7fMbTBlvYkTU=;
	b=NFHTqbWsxeOEsfb9mLVu9oHxLMz240AxVTIAMvYnpnaaMhTztMh3QVwFxH0kZ76Mr/Jg
	 rPPGXaG9/TsiNbi9I/CU0iitX9C7y8YwO+MyoCSQxTr7V+l02yOKpgbsPIffjHx6Myfse
	 81OG6vXKyAs9IQ53MSbNPQ5ZE/X5PEEFj+4fNjta0c+lJCyYaH2puLXVYVIzGausjgE13
	 0rN5iBIoB+4ebxrZW3u8DFzw9hqlePAdVwe8Hc6lOHOBleD6yjgHjUxDEAxzX0TMLndy7
	 iNWksZiXjol7DmSqv2TeP8/cvGrkUuPnlI2Bde88dGNZy410/mfJpKL0pDx6h43xnuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=sjyCxIrQ;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDDF606A31A;
	Sat, 12 Dec 2026 00:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDDF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=sjyCxIrQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=4vlar+lhtAWJZdVm6MvRgA8XHL8Wi3s7fMbTBlvYkTU=; b=sjyCxIrQPwPvMm+FScKBXowHEm
	ldRXmi/qVA8WIXOq5kU0ymR4eLEKCubH/pFumOO6LTq5VdAS3HWrJua7gfOaYzfny9bCH51OXOYne
	WT2rM6OV6Q3n/NDq1L/5cZoEzjek+3Ej9YODWHzlGh5Z50UunZAvm3yMMveQUfCJjCXI=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xcAf3-004hPq-EK; Sat, 12 Dec 2026 01:08:25 +0100
Date: Sat, 12 Dec 2026 01:08:25 +0100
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
Message-ID: <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-12-alexei.starovoitov@gmail.com>
 <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
 <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com>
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
In-Reply-To: <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com>

On Wed, Dec 09, 2026 at 03:00:39AM +0000, Alexei Starovoitov wrote:
> On Tue, Dec 08, 2026 at 03:10 AM Alice Mikityanska <alice.kernel@fastmail.im> wrote:
> > I see that the error handling in this implementation is different from
> > the mainline driver: instead of tearing down partially open resources
> > and reverting the "open channels transaction" to the previous set of
> > channels, this driver just bails out (and then the BPF-NIC
> > infrastructure resets the NIC?). That's an interesting idea, so...
> 
> I made it minimal, so the patch series are readable.
> It can be anything.
> 
> > Ccing more Mellanox folks to open a discussion of pros and cons of each
> > approach (maybe the simpler one is worth adopting in the classic driver
> > to reduce the bug surface? maybe the simpler one becomes not viable when
> > there are more features in the BPF driver?).
> 
> networking folks for long time has this philosophy that
> change that fails to apply should cleanly restore the state and keep
> things working. I recall few debates from the past where some
> people argued strongly that it's impossible or very hard to do

If it is hard to do, why do most new drivers actually do it correctly?

What we ask for, is that if you need to allocate new data structures
in order to change the size of the rings, number of rings etc, is that
you allocate the new ones first, and only if you success, do you free
the old ones. That allows you to abort on allocation failure to a
working system.

I don't see why a BPF NIC should be any different.

	Andrew
