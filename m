Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272473;
	b=CVpBaWIFIMSztyANfIyHznznysxf/lnTId3K/YDpBNEQOtYmS0plE/Kl1YK26TZ0yYVN
	 PMTAxF1FrDpUROgWg/FJOLiu8NNH3fqnHXL7ZphXLnY10n4jWVriF4TQFsOOhyiItQHyU
	 elvm5f6CbTu6ejsBWaOxGW5hT+iYvArTFxp3yUUS3w5DCZwKLT1OEfnUTImXKR1QsPetO
	 lQWL0IKF4DjFzGDEiG/rD1LlhQNKzz705DZL62HE+98UG2jsRhUyhZ6fOnDtjpHERfR8m
	 DZZ8lkYbJd/H7UTAyPFdv3hGYS4tVXugPCqxkcBirkuW56eRWBVTRK3hNBvQk4+IIGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
	b=ffG1iI2Zec2HipdiS8X8a/2pdxmMlfg7j0ekoQzUqjDTes5WiTf9l7DPKnwGCtP8Wgfe
	 FT925uPDxlibrIsmHyC5+T7r9v8jpRVa1o7X1gB3JJINXP8mcVdLY0Qa6+Qen/DrsN7AK
	 OE2Zfo6Ofj8kRs9K4N54I73c77rR71ZVowXTUV6U0IIIArhxLn/4d3S30ljdKsRlGwbb/
	 BgsvJDmIdXFOpXXGfwcJ6+GRI4uSXuJ9Ns0jIPxQqrB2hBKySZb8qrF8pv121zoxSW1Xn
	 a/R+N/Nj4KtQAVWVjEAiC1ed+Q0vndgqw4hFxA3AHzOia6I2rXsI1M2srBAMuRXACoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhJuG2gM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16204606A32D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 18:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16204606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qhJuG2gM
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7a47e4595so629387b3.0
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 10:21:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272472; cv=none;
        d=google.com; s=arc-20260327;
        b=nng5naWqXf8frWvgQZAk/AlBI0vfRQsZcTwALFOsyAmvR1losWI1egsdkr4OHQdT5Z
         JE8aCTIHfSDFicgR7JQz7XVzLN3l6TTQxby6DR2D1AiWT+AQBCYyxpFaLjPmvO/sl7rz
         Y27htBXzpQfTAoQjQI2lB2YNeTTtyjailN41l+KNeIOErzMvpoFYJJfiil/yaWwemomq
         sVSDaZsNUiISYXZ+U+157q3oZtwwYwB6atLHcLxoYrnwwUWVyCJutbsVnl5+iUr9xSfO
         7ZUTp2skxs6ebdmY5RkVpVURcr51BFIcq7rSG/U8R2mF24i+02Ul3Aim4HYjMKijmwei
         kWzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        fh=azsY8Wjv0SOU2aBMYTzFkO1vPeFpiyUW6BBGp5mYG7w=;
        b=ALZmT5NLvqvZ84sJZ+x0py1YgWT9Eo62y8UY9mlEMbjqKH2cYYiODlvqcrv7z1vSb8
         WD+bXagQXJxolMMid4NSUadZeFlFOxrBFfiaYkrR6zcozlSLpYVxahhdB9mB6zb8BGrh
         zbM8j3tE8kanTyKcgvFoqyZ1jsYwceDGRlxYebR+4DrJQ/dZR5Kk49w2qQD1ns0q/q7E
         0X6XejxHdvyTr0m/zquPhfGGubWjfWom2OCSB8fDf7DmFxdNShuY3w9BXYC/z4TuyEsg
         4eLD+udQ19xjhndn7PJq686hYhfLJqq4r+0jEPdae7RgDhZ558Azv5be6BOzo3WkJi3D
         pnyg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272472; x=1797877272; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=qhJuG2gMKSU3W7X9+9KQui4kaNooDq9DMLi+RNI2dcYkLhVnsY/SgsJUmDQc7czWoj
         CjLN+mcQXjO5QPLGXhkPy/Jl+ZD44AGoOzSBlR+6A/4h4gms/zpJMe2aFQe+5xHp+n4I
         MX172Xtdk+dO+LoGBL7NSikpIzuMb4SikVIcQ2eAg4CyVinyosRzRGRSkXxiL8Tm2JY7
         QWEBSYZaz357JWb6/Ebx2yZOVoS7yY/Ef0bH8CSbfiaRG58JOtPzgcUcnisu+dgGU44v
         92kq9QgDN6PDgQncFif8s6SlWZxtVYJtRvYpJCj0CKgn0Ctd6zrZcOYcpvFOpemcW3+w
         jWFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272472; x=1797877272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EL9hTZokvKfAW0olGxUU3zgzE+y8dwRdHznc6P1aZZQ=;
        b=Igz8FNTZrAi4nndqW2qBWham4LS/h+iZrkdWHUPAhgEp7vtxlYDrxDknkQ2U+vSYww
         N3PWZeZWHMsAmhmmj60glrnoDB/bF5YeGjfxlGsWRetmE+Gtss3DfFwo5WVOTZURPl2b
         gIZiu06m/S1fMVyKLLFaRR/J1flDmp/LAIn15YJa77HrTK8MoFmQmUH2rIa7bVQMRIqZ
         hb3xBS8udDHnpYQ+XlvblBe6EAUk1cENLyiqngpMK9HguMHmnbc1u5MUDWZV0Eds0i4a
         euYHlQqHRc9o41Cee0Fx9kvMqWfX9oXGty4aBaQzra4i4Bayzg/7ieuo1twoDLbxUt3m
         BVjA==
