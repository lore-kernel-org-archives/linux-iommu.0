Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705859;
	b=jo0RjYx49ClVMghoSsM8MnxvCrNyvicvrv0PCawM111Y0FQtyEZA2CqF6/67Ntim1KWg
	 ASi2/0xNZUwQ6vlxjmiBRejA45IN32C2f2bBaKtYC1Jq6FM7G9FpBg5AUi25J2zcaAjYZ
	 tNTid+fOhzwKvo+A1ZRounszYUefMiEMOPsZC2ho+jTGrTxcMnSTeMvgpXXxO2Q0BeTWk
	 zBwHfgWxELaNG1s12D9l+AvmNOe9R39mLXoV37k/VvroQyqYqaxgN6zdFZhXtV8Kie8w7
	 Ui1fOFv6AfHlLuWepNJHKiu90Bnp2ovHbXBbtAM1n1sFXjPlc++Q0Kyb0lH/PYmFNxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
	b=EgVLkAx/aGgmsZ/L8IPM0FjBAldzysIRa6NqVPqx02+6o/RB4KIvbw+NW5KqdHcw/SUx
	 JwJT9NRMyZwhAoW6hJauhF0segFUN/b8x6LJSLArGaCHOwXgGjzC1s/yuM/mAM5gqRBDU
	 PwOvZ4GlebBvHyAfWZrgBTaVxFjXmwPVkB6L8o2OU06HyJxnAjhCSq+Xh7lr6glaOjY09
	 9D21ULAzqo97bfX1uKvH/BNPvcZ1th6+H3lTiYjN+/AqnPrRoi5ctSwHhkAuNIAWf6bqv
	 T59tNakTR66j8mzZTpzfoNIVgrnlsOpJGiaoRHwjYzXoDlh7kewetgH0K4ETzqOZUnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Wo0Rcx6b;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6FB606A330
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 04:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A6FB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Wo0Rcx6b
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so4715085a12.3
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 20:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796705857; x=1797310657; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
        b=Wo0Rcx6bpvN/w46PcGaDejsPcXZ85zPR0aLuQFuxzKjO4WCOGYWDguOhQw12MD5qat
         ovxHMOo51zH90+PinIIoVHhKFaM782PVQbnND5gytDk5M75hyVnlbqBYW+K1N6fo9IXN
         oRIgUPASXRELeADOyM8jM6O8jI39mMZQTSSoU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705857; x=1797310657;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
        b=sKVy09xBNXZRxR/AqvGm/2pbMLudXVdYVfrJpfpnzEU1y+BYBiDYZMALG0MqyqdZjR
         gPpXmmun8c6NI28JEvHJ7sPuYYviLRd+BBHunEcG7n5qjWJzJVmKVI0OaBuaxDTRMiBI
         PA8qKyPHQxvOTitqOPTzhUDCSV5nonXBP4lDvMXgcHsmMNlJ4CBE6IOqH3b71FL8zVa9
         UYyq2zKziG2eRO2PSRLbNF7XHqMVShwLxwVKTcKPKD0vvHti5oDsj9YNu2IsIprBBtka
         iKxjwyKlpMKlgvtSf6k1y0r14UOjvzspxJwnIr/LjtqIItqrvj1856Dw6PndTgN2S68r
         UQVA==
X-Forwarded-Encrypted: i=1; AL+hErHTBsyhEH2T0tYVM1KXBTHFp9PRJ3q86MvjS5D7FtfZ6NNanXMD/+0WdYofIgKSqs5mIila2g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEyjF2uGQ/y1HkypqQ8SieyH14jLS5/PG7Kgki3TZ2XDXlVtzRR
	hg8mXB73mAc6GI7EOT35cHf9BS8RYlxkxS2yomuSsBGF/fimIEVJgC1iwXlGlIE289KgqCbYwRX
	UQ1bGPHs=
