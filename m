Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261049;
	b=0xY6v+Mn2MYCo30O015vB1nytHAM0XIKE2yaBvINGbeqibbpYC5JeZBT0RSalsOF7RgM
	 0MNk1V+CQidEW0dgHKIUQdBCEjwZbmxlgwJ1I7zH0ie9XuxLtqLcg+uIcRBDbXJJ7gPyZ
	 uyHGmmWrHl98/1+7E2HA4+/krZmjW2aBXhFk99O43krLqnf4s3OP8M7paGTefxNizejye
	 29P0GIUFgArAS9iB1whpgNkU2vXOIF3SK/7BpAL+Lnxp0P5TNmKshtlhc4TF4+1ehcFmr
	 9IGwwmPyG2wTOO2C94OcQa744+inJmCa66ahBxEerS4jecwT1Vu2Tvgj7RFK1s9HYaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261049;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jqHW/gUVhJUBPP4KXRi2RP6Qcy2SsyliIIPBgjCh0H0=;
	b=VeZ4vJ4ZEHbobBK2pJp0WpCmoNfNctHHq2hAaGjogBTNcWDaBY4Q94L3s2U6QlzGICmT
	 vT1mWp8bPdKNpWIVo76fPDrwpcORdfZvKq12vfzkGNgCw6PDmY8nporahMhz7t1HlhwMf
	 ymAC1B+Ea8Gh84kAcEqtpX5pzh63XLTTi7Ad48QCiHj0BO5SYwvzaln9lLJ2txaM+MZqs
	 H2p8COIxRO8cz6P3rHCRj+SoBTPQSrOxnJBP/q/HC6yqo22PCXAX6D0P3FIVIaGnwYjjg
	 NWNyBsO/TuGUsFLa46rrZoVb2FB5yir8hqZj9RfsrsntTjQ6Tlk5p9MfcAmQQP6dPeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bGn0H6o6;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C61F606A31D;
	Mon, 14 Dec 2026 15:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C61F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=bGn0H6o6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=jqHW/gUVhJUBPP4KXRi2RP6Qcy2SsyliIIPBgjCh0H0=; b=bGn0H6o6hyWaAa4ZyYYesKNDE3
	tpPuSQDLWT5WV2jA2WBeW/kQOh10yjPZ1WQ2zSarRU8kyw0gSUii6FQa+KiyWmLJOtWxMlS8aDmmM
	uVIu67+QpDD1qlxOYlPm9LxQuXJsqVyBUcgvMyTXFg2qyNj/ZeL7FRHyPGgUPDPQI/08=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xd7hO-0056i8-6Z; Mon, 14 Dec 2026 16:10:46 +0100
Date: Mon, 14 Dec 2026 16:10:46 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
	netdev@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, torvalds@linux-foundation.org,
	kuba@kernel.org, bhelgaas@google.com, robin.murphy@arm.com,
	saeedm@nvidia.com, leonro@nvidia.com, tariqt@nvidia.com,
	mbloch@nvidia.com
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Message-ID: <cd36e29b-5a97-482b-8ae6-e00b3ec11564@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
 <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com>
 <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch>
 <DNJ8QPPJOSD4.JM1R6AHPUH9W@gmail.com>
 <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
 <DNJT7F7P195Y.2582RPGV96IVG@gmail.com>
 <2026121448-octagon-guide-d87e@gregkh>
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
In-Reply-To: <2026121448-octagon-guide-d87e@gregkh>

On Mon, Dec 14, 2026 at 08:39:24AM +0100, Greg KH wrote:
> On Sun, Dec 13, 2026 at 06:17:07PM +0000, Alexei Starovoitov wrote:
> > > The point is, you need to show the framework is not specific to one
> > > class of device. A USB-dongle would show that message passing
> > > transports including I2C, SPI, etc are possible. These are seen in
> > > automotive networking.
> > 
> > No. The framework is generic. The ops are what every NIC driver does:
> > probe, open, close, configure, xmit, poll.
> > Rings, descriptors and buffers are up to the driver.
> > igb is programmed through registers, mlx5 through messages to the
> > firmware. Both run on the same ops.
> > 
> > This series has shim for PCI. USB or SPI would be similar shim and kfuncs.
> > That's just a bit more code, not a differenet design.
> 
> Side-note, I would _LOVE_ to see USB drivers in bpf, and/or in rust, and
> strongly support any efforts to do that going forward (and if you could
> write them in rust and compile to bpf, that's even better!).  Especially
> for USB nic drivers, there's been loads of issues with them over the
> years...

I think rust or BPF really would help.

Some background for Alexei. A USB URB, the unit of transfer over USB,
is up to 64KBs. So USB Ethernet drivers pack multiple frames into one
URB. And when the last frame does not fit nicely into the space left
in the URB, it can get split into the next URB. There have been a
number of bugs going off the end of the URB, etc. Having a model of a
frame and a model of a URB which implicitly does all the bounds
checking when moving frames into and out of URBs would reduce the
number of bugs. And it should be library code shared across
USB-Ethernet drivers.

Maybe you need a core bpf_nic, and a number of libraries on top of it,
one for memory mapped rings, one for USB URBs, another for SPI
transfers, etc.  And a library wrapping phylink for media management,
taking most of the code out of the driver, which is actually mostly
boilerplate.

	Andrew
