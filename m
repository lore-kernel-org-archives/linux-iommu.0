Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093409;
	b=qgewFlZM0TQMJPRcVtdti0jhHbnA3rPw1vp5MyMca0vDulCFQh9nAlF0nDoxHp1BYeEf
	 dooW2gwB9cvlZC1Irjnadq1+YpvLuZEEEaRBeGBJPUvgom8Ec59/Qw/sd2yYZzONidqAA
	 04OfK3ZNZRBtm8BEchR5CJ0hWohYF0EfyMbVu+vpBPKNYE8TXBpiW+p/ekRu8D4u9M6Vs
	 QAr8XOKIuHVpGW7OXMEQr73AffYxLmxLjcPuppK6vMbXs8B8W2G589mtgolRMavrrxpWT
	 JxQ8tZal1CkPpVfvnj5EeSpLPozLabclDJWauvm6MpJV7bVnT6mvgZTw3aLEQxoEuzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093409;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=AoqjRln6+UX9YNpRyLI1DDlZ2hhDamZlGs+JXEq2w1M=;
	b=HRendsesf3RsGRwOEAcGy3Mx0W9Ms4lf/ZcUQjNk4gEkBrOT0ehbT/CMEfEZMWKSz2We
	 4uId48cyMhfCTQL50UoN4pWPCikn5m0LuafoMpjxgNHwLE89aop+5Xr0EQ3sPxJ9CzRnq
	 w2EljxSCPN54EAI/TVjlcqmmWT1NnZG440YZZI2BirRY5AiupMId5YkAKThV/q8iMSNM1
	 /iB8G3SbPxoMZ6ScdpIb7v0/eG91ln47LwPcmcsDjtIE5IoA9rdecbz41A/ZyEt6Gkx57
	 lzB0SQwLZFQdJSmH9qtPdxXWYoyQJ65UndFpAPsJUR+Df4jLutCD1racQaB3jmaD86g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=o94oH4e6;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7B7606A325;
	Sat, 12 Dec 2026 16:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=o94oH4e6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=AoqjRln6+UX9YNpRyLI1DDlZ2hhDamZlGs+JXEq2w1M=; b=o94oH4e6VC6FDVh6fJGEDyVAP8
	Kk9Ba3ssyAS+PbAV+/vcuDceQ/6o6Rt2n+TFkda0rEyocxfi9aTvKxi8Wo1bfwT/jtO46QeGRmTQC
	6j0HXUrJJveTKl9bViLDFEOPCGwdqJZgYqR3G5Q3zQI5F4ep6Y4lrgLeBoQZd8TCk/NQ=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xcQ5O-004nyO-AW; Sat, 12 Dec 2026 17:36:38 +0100
Date: Sat, 12 Dec 2026 17:36:38 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, torvalds@linux-foundation.org,
	gregkh@linuxfoundation.org, kuba@kernel.org, bhelgaas@google.com,
	robin.murphy@arm.com, saeedm@nvidia.com, leonro@nvidia.com,
	tariqt@nvidia.com, mbloch@nvidia.com
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Message-ID: <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
 <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com>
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
In-Reply-To: <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com>

>   the log mentions                               commits
>   ---------------------------------------------  -------
>   use after free, out of bounds, double free        ~185
>   NULL pointer or another oops                      ~190
>   lockup or deadlock                                 ~45
>   all fixes                                         2136

That is a good start, but please dig deeper. Are these in the packet
path, which is what you currently support.

> > How do you plan to control the medium? Are you going to add a BPF
> > binding to phylink?
> 
> Not in this series. igb and mlx5_core don't use phylink.
> mlx5: the firmware owns the port. service() reads PTYS and calls
> bpf_nic_set_link(nic, up, speed).
> 
> bpf_nic struct-ops can be extended for a card with an external PHY.
> It just wasn't necessary so far.
> I suspect phylink, phylib and sfp will stay in C.
> bpf_nic will interface to them.

Without statistics about the bugs, you cannot say you are addressing
the problem areas. I also don't have statistics, but i do review a
number of bug fixes, and my gut tells me, they are not in the packet
path, but everything else.

I do expect phylink to stay in C, but can you provide a good interface
to it which reduces the number of bugs in the glue code?

What about the NIC statistics via ethtool? Are there bugs in that
code? Can your solution avoid them? And the other ethtool calls.

> > Driver writers always get flow control wrong. The bugs don't cause
> > crashes, the hardware just does not work as expected, the wrong
> > packets get dropped on overflow conditions. How will BPF help with
> > that?
> 
> If you're talking about fw bugs, then bpf_nic doesn't help, of course,

No, ksetting_set, set_pauseparam. The MAC driver needs to implement
these cases. And in general, those MAC which use firmware are more
likely to get it wrong than those which have Linux driving the
hardware.

Also, most MACs don't actually use firmware to drive the hardware,
Linux does. You happened to pick two which do, but that is not a
representative set. Maybe get a LAN78xxx based USB-Ethernet dongle,
and something using stmmac. That will give you a wider range of
hardware, and allow you to explore areas of a MAC driver your current
hardware does not have. You can then decide if bpf_nic is really
addressing the areas of a MAC driver which cause bugs, or the problems
are elsewhere.

	Andrew
