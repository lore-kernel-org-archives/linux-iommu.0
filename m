Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185829;
	b=UdasK/vGOajlJlh3izYU3pYac3XMnO/YY9clHCW07XaSxlAKA3DVzs1fLb9ID0BiZEre
	 ouo1KDWdTXFYDPBFKg7QSqMj1/RlKKk5L2gqbetQx8lwt76uPRxPi2Aw1aQfNNajzHwvS
	 PG0/b8xMV2mLV6GFXYOO0tW+4kKrO9nEGigznWHPejnG9CeI6oWCuLk8mhdYo3avTMMbo
	 I1rDPFGYZ0e0uJMOlH16eBmyFQXB+Ylym/WmHbNenO72dvDEbI9tnES3zJA3OuaCOCet4
	 IZgRO60QNuDawjqjDqabN50eXVfJ3/WR2Duv3K3UhKbHQuvj97iSXpdXE1/3EjKflhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
	b=kMcq8j9qYwwQeMCy+oDwDtHVlusHXPgiOHfFeijEwodAVemZGPMPuMvDL7Oh0BfxjOav
	 FK+PVzKuCkpNsBQ3RxNKRZcvXxQqzXqOT0VxKg9d7dHYnJDI4H9eFWnimu/H3xj3ihHE3
	 1MhL1L82eBF57+Qnc6kemol5GkJ9o0smfAcFvIq8CxOT59aYbn7NL9gGS4DKG1zYJX5hd
	 1tocMV5GBQELTyWPKwRnrye88EMQewTlOqCzS/W0pnIWjpozUMwle3lmRiBE+LYWiSdcd
	 QDmdtCa52z7jkqTpKk2rmGvhFYHq3j//KJaV4YvIcWFdB/DGr29evLU3djrMGqVb+Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhRKUKaQ;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2972606A31D
	for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 18:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2972606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MhRKUKaQ
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1649627a91.2
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 10:17:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185828; x=1797790628; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
        b=MhRKUKaQNGMzqEuaUnvvGamTAB9byQ9K9UTH1awBMJEcqlEUq0ME5DX7XzXru+d4w/
         MrRTvORtLCkZMdGvR+nJfLAugyx7O1pzTTA61qFG+0WtcBpKGDPAz1D7mljk6jIVl3+P
         bRmCqnSLOn1hew9+vglGJzylR3InxISLPsiG+QwAktWDCezOz8wgJ6iFmjpJoDOvyuei
         zZERvb7pDsICOH+rsENHKTFI2rEWxU60TyzAUPJa+6NZqSbUhFN7D6gTPAYYSlnUhJ5j
         Bcy2/w6wKFjKbiZIIFh5WLaUPtLZsx8GYseqbovHtLZE3IZ5lG3aGTyE0f4mZl4U+vny
         0ndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185828; x=1797790628;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYqXW1G/Jsu033SsVOWquMj6I8Q77EkatmG2uxBY0SA=;
        b=jgn/tJzWi/fyYwBV29WFKI6bv0pgzfbwN43mn4PGcyvZzkDctnwobcAg7UeA+bqI5R
         aSGSYweIDBOpvx0fLJQxIAKjkNfgv6g8jgAV5xfj9w9QUad8a83G7V8SjZUfW2oKD/Dq
         GKUo2gvqvMxKWcBgFEBxGDOJHHT4vBoQNIUNtVffFtiG8V3/PwyZaQlhSkbbHR4ER10X
         7sbD1zQpOA91wxFANgy6bDouCB1hgOfKlbX9nklXxg6o96xhaKy7VPgW9zcIbNJy9xXV
         0xR45RVkVzKaM3BguHLA89V6k7yrAgo6q23hBY20bQZVTktUCTJMoGg+DKKOK40RhAmJ
         qo9g==
X-Forwarded-Encrypted: i=1; AL+hErHIpE9G7mlYpUUjvov8/Ox7z8s0swSk5LOE5rB0ZuCxDcpFr/DFV666W4ODMuKGjmBwTt5whA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGkVjluqNk1t3hqabeYxeyCEE+59HjC0f5n9vD+bRojW8EpUR7O
	sokzkVfBT00Po1iiV6VwazjqkApFuwwAPpDVDbO66zSlbG7Fi0RDTnsr
