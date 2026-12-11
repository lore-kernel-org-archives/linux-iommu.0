Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797009687;
	b=SLDfr+NTfTMsX9r9JXW0jJVT1lnoPbH/7CyMsgoWN1mF7jH86HghXCXnZCDBkXh+Ftrc
	 m3QocancxKal+FPsZ+Sjjt+DzNVxamwmC1nJaxKar107mOFimc7vLR5k649qITHkkgCoa
	 t9EwZ7D0hx3ofdOr49e1sEKcouxumO6T6yRyCZgnQxuSC9u6viEnkJ4OcTXQVVdwa7QNk
	 2EAQFcAV7FkYkn6um4WNJD8d25tWpgekIsUWKoq1O2iWd4/JGx4YRwSRu/FJbE6NeAjpI
	 /ITUft91lu1edSG/saJTCRhSixmApgLhJ6U07BnHjhSUqZg3gBrVbhkVBFAWUoAhHkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eeFwA0sbqZnt6uXJ4koAUeozhubBiJCSPdJigqnzOxQ=;
	b=0XGgGQcybyETtBPUZf8dCCII4UzIH8+8Oh8aXfK5l2DV/5CYQU/yS6256SmCIcfYe1OR
	 V1YBLLxSAi965CIlxLB7D0VpnMu3WLkVDsnbX1n/IdYnvUATcyVOSU7iNqMBcUOQq8HtS
	 FPQP9/MrCVj0sW9kV56XwtoXaiiPSEXXiHbWG4/2kKDEeFpg8TJwqQYVlSJKliOB6bxqu
	 wn1UF/arCYTYH7IvEEM4wvW+u5JUYY02RQSMImudv4ZlFei17Jh3wIF3AqwWMmQ7THCMa
	 K45n0d4b9Ps5p7dMvBIxvrFnNwFMCgrFiZ8x/IoXqWocqo3M0vvYr1HWsQmpbH94Mag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybNTk+3t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB336606A325
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 17:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB336606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ybNTk+3t
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5e346b658so9640877b3.3
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 09:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797009686; cv=none;
        d=google.com; s=arc-20260327;
        b=OEjOwh5z3+8LPIYy1OS5uGiXfJn9Wo7/2e9CImgbAYO3KiaKWeduRYjSxQF5Mnhnxc
         /9+oth5XtanHzXkCWmlg0FZRHUfrMXXkN4RDdLNQCeETOXx43El1R7rma0Hh9Eg4DqVQ
         5BEQktIo75S5bgyuV8EHCp2vnRG9nI1mDnCFIe4QMMUKN4YioRd2ilfP3M1Jd9P3Zn99
         nQlzzzMpZhvCxV0A2gbtDmOyPtMdM+PYkz4FryVnuYyNZ5V836WSGigBT4suxrANRiFq
         VeN1ALJ20aWBJTIrAwdhHyAgz+83VBrvTYMohicaYEiXuEmXReucf3VT+kAMCwdo6m8d
         tU+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eeFwA0sbqZnt6uXJ4koAUeozhubBiJCSPdJigqnzOxQ=;
        fh=gZZkxyfwTKlcn3dEWOV2XUH7X9Nhq3kIcVhdhr8/0Ns=;
        b=sf9YR+WuWCnjAdbjoePBWKRGX+/Qd06XFqWwO795DdmyvBIxRNf7jtQ5C6Be+yXQ2o
         caPjIqpVXhlRLDbBPuandjU+KPjjh+4ixkdGc7i8hx4rR7WJOwF2UYO2PCh9RUdlNi3x
         QFBptnN0oPkOjAacJcgLFG3SZqm3yurQroy5LJopKShzoG8dr7ijqyM8Po9xq2gQru27
         5tkWZ/8XPif+yJCyp5v/KUScHeKMnNrEEyrC0HpxIIA5MOoLYCZRzeBtlRskQsjgRRxw
         hzGfQ2c6PX+QzlPIlKjjRQjrHasoKygSuyermPtZtlQIiq7H2fEFjuu+6AUjQjHBq6z4
         jLDQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009686; x=1797614486; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eeFwA0sbqZnt6uXJ4koAUeozhubBiJCSPdJigqnzOxQ=;
        b=ybNTk+3t0OmnSpoYhzSkWJbLRW/gzXTAkGPQo7hB4rtsLb2Xyxo9+WG4dVxE6FKutB
         02rAp9ZpNQu2UbtJmhHf8IxKKPkFp2/Nz8lRlQoKOWaX5WxN+II1fQ8nIh/ZxiR0uTvs
         AmGVx5pYVKGeljZcZop9XQZs/94HLzZmYTgx2I8HrThyU7uIPXfJJvEyFM9DP29PxhO6
         6O/+jkEd9LPPs/cu7DDNlkqFLTzoxiEkLEgtH/6HnIMnQwCZgOxAxlVYWOW+l5yYvk7p
         STNRkvNZImd5r/kN0VzpEd6H53KnKNrQCKof+GOg51UBXOJU4U38Jp9kHTcMfX9jXhQG
         WPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009686; x=1797614486;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeFwA0sbqZnt6uXJ4koAUeozhubBiJCSPdJigqnzOxQ=;
        b=S7EpFl+Qeea1AxxzapZeN9U8yHgM3uDcx+PLAwezDzI7BWaDtBVDXl9LaGn18z62dN
         pZXzKOVCmsCYX0phKv07ZfRl2o+f1wOXwSjY1iCbM9lHHP11H00bu6tCbSo9gfgyKLEV
         ymUP4SSe9nPh8nSlTgbKv2UTyJPn3Gj9VdMfABqGLUrLjs4A4TrP2IX98WurSCc/6WUd
         FfAYRVZ1hbR5N7yVV1ettxhNzhyfD802+5U3FTEQyWno+uP+7HAEuEsVMLy+M2+RcWVH
         ghBTikJ7IJcx04STICh0Wpy9aTCUMdUWHg6oaamx6U7DKOF7RbBTAjM1ZJXiRz45qtCd
         /yRQ==
