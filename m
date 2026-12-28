Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798429400;
	b=JFESjzH4L6Kicbj0CuPiP7xXDq8sTYkHPDFT9p6bFkoTjk1ScJXhnLEyjFfPc3HHU+tm
	 AHgY4hadGhg6Ylx0Qatc7HFSH9exgQQYfVBnVVV+sXsnsa3YR8011E3lew50oVtQfCN2y
	 YqITb0rKRg+3rsjhT7mGvMj01p6jhMXKAP0IBMY1GuX+0aGP/1VBgQzozEaRH9l8LR6ZP
	 8aVNTeuFZ4oa9oOtZH9LfecwBfV+oXwRYmN+ONhvD5/S5WobdwZv7yUjzGiJpFPUTH9ct
	 wCKbwnTvX2Liq7+dxAaUK4DCwW4wDktJtc9TuRkjYxTFwqnXOmq291dRSwI4jfpSA9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798429400;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8avpcNVrWhBSs+n2KjCKnJjsJonEQRuPEPLbpGtYm+g=;
	b=eTLrU2IFNpCSQfPfkXxQ6+QOXD6LJrnxZH2m/hLjYgA78P9hk5B42bdL1ORmvjzwg7Du
	 XpGUTAF7pEZ84B/bYlTOhGx10IsF/IFgsQXqv4kAOVSNFwv5DwInqjDyXmE+AuW7SqDD0
	 RH4d7L353RhjSnv88n7orXYrCZ1miZU3nSgBTNDtTrHWjBXZ9CaTksMR9WJL5X/0iVkLF
	 T8LEV2cmRXY6T7b3Up1moDxL51DPwUoOec384gG50uOYndPHQp8OPd/4UXvwLHXalYGJv
	 vnKx4+XNC5JoxjFBf1vSMmuoA/YLiTA+vQ5OzAF0bpj32ovX99E80XiqRJcbqdOfHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGUTMz6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2399A606A682
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 03:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PGUTMz6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A502E1F00AEF
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 03:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798429399;
	bh=8avpcNVrWhBSs+n2KjCKnJjsJonEQRuPEPLbpGtYm+g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PGUTMz6ou035QPLAuoO+CIeY80wwFbqGCoiAw/ND/ZZym0Wk5b7OKzKg5QxcvtrbU
	 2m67hX+e1Qw6E1JFGhhTviijBJfF9X2Z4XM7F4btnzX4RZS81ZYKz5AioxbtGifVXp
	 D2oeJf/2M+kNSyo6l6jVE/zi/KjjSd+HqXAkq/oIeUVTE8D8C/PuQiYjVtgJPiEBVz
	 /Ve472mYbNaRZxaazvwJP1TZ1Y5MIyyB5Gm4H2sR0aywBhp2u2cEm9EkEGRb5ZTakH
	 XCaoYxWxiNk4L1YQR/14JsrkOpo0f1UuaVr8dlyv0dyh9zVxzDY1cmmx0w+nCRgstV
	 E3n8MD3xGZB/A==
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efdb556955so2627066f8f.3
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 19:43:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFTcfTxZcc0SizfKsIkGNVDfNTE+brvvE9S1bS56TS2O/pjXcWd0+WMPF3UX8jgu76yE+Yw3A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEVDipHEhTWTHamue7lEyfhYyQ1Be497DK3g2mJQ42Iep2aozPX
	5AqRtIw+AaQkVXUNmIZmXIEqWcIo3JcJu+RtRgsC3zDnquSWBe12v46zknnKIHibypxjyYz2egA
	IYCaHViSTn/8cQVkhm9ozCNM9OeKp7Ew=
X-Received: by 2002:a05:6000:2381:b0:4a2:ee0f:4fa3 with SMTP id
 ffacd0b85a97d-4effb7a5b37mr29026281f8f.8.1798429398235; Sun, 27 Dec 2026
 19:43:18 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
 <20261226083806.1182153-1-tan.hu@zte.com.cn> <20261227123228.03335e23@pumpkin>
