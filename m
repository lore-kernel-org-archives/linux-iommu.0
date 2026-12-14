Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232895;
	b=KJZwqmF3keHcG/Uq2lcYS3h0QIez2Vm8ykvDWvzYlMKyZshQbmKM8yMMm/5hfoHsgrSP
	 h+XLq3PcgCyAPuQ0ZHXYfgL0JPDf1T6ZiJ5d0FVfTPteezbLXM3nq8p0fw432ANXPwDqd
	 hSUeErIxapVggAxvEqStmSI8fcb38Z+hPiv+Jc7/MZU9bsGmSrCjtSI7Gy8JFfaXbWDXZ
	 KXyokrFQwL67I0JmdTFbibGTptwnXhSj+S6CIk7pxJY48+NTEZ+QPSEgMJGbSdYDlsa16
	 7g+SWxVCMSI+FrksLD4XilRetNBO3cb3IqBZAENO/Qmq+Yg0CYSQnv3xFoIFhUej5dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=emqymTo7wPcZCV2HP6qJsAa+sObD5LIoMKVdBkthtpg=;
	b=EkQOpX+RjK/6LS6fyYXIXYUv0l9usyoahR1P2MuNFHJ8xWI79I6en92Yzr3ORHpLOjaS
	 0lQmQ/XAJMwRu3hLWnsFzFmV2E33eIEfNI3h0Xl5Lx2b7bHIk27nUavEmbZimdUZvrfki
	 l4JYVoMdNTgp+4srZB1QwNkQFWZ2s2LXEFkdi+Kq0WpMC/ckbCs/jGryY/zct9KF0d0dR
	 A4Oe5ut4IYl8dwFFAHnLBXg/DgVK22cL5PiXvmLossR8MVl2brawkliM0+kNgt5+f8AiS
	 fQRTVqM6djhMlXNFhpoldcvKapyb46QcSq3UlxOCWgNV1LTiauX9QypHmB/45YOy4Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDVZ+WPn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFD2606A31D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 07:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tDVZ+WPn
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7956527eec.0
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 23:21:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797232894; cv=none;
        d=google.com; s=arc-20260327;
        b=ma9V8mdV5qD84U0NBYtGWFaCF4U963Mk3H9ES1SqbyzCRE3kmWWJTpgONrPpD84bo3
         p9TTg4fcLMS0PiqkiZLDIezBDlyZvr0seuSqlRYnM92Tvr12WxQeesATnQ7s9jhXzlBJ
         ncySlhzqLB13ugFAR+5oiWZpZnlK1CVliO91olN3KMfage1NUsp5ob18jMbAIejcF0CJ
         8rQGqyySYBGyQXtE1w2sdxV9HvqKSiO6+zNfGjfmiHmFkVVfzJBIGYKqgiAWBoaEBm5x
         N0CLPyRwZNLt6OsNlzYMNn8AqWEu4zAOyOCExq6zIEO8qEDVMooA7tuWrQIBvE4vPWT5
         OIuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=emqymTo7wPcZCV2HP6qJsAa+sObD5LIoMKVdBkthtpg=;
        fh=bWlEXBsZBrKTdZmIsSBzSB1t5eJGYfB/n9LHAi5YzH4=;
        b=BVHh9p8nToT0Nu1AGL/GaCPjGpMImQX911Na4ayHTgRhtWezekh4l1N+Yz3eI6QsCF
         ywZgW58tpDZhPeBA8Lw1o0FrNwwJClCr2YJZmZ2iQfROFczp8zdFM27KdztRZeLh8c7k
         gDU4VndLpAWtMzODmDktLrUwX7t2XL90FuAtZfpKK+fXDsdIROO4imNjO/qdOrha/ur9
         Y6ph7d2OTXIiXXIZmvW5hV3ih0OqxRzUGzxScH4iKoKPN6RyPei7TWtp+gi3cIaqxeaw
         S7T+Ln8ovxf2cQE7ewOGqbbwbuCXJpccTMhOJbUs2FxNqQwQowVOrPrDHdHA37+2fOZJ
         et6g==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232894; x=1797837694; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=emqymTo7wPcZCV2HP6qJsAa+sObD5LIoMKVdBkthtpg=;
        b=tDVZ+WPnUXHT0hxLUZBeESxjqrA8OIStfrP/ztN5AI7kupZLGxkpu4+Ezg8ASdYsGu
         TUrlDs03Y9ZOf1EqsS+5ucS9tStQ/S/vyeHtVgEj3N2QgwNnF3pD5PP788AOVmHY7u3/
         TkprL/legG6YGwANvCnZY4ojkgdYYPtu4sVG+fDINEbkEwMnpkv7OHuGFyVFoRSraONS
         Afh0+hdzpkbw/jt1VFpvLC8V+YGb2N1cEKdFfQFKP8X09ms0L3e9vEHCWiT7WTnKovUt
         amJ2cSbIxZokz6TXO7hVTJZqAeBYc9piD0Tf7xcmZOHaOBMRvp9dMfRll3MoRL1xB8O+
         +yKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232894; x=1797837694;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=emqymTo7wPcZCV2HP6qJsAa+sObD5LIoMKVdBkthtpg=;
        b=T5nYqax5QnIrX+4w9lw0FBnomxSggN094WYnkVmpoICiNZdRxcMmFi1L4b5BgLAQ/B
         F66Kr0ccbWFxpk/fJEJI1hrJPcc1auIyG8sFskDblavT4U7olZlnA5N2f5J0mIighZlj
         woNq5fZ/OHQc5tsZwlTuPnMd1jXFtZJXqa0LbhQs/HXHwmUonOMTmGEBG8/H10233TQc
         ZQ6XHJKyHRrVvy2fqXWsuwqwR66rN+LqpyEiJujDHGXMGCOr8dhrWWNUn3eH3hgb6Qo8
         Oxwez7fD+xiihGky/CtZZ+E6bf0ohjRsgLFjYv3kdB7+7pXJ1rTe/mT4OeVFJBJOzViz
         cWfA==