X-Forwarded-Encrypted: i=1; AL+hErEx40jp4Gg6BBJNtVulu7r8lmXGy0gWWhUUPI+yoziWmY/AL+3QLJm4gW+Zj9IEiumh34qTzw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHXOuO3S8sYrghnbVTkwnIPx3Z1Z0Pi6LtBjJGNGQqZvpGIIcgZ
	xczTutyvxSHhrtb7DmBH3Be/eLHWixuFyqjsXFV2wWjx8Rvhrr1ILa48okgbTQz+0PqiKvaM7vD
	TyVad5u4o9LunDXExWALxUBQT0ww1yKo=
X-Gm-Gg: AZFdTZdpDNfMwoNisOurQpwawmhcm1CR9MEbsoA+kDW4YwsKUVcNll8f/0NVX9Papi0
	jfEDr7qM/kYTpXXRMXzHkW1SkBx/5uwoBMxvfIM+5R7TOdordP6IXuaSImLfwWlpvG2MGaULqJ+
	mXL8dKk84K8uSxn+Ow4Rtr95vttkjZVf6ECd4gHO4qfPExRKGu9WnYapcTwY+6P/+oE86yfgByW
	14KW5KY5DB0qLzkgP3fBWTfw/PI+kxmiGBIVjPfAlqhh2QO6smDs0febFJtL9IF2hpGJLiBllXB
	HpDqmeFG8sTyMVGHl54wK2HHD65CjOBDz1cLN/U6lTIQg3BW+QracTFvzDvgatG0Yh7vqaltkpg
	yJhSUpGc3ZL3kEpUiQUtyBMrvOznsp6GnSqV+
