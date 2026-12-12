Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041623;
	b=k1O9bqxQdE8+7KVgPSsrQkHX3f8wmwi3hU4zhywY1cJMwiTECsgz2NXVkaS7MogYjxsl
	 wuNBq/fgY1dmJ3ra+/KoxMEeyPS1TMghhL1q1yqqj/GRYYJka9b/gm7tFCs1caRMzpN4D
	 qBuOP/A23W1N0JnRcMeAp3X5BosObwWzigxqYOb1CfXIPcH66ncKjvOKqP4JEuqu9jsp7
	 fP7SS9ODSjLEB+TiKwz3URDvdTB19Dqa920lMfpp86oDU8GfIWA9oK3XmZ0FhaQEfnLrW
	 JlJaRVgsmluVs/7oVBnY/2kl3Xm47lBgrEyLR0erw/i66U6fmru13aRJjesoBrNyZ1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
	b=PTZgH0y2VRF07CCHZAAGRSTf4afd1pF4ECIwpU29HZ2G4WmN7YuQy8mRIMQYhH7yzGXq
	 DssS7NrQa2/5yQaWmeqKCJHFWciv1ClwO8ROIdWc/l7G3FZZCqrNMTJsdNs6a+hzJuu05
	 bNkjrmkvxExglNiB8z+5azpriWKXoOcr9B4vFlNuplZLsa55qgjKLM5O/Y1Y+6gZyTd2X
	 XerAjbIx7kFVG7U/Sgs4KPds4ka1Q5gJWM25s6ICfejYfaThxHXZW29e/0tyWImo91FDE
	 Db25E8VDDhYML4keYy8E+aEv4eBpd3IRVoqnxFUfvBYL7mb0hbqmdqHRJcdUdt6gf5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ua6qLv7;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10C0606A327
	for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 02:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F10C0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ua6qLv7
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so823934a12.2
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 18:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041622; x=1797646422; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
        b=0Ua6qLv7YTiYc0QKVEf80ehCoZiO9gqOtd9flsIXSZzK08PcHWZj8vMRcaDXprC6K3
         Dpp7uOT9ePdtNNGoRImGgKI1ApjHTXME5aF9zC/rjDYnbsHBgz8GLC3d6+uHIx5VcP0z
         LQzhsFZtDIk6M7ia54YHAAszLnAxsNfeJ86ERqYAV1+uyBD66XY9e9nNeIfiqo+BtDmH
         5UrMgfk/ZdfDd3zCLfILz+giB28yNcRIB6+6ebhVvb4M4VKoJyHys86t5qlVVjA6nqLX
         IaQVxihogEGS51eDDdWBYjig1SdsBaXEMTXpUnhzr5Z1Qowg89Rq2ApKRl8OMFTpVAnX
         zWug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041622; x=1797646422;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyR2BNG5YXmW8jNsFw+0zxj63ds8jHAnlJnt3w7WHl8=;
        b=XTAOPdSyddmpQ03h5fmoFrLZIMAJIaXjAwDx2u47EUHDgwQq3eFf/ZWRnFcGFboME6
         X+wgBFppDkPnNhv7cI9D/HnSRebcBiIKwACmQPfwpql6WQU4slHyz7YEAFypWzzSBy8w
         By/wV10I+dQX1IEpboSTCD7OQstmKwOWt4rnIWfCylV7Bo9tnX089CTR+4gBWuMC1/an
         QOMpzg+HJwmosZPrkzDedngUBKbZHBrMXoImlPrT2qgq8bNwZoJDv415qnmaRmy7+IGD
         532paiYRGKfP/UhcXKSvd2nWqx2UKRgHDJaOvpleJfOA20hhQH+BGlNckdphnlXPzbyy
         /bBQ==
X-Forwarded-Encrypted: i=1; AL+hErF2WEN68czSRpC+1Jl/trb64Eh34q0rANQE8rvvvMKpS0H9sepUQThWGoSDddpxVCbJ0oHS0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uGRWRCao3HC2HVey+I/3QJ41Xe5FoW0qROVaAnCHtV9bGKNgGoh
	ZSGkV16ALWR9Re1WzD4lFGHdGa9fFRiFcM3TwOysw4+RSKeL74yzhyec
X-Gm-Gg: AZFdTZc+q3Cgj9HNhWO4+GH08qLYZQLzsTg2keLpMTYHx0nzfmfCZz/t+YwJzdbfrqk
	5/5k2UV8J1pXX2vy6ePgDfPix3MfJnKT4PSEQ8vvpN2WDux2J3Rjh20C+elTqiSc+9OJsSrkHQt
	lDrBMKJYb6fcxajaVYqq7LUH8J/Mck2BdGsaXK+iOAqkBgKoW+x/R3SWCZ//uIrZ9h8ypCmHIXi
	Hfe3+Z0kraa716uSz9DTI4R51q09BxCaRkoJ5KQQG/afjam1luCL1L7kpzkFtgbzGNHfYUrdVPn
	3rFNtpW2jHzRSH19owkFe4J+pEAFG1Iw8mDQQLM9Sqw+fIbSrhhMDzqFJ5TwinPNXLOxEeZcDpY
	vEyExSrWfgD+DM14xBoSoIKyIbOczHZGzaOyhdQh2xYFWBWN2K/zKfKjmjIXMhqT5X406p1+HWm
	51tPpYvNAXOp67dxiuqQHtcibLbfW2C9i8foP0g6qqGPJBHcMi4EbTk6D7tfI1VWkiHyhF1hhhS
	sTJ6fWVRBPE7weFtEa27Kak9lQ44pdKNLBE4oU7JtBc9tFctEDNTNUelqm7/TLQCYCYYihM1D57
	vj6xpq+uZ+FqdQKbbZaFV82BgadKcVs5wpmZwWGi3ke2mzq1lBslfmOrvWHd9PjmrIAEo4duApK
	Il/YuK47nrSCrRoSAWnsHbDbpM9vP16GfO2YPOF+TysuC3zDzkSnkuzE=
X-Received: by 2002:a17:90b:2e47:b0:3b3:b621:4026 with SMTP id 98e67ed59e1d1-3b8ba01bebemr3143081a91.0.1797041621989;
        Fri, 11 Dec 2026 18:13:41 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf504783sm5997678a91.13.2026.12.11.18.13.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 18:13:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 02:13:41 +0000
Message-Id: <DNIE37UTIXRU.2AZ8VFTA3M6F9@gmail.com>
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
In-Reply-To: <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com> <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com> <36dd9228-a594-4f16-b5a3-486e84bcedfb@lunn.ch>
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

On Fri, Dec 11, 2026 at 04:08 PM Andrew Lunn <andrew@lunn.ch> wrote:
>> things working. I recall few debates from the past where some
>> people argued strongly that it's impossible or very hard to do
>
> If it is hard to do, why do most new drivers actually do it correctly?

It's not hard to write. It's hard to test when code runs only when
an allocation fails.
I don't recall drivers adopting fail_malloc hooks.

> I don't see why a BPF NIC should be any different.

The recovery after ENOMEM is easy.
It's hard for the other failures. Like when the kernel cancels a bpf_nic op that
faults in the arena or spins for too long. The driver cannot unwind, and the state
of the card is unknown.
Such scenario doesn't exist in normal NIC, since fault there is a kernel crash,
but bpf_nic has to deal with it in a safer way,
so it resets the card and starts the driver again with old config.
There is no analogy to that in a traditional NIC.