In-Reply-To: <20261227123228.03335e23@pumpkin>
From: Guo Ren <guoren@kernel.org>
Date: Mon, 28 Dec 2026 11:43:04 +0800
X-Gmail-Original-Message-ID: <CAJF2gTTBSX1_3K9eGPG-gJ4y5eD=3Kdk5Mv7yyFhAorgKfqPqQ@mail.gmail.com>
X-Gm-Features: Aa3M54pOwaUPnsMr9IEDR9S2YYv3K1QGJdE5dpba9NnnXtMXAjBIoJcRYYFO_ws
Message-ID: <CAJF2gTTBSX1_3K9eGPG-gJ4y5eD=3Kdk5Mv7yyFhAorgKfqPqQ@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: David Laight <david.laight.linux@gmail.com>
Cc: tan.hu@zte.com.cn, alex@ghiti.fr, aou@eecs.berkeley.edu, 
	cuiyunhui@bytedance.com, dai.hualiang@zte.com.cn, he.yilin@zte.com.cn, 
	iommu@lists.linux.dev, jia.yunxiang@zte.com.cn, jin.qi@zte.com.cn, 
	joro@8bytes.org, li.hao305@sanechips.com.cn, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, liu.qingtao2@zte.com.cn, 
	liu.wenhong35@zte.com.cn, lv.yating@zte.com.cn, palmer@dabbelt.com, 
	pjw@kernel.org, robin.murphy@arm.com, song.yuna@zte.com.cn, 
	tomasz.jeznach@linux.dev, wangruikang@iscas.ac.cn, will@kernel.org, 
	wu.yong11@sanechips.com.cn, xue.lei1@zte.com.cn, ye.zhihao1@zte.com.cn, 
	yuanzhu@bytedance.com, zhang.cheng35@zte.com.cn, 
	zhangzhanpeng.jasper@bytedance.com, zhu.chaomin@sanechips.com.cn, 
	zong.li@sifive.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 8:32=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Sat, 26 Dec 2026 16:37:21 +0800
> tan.hu@zte.com.cn wrote:
>
> > Therefore, from a compatibility perspective, I think that on a 64-bit h=
art, the driver should
> > access registers using 8-byte accesses by default to avoid relying on t=
he correctness of the
> > hardware=E2=80=99s semantics for two 4-byte accesses.
>
> I don't think there will be very much difference between the hardware spl=
itting
> a 64-bit access into two 32-bit ones and the software generating such acc=
esses
> in the first place.
>
> But I don't remember anything in this thread that says that the hardware
> doesn't have to support 64-bit accesses.
Conversely, I don't see anything in the specification that explicitly
mandates 64-bit MMIO support for all IOMMU implementations.

For example, why should an IOMMU in an RV32-only system, where no bus
master can issue a 64-bit MMIO transaction, be required to support
one? Furthermore, if two 32-bit accesses are architecturally valid on
RV32, what makes them any less valid on RV64?

> That doesn't mean there aren't broken implementations...
> So always using 64-bit accesses is probably best.
> They are likely to be considerably faster than doing two 32-bit accesses
> in software for all sorts of reasons.
> You also don't have to worry about the cpu changing the order of the two
> 32-bit accesses (which the cpu may be allowed to do).
>
> I'd imagine that a most of the write accesses are actually done under a d=
river
> lock and when code logic stops the value of the physical register matteri=
ng.
>
> I'd guess the main issue is reading counters where there might be a carry
> into the high 32-bits between the two reads.
> There are all sorts of schemes for getting a value for the counter that
> happened between when you started reading it and when you finish.
> If the hardware splits the 64-bit cycle you can assume that if the low
> 32-bits are larger than some value (which might be 0) the value is correc=
t.
>
> David
>
>


--
Best Regards
 GUO Ren
