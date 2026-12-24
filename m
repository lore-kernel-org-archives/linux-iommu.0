Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798084026;
	b=zCHlMWZNmU1IM6VRmswZZQAo14x8ZQ8L3OQLJ8X3NkF7AvhmoC7KI3EWsMkZ9Ys8JOwa
	 LUD0P/fMpUQWPcFPnGuEvBeqvBWN1VNJxjtn5SjwseHMG1T7bm5VDzHk3rj02O2am0CpL
	 pxEqaJCKqAMldR/usNIlTtrQ0+7QQX9YLv7MhifdbDLoIMGbFuEebmOmQQaq7FgH54IMA
	 dqWR8zXHAVjzZEnNTSvw2Hel2hSvYNufVrDhIKoKpr0EhBRP6MZQcfbIWDQPc8PaM2XiW
	 v3BkspHiAKDcCrlztDuWYzHqQcQ74eVBh7A+cCzcZGJm11J1khhqV2Nkin6kGOUAySQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
	b=b7fUWQXgq4lWwdaXbes59R2jpdjl2dzZqMro2KWyw3UasRxx7PHZp59JXWraXNKWVxQM
	 fD4yzjHQ2HDckhYuZ2ZRqEXot6rq6VUf0Q5byM4LqcMFtiRrohoWR3v6b05fxSVZF6TIr
	 hZTYxjSclunq0f6ZlfpUBtLlYJhNFuDfktc6DaD5O4tUiveVJK5T+VzXtW1m2z+VFg+sP
	 G0etxG3CXwDG0FJMuaSA+a+DCaNgJBDtERUGJDfTayOx+jfNLrcval9x0+UbmO90Egd2m
	 6tJRlO1Brc+nEbGWa99RNPXyWLHqTy+rEJ6Hh796Y5gwBn5/vWT/j3QjPgemyAi5Gsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=enser.io;
	spf=none smtp.mailfrom=enser.io;
	dkim=pass header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z8hSDRHX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E79606A31F
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 03:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E79606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=enser.io
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=enser.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=enser-io.20260707.gappssmtp.com header.i=@enser-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z8hSDRHX
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67e67cae1faso263889d50.0
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 19:47:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798084025; cv=none;
        d=google.com; s=arc-20260327;
        b=Whj01/hyuC/9R1k3xSgVFFKmwHHgeQAKaohDsYL7wIUb1P7S4aBkKOOT0LT0bOPr/G
         dzTH6tGijLTgcxBu8cJ5YxyYxNQZFvfRzpKkQhqr0z3TEzHm8/FTuoV/RWjwwWY8lkzx
         ZULaib5zxx+N9K+AU5Q3dqGTgLfJCWgQVedTpRSdcxlqI60hpjS9AlBbEc54f6x3WAZf
         byF+2gt8VPjD2atUme0aBc2UbwSj9YgVy6jujYWrDqkT1PajdbuxRBr8Gg7pN5pKE5ze
         yU4ncQM+/Ny7yACEF11LitK+TrR5ug2GprdUSmgpL62+pF2T+W/E8h20RSmyocjk4qDn
         Sgnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        fh=topKP+XLhR6FH4ohg0Lzk/OTCEW/gS02f9UZP+g8woA=;
        b=blqFvdYgnEbe5tXYVBwV5JswgHkvDFeU5hF+GwT6ZJSUM58bI/wfJHsZxRkjjytShM
         BXjwYvFq+5V9keJk0TuFbqECA9fUBAJc1T04L8ZXGsJbPXWP0vyluNdRY+FJGByT3frm
         6hfH+/Lq0TU3E1EQgCUVbEnlROumMBt0UkCphblcuG3zmpkEpriND3HV6Binw1WoUpLG
         PkDFZ0G5JkprCLUrJ8p5/t3tgf6G5qJwJEoJmk3FlR5i5AOTzYt9NaJpw9asMj8ezMET
         6oWwWvoE3h3Vm8tsraaYnSAeMey03S2lsBlM+RY+ALyP61BCTsr/vu6elDjNamVs76uF
         RTdg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=enser-io.20260707.gappssmtp.com; s=20260707; t=1798084025; x=1798688825; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        b=Z8hSDRHXZEROm0AOqgTvZx9HTGdGetchwKm+Et/hjKAwJVmc//agtuHvNG40opP9Er
         Y5oX+yidremEG7vRGFBPrXnqxnIjFQGIWpXUd57t6MhTA/DpNm3eNavAIrsCjL791VQd
         h4lsXmnhKfBYzi9MPxEoZBC1flO/TeY7umzWD/pe4hR4/NjSe2iju4CSJ3YAh2mpZE0M
         /VQgx3DYUJOTswlQ/A0qbmT/UbzGOv3si+3ja5JY1dM5Uq3FW9bxEjYEqBpmM5MzCoir
         Ybod0K8QcGAwz60kByvQvuzJvbPJtBDB64B0g72CzDyH4sDbZUnn2XTz+FNQ09e5fF/3
         3V0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084025; x=1798688825;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9zqCRiE6cPyt41nTDprUBy5Gw/FPZjigkJK+Uyeqy8=;
        b=TAGp0rcaFqLWNbTa/WG0lUgAZyEbcTBvk0MsfEaGl/UbglspL1V1JVX4ZsVzDGIlBd
         8pKAm6zN/uJ7z4pei8obooWmAATQWiOO58dX2+8heT9le8HMemgB1Q8WSt5m5VwkY7/i
         Z8njsNvX8yYa8yOI2NuGDlgSEzSZYsRUoaI8IBCw7ejFvqRv7wJ90MK/21OCVnCsupgg
         ugaOjmr1mkuVaDTNm/063ovQxGnBVWdht1fhbxnoIosFM43TxYYei0YD2hpmWpvKhO18
         d28a0BC3fVttr2lIc5y5UX4Ba5M+IVVcW/VY3MtJDtnW1UmJ5yfPubEpC0t0InD+kUg4
         Ukzg==
