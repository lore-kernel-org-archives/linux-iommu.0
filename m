Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041058;
	b=eEmY8iDBdGRjfE08M+MwRoNFOxfQmhsUDdzMo3T5aWQaIN/MV8mVg7DL1RsPXJev3e/Z
	 9A87dslwAezSbtpMkwgaYLPQVYaWEyEs1EQX7grQ5yMV0ZOrKGXjoNUgXEWQVtu7Occpx
	 10ABr1UCNvtBOmB65Q8iQzT7HtHDUsKWiVcUdQtTbCPQ7Oxp2poFVXAV6HNqLeKE2ffEI
	 J8LRSjlt5Y9r6nKQi9lqC6h86eCYDxCrBPEAEXqe59QvOi7Yzi4npdOu6573bbNbgVCpt
	 Y1+4m1Qg+cm3pkB4lqqPQ+orOe4MHpMSoENK3KQO2zNCoYvdAWVo0lKVLscZrdVsNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
	b=41SeYKITHafvI8dJGhYM7z+yWko85F2Ktx0VyZpQ5hb6Xe4az1P+5DPrncA1eevZZ6FU
	 e6u6sSjjNur+UFk8Gd6xvQqlHL6kftR7VRtIM6IuCw3KWUPeCt/9S6Dw/bV5kABez+DHZ
	 0WfP0fYwHRYJ85+Pe1R5IwDEYL/iI/J5A2rvTsJg51eXASV1L+J8ePveK+mE8fJc3Rp4o
	 xEMYXQSwTq2nWdnY2RkJOqkBm2o5SSWrtNOjlZJayEDSTt03tpS0lhjyaAAP97UfSVn6E
	 cfWNxE+jR2aP2UXRZr67zewdfdXmY5355/6dBqQ8ZZmpXW3oK+wXyLQTGnPnYWGsc9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GfoFlVI/";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282D6606A327
	for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 02:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282D6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GfoFlVI/
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so666145a91.3
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 18:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041057; x=1797645857; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
        b=GfoFlVI/SX43HpahhNMaN3GNsuLzwfK0FJUp/kr7arOZr4R91seUwgBGge/j6hYPwz
         oUwTdBlf5E96AFQVKJwygNHjAn2BShPa4EqwdGrtSRtzlvjBp6ktb6wTssU7HTLOfXLi
         dZKNgWKj5Weu4gaN465hRd2qXJSkUnouXGuDIYtVigFaQ+uGgkco6DNTdl6w5BKbNFq0
         wHTFYj+tMbt/lUJp2g7B2GI4MLCOgCdRYkXj988WNn4+o9jaZkMftjDAW56pmYzl2Irg
         FwuZbjEIsMqsnhboa89GY6ZHq5Ne45RMoQjT074pQss79lmkwyzOAMiDB2I4WjHtmFpz
         0DfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041057; x=1797645857;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=et7hbHlTXs9GzfMegHF3bHJaV+nkG1s/Jkqe9FDjCL8=;
        b=uonrAZZFXQw3mh0vaknWIDCmy+wiBwENOYAD0dDIUdYwPskuAc64UGRrgfBmvVRYCU
         ET5VDTMzWSpXjMFrJHc/tLt/lAEyw1pz0a+ajt0HD0J1c1XjyzVgfSqqI7Yb2OnN82EZ
         FJAStTgwGv9bkQd9TFaRDisBsIka3SIWpIYisc1WWlXo1Ki6g3POstmERLN1SH89EyaF
         bfS4SueocwtbzmX34rcN/s3ZwLA9wEh/j9f1dubWGU3uQPH1tYCTQVMCcPovPUyQC05F
         CzyyjKs/PUSRQDBf1RzAaJOiszMqiKAVChcWKRpU/7s+QOhljWNE7bQMg1Nk0LmtRV9O
         gOCg==
X-Forwarded-Encrypted: i=1; AL+hErHbRY/3VD7HDkDnnnuBt+GiROXNO9E4YO+5oBx3VjXDS6OjEXVR7e2kYdruJ52fcsqh0cJo6w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFxIzyzKtCrWNYFlN76e18MOGWTNTWLdWs/g5/0QgppuwSnj8N+
	X3tj2l92O0pB/yQIoTGyhBSgfFUG/Chz+6ys3vDjvi7PeGHnQbSH30ic
