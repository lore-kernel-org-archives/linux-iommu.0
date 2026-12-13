Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797149614;
	b=bjNkdMYlm3qI5gpDjiykzF2lYsvr+JR2PCKGvNiZTd9zm5W5qoVNnIZVFydGzSzQp8e+
	 j1s8eWWlQ+hoxI1QuDholkFRMxFztsxBHozquTekZcsAwXz3aarO5ro8eZNL4ijq0eaH+
	 xqEVFVS3ensPUFR53ot8aW2kebd6vnodo0dqAYbo8ZQGsISm8c1vYmEX34csaS186eEc9
	 Uir0DXFM1FaWFatwDVryLw2n+BkgFOSTnFw0NaPFGFxd+XShpQQn2jFxAeFvFAhKsNIQe
	 sSHX2OXGoP2+A+RjM13SF4pKGeYg9AzgeNm3GCZ6wQUAdHqr45p4U+AS3EJen7ZaEwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797149614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
	b=c9J4FSJwY5F/oT0B8tO+gppskB8S3qaL6kBqumME2uOb43MtMJxM3gbsiBC7yrezd/nZ
	 MtbBG0O8mOS6Dk0XCx2l1QCaCEXMf6dC7v8uhl7Vf7Ihp8uMwWIEdHTiM8PHnoInWBipl
	 EiuKgYtXjSZbuLkpvC4Cabj0i5CJmg8Tb9w9N8T3Ub+xvdR0zfVyFmU5PQBJOY+7B+zb5
	 oXhg8kDkR8zxDQKhO/CWnBvuwFqvRK4IIYpQ+lgB3V0eYh5y2Reh+46ExZzcJIGMpLHCg
	 ElE9vH6ANzG+sL1zgezycWsftr4yGx41ftQcaqJrikadCGjOYswGuq9gZM7XxcneGUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=GSCgMGyM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431D9606A329
	for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 08:13:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431D9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=GSCgMGyM
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d4d38913so25469286d6.1
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 00:13:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797149612; cv=none;
        d=google.com; s=arc-20260327;
        b=f//cqoWmeXvf4Xv9ExSEwc3cR07Gz0FO5MKfD7Gr0mlu6ix14HPWWWznNZCJzO84BP
         VStv3KY/8YGGdhAszLB3+RNiNomOIDphdV4FU/01l2d/Gm5LdqVHat51/Q3Y2BqRd6OD
         CJ24h+ryrmMKpjK/7np8SRR7Ob5EYzfUZpUj4lsdxiajUvOE7+OB5IGhCyDN2C+cDPav
         VDxH4JiXit+PdocpQkk/sLRrap4kiwmVDJZtMuu5wMGsIpLwJY6wvlKeLb7efC+YmLMs
         rMn+a5yy/PeYwztEBXb31j0i3XjiUeaNJ6Av4H1wMsc9KoQnOvkfCnyZJMhNm7O+Erak
         aJFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        fh=GAaHxI1Pd6cKY6F/XwVwQFYNUPW1JW9Y/0s0Xt9Vs60=;
        b=WykQEyDu//IYpf78sDABUq5LDoBfqZXbjZY4leHYr0BCY0pfGbFE4lmp7x7CHej+UY
         bbm2SQskezk95i4+zeqnWn7EVkT971XxiB2PPTGIrB7QZYH9xSvkzh8PzHgleg81o/3i
         41gazu64o988Q6OYC+XYn0Z8fqSVM9YGDkcSogDGVnG7Fuqqg7EztyW42H7aKnlIHmut
         soMIzZVXRwhwPkcJznhkhsn4JAlumsQzuYo3vQRq9QaXezn3UVTWseLeC1iJVTVkeHKJ
         WvZnus0AYRQ8I5/T+//d884NR3NbQEjTQbcQkmJoh/7xYJvvYjY8aZOucxM70UqeZ41L
         5qDw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1797149612; x=1797754412; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        b=GSCgMGyM0+bREMki9A6liaXR2JqbyaAdUM8Jwunv1Y/Qy4wKn1jw3H6mtjkk3I6WIC
         HhAfMX7eS9f/CSs4oMvpp27VW8nqUPNmqIO59YmiXCDbHW8EQOgOgRwaUmlLKM0YlENv
         w/2CY8mZO1orBdahWSg938+NX/tLUht8CjmV2YVzKrJzNvEu5JIIvAmB2xDFFTlHdc2W
         /XJ8OJ/vPRkgkpt07q7AgcY9F+LiVropr8DuXqfhhq1UfRoILHdQp5Qc/JYeGvvpaE70
         hHrCjbTUbrBQH1T8yAYfhHJXBMqfMg3V6eH/3ILv0cShIW5HkZ8wfCvRJqNVSeT0yJLX
         7UVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797149612; x=1797754412;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        b=ESwiI0YGdAHJRwGeQfAKFAojNClqpJS/eMM3ALbIuG6VT/hEuN40c7APjms8L9+bSi
         hZGHbDvYn5XECbKnyj2gPlk5iEfrhLbkHXjCw8YPeX2vBAr0fmMmixH6+dxCjQxNdZTu
         l08U1c93GSw3PRUG2p5i/9M28U+Rlf3Q310kuDbl7EiQHc5B04NI4UZPmct5elxQtBM7
         iqSxbRKgbwWEmDXqXDUpz8U9H+x8ZY2Cdu1JmpBsF7r+33yOl1wJLMXNEJlI+K+0EXY1
         cNFRoWnr0A6vPrggzAfvrOeYOXnH+5RBQxFS+gPWkEqMQc5qDavr/a6PSYMa9IvKJJIw
         qdww==
