Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030649;
	b=TovkgvgtpSSJJK8XMT4nsodewT+9PSj9UdMA3aMp3XdFH4gLOevVOTBDTrWXGMBLL1ey
	 D3LeClw8snPeZyt+AiPeC8Wi0c+k8aX5XwpTLYA4yJYkT9aMKMXgDyH3bSR462S0KCMaY
	 Urcf+rXy+lr1ww4WlceySFJqyfflMC+JgswM6xxTZWnC/jxCGI97CBCGQBqAAh6zgWYz1
	 3gShvNk9AVc/auMR+zjtwn6XhEh/b8+KadJyBm/+gnN1WbmNFIwAeX3qirrURDsLWCEV6
	 bJp6SxF16BXtFQaDF49rnDDe9rGjfvKFmAGlljmxFte1Yva0yCTLccy2gR68JraVDcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030649;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nxXrtwMcS88UyRfB1uQtQs4FTCB2OlK4mXaH7AePuyI=;
	b=m1btq0ngRxyF4MWchUI1KPKJPh38GgexJLnLBdoxwkVVraEyACBTPP4nVIZxLGw1e1/6
	 lMu92M1HzvV7m/vlcAijpYiYfvvjiaH6qP7yO7s3osN+kmslfzOjTKwrz7I1QSCcpvMba
	 5U5HkL1V7aLHZKlwJgUP4VrwfX0MnqbEJJvX2G2xfVbklREw7ehHYipjV0TsBvZR2x6BZ
	 Wysb+1J/oZkF6J7KBr0Jcd5hWCQlIDJQP/sE0/aKKBoclRA72FpxWBNoHh3jW5JlenBtq
	 WWj/3MjZZ0acrDcyMLaRsvRZPg14Jm7bhziHHmil1OVmgCcUe+mIl29MqvLkyKpDikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+pVSYbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F747606A337
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 12:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+pVSYbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAD1F1F000DB
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 12:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030648;
	bh=nxXrtwMcS88UyRfB1uQtQs4FTCB2OlK4mXaH7AePuyI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=C+pVSYbdOCknMYURIzU+aSH/+PoF10Srrksh2b/B9kQgkzyfzjGnNBQmZBBmWG1cM
	 CMzVG88idA66YTnpCKjDHcMQR4LLNrvCFAFrgQ1PNceRLEjwCy1LTCRQ4nrQy8EtWn
	 ab1D1weuzqYaBJCseFDb5CJIizT4GIZskZvJNdN5mMQtl6yV88WIm/V0IcA+7Iy9qV
	 3t8eta2FgQAWNVvxTbdG9A9MgITxbS33hkeV+nHH5kUvrC4ahmIuJHLwj0mL/6hOd+
	 ds0CbxPv44+0aMd43M7GZsroD1bogJFu6lkmcfevaqJb8Qv2vEce2jA2CZenNWHcp/
	 moSDC+QY4hxpg==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c56ac34384bso305791466b.0
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 04:57:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9/Aayo6irkYXDfKh0MQBV2kaL1RxfUC8hTdaOtyJ4PMluEUuhXw+zLN6gOMMVHH9w6jRubw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHQjBzxTgrjBGuZ6VCAw0eHi/VAD4lrJxKLHmT32NsbB6N7iH7b
	jGQpjSX9IUqxUqe/Nzo39WYwiNWF9miOwrWbRObatCM2WsnyrZ3HlPcUYIvtFT9IO5KLFViPPWt
	Uc1qdYr9zJy8+OWMXPHsSeriQtizvPUo=
X-Received: by 2002:a17:907:9281:b0:c52:504c:bd7 with SMTP id
 a640c23a62f3a-c59ea80f01dmr368474666b.26.1798030647473; Wed, 23 Dec 2026
 04:57:27 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261222120057.2134283-1-maobibo@loongson.cn>
In-Reply-To: <20261222120057.2134283-1-maobibo@loongson.cn>
From: Huacai Chen <chenhuacai@kernel.org>
Date: Wed, 23 Dec 2026 20:57:16 +0800
X-Gmail-Original-Message-ID: <CAAhV-H69MqYEmh=+LGREr8Vd50bGmOLaJzHO5EK1VQ_GLrqdiQ@mail.gmail.com>
X-Gm-Features: Aa3M54ryUznjPl52Shw7VtXAzYEyZ1NA6nGupxMksevH6zq1g3rBXijBCBjt_FU
Message-ID: <CAAhV-H69MqYEmh=+LGREr8Vd50bGmOLaJzHO5EK1VQ_GLrqdiQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] iommu/loongarch: Add LoongArch IOMMU support
To: Bibo Mao <maobibo@loongson.cn>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, linux-kernel@vger.kernel.org, iommu@lists.linux.dev, 
	loongarch@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Bibo,

If this driver can be shared by MIPS and LoongArch, then it is better
to call it "loongson iommu" rather than "loongarch iommu".

Huacai

On Tue, Dec 22, 2026 at 8:01=E2=80=AFPM Bibo Mao <maobibo@loongson.cn> wrot=
e:
>
> This series add IOMMU support on LoonArch platform, currently IOMMU
> hardware only supports 16 devices and 16 domain IDs per-IOMMU device,
> IOMMU is mainly used for VFIO device pass-through to VMs with
> IOMMU_DOMAIN_UNMANAGED type.
>
> The first three patches add the IOMMU driver itself, first the core drive=
r
> and identity domain, then paging domain support, and finally the page
> table mapping operations. The remaining two patches add Kconfig, and
> MAINTAINERS for LoongArch IOMMU driver.
>
> Bibo Mao (5):
>   iommu/loongarch: Add IOMMU driver core
>   iommu/loongarch: Add paging domain support
>   iommu/loongarch: Add page table mapping support
>   iommu/loongarch: Add LOONGARCH_IOMMU option in Kconfig
>   MAINTAINERS: Add loongArch IOMMU driver entry
>
>  MAINTAINERS                      |    7 +
>  drivers/iommu/Kconfig            |    1 +
>  drivers/iommu/Makefile           |    1 +
>  drivers/iommu/loongarch/Kconfig  |   13 +
>  drivers/iommu/loongarch/Makefile |    2 +
>  drivers/iommu/loongarch/iommu.c  | 1169 ++++++++++++++++++++++++++++++
>  drivers/iommu/loongarch/iommu.h  |  170 +++++
>  7 files changed, 1363 insertions(+)
>  create mode 100644 drivers/iommu/loongarch/Kconfig
>  create mode 100644 drivers/iommu/loongarch/Makefile
>  create mode 100644 drivers/iommu/loongarch/iommu.c
>  create mode 100644 drivers/iommu/loongarch/iommu.h
>
>
> base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
> --
> 2.39.3
>
>
