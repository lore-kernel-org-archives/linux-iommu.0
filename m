Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198771;
	b=aLXnzWdaixZ3Fmh9s6lZeUXzzJFPfhV29vlAOk0hurtfwmeqhaZzAstwdgqELw8C9xMn
	 6opaquD36DIcWFNf8dGhUtmN63pZ11qlUkZR+coQazGy4vsO/DCiCIIb6KXIpBlp8tB9+
	 iIcY76Xb7ITdzIdkiChJjiSEvgNo3Df/eZqIWZUqCoEUESfYJgQHE3VkzqQtLoBH5RK2T
	 VCcU6TxJvYdaggH2cTozm4Le3bHLVlnD5R9GxkMYSY5K4303Shkc49SrSZDFQJJX1LiRo
	 pSvTdqIshIDr0Au/49uH1js6QG2hZoOzcapSFKet6BvhGI1J39u6uwlRdidNvbi9gRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198771;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eQDdmtavO2Lk0245BDxZJG642HRFihKTcbDtvBdCHLY=;
	b=tO9B63p+pLux0FVOxj5L7EYbhyJ7idJl6xIVkStWqG7miDeXmgrRpriOM4EE3ACf2oKu
	 rm1Fr+hQ9CHYtEjaq5sqfgYqGRVYvVbt6aFB61SE1w9AHZCNx+m6f9F27tllFvk2qJFEV
	 QXvkv0E12pYjd5l1AWl1nMGlTsQIxt2d0n9he6Im8K+DCqpa3BYBr2j2yuewqDA/u3k20
	 zVvoJFHK0CMKBihCy0UUMP5rkFdZbT1WA8cBl6HwwiKjw3VvVZBRlcU1Avs5B4bwYHJqo
	 fKUEW2cLqJ6TpFUJIqcpnZYvBMJ1P1r09SgCxSXAjPVYANFdTbeJsjtlBY0PYZ8oviw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdOhL0DK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8348E606A31A
	for <iommu@lists.linux.dev>; Fri, 25 Dec 2026 11:39:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdOhL0DK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB5E1F000E8
	for <iommu@lists.linux.dev>; Fri, 25 Dec 2026 11:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798198771;
	bh=eQDdmtavO2Lk0245BDxZJG642HRFihKTcbDtvBdCHLY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UdOhL0DKvzmwxzelnfSG55v47Vbfg+q6VRnbVCyePxJlRK0AlR5diykAjiSC2Xg0A
	 scBVwfvCbwSUa+6zZ8ccz3Ryeh4P++S3sfYFt1IOEcHKV7co3a5ElmcrOuuXNgrBXM
	 SE1Qhz/tdT3sbRr3nTno2NTt65dfFR5H8mQRyccGaQo8Uuktt1fRm4JRfE3gKrmBMS
	 HjDRnHi8S4Y19KWWo0SAkvtnn+zZx0tax2G7G2jlDctpNqTaVLIzfh9xHPyDaPmJb+
	 kDdHg2HWw+f+pYdQQaUWb0K02pkzFuJrWZAoOT8juKaFu8NaUL6BCuweJAFmj7y187
	 hX84dC90HwsTg==
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1281844f8f.3
        for <iommu@lists.linux.dev>; Fri, 25 Dec 2026 03:39:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGF+d1NdMaPWV67KZksHNhR4hBDc/CWGcD604ubydNGRSQXnrQJvKTQEpPSG+JaI7PppNQKVA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGCVbv27Ro3weyPLeuZVMs+f6HKFqKUeR1566C7AxyZKBerXZsC
	bIeW0RVY9pPDsKU+QYvM876lhdq6cDa0M7bUyFMHoBxTVi8L15hkWSaw2kW1ENqmh8TZvJJ2PY9
	jGPujhoW6i+bsJuXtMVW8RGaeMGnIWrA=
X-Received: by 2002:a05:6000:40c9:b0:4ef:f7c7:a3ff with SMTP id
 ffacd0b85a97d-4f00dbfcee7mr18770741f8f.20.1798198769913; Fri, 25 Dec 2026
 03:39:29 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