X-Forwarded-Encrypted: i=1; AL+hErGRvKYZ27gKMeArHDhcv91eqDRBGM5N1ZveaybvrmTj2mg9J67nYVnNfdOQohmHMu8Rrfw6GA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHHJiejKaUvK6unzrUgJ3NNeagWwqag22AnHwYFfDhRcZ+GtK/S
	SOw0qXoRDOfPhyDTgwMuPeaCpewjrJqADGOQglPIaMBwq2JXrGASmxzE0cXW4kbK4Dji5bZFZUT
	AFkV9WI2JlPjK9P8e+zygVOXANvCvjlAXwveKM6U/mw==
X-Gm-Gg: AZFdTZd+zjme0DPlfP+yu9VrjCSHEHZccFOC2HlsYZXcioFvjqyg/fm27vovgyW6MY4
	zfx/2iRUoKxt/A7VLIJcf1anguaNtMWiVtfTRpyvLc5Ee6Oa0vZLwNALmcAKaqUlrTBkKXhU9P9
	22Euapt7Ppt/43WYU3mGZ2QiMC1S6/mUvX9g2gbP4BinFXGEZ9sYUVR0jr13Nte83cmEdVMvJcy
	dTCy7ZuzQCRblXQx8FW46SRb9oR/ghZ/a7gnPDkyvOg02QQL1cYbLOqUNz+hp19gn5IhunPFush
	gDGF0rIOR5ynNMiVELhsqGahWZoV5lPVCD1B+Jj35KuBy2sQiBV6Jqa/6iUr53fv4e3Rw904ghA
	HgAWLc4arN31JWKr10z+Kk7zUnVWzjoKrpXy9F0xwpGQEkmlmTQVv3gt7IUx8sG15RcYXZaZdD5
	QAny388S3JCu34RxyA+JU=
X-Received: by 2002:ad4:5d63:0:b0:923:c228:f9b5 with SMTP id
 6a1803df08f44-923fc000da0mr56041106d6.10.1797149612158; Sun, 13 Dec 2026
 00:13:32 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1795478392.git.gahing@gahingwoo.com> <c57db6883bb9c977f65d34569f1ed9cb5405bdda.1795478392.git.gahing@gahingwoo.com>
 <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
In-Reply-To: <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 13 Dec 2026 09:13:21 +0100
X-Gm-Features: Aa3M54pjCKILWuW5uYOlampb9iamH3UwZmnBMevQ4pmPm4oj3f5ukwgkPzMwuZI
Message-ID: <CAPsqS2T7WE-DJqot-FoL6z4CfP_w-3jj8kFG=FJh+BJWmuoCxQ@mail.gmail.com>
Subject: Re: [PATCH v18 6/8] accel/rocket: add RK3576 NPU (RKNN) support
To: Daniel Drake <ddrake@baylibre.com>
Cc: Jiaxing Hu <gahing@gahingwoo.com>, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 11:26=E2=80=AFAM Daniel Drake <ddrake@baylibre.com>=
 wrote:
>
> On 24/11/2026 00:01, Jiaxing Hu wrote:
> > Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> > pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> > Chaoyi Chen confirmed:
> >
> >   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock=
-chips.com/
> >
> > Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> > registers.xml, and use it on the RK3576. Count the cores in rocket_drv.=
c
> > against the match table, not only the RK3588 compatible.
>
> In the corresponding mesa change:
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/43804/diffs
>
> You had to tweak the header generator to allow two register definitions
> to exist at the same offset.
>
> From what I can see, Mesa has another way of allowing hw-specific
> variants of a given register: variants/varset used in freedreno register
> definitions. Have you explored using that?

I have given a look to using variants as you suggested, and it ended
up a bigger change than I was expecting.

I propose to merge this series with this single register addition to
the header, and once Mesa has a more evolved way of dealing with
variants, sync the kernel with the generated header on the next
opportunity.

Regards,

Tomeu
