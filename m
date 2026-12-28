Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425542;
	b=s3RLxGxleazK7CPhLPN6URFBUPoGFvOQecdfactlg+MgDN4Oc+CafX9pFS1d/sXpam3Q
	 WFb5nUN0kbYg4toM3crUpyngEp/U5ZQhM3oKN1hITjH5VoIJZ4/LfrqgXGxohtgByyTMs
	 xmhyU2tAJkT1eDWC1LDjiOKEouQ65jqLD2IgPkh4Z4nuNxOtgE+Hw8cXZ4zpukZuWJW+G
	 sLVlpbCR+O0OZoSUxhBJP+T2chUnAQRZ/ZszM2VvEfhirJT4XfOvtU2zAQyJa9/Fj6jK8
	 YaxggAZxZzyZOLFbUnXoJQfmtYv8E6fPxOUPEh2B7vbb5rwUiGPosFq8As85LtSN6EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425542;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T5ZGF4/2WGJfh9Vrx3T18Ww7adrubYg5lDGHNXNRHOA=;
	b=oQNK6Bv7pIjcqCK9oZ2s/MHJ2pw/CUyEaBj56Z28AkD04zgJYXvDYqabc89LIehUrQFT
	 HVg6U3/QhwtDTmDicfGMS9ScjfmN28ivx0BZ0lNbrzLXtiz0uSSJPTfau5CA/FIAGmUUU
	 cQxRYEy6UsVyXsmGwJbQecvdxs+aSgGHnPyCjJ8RjmNJuEdWQ6/MnGR7TtU1dULcbjf48
	 D/EUHn+zOWxWk/jXdOeU3wkvOqDq3uGp5mPy4vZh4dYizZ+/DcXStthtQoKD3uD47AVJB
	 eN8stXCZUuuHbjksSwgb602wWlDQr3bQi+Nc941VNkHTL9Su2e0kDY8g4aq6sfvOijg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4ifLhhI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D61606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 02:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4ifLhhI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258C21F000DE
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 02:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798425542;
	bh=T5ZGF4/2WGJfh9Vrx3T18Ww7adrubYg5lDGHNXNRHOA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=H4ifLhhIW552UAPuTCTs9iLT1cQT2AAcTE2g5eS3kUYNADiNrFqQNHa3dGSztpdPx
	 IMlwEuGU5vsJ/MvLVGCGi8v5kP4Z2s+FxKKpRfwetqfwYWGPXQOE8tW2D2JZLt8jXA
	 0qyBc8Sw4i1SEBRf4p9LW+bCTMN/2pmJhxcPsiUckhK94Y9j8wFvKOxhZKNpb27JbX
	 G9qMFEK1MMlO40ivG9Wm2+/5BlD3zbcLme7jiwqwbsDiRBEWG44OQfB7OH1PxNJuym
	 jbLbimDHuYbNgH2NilMbGRdjYXuqwUmuykdC3om5VLqbN3CpIITk0nVFrX4yO/GV3g
	 6l90UojJyIZ9Q==
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so3087450f8f.1
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 18:39:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG1exY/3CNYOU51q2rc4BktB38VcsxXKRApy2l8VnACJqCtn+REvFTpbe/rjTpH+w2tuvPHVw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF0M6uLDthotH6mZXjsFXOEn+WVct44E21XDxLNqxWmzvgdseXp
	W4t7JTVIeMWIgzYwRg0WHP1hFSbVZAonH5sXKUopjNKg35X2YftTKLzrzViq9cybeU3WqGehm2A
	3gbkJZAxX3PhZBgnAwLs83mgy3iBMC7Y=
X-Received: by 2002:a05:6000:1889:b0:4ef:b21f:b240 with SMTP id
 ffacd0b85a97d-4effe7bd1fbmr28259664f8f.40.1798425540563; Sun, 27 Dec 2026
 18:39:00 -0800 (PST)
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
 <20261226083806.1182153-1-tan.hu@zte.com.cn>
In-Reply-To: <20261226083806.1182153-1-tan.hu@zte.com.cn>
From: Guo Ren <guoren@kernel.org>
Date: Mon, 28 Dec 2026 10:38:48 +0800
X-Gmail-Original-Message-ID: <CAJF2gTTMYC+9oOWr85SMR8L8E91_3mtfGnEuiEhLdKRRgXCMCw@mail.gmail.com>
X-Gm-Features: Aa3M54pA9UJv1smXYSvkdrz_HEQdMN61ctcBu9R9sMRtD0XYxMO8F-pWWKU85is
Message-ID: <CAJF2gTTMYC+9oOWr85SMR8L8E91_3mtfGnEuiEhLdKRRgXCMCw@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: tan.hu@zte.com.cn
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, cuiyunhui@bytedance.com, 
	dai.hualiang@zte.com.cn, david.laight.linux@gmail.com, he.yilin@zte.com.cn, 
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

On Sat, Dec 26, 2026 at 4:45=E2=80=AFPM <tan.hu@zte.com.cn> wrote:
>
> > On Fri, Dec 25, 2026 at 11:26=E2=80=AFAM <zhang.cheng35@zte.com.cn> wro=
te:
> > >
> > > Dear Zhanpeng Zhang
> > >
> > > Hi=EF=BC=8C
> > >
> > > Why does the patch remove 64-bit access ? We suggest that adding two =
32-bit
> > > accesses support as an optional workaround while preserving the exist=
ing 64-bit
> > > access, rather than removing them.
> > >
> > > 1. In issue [1] ,Ved Shanbhogue pointed out that "Software may access=
 a 64-bit