X-Received: by 2002:a05:690c:6983:b0:8b3:40ae:9720 with SMTP id
 00721157ae682-8b75eb02db7mr23308987b3.47.1797009685542; Fri, 11 Dec 2026
 09:21:25 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAMmVqTEjaOnCvWHG2PWKeJcFa8Qn9rVhYpSUcw_kv3KmEXP+Ww@mail.gmail.com>
In-Reply-To: <CAMmVqTEjaOnCvWHG2PWKeJcFa8Qn9rVhYpSUcw_kv3KmEXP+Ww@mail.gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Fri, 11 Dec 2026 18:20:58 +0100
X-Gm-Features: Aa3M54oa2iX78XhdJhdykkNsZvrHvnE0jygolI5qkdLf8tNhz29FvL0By2r01os
Message-ID: <CAMmVqTEg=iT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbuFLbxAJBQ@mail.gmail.com>
Subject: [REGRESSION] iommu/vt-d: Haswell SATA DMA faults with 2MiB
 superpages, ext4 corruption
To: Lu Baolu <baolu.lu@linux.intel.com>
Cc: David Woodhouse <dwmw2@infradead.org>, iommu@lists.linux.dev, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On every kernel above 6.14 (but I tried running 7.0 most), my Lenovo
G50-80 (Core i3-4030U,
Haswell-ULT, Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) gets
disk errors during large writes. ext4 then remounts read-only or needs
fsck. Every ATA error comes with an IOMMU fault (Ubuntu 7.0.0-15):

  DMAR: [DMA Read NO_PASID] Request device [00:1f.2] fault addr
0xf7000000 [fault reason 0x0c] non-zero reserved fields in PTE
  ata1.00: irq_stat 0x28000000, host bus error, interface fatal error
  ata1.00: failed command: WRITE FPDMA QUEUED
  ata1: hard resetting link
  I/O error, dev sda, sector 32819200 op 0x1:(WRITE)
  EXT4-fs (sda2): failed to convert unwritten extents to written
extents -- potential data loss!

All fault addresses are 2MiB aligned, and every failed command is a
4MiB write. There were 5 such errors in 2 seconds, and they continued
after the link dropped to 3.0 Gbps. SMART is clean. About 60 boots of
6.14 show no errors.

Booting with intel_iommu=3Dsp_off fixes it. I tested that on Ubuntu
7.0.0-38 and on mainline 7.3-rc3. A quirk that turns off superpages
on Haswell fixes it on 7.4-rc6 without sp_off; I have a tested draft
patch if that helps.

VT-d units on this machine:

  dmar0 (graphics):        cap=3Dc0000020660462 ecap=3Df0101a  (SLLPS=3D0)
  dmar1 (SATA and others): cap=3Dd2008c20660462 ecap=3Df010da  (SLLPS=3D3)

My guess, not proven:

- Haswell VT-d reports 2MiB and 1GiB superpages but faults on them.
  The same fault reason and SLLPS value were reported on an i7-4790K
  in 2020, with no reply:
  https://www.spinics.net/lists/iommu/msg47337.html

- Up to 6.12, domain_update_iommu_superpage() used the minimum over
  all units, so the graphics unit kept everything at 4KiB. Since
  5bdd86ec5d19 ("iommu/vt-d: Remove domain_update_iommu_superpage()")
  the SATA domain may use 2MiB. Larger I/O in newer kernels (ext4
  large folios, 4MiB max I/O size) makes such mappings common.

- Two Haswell MacBooks show the same symptoms:
  https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2165433
  https://github.com/omacom/omarchy/issues/14160

Is such a quirk acceptable? I am not a kernel developer, but I
can test patches on this laptop.

I used an AI coding assistant (Claude Code, Claude Opus 5.5) to help
me interpret
the logs and the kernel source and to write the draft patch. The
guesses above come
from that analysis. The errors, the register values and the boot tests
are from my machine.

#regzbot introduced: v6.14..v7.0

Thank you,
=C5=81ukasz Sobala
