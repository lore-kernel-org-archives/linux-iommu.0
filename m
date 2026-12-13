Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185708;
	b=xEXKypI01abJ3xIwPb68fEYNTVUOzfKVKDsnCO/Avld52kU9mRMyGzPUkLfZPH2lFRAe
	 xAHCOZ4JLi+4pqr0fOlzn7vgpvraD9D+Py6DPMOZp9nL8R7op/wk9yzmMlB8HS9oYOjPS
	 ZVQ2PG0VU8rR87onIyFLlhCkgnqKbE4f9eo7hmIiaB5A6m+nayIeI98ueMO31TcNl0VV5
	 gXhYkvrM61fQFq2U3NwgntOOeYpwtJBh+b/U1JgJnQC2O0PfBtipBIWHbBWSEwC2+Qepm
	 FHd+3fdpIRJDiZ2m5xRE7GUR6mi4XZZcSzBZPb2Kn1CzRcHqhi9wbv3OLZ00HrxMYpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=HHmOblFzonAWvCTrKJvzAXTLPHJpMNixGAuZjkYx0uo=;
	b=NwrCP7NobelqD74u2BgLSPEB+gPepVsO0pruZpLEJwb99c0y/F4c6wckC9r8Kcdkl4zW
	 4dieImGO+SU/rVe+JCpOmP8JdLqK/wMRHsTh04eNrOZ6ZWvpT9/xe9bJPPYol42Ci40Dz
	 cP7ZJ2J2vhN180l6vLwR0rjlSIFr0tw217gGzNwUBdtxpWyZ1rI45ZmHUZ4OyD3ADzXJB
	 Fa1PKXDgWoxvpCtamJ5YB6UezTVX04sWLWeLLCOafgG8vAsOjpsEnDjiRKZYIWecojUPQ
	 Pjfvg4ZUVM46DMBaD/JQiv9xySplJMva+anGaGdyjQzmmS4kDNUkqabOhgENIcx3q9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXBw+HWL;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8F3606A330
	for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 18:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B8F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GXBw+HWL
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1127600b3a.2
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 10:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185708; x=1797790508; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HHmOblFzonAWvCTrKJvzAXTLPHJpMNixGAuZjkYx0uo=;
        b=GXBw+HWLn8zyBvvD9HWMdHc+i6iqGXj0GjCfPFfHi4R5cfSDeJ7yelaMREG3/LVU4Z
         E5IFPf9JY2rRCqg9sHZGNPrS2zORYElot++wG0b3oT9WR8Bm61+y+arrG0bGg/fmxPaa
         wurlZljd2qlRiI8iV1lPSJQHKMe+2Tw2omUcFkE+e8w4ivD58RbwNKi97I4D09A0DKMW
         Ol9ImZc1K+pZlOLprrteWpqpwkwUD1r159A69EVn8NYuX+NheltXpjaZ6WYgk6zWEi6I
         glLDrDEY1lGK/H9EWnNKaXSmxjEqM29H977SgMU/ZPdbL8dNDUSqhvLgyO/wBOUs0RSO
         GHeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185708; x=1797790508;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHmOblFzonAWvCTrKJvzAXTLPHJpMNixGAuZjkYx0uo=;
        b=HrtnTBO2UO8zkHkFQCGNGprPTljkgY1MsJiGw10Q+8TdrkTk1KpsPfpzyibQb/a1fk
         tpW4MZw6hiuG1DqnRrfWAIUUncOkk0AU0eatSG1Km4s7psGP+H3IHNivqPWFIiHHloOd
         l0xQERUn3FRGz8IRAMKKtcyxhPMwkI1FUPlZCY1llhbCHYo+MI2o0GXssbpNfh5jSkGT
         bO4fb3DBIPPQe42NkisRYQgftzbi+DorpievfYgxh8mmms1X3LVlKQBJ1hGl00g7/ipx
         1dJ82lk8AdqgSeKewKsQL9gvZfvm4Ea1s0fSSBcDRxKXM1IEg9vtSAUsxNwQoXB3cN0K
         J7uw==
X-Forwarded-Encrypted: i=1; AL+hErH/G+zJqpf4NUhp0sBqt+NoHGlZecW2yCcjiuiEd3p5ey/uEK2cwGG4fC5NjKQ/7CZC1ZyZbw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEL9p/wG9fSY4vom3DlLdynxj0ilgE8EQEmVQfOBaT5/uQLsS/H
	ZE8iDNuy0LOV7zQozQJ6PH7TCO6q/AxTsy0vWOT/pp3gMHCYXVtdPCCS