> > > register using either a 64-bit access or two 32-bit accesses. This ch=
oice is available
> > > to software; it is not an implementation option for hardware. Hardwar=
e must support
> > > a naturally aligned 64-bit access to a 64-bit register." However, thi=
s patch removes
> > > all 64-bit access , which is inappropriate.
> > >
> > > 2. The original RISC-V IOMMU driver uses 64-bit access functions by d=
efault.The
> > > two 32-bit accesses should be a KCONFIG option or vendor specific swi=
tch. ARM
> > > added a workaround for two 32-bit accesses rather than removing nativ=
e 64-bit
> > > access [2] .
> > >
> > > Above all=EF=BC=8Cwe suggest that adding two 32-bit accesses support =
as an optional
> > > workaround while preserving the existing 64-bit access, rather than r=
emoving
> > > them.
> >
> > 1. There is no guarantee of single-copy atomicity for 8-byte accesses
> > in spec. Quite the contrary: the spec explicitly and unconditionally
> > states that "Whether an 8-byte access to an IOMMU register is
> > single-copy atomic is UNSPECIFIED" =E2=80=94 with no qualifications, an=
d no
> > exceptions attached.
> >
> > 2. The phrase "may be accessed" in that sentence does not imply any
> > requirement that hardware must support 64-bit MMIO access =E2=80=94 it =
is
> > permissive language, not mandatory.
> > Notably, the very next sentence regarding 32-bit MMIO access states:
> > "Registers that are 32-bit wide must only be accessed using a 32-bit
> > access." The contrast is telling: when the spec intends to impose a
> > strict requirement, it uses unambiguous normative terms such as "must
> > only", which is conspicuously absent in the 64-bit case.
> >
> >    MAY   This word, or the adjective "OPTIONAL", mean that an item is
> >    truly optional.  One vendor may choose to include the item because a
> >    particular marketplace requires it or because the vendor feels that
> >    it enhances the product while another vendor may omit the same item.
> >    An implementation which does not include a particular option MUST be
> >    prepared to interoperate with another implementation which does
> >    include the option, though perhaps with reduced functionality. In th=
e
> >    same vein an implementation which does include a particular option
> >    MUST be prepared to interoperate with another implementation which
> >    does not include the option (except, of course, for the feature the
> >    option provides.)
> >
> > Ref: https://www.rfc-editor.org/rfc/rfc2119.html
> >
> > --
> > Best Regards
> >  GUO Ren
>
> Thanks for your reply.  I have the following questions.
>
> 1. "A 4 byte access to an IOMMU register must be single-copy atomic."
>
> The atomicity of a single 4-byte access does not automatically make two i=
ndependent
> 4-byte accesses equivalent to a single-copy atomic 8-byte access. Therefo=
re, although
> 4-byte atomic access is mandatory, it does not follow that an 8-byte acce=
ss can necessarily
> be split into two 4-byte accesses by software as the side-effects.
>
> 2. "The 8-byte IOMMU registers are defined in such a way that software ca=
n perform
> two individual 4-byte accesses, or hardware can perform two independent 4=
-byte
> transactions resulting from an 8-byte access, to the high and low halves =
of the register,
> in that order, as long as the register semantics, with regard to side-eff=
ects, are respected
> between the two software accesses, or two hardware transactions, respecti=
vely."
>
> The specification permits software to operate on a 64-bit register using =
two 4-byte
> accesses, provided that the software can ensure that the register's side-=
effect semantics
> are respected between the two accesses. However, from the software perspe=
ctive, I do not
> think a generic driver can ensure that all hardware implementations neces=
sarily behave
> this way. According to the specification, this access pattern is merely o=
ne way for hardware
> to implement an 8-byte access, It does NOT mean that hardware MUST ensure=
 the
> correctness of two 4-byte accesses, especially in cases where the hardwar=
e has already
> implemented atomic 8-byte accesses.
>
> 3. "Whether an 8-byte access to an IOMMU register is single-copy atomic i=
s UNSPECIFIED"
>
> I think the atomicity here is with respect to hardware, and software does=
 not care about it;
> what software needs to care about is only whether the register semantics =
can be satisfied.
> Regardless of whether the hardware supports atomic 8-byte accesses, 8-byt=
e accesses in
> software should be compliant behavior. This can be substantiated by the w=
ording of the
> specification itself and the reply "Any hardware implementation that does=
 not support a
> aligned 64b access to a 64b register is not compliant" from Ved Shanbhogu=
e at link [1].
>
> If the hardware supports 8-byte atomic access, an 8-byte access by softwa=
re is undoubtedly
> fine; if the hardware does not support 8-byte atomic access, as in point =
2 above, it can be
> implemented as two 4-byte accesses provided correctness is guaranteed. In=
 either case,
> software using 8-byte accesses is compatible.
>
> 4. "Registers that are 64-bit wide may be accessed using either a 32-bit =
or a 64-bit access."
>
> According to the specification, 4-byte atomic access is mandatory for har=
dware, but hardware

That's precisely why I would prefer to use 32-bit accesses by default
in the generic driver. The specification explicitly mandates single-copy
atomicity for 4-byte accesses, while whether hardware is required to
support 64-bit MMIO accesses is still under debate.

Many existing hardware implementations have been designed without
64-bit MMIO support based on their interpretation of the specification.
Regardless of how this debate is eventually resolved, these
implementations exist and need to be taken into account.

While a single 64-bit MMIO access may be faster than two 32-bit
accesses, I don't see any tangible performance benefit for this
driver, as the accesses in question are all one-time configuration
operations and are not on the performance-critical path. The counter
consistency issue David raised is relevant to the HPM driver, which
is being discussed in a separate thread.

I have no objection to retaining 64-bit MMIO access support in the
driver, but I would prefer to make it optional. From a compatibility
perspective, I believe 32-bit accesses are the more reasonable
default for the generic driver.

--=20
Best Regards
 GUO Ren