X-Forwarded-Encrypted: i=1; AL+hErEtAUJZz7WcAPQ3ONCUB9ez1OBfvL5iPFQBZbKj0HvgldxOBvARDz549vW/QYdJzd0TKkN8lg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH2Xpn+FYCQmdCVmnX5C8+s4zDFJ1cEBSjp4oPFjGbZf0fRuRR+
	aRDfLm5OhxmlkzMOp/W4ED1pGtFSiVl0tTbLeMP+8bK0W/vmy8TH1DbM0MsFindLKHcCTxhJO1p
	8oBBuzUvuksjROL5rkTATJYdbXrWq3hzb7ZChQZByPg==
X-Gm-Gg: AZFdTZf6TuMq8LY0gy9QDKr8Ch7Amx3MJC7MZp1+6L8HsYsle/y6/06O1AMkVKeKQzy
	5RV+W9Xv6wvlhKqMNcoVVc4TBjouknD8I9GJwHJwzoso+sXAIMqsYVC2QwvxvVW6zXHD9bjYvdN
	zXYa3x87t/eHCWIMjnyN20xouOp+MqAnG1Jx4CQ2o9yj+A3YzmDdgsAu3KOkDMtp0MEkczE+FOt
	6Vpn5v92hgPuM+6YVyGRw+7rmWN+cVs/iLA1NC3vCF+bEKUL+vMSgoxu0DdoFqZDOwb6g1QXMN/
	8RHbpcL83VaEuRrlJMSonM0plpTrCkecoHBVIDGVE0U1w0hXeorix8snJuOPAkNGwXPKjnDmG7a
	iIqVU8UPgW+ozA9H/HI4cwVgt4zKR0I3Qn+sg8TVzNRI3Kkh8ZYSZm6BpPQ==
X-Received: by 2002:a05:690e:4411:b0:682:af8:b44d with SMTP id
 956f58d0204a3-6820eb81267mr3102328d50.5.1798084025632; Wed, 23 Dec 2026
 19:47:05 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
 <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
In-Reply-To: <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
From: Erik Peterson <emcp@enser.io>
Date: Wed, 23 Dec 2026 19:46:54 -0800
X-Gm-Features: Aa3M54pvYt3YBjdm4G7VfkqVu8NBhYVB-_M5zAOnvx56f3grjuoBZdlxP1ylV98
Message-ID: <CAOY-3nDXGzxZVAJDKKxk25P+XAvS5xi134M8qng27YhcqCYRQA@mail.gmail.com>
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on MSM8974
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
	joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, ulfh@kernel.org, luca.weiss@fairphone.com, 
	iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-clk@vger.kernel.org, m.szczepaniak.000@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 5:46=E2=80=AFAM Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Tue, Dec 22, 2026 at 04:08:06PM -0800, EMCP333 wrote:
> > Hi Dmitry,
> >
> > I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
> > with next-20261221, your a3xx CP series v2, the GPU enabled in the
> > hammerhead DT, and some unrelated Nexus 5 fixes.
>
> Thanks for the test.
>
> >
> > Display works: the DSI panel comes up with fbcon and a Wayland
> > session, and it survives s2idle (with an mdp5 resume fix, sent
> > separately).
> >
> > The GPU works through its SMMU, but hangs under load. 30 second rounds
> > of glmark2-es2-wayland at 800x600:
> >
> >   glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
> >   glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
> >   glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)
> >
> > The GPU SMMU reported faults on two occasions, each followed by a hang
> > 3 to 5 s later. The first one:
> >
> >   [ 1142.074228] *** fault: iova=3D         6fefc00, flags=3D0
> >   [ 1142.074285] *** fault: iova=3D         6df9640, flags=3D0
> >   [ 1144.944635] hangcheck detected gpu lockup rb 0!
>
> Please make sure that you use the latest Mesa, there have been several
> important fixes for a3xx in the last few months.

The runs in the table used Mesa 26.3.2. One correction: in longer runs
most of the SMMU faults came about 1 s after a hang recovery, not before
the hang, so they may be a result of it and not the cause.

Thank you,
Erik Peterson
