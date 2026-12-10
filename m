Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881392;
	b=wi3F+SKOz2nBRUYiaQTw+C048o/MHN8tseS57G9BcABOFPZdSGlPM1LccjuTcPCUGQmC
	 c3amZXVGTV5kTeS5Y8aZvC7iz7l/nzxUFmtLMbxlXXh1Qxzfc/DRabuw330c0lPn5ZMFV
	 JE3RHFZ1FNQdoNJEK/YkfslxO5nU0L2fxug/dvJY8VSJ0M+r1pI6sb+KsVF2qK509MAXA
	 QS0qe64BrQXnBoYetv+Ho//+2Sp5ryz2tl1kltj1saY+QkLiDSykhoRvQOxD1zUBWQKr3
	 5aDuEVbn1HO6lTGLLKT164vJf8o0TjrTC6CtcoomgoYLrejrOtGZDwIv9BgX39VBqRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=EpGhlhbja3sy9cw5DqTRnluUgn3NQ59mrsqG7IA22Jc=;
	b=nrv8Xzq0iB3FIdSX6jLPvvno30uGmwOYixTEQxlmS2ptzfq4N/Z2oQhZBNfDZsBmq9+N
	 hHqh1tboxkoa1UtHYAfaJ2M9aW14fExYXgoJajZ+YurBDZ2c6CV0zE8lqoleCx3n6Yaiu
	 Ne9aQJSOyRmVb9F43S+zZT2p5pVfpcRDoU2vMDAWPEYQnynLjel0gQLq/MhEAkVt73SLd
	 HeR+vrYjp08ZxwkfL8BI07HQDScj6IQnTxNxKKuguY0kedryvj2//id/fZIpJLxrVr20P
	 AVI6IY73yw2aZHRGP2KN3p8uTAlk9630D1MdaSZgDuUoRem4tl6hkXn+cYjhQ5mBa4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHmi7fNZ;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2C1606A31D
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 05:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHmi7fNZ
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso895499a91.1
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 21:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796881391; x=1797486191; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EpGhlhbja3sy9cw5DqTRnluUgn3NQ59mrsqG7IA22Jc=;
        b=uHmi7fNZ2w3O2k9xCwIuiKby1xj5ACbauHFGQIEfbODzNiOxR7F0rA6ffT5A5KrulL
         I/O5/BDRbD8dvQ7tLehqVf/fuCuSyLzzQbTyzz6HpCN6tIfBR5eAXtn2M3tPJ0RNrZ2k
         2sS4BK28tLUHEeam22OyxHNqzvbbHIWrbPFk5dSbTLKwzK0pDVLabOH3P6iq0DzE/+mA
         MKx2wn/tFqcdgPkbL1fYEpse2vRMDYtX0Ydh/U6mMv6vqtHf+hN3Ml3cgm6SOoxr6gBm
         cVfkhOKHOqiVHFqyxLlSu1EjIzHw8tVREWLejciCxwW04RVL+SN5bCBp9kX6eND8PKhY
         /14Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881391; x=1797486191;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EpGhlhbja3sy9cw5DqTRnluUgn3NQ59mrsqG7IA22Jc=;
        b=LCxAv7etT4wEhixFG+Pv6Ufk/+752pUaaVLUh3yNyHF/vBuD8R5Ye/awJOeAvgULVM
         RqjBslZ48CFS0YBmW6VWzEelWvIiiUpZq2eGBcDX7pC3r7PrUmJrdYdc6Qo8QF2c2Ikm
         7OFgRzUfRR/5mA/RfKrtwuirmGy7Z0ktVQr3blBkBwdx4NtVQfpDV2Q4zsrgiQyRPw7P
         Hp55GdybiFFaBb6DPVBqiSejmv62jbB5knU7CJ9D6YHLeII5FQfisLQ6cVWKskmo6iw0
         O6fIudxQ1AYm8MQnRAr25X7t6vEfG/SfJkYcKpxppVO2307j4gQlw1MjK3lYyvOGTG1T
         H7MQ==
X-Forwarded-Encrypted: i=1; AL+hErGTjI9zLQKBSHbbTGRZJo9nr4WzHkkTVtpbR+FEPyGe3c5N/+kDh80yS6CTLw3Lt9srCIxl3Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFc55ZSryR6Qzoywe6oWtIYBB3RNZYLF0gMwDTCS6iJDUkUO0o4
	T2nLd9D40EmiIVkdNM521O8gms/885E0bpM4XZMmh+labC6k1mTMZ7oX
X-Gm-Gg: AZFdTZfI6mNywWNS/O4RICWhNKBQqPukgxD/dqyMoQ/T8Jbi90TFaAdX395Ap8tQKs7
	VkoWb+tWUJMRiBaZaAruBSgIWzNY2ExsWaLglORwIugydTAibWsACT/cOSZr1lfUqPvtXAYes4+
	TIs7YLKk8kaPkhEFmzJe26jyq8Ob7EaGvqA862HfALdpNHK871aALZei4ccl9OzN+tNTGGN09wS
	PpCYGyOm4fuuVYTVdGrktlCb34IrYgR0QvdDI9JE4E7Gf1neQYfaeFoU8wCf/QE0T4BsLQEhmI7
	sKLIf81Rv9Gl68WfOta8hA6JOBRGuI3DL1J/ry6DqwwH/lyWs9zfBhPJ5px7Iszf/s4agJg2y5H
	GCU0/8B2vOjf0DNR5rkeUa8GxEko57ui1pK/UZCMI5wBNGwGVFSC8S8lyGqbNB0x3uOEOWGf3Dr
	7yMjZ12Nn/fvLKa18gM4lt6ZtB1czLlHR3QPcg7//28IYqZ6tRS0tExkO7UfyX9GwaUWeeHdi4k
	Cuitc9NVFiK6paW1jkDY6c7HQIfYFIz5L7khiy3xtgoc7FNJsHgTAmULpU3jIlqULtzXWy8ib/m
	xyY2lwSLxDUTx4mQb/OX3fofe1VHGRLRJ5clOXI1p5JldDsC5wnbpvDW3C4ApMGHNe2N9LW4ZH9
	Ro62zTjcTIAIajU08dKaG9srd+AbUZNC9ew==