X-Gm-Gg: AZFdTZcycy2wn7fj4ibQZU3TKZAVNmgjYb5LA8ZjfyDuW6NgW4ore3pxUAdobWD5LZ/
	I8k6GPYUFKrrk8I7Er7ES8nGAj7JnZJ/o4IuQvCWqAI4KnTy0rmhTQ+pcvIaVPAgDOs4Oh2pxVk
	IgPhlFTcB/dhHDFV1HPblBZDr7vCfFjnhe1R9VyL/cuOkMm7c+gAZ2CyUkj/z5MM+tNwjDaAzwx
	i4KdpILmy2uG8NEnM4RdEGjnNRSMLRFGTeMNKKjcH24XSOZLbBwZIDX4M4X7t6NRikktJYlQuka
	xEvMx+Ru3oddRC00Ez9oADla1okSa3IuvGLcK7GIwpba7x9qjmqr+8ItGzDJZbYL91qSxLl5cC5
	PtUTT9ZsCbeAgt9FKKcQHT4pf77Seq53wiFh8sy+pbj77uoQ9zY4W2fXYSkVOn/LgnMhNTcrK9m
	Qr11Mg1ug7rUc0Ft1UiL7olba6m6Iu8UhgjmEZgdbB/jH+UT/4+CstDZzGpyLGuVCkOPqO1kUvd
	efpwk/ECRPSltaaL2UCXrS5E+vxdGdDxg8GbUk9UbWbqLqCEMy+jA/HSG5Cq+uVMklKrS+j32cK
	r2nj1RpU786a+5hJi6787StDeb23n8LmCp7b2qaazSGpj2d91tVbWWnR9JnzY1kt3MCeWHPcoqA
	wS0vmKuJA+S99TdSByNghTuHzwUyDn2fTOQ==
X-Received: by 2002:a05:6a00:94d1:b0:874:705d:f649 with SMTP id d2e1a72fcca58-8e984407a26mr3167088b3a.43.1797185707685;
        Sun, 13 Dec 2026 10:15:07 -0800 (PST)
Received: from localhost ([153.61.198.250])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff558sm1713870b3a.4.2026.12.13.10.15.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 10:15:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 18:15:06 +0000
Message-Id: <DNJT5VR71UO0.2HB75K6PL9N0P@gmail.com>
Cc: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>, "Jakub
 Kicinski" <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 "Saeed Mahameed" <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch"
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <d12c2772-df24-4699-9eb4-6f68830af92d@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch> <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com> <13fa3c06-bc3e-4f40-a228-63e0017bb8c5@lunn.ch> <DNJ8B44JLISI.1RNTU4W4IHU2K@gmail.com> <d12c2772-df24-4699-9eb4-6f68830af92d@lunn.ch>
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

On Sun, Dec 13, 2026 at 06:48 AM Andrew Lunn <andrew@lunn.ch> wrote:
> Go look at some drivers. Most don't actually work that way. They
> allocate buffers for the standard 1500MTU. If user space asks for 9K
> jumbo frames, they allocate new buffers based on that size and then
> free the old ones.

"Most don't"? Hmm.
There are 126 ndo_change_mtu() in drivers/net/ethernet.
When the netdev is up they:

  stop the device and start it again          ~60
  set the MTU and don't reallocate            ~45
  refuse                                      ~10
  allocate new buffers, then free the old     ~10

So it's only one out of ten... most??

> You are wasting a lot of memory if you always have
> 9K buffers on embedded systems which don't often actually use jumbo
> packets. Maybe in data centre class hardware you don't care, but that
> is a niche.

That's one driver, not the framework. bpf_nic doesn't pick the size of
rx buffers. The driver does.
bpf-igb is a minimal driver for selftests, so it has one size for any MTU.
It's a #define in igb.bpf.c. bpf-mlx5 packs many frames into one buffer.
An embedded driver can use 2K buffers and set max_mtu to match.
Swapping buffers at run time is a small addition to bpf_nic. It can come
with the first driver that needs it.

It's not a data center thing either. r8169 is in home PCs everywhere
and uses 16K per rx buffer with any MTU.

> You need to show your framework is generic.

It is generic. Two drivers with completely different rx buffers already
run on it. If you think it's not, point to the part of the design that
gets in the way.
