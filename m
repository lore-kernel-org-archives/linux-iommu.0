Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172833;
	b=GmDPBbWeDANjdwnUhB8GNnVfk31AQl00fvUOIRZNlmaanmEwUALEZoZAjncmf9zZJRqZ
	 CxjTQnpcfgQz0P3H3kWp2+b03JPsA1xVlxaRqwCnPelZ0lp6MGzjAOzYeU0z9APC8vbUv
	 vFgECoBlVVN94+Z9ewXyha/6FnFMQwGF6VMuy9/QNGsuJaIifnVh1uTLgyXLnHcVVg3nq
	 9ZA4mNyddcjnOfuC8VGs0xHWVk8+z5bKH1+lMyViGzL68N05xdiBOjyqTokss44bTCAKo
	 XEdtQnlrYA1xURprnMW9mMM3AxQnksyMNhRpUmXvmLs911vsTnWf3FQX2WtbZnGQhfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172833;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=BJZk1HoKw5phE4joR3yB5OCWNcTHge2SJT53OAp2e4k=;
	b=OtO10Fh+EauuXyc3Ohenf2R+XB0Q6vX+P3H/RtQ2rf6TaK/LSHnDuGEty8vMdp5GEG4D
	 T7UDc+hk6Mg3opdtfHQ/zZnqSU/yYotIeEOax6pOCEHoZIRmvH8iFOFJMC5Ibw6OSzlmO
	 dcOz2gE5B+PNxrfY6i3vxP4WSEKOWci9D6fksZH7toioVhTPcxkqlW0mI0GbEuD2Qzmhi
	 rGWQJnmb7/1Y+a3fONK0hmiFGoAJoq5EnLN3jEl38p7J+jRVQs2+zbDnBQjTwhX8sszYf
	 mgdZHVBD1Anjvdibu63ChPmvcU91xF3afg4N/CGD9EAJklAZbDa221T+iKPHclHyKVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=KIjJ9sCe;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 028E9606A31D;
	Sun, 13 Dec 2026 14:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 028E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=KIjJ9sCe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=BJZk1HoKw5phE4joR3yB5OCWNcTHge2SJT53OAp2e4k=; b=KIjJ9sCeU5jh/8ir1LFssjd8Ve
	7n5qP0ZFLK/DSAz189YoLqQZOmHgbJ2WyJcf59/Hh7AiMLv93fQDXfsz74uUorszzAU/O0pUCpCOU
	z4V5N8LHIwFQ9KlkBrcyk19XGGGe3EEHZIkUGXE0ws9qsFH8At6BohkkZb6o+ERJfKMU=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xckkX-004vxk-36; Sun, 13 Dec 2026 15:40:29 +0100
Date: Sun, 13 Dec 2026 15:40:29 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org,
	iommu@lists.linux.dev, torvalds@linux-foundation.org,
	gregkh@linuxfoundation.org, kuba@kernel.org, bhelgaas@google.com,
	robin.murphy@arm.com, saeedm@nvidia.com, leonro@nvidia.com,
	tariqt@nvidia.com, mbloch@nvidia.com
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
Message-ID: <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
 <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com>
 <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch>
 <DNJ8QPPJOSD4.JM1R6AHPUH9W@gmail.com>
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
In-Reply-To: <DNJ8QPPJOSD4.JM1R6AHPUH9W@gmail.com>

> Agree that the set is narrow. The goal is to improve security
> of NICs that are facing the internet or facing the untrusted workloads.
> bpf_nic may or may nor help security of usb-ethernet things.
> I didn't investigate.

I don't know data centres too well, but i expect those have enterprise
grade firewalls protecting them, and a BOFH maintaining those
firewalls.

End systems, devices in SOHO, homes etc, are much more at risk, with
maybe just NAT protecting them, not much more, from whatever is going
on on the Internet.

The point is, you need to show the framework is not specific to one
class of device. A USB-dongle would show that message passing
transports including I2C, SPI, etc are possible. These are seen in
automotive networking. stmmac is probably the most used ethernet
driver, since it is used in so many different embedded system, and
embedded system outnumber data centre devices.

	 Andrew


 