X-Forwarded-Encrypted: i=1; AL+hErFm6t0Tjk6DkuRBTvjHMXR6rjgBYC9U8Y9ra+8gjwQpCegznunYuUdrU7BFG7Q90BlrNuUmsw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG7CP+hygGEMjcx5CUKzp4vW0SpnB001BVP9RPwy+GKvq2g/UHI
	xKU5qGxPiXiXwE3ClEAMCq9kB4bLSjxMxiHWKHn4NVN51BwQT91wr3sOAIuRl/kiCLjv1W2DC+8
	cjiGyW/wEM3Syr+KMw1GatEFAd4OPhA0=
X-Gm-Gg: AZFdTZd/PgTHvMQW/UfqgssYURpQPRRIu6owPVmQpyNInTPFgHyTs3bYRCoYKqd/AW6
	c87KHcoHsQCWBAWLLpqA4BZz6YfwltRqvzSetkIUAN+4Ec/s2Ybxv19Lh3n0lQwcwMTIXPBoOoP
	OfvZpycYsakyWn3+Wzy3Vm/uVDwaI9tZ7IhXmEnBtlffz/0B6kUxsA0SBMvH70EUm6bBCfrEdWX
	IxpLH79mG52cR3UOu1aJ4xfmtkXz6i96H5wYUqcThsdJYhKATAP0ak7Bfc5Mgo0cWMOFDL99p9s
	bNgSfUlOkW9x9OLnrezX/uuej2cbhI3Tpxb/eNX6xlUodt8ylcnLEsqVVmjs40EzHAEoJDU4wrC
	8gAXzmc8qWnDAY0StSXJEoFmRBvw/AyYDJkJM
X-Received: by 2002:a05:7300:2d04:b0:386:a0c0:5e59 with SMTP id
 5a478bee46e88-389fc938f73mr7074375eec.20.1797232893990; Sun, 13 Dec 2026
 23:21:33 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAGvcwsDdKSZe0reeuT0eQabaSbM6+KAfwFimxiqhvKrjD2nQeg@mail.gmail.com>
 <3304e166-c2e6-4bda-bc75-46ca73f836e1@linux.intel.com> <CAGvcwsDMECLevqiy5iY2LOpPAoFknYVp+bJ+HDX8YemdzeUJCA@mail.gmail.com>
 <CAGvcwsBkQbYmHpMGHT3oRYKZDs+5VBJRFK9YJOGDJxh9WCtmZw@mail.gmail.com>
 <84d6edb4-b85c-405d-b22c-693d4ea5451a@arm.com> <CAGvcwsDGF5ZO+NFigkYcMemr5OmfeSkgvFFMdnSiX_R1sb19TA@mail.gmail.com>
 <4cf3ea0f-2aea-4d55-a460-2b16d9f20464@arm.com> <4cdfd100-0c5e-41ce-ac5f-7c5407bc506a@linux.intel.com>