X-Received: by 2002:a17:90b:6cf:b0:3b0:a3eb:759d with SMTP id 98e67ed59e1d1-3b86f6b8832mr5143142a91.10.1796881390847;
        Wed, 09 Dec 2026 21:43:10 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm2184912a91.4.2026.12.09.21.43.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:43:10 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 05:43:09 +0000
Message-Id: <DNGTAIO6VZ3N.3MU0SLW28R066@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-pci@vger.kernel.org>, <iommu@lists.linux.dev>,
 <torvalds@linux-foundation.org>, <gregkh@linuxfoundation.org>,
 <kuba@kernel.org>, <bhelgaas@google.com>, <robin.murphy@arm.com>,
 <saeedm@nvidia.com>, <leonro@nvidia.com>, <tariqt@nvidia.com>,
 <mbloch@nvidia.com>
Subject: Re: [PATCH bpf-next 00/12] net: NIC drivers in BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stanislav Fomichev" <sdf.kernel@gmail.com>
In-Reply-To: <axn5Wgokoc6j5mRg@devvm16445.scu0.facebook.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <axn5Wgokoc6j5mRg@devvm16445.scu0.facebook.com>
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

On Wed, Dec 09, 2026 at 05:18 PM Stanislav Fomichev <sdf.kernel@gmail.com> wrote:
> Do we have any examples of serious security issues in the drivers
> themselves? AFAICT most of the recent issues were up the stack?

few recent examples:
9a24799e219b unprivileged user crashes mlx5.
62b68b774f06 UAF in fbnic
64dcbde7f8f8 crash in bnxt
c0aceaf65b70 another crash in bnxt

There are bugs, RCE, LPE all over the place. Got to start somewhere.

> Any plans on taking a look at the other subsystems that deal with untrusted
> inputs, like file systems? (basically wondering why start with the nics)

I have no experience with file systems, but I imagine similar approach can work there.
fuse did it, so, I guess, bpf can hook in similar places?

bpf was born in networking. Then we did XDP in mlx4, then mlx5,
so I can judge the design of networking pieces and steer bots
into reasonable struct-ops api that imo fits overall networking stack.

> This might be a good excuse to work on netdevs in rust? Then even bpf_nic
> parts can be positioned as hardened vs "unsafe c".
> We'd need somebody on netdev side to review (I can volunteer) and the
> buyout from the maintainers ofc.

well. there is rust-for-linux and there is rust-bpf.
They are quite different.
In rust-bpf we do panic=unwind and using bpf arenas.
rust-for-linux promises memory safety.
rust-bpf adds on top software fault isolation (via arenas), no deadlock,
no hang, no crash guarantees.
I say bpf_nic in C and bpf_nic in rust-bpf are equally safe.

While rust-for-linux isn't really an answer to safety and security
that I'm after.

I still need to push few patches into rustc and into llvm.
Then I was planning to do bpf_nic mlx5 in rust-bpf and compare performance.

> Why do we want the drivers in the tree? If we can give the environment
> that's hard/impossible to screw up, maybe that's a good excuse for us
> to not spend time reviewing driver changes? The distros can package the
> drivers for a seamless user experience.

I think bpf_nic drivers need to be in the tree.
If vendors will not volunteer to maintain their bpf_nic drivers,
I can maintain them. Not a difficult thing to do with bots.

Also consider hid-bpf. All bpf progs go into drivers/hid/bpf/progs/ first,
but there is udev-hid-bpf and people do ship out-of-tree fixes.

All production sched_ext schedulers are out-of-tree and I don't want to
repeat that. See bpf-oom thread when I insist on having builtin bpf-oom prog.

> Btw, Kuba is on pto for a couple more weeks in case you're looking for
> his input (I see him explicitly on CC).

Good to know. I do want his input.

> Would be nice to also get a sense on where this is going long term:
> - What are the plans for full feature parity?

I'm not going after feature parity. I was planning to add bpf_nics
with features that I need. If vendors/whoever wants to add features to
them, then great. Let's collaborate in the tree like we always did.
But there are limits. Take mlx5. It's a jumbo driver that supports
all generation of connect-x. Some of that HW is long dead,
but the code is there in plain mlx5_core driver.
Do we want that in bpf_nix-mlx5 ? No.
The drivers need to support only modern hw and aggressively
drop old things from the code.

> - Is bpf_nic the new meta in driver development?

Too early to say. igb is a simplest thing to run selftests.
mlx5 is fully functional and tested. I have couple others. 

> - Should we encourage new driver submissions to go that way?

Way too soon.

> - Are we gonna rewrite the existing ones on top of bpf_nic?

No. Take mlx5 again. It covers all hw including rdma.
I see bpf-mlx5 powering the card where security is critical
and mlx5_core handling a different card potentially on the same server.
Or mlx5_core powering the hypervisor and bpf-mlx5 VFs in VM.

That's my thoughts so far. We're learning by doing.
