Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678522;
	b=u3Dn71y9WsOzqHvjMoHXA3Xndpcr/sulwZzxRCx1qwOYQYXfNpOJfn3bF28tnfDvVh6H
	 0GnFKyFcg3IthgPGZ8DTc0yvrdB3yI+rPaFakxnccOieSDulN1ouW15ztcvss2WJ+LVlm
	 HN3SoizydRkcq8czUtVbB0bCJSiRwDMmzouTNJ658OUIwI9r0E89f8duwVAQWicPKclWL
	 vwVwa4HGrCi2AwrvuW/asTLy6xvK4PEdMqCci9WcDU4g0FCVd8Ru6PtRmwZIo7SuCyyXo
	 9jMV2jjtHe5GevTEeX9jVEupvxKJY+oAQ+bOzk/Q0QhW7kHLlZ0NfFWDMc6Ee/0uuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
	b=pgxP4bQ+76DRIvNF+aYuSBBfEDczSjm2sY/nGmU1I/KpP9RmoMa7pz4BC2Q6I/hUdUiR
	 YvH/9dxuMfCV3g4dBYA6DhTKaVEFsgiSP3M3Zl4sykuhNmGZt8+7zH0TpiVwyB/Fw4tVn
	 ejsoef3bFgfkgyy6TTsKPEFzMX9hugf7XZHBNku8xjJNTqxbXxfKjtNyK2Kd/l5sr/cHq
	 PMZwiZz1xi1xVhzna2dpl/0d1bkilJwSJUkvu+NihWPPGd72+GEPjgDjOafg19VYgr6DT
	 lISuPto850QRMAPqH2sOhcmcUlYY/MBpp2/+/GnMmCqYk6iHwXUAx1lVdU11frOYcwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC201606A32D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 21:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC201606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c554de631e7so281513666b.2
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 13:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796678515; x=1797283315; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
        b=bXX5Osq4nJxIWP956Gphf45vIihjW1fwYFauT8WFzGB/g3V4vYc4AgAA3LkpidYy6+
         FiDhEe9QhSRnjHJxv9dCugU7rpoWwscCEgw6nEGf2RPDVCcAeLiyBtHAD44V0K/z36YX
         qZnVXVaBEsrQgIqrl0VbnYKDxFxTKZXDT8Q3A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678515; x=1797283315;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3B56z8mMFf1Pg/r7fBNkBKqoMlWf0QxbpPJ8IjfGW7k=;
        b=nBnnoDtQvA064hdDA6JctBSbyKDdcDQybjLZIs1wiZauQt5k6ooSMnUSbFBFTlqObi
         QPZFo57NUAr3RAsNXEqExeoMpSXi+MXLjQhZFOP/tW7kEOnRUUnvIV4c+GkwskNP72on
         7+TUTgvt6mM/onm0VCWM6q05LbrjgE3YgJbuFInceynYCLniv2vn/UUipDeg5VFF+exn
         /l9d254HCvo4WbvnBFxBeqb/eCknw68/U4ZmjBGPSysk4QM5DqS64nBDYmQTmYGNiYJ8
         rtK+ac5Ib6Uep3904EIiF/zt+rxWMslkxrRkwaBWdjt8HpS5xWF5cHQyn0E+BRobvlHs
         kK/A==
X-Forwarded-Encrypted: i=1; AL+hErFj73jTsVgYQxpT82xDFiG1+eUIdBNuFXUz0+1izli5phBrYlw9xiuuvK0lLsUDx5XGhXg2MQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9iJDSeHPki03+9sVR4SsHXfAL4MDhp24OB0aUiiqmyfkauFsD4
	csK+xjuFuR7h0CCcSVNMehfBJ2uR9Mk5KjEGEgnrVfQgLwBX5aw5cSwmAjSBrDEB9Tkt9RFsbSa
	zXt2y6Ho=