X-Forwarded-Encrypted: i=1; AL+hErEXHUSgB4U3XFEfsKG5r/etjdupz4JUooXZqaD+p3Q231kxHTfxYDMsbXnUighzXGLBHICZMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFfqwaJpZ9TkBgWX/VyEv4sYg9K83Muleqa6SgI0RHPCnGwOTZq
	mLTs9+FL/7eaUuFD5rVBBgsu9pumV5QzWYY2MvQvaw+8ZsPF5AlRQV9ScIDS6r7W8ReGOKAOqsn
	sV1lsRR6ujtO1ddqA9TMe4MtfNAmpsBY=
X-Gm-Gg: AZFdTZeBShdgDgyMGvQuU/riOhKRzDOocaDe/y60EP7323BOxtl/EQBaZ26bL1+EZWF
	tmZ+6ahC74Ra0wZ1yKUs7vgUH1i0vKUIk4xihxIL7IhMHwg596MSHJh5lRQTl5nw13hNDfK2CN8
	64lRoT8RdmyhgmdoAwUf8bkeWB59hEBSHoRQEcGxIKAP1PSC3xI6EO0eZPS9cBtX0F8iM+jAxnW
	ZsOs02AuU6vv2wGcQ+IrK8TnZCNhzZiPhD2Bc1yt1eqt5FO71hUtLXWyDUP7VFgLELsEXFaVa4A
	wysLJlwjuTbU73X46or8LqsSuGtegUwNh2KfJXJB2OCnR5KX11iomZeaVl3jvSdDIhb3IPNm+qr
	Fs5CTMxUVgNWn0y6fkDfdT9oBFW2vWnNTDiyu
X-Received: by 2002:a05:690c:4d04:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b7a0c9ed72mr3590887b3.29.1797272471886; Mon, 14 Dec 2026
 10:21:11 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de> <20261211230317.809355-1-lsobala1@gmail.com>
In-Reply-To: <20261211230317.809355-1-lsobala1@gmail.com>
From: =?UTF-8?Q?=C5=81ukasz_Sobala?= <lsobala1@gmail.com>
Date: Mon, 14 Dec 2026 19:20:44 +0100
X-Gm-Features: Aa3M54oUf-VU0oOq8C3CwTkHKrXtVolXjdh_K4L8Sd43sAmW8V_6dpeBwJbEiPk
Message-ID: <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
To: Tobias Laas <tobias.laas@posteo.de>, Baolu Lu <baolu.lu@linux.dev>
Cc: Laurence Oberman <loberman@redhat.com>, linux-block@vger.kernel.org, 
	linux-ide@vger.kernel.org, iommu@lists.linux.dev, 
	linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev, 
	Johnathan Chan <johnathanc@novasilicon.dev>, =?UTF-8?B?xaBpbW9uIFBvc3DDrWNoYWw=?= <70sp@protonmail.com>, 
	Thorsten Leemhuis <regressions@leemhuis.info>, Bart Van Assche <bvanassche@acm.org>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, 
	Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
	Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
integrated graphics is enabled

Hi Tobias, Baolu,

(This refers to Baolu's suggestion:
https://lore.kernel.org/all/c42933be-35b5-4621-9981-a32dcb544230@linux.inte=
l.com/
)

Since the early return is being reworked for v5, one more case could
go into it. Some Haswell CPUs have integrated graphics but VT-d fused
off (e.g. i7-4700MQ). There the quirk has no effect, but as far as I can
tell it would still log "Disabling IOMMU superpages". The same goes
for intel_iommu=3Doff.

iommu_detected is set before PCI enumeration, and only if there is a
DMAR table and remapping is enabled, so this might do:

if (!iommu_detected || !intel_iommu_superpage)
return;

This is from reading the code (with help from an AI assistant,
Claude); I haven't tested it on such a machine yet (but I can).
It is only cosmetic, so feel free to skip it.

Best,
=C5=81ukasz

On Sat, 12 Dec 2026 at 00:03, =C5=81ukasz Sobala <lsobala1@gmail.com> wrote=
:
>
> On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> > Since booting with intel_iommu=3Don,sp_off avoids the problem, disable
> > superpages early during boot with a PCI class fixup when a Haswell
> > integrated graphics device is present
>
> Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2 8086:0a16,
> Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6 plus
> this patch, booted without sp_off. This is the AHCI case I reported in
> https://lore.kernel.org/all/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJjB6ihbu=
FLbxAJBQ@mail.gmail.com/
>
> The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
> superpages"). There were no DMAR faults or ATA errors using the fio
> reproducer (30 s, 12 GiB read at 411 MiB/s, err=3D0) or with a 4 GB
> write in 4 MiB blocks (dd bs=3D4M conv=3Dfsync). Before, large writes on
> this machine caused fault reason 0x0c on 00:1f.2, ATA link resets and
> ext4 corruption.
>
> Tested-by: =C5=81ukasz Sobala <lsobala1@gmail.com>
>
> Best,
> =C5=81ukasz