X-Gm-Gg: AZFdTZexHO08lYPjXIQku3MImQ3MvrqMP8axWW8vRPvIA8Qm0NVirZGeFT8TtgOFBdO
	isc7uU0OHqCz4TZyIzftZlX+BfPh3UCbBgfeY79DWS/IICUDkmUSI216ZqPQw9QCZFXf5A597MD
	j0iblXAtVABhJ0tATzukyWYwIikzIAF4b+zr2Qr9YFgTmsUpGhCGaLzrqyoey6Vua2N6RsaenKJ
	QFh45uy66bGrYU3BE3cvp8kEIuEpRVEgEM4jgrgcWUjAcU+UI8eo73PEJlNJPZeeN8qOraqIqST
	4efC8Eoe/PCZ0WypGTo9jhzVduWtgQsK9biXbtZJIsJtbKYjakeYfZ9BhdUilMLCt4VE/NBOMnJ
	ZyTleF6ABEfKXACOkbKGwhh2lrrriTL9SnzLhD/vKDATKspSvvSuNw+8SBMTmq19y9URf/k6olm
	GzVCzRrmSnjkHwziOUOlwdfi7RdK1q43XC3+ykmbcTp/eVJmF3KE+bRMhPnSrwi/yf3AN/diGFC
	/zyEsAigqBq/OcDmcwvRioaj+NWUleveINeYVk52jBNOKcfg+kTfCrqg/+ps5rV4iDVvYVUM+SH
	qX3EVNuqARDwQnUfYpLLEw3cECFVqGUUGzPxkNFT6PjlAww1bIK43o3rvS46vGGwHXpV/FI18cI
	kumy8JaA4fUdv0yTxJRh8nIlwnGrnB2h4FiY=
X-Received: by 2002:a17:90b:1a8a:b0:3a4:b0f3:6597 with SMTP id 98e67ed59e1d1-3b8e029200emr3918671a91.0.1797185828121;
        Sun, 13 Dec 2026 10:17:08 -0800 (PST)
Received: from localhost ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm1378083a91.4.2026.12.13.10.17.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 10:17:07 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 18:17:07 +0000
Message-Id: <DNJT7F7P195Y.2582RPGV96IVG@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch> <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com> <9ada54af-60d8-457b-9fc3-6b4ea1ae671c@lunn.ch> <DNJ8QPPJOSD4.JM1R6AHPUH9W@gmail.com> <cfd8f037-3987-4144-b1a0-fddf14849475@lunn.ch>
Content-Transfer-Encoding: 8bit
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 06:40 AM Andrew Lunn <andrew@lunn.ch> wrote:
> I don't know data centres too well, but i expect those have enterprise
> grade firewalls protecting them, and a BOFH maintaining those
> firewalls.

A firewall doesn't help. Untrusted workloads run behind it, in VMs and
containers on the same host as the driver.
9a24799e219b: any user could crash the host through mlx5.
2156a29aecff: a VF could make octeontx2 write out of bounds on the host.
No firewall sees either one.

> End systems, devices in SOHO, homes etc, are much more at risk, with
> maybe just NAT protecting them, not much more, from whatever is going
> on on the Internet.

That's an argument for bpf_nic. Nothing in it is specific to data centers.
A PCIe NIC behind an IOMMU in a home PC is no different.

> The point is, you need to show the framework is not specific to one
> class of device. A USB-dongle would show that message passing
> transports including I2C, SPI, etc are possible. These are seen in
> automotive networking.

No. The framework is generic. The ops are what every NIC driver does:
probe, open, close, configure, xmit, poll.
Rings, descriptors and buffers are up to the driver.
igb is programmed through registers, mlx5 through messages to the
firmware. Both run on the same ops.

This series has shim for PCI. USB or SPI would be similar shim and kfuncs.
That's just a bit more code, not a differenet design.

XDP landed with one driver, mlx4. stmmac got it almost five years later.
No USB driver has native XDP to this day.

If you think the design is not generic, it's on you to show why.
Which part of it cannot work for which device?

> stmmac is probably the most used ethernet
> driver, since it is used in so many different embedded system, and
> embedded system outnumber data centre devices.

You asked me to look at where the bugs are. In the last two years mlx5
had 47 fixes that mention a memory bug, ice 22, idpf 16. stmmac had 6.

stmmac behind an IOMMU fits the same design. Without an IOMMU a wrong
address in a descriptor corrupts the kernel, whether the driver is in C,
rust or bpf. That's a limit of the hardware.