X-Gm-Gg: AZFdTZdRhkqWojct/X+XzklsfK9w+fRU+IJBEfnhcTtdcQYb4BV3FMxLREtH2UnsAGL
	FklCT+OZkYkxI0F4BVcucpXLMEEjvREek4AZxAglpooCAgzE4XOlDSZ507G4iMoWUsCl9u0kHp/
	PCncQOz1d968s+Z191ftkv06rbpWLH4z2m7gbn6LqJ4Z24ueLVb0d7N1TRKB03A4+HpfzSQJFuc
	NUGr7SDCSoFJCBP1Smqy8qMOKe1GoTe95PQj/FUKg76//UdpJYfBBijllrIi9LTm7QrzusFOMNN
	skzmyXOS6qIUrbC68KKjy/8Jv9FnRZKaJFidNxkQOJGVO0wtv3O7htSeDBPxAAk0VKyTBBQU1U6
	o4JAwhQA/ZJWeM8mgHkBactX8nZwMeYytKsPmsl8VDuoeoXQGkr/278qDnd9v2Cs+oCj8//LPnO
	scu04sY6dF0L+uOhIWtldIqYK+tNv4YO/Zt/YjnbqoXO+Q4H6n8im7uG08qLMKHlzzV4tH7h1RV
	JkypOIlBF1tLrMmocRn1XcmmlNgmfj3g65Lxgngy7ViJLpzEL5lXyotmu5pywLyMzCtUQgCTQ+c
	7R0pIdQhkfqj1/KnvXrM2Q1XpvocMaPJ4BMbzV6tLDZL9ipCyH7HfhsvZI5OMcppekjsyh7EH2O
	j5A==
X-Received: by 2002:a17:907:1b1d:b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c5262187a6cmr780133966b.9.1796678515197;
        Mon, 07 Dec 2026 13:21:55 -0800 (PST)
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com. [209.85.218.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5546d69674sm209364266b.26.2026.12.07.13.21.54
        for <iommu@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:21:54 -0800 (PST)
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c52640e8b95so497657166b.1
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 13:21:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHhfhom/OpaBCCkHxyC5gxN8/scAxHpBJSUO7j7U6RiC1l/XtRnhaV9OfiU6FNzXTlc+oeszQ==@lists.linux.dev
X-Received: by 2002:a17:907:9282:b0:c55:4874:e8f2 with SMTP id
 a640c23a62f3a-c554874eab7mr406991366b.15.1796678514393; Mon, 07 Dec 2026
 13:21:54 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
In-Reply-To: <20261207205900.4033348-8-alexei.starovoitov@gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 7 Dec 2026 13:21:38 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
X-Gm-Features: Aa3M54rxts77YmihJ1oOBuzdQuMchRGzOTRn1IpkXnB4o_Z0NlFCcEuxCWhI_B0
Message-ID: <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org, 
	iommu@lists.linux.dev, gregkh@linuxfoundation.org, kuba@kernel.org, 
	bhelgaas@google.com, robin.murphy@arm.com, saeedm@nvidia.com, 
	leonro@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com
Content-Type: text/plain; charset="UTF-8"

This looks interesting, but does bpf really have to have this
disgusting pattern where you have typeless initializers?

It's not the 80's any more. We use proper types. Why can't bpf structs do it?

Having to cast to 'void *' is a sign o fa design problem. Could
whatever design that forces this be improved on?

            Linus

On Mon, 7 Dec 2026 at 13:00, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> +SEC(".struct_ops.link")
> +struct bpf_nic_ops driver = {
> +       .device         = "none",       /* the loader sets it */
> +       .probe          = (void *)igb_probe,
> +       .remove         = (void *)igb_remove,
> +       .open           = (void *)igb_open,
> +       .close          = (void *)igb_close,
> +       .configure      = (void *)igb_configure,
> +       .service        = (void *)igb_service,
> +       .xmit           = (void *)igb_xmit,
> +       .tx_flush       = (void *)igb_tx_flush,
> +       .poll           = (void *)igb_poll,
> +       .irq_enable     = (void *)igb_irq_enable,
> +};
