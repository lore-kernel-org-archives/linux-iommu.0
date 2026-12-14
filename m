Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260077;
	b=2HDPPTK8zeGQlMSHB78+d7Tiw0ajONr69IfhnikQjYVTPwPNFqNcjP1uazlZQi+7eEFD
	 9hHasQA2Y31e5c+wMQKKsnJq1YYYHWn6/kvXHcZNcpx0SUH4cSaX8Ks4Oas3ee8YH81I2
	 HJews+drrioYY8TW9W1T/DnAOYqfo+t9T5MljQ6t9offYkEko0n7+6faOF+fIWLHp2QVf
	 zGdqyJ8BnddAH/7/21kwPVZUdG59sjf9JY0qVpacvKKNnaCTpxE/B9QbKv3ZgawVqQOEB
	 OBwadDCty67smONlEfh4q/cvf7H97/HsFWpOouESzMulTlAhQlnfft/tq78CJBd8vCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260077;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=3ysfh6GFqfEe3Ldo41GqSLwdaZztuAczJGVLNMEeB/s=;
	b=3tjXG4PqYL7zD9G5/FP59r9VEZQ9/ryKwW34l2ljDbxYSMOjkp0oDH186j5o9xCMBvLO
	 KcSB2lsGnQyITwcVEPGrA7Y2HPS/gSgWCw1G7mK4WJncoS+CgZlwvu4G0ufTKX+qmHRSD
	 lt9bKRY0wnomxG75FfRsZrcHZqzV7Kua5EtEouPDq0NL/0jjdgs6GJ4DSBJ//tdHLg/aZ
	 R57rYf7/5aS1MV3viKxb5S9RIoSQrKTXp6JrygXCw9GTEhuKsvsRimjcL8cWSF+i5zBgT
	 PqB2ZwHE2jVR9jdX0OJieb8jrbCaWoXEw4PK93fhEQ0cdtv1utYGy/ibRp4I+ODJLhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ZAPNIoVu;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A18606A690;
	Mon, 14 Dec 2026 14:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A18606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ZAPNIoVu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=3ysfh6GFqfEe3Ldo41GqSLwdaZztuAczJGVLNMEeB/s=; b=ZAPNIoVuvEwQUhkAOQVsKVHPDo
	23A4EW0k7vCTI+bkr7AaZS5HcZk+rBSonf8FoKOeS3Zy42h6HyaDJqo7nOm8Rb4R7oB8wiRmJYLpS
	hzgMFGeNtMDAeWf2Vvt5v09d5IuxdOV8AIjsZ/qkagc6a7Td9NCIrnM39bPiwEZePSj8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xd7Ri-0056Pa-7a; Mon, 14 Dec 2026 15:54:34 +0100
Date: Mon, 14 Dec 2026 15:54:34 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, torvalds@linux-foundation.org,
	gregkh@linuxfoundation.org, kuba@kernel.org, bhelgaas@google.com,
	robin.murphy@arm.com, saeedm@nvidia.com, leonro@nvidia.com,
	tariqt@nvidia.com, mbloch@nvidia.com
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Message-ID: <6649f3b9-9e0a-484e-8d2b-f4466cd0fb13@lunn.ch>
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

> That's an argument for bpf_nic. Nothing in it is specific to data centers.
> A PCIe NIC behind an IOMMU in a home PC is no different.

But why a PCIe NIC behind an IOMMU? That is niche, look at MAC
drivers, only a few have this.

> 
> > The point is, you need to show the framework is not specific to one
> > class of device. A USB-dongle would show that message passing
> > transports including I2C, SPI, etc are possible. These are seen in
> > automotive networking.
> 
> No. The framework is generic. The ops are what every NIC driver does:
> probe, open, close, configure, xmit, poll.
> Rings, descriptors and buffers are up to the driver.

I've not looked at the code much yet, but i would say this is the
wrong model. Why do drivers have bugs? Because driver writers write
code, rather than us existing, well tested and debugged helpers.

I would say the framework should have an abstraction of rings,
descriptors and buffers. The framework should allocate them. The
driver then just needs to provide a set of ops to write a descriptor,
read a descriptor, link in a buffer, unlink a buffer etc. Take a look at:

https://elixir.bootlin.com/linux/v7.3.6/source/drivers/net/ethernet/stmicro/stmmac/hwif.h#L167

stmmac supports a few different generations of hardware, each with
different DMA interface layouts. So there is an abstraction. The core
of the stmmac driver handles all the allocations and frees, and it
uses these op structures to interface to the hardware.

I would say, bpf_nic should be similar. Let bpf_nic do all the memory
allocations, handling of the rings etc, and just call the driver
provided ops to interact with the hardware. The amount of driver code
goes down, there are less bugs.

Changing the MTU is then mostly a bpf_nic problem. It can allocate the
new data structures, use the ops to stop the DMA, wait for everything
to drain, unlink the buffers, rewrite the descriptors, call an op to
let the hardware know the new MTU, set the DMAs going again, and then
free the old structures.

I really think you need to study 10 different MAC drivers, see what is
common, and put as much as possible into bpf_nic. Maybe it is C code,
maybe it is a BPF library shared by drivers. It does not matter, the
point is, making the drivers smaller will reduce the number of bugs.

> If you think the design is not generic, it's on you to show why.
> Which part of it cannot work for which device?

I think this is an interesting research area. How do we make Ethernet
drivers less bugs. BPF with its guarantees of no out of bounds access
is one part of that. But there is a lot more to it.

I think more library code doing common things is another. We have
already seen that in action. Back to pause/flow control. For the MAC
it is basically two bits you need to program into the hardware. But
the logic to get to those two bits is complex. I only have guess based
statistics from reviewing drivers. But any MAC driver not using
phylib/phylink is 90% likely broken on first post. The phylib API is
not great, it does some of the work for MAC drivers, so i guess 50% of
MAC drivers using phylib are broken on first post. Russell King looked
at the problem when implementing phylink and put all the business
logic in phylink. The MAC driver just directs the ethtool call to
phylink, and phylink provides those two bits at the time they are
needed. As a result, i guess 90% of MAC drivers using phylink get
pause correct on first review.

We need more similar analysis. What do MAC drivers get wrong? How can
we take that code out of the driver writers hands and replace it with
a well tested library which is hard to use wrongly?

> > stmmac is probably the most used ethernet
> > driver, since it is used in so many different embedded system, and
> > embedded system outnumber data centre devices.
> 
> You asked me to look at where the bugs are. In the last two years mlx5
> had 47 fixes that mention a memory bug, ice 22, idpf 16. stmmac had 6.

Which is interesting. What is stmmac doing correct, which other
drivers are doing wrong? stmmac is actually poorly written, and
ideally needs a rewrite. Yet it has less bugs. Why? What can we learn
from it?

> stmmac behind an IOMMU fits the same design. Without an IOMMU a wrong
> address in a descriptor corrupts the kernel, whether the driver is in C,
> rust or bpf. That's a limit of the hardware.

And this is an argument for having an abstraction over the descriptors
and buffers etc. If you model it correctly, the BPF checker, or the
rust compiler won't let you put wrong addresses into the descriptors.
Looking at rust code flying around, getting that model correct is not
easy. I assume BPF is the same. So we want to do it once, and then all
MAC drivers should share it.

    Andrew