In-Reply-To: <4cdfd100-0c5e-41ce-ac5f-7c5407bc506a@linux.intel.com>
From: Pe3k <pe3cek@gmail.com>
Date: Mon, 14 Dec 2026 08:21:21 +0100
X-Gm-Features: Aa3M54rwHzVTylvYh4b6Xhux2j-7CB7BoTlhhfoiyP5RSu6owGcywz1EwcvFlE4
Message-ID: <CAGvcwsAJM6BzDRsekD+xyYM_cTBykNOq4r9WzGHNMkJrBbq7xg@mail.gmail.com>
Subject: Re: iommu/vt-d: data corruption, AHCI gets IOVAs inside its RMRR (HP Gen8)
To: Baolu Lu <baolu.lu@linux.intel.com>
Cc: Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev, 
	David Woodhouse <dwmw2@infradead.org>, Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, regressions@lists.linux.dev, 
	Jerry Snitselaar <jsnitsel@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Baolu, Robin,

Thanks, both.

Yes, that is the case on the Gen8. Slot 00:1f has only two functions,
00:1f.0 (ISA bridge [8086:1c54]) and 00:1f.2 (AHCI [8086:1c02]). Both
are conventional PCI endpoints on bus 0 (no PCIe capability, so no ACS),
and they are the only members of IOMMU group 10:

  pci 0000:00:1f.0: [8086:1c54] type 00 class 0x060100 conventional PCI end=
point
  pci 0000:00:1f.2: [8086:1c02] type 00 class 0x010601 conventional PCI end=
point
  pci 0000:00:1f.0: Adding to iommu group 10
  pci 0000:00:1f.2: Adding to iommu group 10

The RMRRs at 0xf1f7e000-0xf1f94fff list 00:1f.2 in their device scope,
but not 00:1f.0.

Baolu, I would prefer that you post the patch, as you know the driver
and its conventions much better than I do. I will test it on the spare
Gen8 with the same setup as before (v7.4-rc4 or whatever base you
prefer, translated default domain, 6 parallel copies, iommu:map trace
on the RMRR range) and report back with a Tested-by.

Thanks,
Peter

On Mon, Dec 14, 2026 at 2:37=E2=80=AFAM Baolu Lu <baolu.lu@linux.intel.com>=
 wrote:
>
> Hi Robin and Peter,
>
> On 12/10/2026 12:19 AM, Robin Murphy wrote:
> > On 09/12/2026 6:09 am, Pe3k wrote:
> >> Hi Robin,
> >>
> >> Thanks for the explanation. Understood that the real fix is untangling
> >> iommu_dma_init_domain() into its domain and device parts and hooking i=
t
> >> into iommu_setup_default_domain(), and that this is not a quick change=
.
> >>
> >> Since the current behaviour silently corrupts disk data on these
> >> machines (since 5.11), would a minimal interim fix be acceptable for
> >> mainline and stable until then? For example the one-line change, or a
> >> variant limited to the boot-time probe path. Or is it better to wait
> >> for the rework?
> >
> > Yeah, we really should do something for stable, but having had a quick
> > play with trying to pass extra flags through the existing flow, it seem=
s
> > hard to do something sufficiently simple from the iommu-dma end that
> > isn't also horribly sketchy and liable to attract dozens more patches
> > attempting to "fix" it further...
> >
> > While it's still a pretty yucky option, given that it does seem to be
> > isolated to these particular HP systems, I wonder if a quirk in
> > intel_iommu might be the least-troublesome workaround for right now? It
> > seems that intel_iommu_get_resv_regions() already makes RMRRs common
> > among devices downstream of a conventional PCI bridge, so doing the sam=
e
> > thing for functions of a conventional PCI device on the root bus - whic=
h
> > according to the logs on the bugzilla appears to be what we have here -
> > seems like it could be simple and justifiable enough? Baolu, how much
> > would you hate that idea?
>
> I don't hate this idea at all. In fact, I agree that an intel-iommu
> specific workaround is the most practical approach right now, given that
> the Intel VT-d community discourages expanding RMRR usage (it is
> strictly treated as legacy compatibility), and the intel-iommu driver
> already shares RMRRs across devices downstream of a conventional PCI
> bridge.
>
> We can keep this workaround tightly scoped: limit it to functions of a
> multi-function device on the root bus that lack ACS isolation and
> therefore share the same iommu group. We need Peter to confirm whether
> this is indeed the case for the HP Gen8.
>
> Peter, are you willing to submit a formal patch for discussion, or would
> you like me to post one? I don't have a Gen8 machine handy, so either
> way, we will need your help to verify it.
>
> Thanks,
> baolu



--