X-Gm-Gg: AZFdTZdQZMKu7TURD3vnOu07v5LzbjB4LrcjvL9jkfRqMOfSlyMTlrv++LsHndxf9MS
	kE4iyg2KrQRVcE9u9Vh98pI8QC1609jlIyNWKkgO7MczSxnZWvCC0V7+vXaq3yDbU9oxZV7P02U
	GP6OPZguNjaXPJJ0kr83V5ZsTGcS/F8fYdv6Wr0vQF3h37m1L0ToeP/pqMTT3Jg7Fclqtj2Bqnw
	6F0Cu0fMWIbiH5WvRxul1u7V9gC41dJeKEU7IpvEc5Y1V4NrjNY2Cymya4psapllN7mBigl9Vv+
	9ia4QOizCbKA/rN1t+b6ePd2aswm9IA6981UFwQ6heUIzZRk6rLA+2MpknyTiztzh1zviUFLkez
	3tFMyhDlh8GGDnYR5r0FB9tQzx52z+A8TkKqJ4e4gyJrBKxbKa0Bqc2hgqHd4cGvro47fD2uCjk
	vUKVQpP8EF7DiODuqhBTmy1c8YYJ6m6/uzH6IdT4cI3l7aFJWGvxMdXQC+VB36TXaIZeX0wewia
	9FGm2BBgT8J11L0g+4vpe5nU+gC1gBJfTFPMr197gN42rf0KDqpyofbnOCt9JhOUjKEPodnBs8I
	y5GSanzQHOd6FYoP1GY7ylBHrOSJpT7juusgy8+p7jDpSEZKzSnPaVDAw7SFW4AAI4yaSrs0Dxh
	X3d0tXU7OrwktHLKcIMUnk/7CTg/DR4KvgppjbdIdqX9Ahkps6WjTY/g=
X-Received: by 2002:a17:90b:2f84:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b8e063afc3mr366404a91.24.1797041057132;
        Fri, 11 Dec 2026 18:04:17 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm5992628a91.14.2026.12.11.18.04.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 18:04:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 02:04:16 +0000
Message-Id: <DNIDW0DUUPSM.SKO3FPMDXOGG@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrew Lunn" <andrew@lunn.ch>
In-Reply-To: <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <d6678188-1f47-43a2-aedc-ef282b7fc2c5@lunn.ch>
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

On Fri, Dec 11, 2026 at 03:52 PM Andrew Lunn <andrew@lunn.ch> wrote:
> Do NICs actually crash the kernel or corrupt its memory? You say there
> have been a large number of fixes to drivers, but how many of them are
> memory issues? Driver writers tend to get that right, because it
> generally works, or it fails very quickly in obvious ways. Moving
> frames around is the boring bit which just works.

I gave couple examples from the last few month in my reply to Stan.
More broad over the last 2 years in drivers/net/ethernet:

  the log mentions                               commits
  ---------------------------------------------  -------
  use after free, out of bounds, double free        ~185
  NULL pointer or another oops                      ~190
  lockup or deadlock                                 ~45
  all fixes                                         2136


> I expect the majority of bugs are in the rest of the code, the bits
> not actually dealing with frames. How do you plan to handle that in
> BPF?

It's not about frames. The bugs can be anywhere within the driver
and they're all contained, since the whole driver is bpf,
not just xmit/poll().
probe(), open(), configure() and service() are there too.
They talk to the firmware and set up the queues, steering, etc. 
A NULL pointer there restarts the driver.

> How do you plan to control the medium? Are you going to add a BPF
> binding to phylink?

Not in this series. igb and mlx5_core don't use phylink.
mlx5: the firmware owns the port. service() reads PTYS and calls
bpf_nic_set_link(nic, up, speed).

bpf_nic struct-ops can be extended for a card with an external PHY.
It just wasn't necessary so far.
I suspect phylink, phylib and sfp will stay in C.
bpf_nic will interface to them.

> Driver writers always get flow control wrong. The bugs don't cause
> crashes, the hardware just does not work as expected, the wrong
> packets get dropped on overflow conditions. How will BPF help with
> that?

If you're talking about fw bugs, then bpf_nic doesn't help, of course,
but iommu requirement makes things better, since broken fw
won't be dma-ing across the kernel memory. That's of course
not bpf_nic specific. It's a combination of tools/mechanisms
that bpf_nic adopts to make the whole thing safer.

> How do you plan to interface to ethtool?

The ethtool_ops will be added into bpf_nic, so from kernel
and user space side there won't be any difference.
I have a working prototype, but I wanted to initial series
to be minimal.