In-Reply-To: <20261225112620890x98Udt9o-aXVkltI85Ttz@zte.com.cn>
From: Guo Ren <guoren@kernel.org>
Date: Fri, 25 Dec 2026 19:39:17 +0800
X-Gmail-Original-Message-ID: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
X-Gm-Features: Aa3M54pukMQBhxDG4tFHRVtKttwkdr8AKowdOPryDLS4NSpfpcq3sFX_dsynYoM
Message-ID: <CAJF2gTQmcdFODc2Z+6ehR7TEYeKSUX2f37aSqBN1TzPooy38RA@mail.gmail.com>
Subject: Re: [PATCH v3] iommu/riscv: Use 32-bit MMIO accesses for 64-bit registers
To: zhang.cheng35@zte.com.cn
Cc: zhangzhanpeng.jasper@bytedance.com, robin.murphy@arm.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	david.laight.linux@gmail.com, wangruikang@iscas.ac.cn, zong.li@sifive.com, 
	cuiyunhui@bytedance.com, yuanzhu@bytedance.com, iommu@lists.linux.dev, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	tomasz.jeznach@linux.dev, joro@8bytes.org, will@kernel.org, 
	zhu.chaomin@sanechips.com.cn, li.hao305@sanechips.com.cn, 
	wu.yong11@sanechips.com.cn, tan.hu@zte.com.cn, jia.yunxiang@zte.com.cn, 
	dai.hualiang@zte.com.cn, liu.wenhong35@zte.com.cn, xue.lei1@zte.com.cn, 
	jin.qi@zte.com.cn, liu.qingtao2@zte.com.cn, ye.zhihao1@zte.com.cn, 
	lv.yating@zte.com.cn, he.yilin@zte.com.cn, song.yuna@zte.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 11:26=E2=80=AFAM <zhang.cheng35@zte.com.cn> wrote:
>
> Dear Zhanpeng Zhang
>
> Hi=EF=BC=8C
>
> Why does the patch remove 64-bit access ? We suggest that adding two 32-b=
it
> accesses support as an optional workaround while preserving the existing =
64-bit
> access, rather than removing them.
>
> 1. In issue [1] ,Ved Shanbhogue pointed out that "Software may access a 6=
4-bit
> register using either a 64-bit access or two 32-bit accesses. This choice=
 is available
> to software; it is not an implementation option for hardware. Hardware mu=
st support
> a naturally aligned 64-bit access to a 64-bit register." However, this pa=
tch removes
> all 64-bit access , which is inappropriate.
>
> 2. The original RISC-V IOMMU driver uses 64-bit access functions by defau=
lt.The
> two 32-bit accesses should be a KCONFIG option or vendor specific switch.=
 ARM
> added a workaround for two 32-bit accesses rather than removing native 64=
-bit
> access [2] .
>
> Above all=EF=BC=8Cwe suggest that adding two 32-bit accesses support as a=
n optional
> workaround while preserving the existing 64-bit access, rather than remov=
ing
> them.

1. There is no guarantee of single-copy atomicity for 8-byte accesses
in spec. Quite the contrary: the spec explicitly and unconditionally
states that "Whether an 8-byte access to an IOMMU register is
single-copy atomic is UNSPECIFIED" =E2=80=94 with no qualifications, and no
exceptions attached.

2. The phrase "may be accessed" in that sentence does not imply any
requirement that hardware must support 64-bit MMIO access =E2=80=94 it is
permissive language, not mandatory.
Notably, the very next sentence regarding 32-bit MMIO access states:
"Registers that are 32-bit wide must only be accessed using a 32-bit
access." The contrast is telling: when the spec intends to impose a
strict requirement, it uses unambiguous normative terms such as "must
only", which is conspicuously absent in the 64-bit case.

   MAY   This word, or the adjective "OPTIONAL", mean that an item is
   truly optional.  One vendor may choose to include the item because a
   particular marketplace requires it or because the vendor feels that
   it enhances the product while another vendor may omit the same item.
   An implementation which does not include a particular option MUST be
   prepared to interoperate with another implementation which does
   include the option, though perhaps with reduced functionality. In the
   same vein an implementation which does include a particular option
   MUST be prepared to interoperate with another implementation which
   does not include the option (except, of course, for the feature the
   option provides.)

Ref: https://www.rfc-editor.org/rfc/rfc2119.html

--=20
Best Regards
 GUO Ren