X-Gm-Gg: AZFdTZeGr3ZubldmqI688ruulE1i23yZUUGylhlx9dFuaoHWB7e3AufJDsGumXFyHmV
	06+8VmEtvjRhRKXi5VyrH4ygFGQtiPVQ6mDROFNYVC3OJfPZ9yyze4O7GuvDLvxNFAwHb+JJI9u
	XESD7aEgIOQBNgNFnkCGOnnwGXRhObYNbkZln5DF9GH4gXIm4tH2F8hrC1w1LZED1GxC1ftFeBO
	uw7aAomXC8jtURho9QycPVjeDear9lGnenkM3r5ASEcwuvNIqqEbOxYNBNYRpW+LLFZJCSoNcr0
	/Cn7A+b+dmBDtQ6Cup7S/uAPXPKTfCKq3HwDKSzh9ZzzaKloZndhZBrGZCvwnOX7IYjq29kOwJx
	fVBVefhqYYXyhNImm8T5gJnqqqvGZegnzVBtuwg0IFGJl1x61w8VwZ4VprLX4Rv6pn7rMqYwCul
	N9hqHSKJjdDTrBjJQm3ivYnY84XLA35lo6nqXVxOPaDwPkw+L5WfPyzMRdJMxhnxylZ9s5mIKzd
	ydSsbgn34hOhtw4qlUc/0n3J3Sh4MEthaimMAldRqbTP00F0atIR2+BRC4c4eDjduqm+iRicQHL
	mw17sIi5Mz3C3xRi7HZF+5Qet6QOLuSwbSRfHpVThl5c/iUrluhwpdo895i5iv59vE7Q11sgyir
	OWDk=
X-Received: by 2002:a05:6402:4509:b0:6b7:8ace:4be0 with SMTP id 4fb4d7f45d1cf-6bcc16435c2mr7120803a12.15.1796705857053;
        Mon, 07 Dec 2026 20:57:37 -0800 (PST)
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com. [209.85.208.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff8f96sm3582839a12.27.2026.12.07.20.57.36
        for <iommu@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:57:36 -0800 (PST)
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so5728988a12.2
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 20:57:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHJGo+54I9ZCP5ndg+xakGzZyXkroT0uigd0Bmf1HG+avpROX1ONdsy4iCBLk1Ww1tgR93LXQ==@lists.linux.dev
X-Received: by 2002:a05:6402:1f87:b0:6b1:b97b:745 with SMTP id
 4fb4d7f45d1cf-6bcc1d1ef26mr7027254a12.29.1796705856073; Mon, 07 Dec 2026
 20:57:36 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-8-alexei.starovoitov@gmail.com> <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
 <DNETWU894459.MXG4RIXG1QAN@gmail.com>
In-Reply-To: <DNETWU894459.MXG4RIXG1QAN@gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 7 Dec 2026 20:57:19 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh6e+2wqiuvnQc2zO23dBJk=qkKptvN+nBeQrSYfEOObg@mail.gmail.com>
X-Gm-Features: Aa3M54qHCknD0IAhLKvCsop9ibeLIa5MmHJB_l3C54XIWww7l7-0jYlLyDGNmXc
Message-ID: <CAHk-=wh6e+2wqiuvnQc2zO23dBJk=qkKptvN+nBeQrSYfEOObg@mail.gmail.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org, 
	iommu@lists.linux.dev, gregkh@linuxfoundation.org, kuba@kernel.org, 
	bhelgaas@google.com, robin.murphy@arm.com, saeedm@nvidia.com, 
	leonro@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 13:47, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> As a stopgap we can add a macro like [..]

Ahh, ok, so it's kind of similar to the system call interface issues,
and that macro you (don't really) suggest would be kind of similar to
the (even more disgusting) SYSCALL_xyz wrapper games we play.

But:

> Now BPF has support for 6+ arguments. So both bpf trampoline and
> struct_ops can be redesigned to pass arguments in a natural way.
> Then the prog will be a normal C function without macros and casts:
>
>   SEC("struct_ops")
>   int igb_poll(struct bpf_nic *nic, struct bpf_nic_poll *poll)
>
> This might improve performance too, since copy to stack
> will be gone and the cost of bpf trampoline and calling from
> kernel into bpf via struct-ops will be lower.

Yeah, at least for bpf it sounds like you should be able to walk away
from that horror. That would be nice.

For the system call tables, we kind of can't.

With compat layers and things like various other odd architecture
issues (sign extension rules by ABI not necessarilyl honored by user
space, odd register pairing rules for 64-bit arguments on 32-bit
targets etc etc) the system call side pretty much is what it is.

Thanks for looking into it,

             Linus
