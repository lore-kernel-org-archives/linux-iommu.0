Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796035366;
	b=KkKhj2RhWOcIaj+hGpDZxAAG0UEuspILvO0lCiRKcvFmIDozLmgKohkIAGB02xtdF7Om
	 NTvxmAUiyEWmJoeRDabGDPkknH88PD9EF9MsPY9KApu5NAlEP3b8e8ObBKAX0a/nBypfI
	 qFnjF2lL0eADOD0dwtwaZVYZioUNnPPkbDvhJH3d6idkA9VT1dQI9SLqwQInRMZaIxffb
	 PQGgAm7evA8AJyntWZcXk9m8DarmYko1WGu0Fnt18oAC1yTNUpoMzy77X1fHfQRJ1UG+w
	 MNYt+kKz+Pxfg4tT/filfbsJfIA/aNuB/H8lC009H8xHKpjqglPe2DViA2hA1b37BbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
	b=kbAAXey7BI5I2MF51w0yCjiI/bZb5Jcr+chBf1rjREY0S/b1s3UyMmvGGklkbxIBmowH
	 olnWFW6TXrhfpjNnfcC3kwWnyeoR64AI1PMVPsRXFjuumcatE4e2z9vRltw9AzmGoui1/
	 +JEWTJ/35uyNaJUU4Fd1UlsdDuXJcYL4mG/myrYuZERitUeZ0z605agkoGecPU/RtNBP8
	 BVcy1dhWKIBN7oYkeMhsVCJ8BmdNh7BHaJsnqJAF10tUsruQqn3XdfoRD8Qepa+I6TAdx
	 zHrAbRN31dPx8hlYl6fGB2AeebAT2dmxU32FjzaH1kX1AXGHBRGVeqci1XkJ5gl2Utw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kwnifQMc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F512606A334
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 10:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F512606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kwnifQMc
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4cd576f2aso72294357b3.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 02:42:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796035365; cv=none;
        d=google.com; s=arc-20260327;
        b=ljZJV+Jvf9JbfnACkW0tUu5K3NC8w7W2NlBnmtL5jIHQdQMQ3iDxfKFFW9EN+xRJim
         WCD8SMFpwLVNEuBZ+60dwBno+kEHa9hcBwSdU5rMsGrXT7OqLEc6G0w9mmPhhgGjXAb9
         Ve11P/wH5+I671Lhk+ELNxeZC7vIY7xlO402CsbO73q07DbQtOohMdDEV6jXi04hmuj7
         ebgEXWFqF8GJ+D6/tuRTCfgLey46PpBlKq9UtdLkgswf9OHpvdHEKoXY7W2hPDVUA+3k
         Aoj9bHT9a6up8jt8lHa48/mlRpe2S1YCFpGdFU9YoOLc1a9OpecpqX0+pCg74hEZv3x9
         ea+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
        fh=voRA2yA0/S1RwJHR94CcdTErNTcfcWuM22DEhYmXa9M=;
        b=OFNeCCsIxBPJujrHWXkYd0UG2Nt7CnDCN9HO7LvRyo5OL6W/NWnx6SKCcG2puvEEQA
         I4y5sqbDorHCs/YLb6h2gnmRfB2Z3EwdBl4xmXHdfLy68Xz8zZu37gvcHKrQYK/7fFPF
         ADD8CJHWVhDObpC3Uff0HpROSUm6pnLZiRTQ8kE3r58RfbmRInOhlIvTVGCL3StIYHLK
         nYsZ7S/or0fvfFzL5GPucql95un0MyvpUHZvKvcZAdr6Wu1IIvpQyN4kN5uGBvThmHxj
         BY4x9lhd4g/V6zFhtNL/Atb2yj8jrieIvwAO0xQe5LtfZX0d9q9HC7UBGcHeRwbqsmei
         4xnw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035365; x=1796640165; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
        b=kwnifQMcmzj7TGDO85zprXwmKkiF8qZg5wgo/ErkIDGh/IPx4BFDGV512iCFqeNix/
         0ySLeGh0dRwa/yxn1lv8yJnh52w9PwaNMpJEU8QZWYMRfjMZDYRCaAduvwjCXbRUrnF/
         Z/3DK6u5pgfVruYKYK28b14kathdFpJkSG8ZA5iRQ5v9UbV0/uBaMsrXqvFazOdqEqKx
         dBCIuPM6PWS3lGwhEPo/wzvNpw9QtnPqgt6csIkEuKPQ4HiSsAUuescxICpUZqMS4Wt1
         1nHGn/IGkwz0VnznnaQUVuuRC7dCMwkfElQvflb8eRSCLV2wkvr2pgUGL29KXwuXYIaw
         V59A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035365; x=1796640165;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rV9fUgSngJuYLKPJYzBXpaEc8AwqnkCds9m1+P3NDcA=;
        b=mBv+YZpi20m1GXMb03pCs5U4AkkRizVM2G5+9fZlLOkb23b4JQor/LFzaETc/pJKkd
         FOk7bPiGtpakBC+kki1iCMJeWRW/63qWhirOmQ7MSyDakGqG5i3yO+xDR/+NGxEzlW+1
         yCIG7wyQRYg+Kvm2L+LXEn69ewu3B6TyUXURA7PBmyffitahm/gcuBWfzp1l8siCgUT/
         B5YjtyBn6Q/CKf+GVLxYZ9jYOETFS2uVNeXQJVYBz+lqqpoyEGkXZhPGFWrNumVLzaNc
         AU9ZZl4MU4QXknWf/GVwZ51kaSGSsyjNn3VpEYpWodAcFet4GF1J0WDmAx+mEG3rRyTq
         cvow==
X-Forwarded-Encrypted: i=1; AL+hErFpTPCLY1kcjifOjd9rSYqFb1/nMgeUyPdnU6joeVMJYCp8ahG5w1oT48CpyGxiL0AvzGw/DQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/FWxUFYyD1trsIaOaeKio1I2h180yaZFBe1a5VZL3hIY4UaPha
	Dt8kmL/y2cQ9ELfRF64tRroop8IceZGsA3aPIRQmOFXiRYRa3fHPmOJn9/WrTdcnrOwb3IOZrbG
	X9kIyJuJT7qeniO/1OfPgtHa3t2D/jmQ=
X-Gm-Gg: AZFdTZdWn6MDSn3XvAEZAZ/Q5sBUuRH6veppjSaDqAOyqoVpl2BP0aqyQdot330za2j
	GWhpzZ8JUBK5Bq/tLTyx3NDbWf9cGwAc4zRAhn4SNveECdAQ8WKDTKs++zSdPRDZ8c8kWiWM/NQ
	fy8OrA6NOQLfIDNtB9mS7OTo8P2I4AXcmhDnqZrlrtz/yLWckmRQb9a3kG/nRwuKWF0aqwlc6Dt
	0ABjyQ+eAAgMnTdW77LrZ8sZ4oM6FYGxwtsWCneV3uJN1n6QSicvRnoxrfhyjLLUyOoBggA/sNv
	5+A0kNL2F1RZAr5KnfKV31r5Mc1hu2ebDrzHKgN/iLA+t1u/+a2uA5X9Yo/sDIG+4RX9+7E1byC
	oGAQlPYgW2R8S0cFieATiyGc/UJ9F14IYBrE9k1FwOz1+y5FgRnG/sEO4gskqPRtKfFo=
X-Received: by 2002:a05:690e:12ce:b0:67e:653b:313b with SMTP id
 956f58d0204a3-67e653b3aa5mr5196809d50.16.1796035365350; Mon, 30 Nov 2026
 02:42:45 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127095119.1342988-1-a.s.protopopov@gmail.com> <aw1J154jrrktf0P_@8bytes.org>
In-Reply-To: <aw1J154jrrktf0P_@8bytes.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Mon, 30 Nov 2026 11:42:33 +0100
X-Gm-Features: Aa3M54ph218UE5HEbuzfAVTauun2UI5AcuuejqbGblwFHAuCJ4sESR9GiXGfyXc
Message-ID: <CAGn_ityq1+Aj4H=zZRUrD37dfiksA_L41eQSWJJ_jucc5JDzbw@mail.gmail.com>
Subject: Re: [PATCH] iommu/apple-dart: Properly check the error
To: Joerg Roedel <joro@8bytes.org>
Cc: Sven Peter <sven@kernel.org>, Will Deacon <will@kernel.org>, Janne Grunau <j@jannau.net>, 
	Neal Gompa <neal@gompa.dev>, Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:04=E2=80=AFAM Joerg Roedel <joro@8bytes.org> wro=
te:
>
> On Fri, Nov 27, 2026 at 09:51:18AM +0000, Anton Protopopov wrote:
> > The apple_dart_device_group() function expects pci_device_group()
> > (or generic_device_group() for a non-PCI device) to return NULL on
> > failure. However, both of them return an error pointer instead of
> > NULL. The error pointer then is immediately dereferenced by the
> > iommu_group_get_iommudata() function.
> >
> > Check for an error pointer instead of NULL and return the error.
> >
> > Fixes: f0b636804c7c ("iommu/dart: Clear sid2group entry when a group is=
 freed")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >
> > (Found accidentally, while working on BPF stuff.)
> >
> >  drivers/iommu/apple-dart.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/iommu/apple-dart.c b/drivers/iommu/apple-dart.c
> > index d8302128b465..36ce5ac39b7b 100644
> > --- a/drivers/iommu/apple-dart.c
> > +++ b/drivers/iommu/apple-dart.c
> > @@ -981,8 +981,8 @@ static struct iommu_group *apple_dart_device_group(=
struct device *dev)
> >  #endif
> >               group =3D generic_device_group(dev);
> >
> > -     res =3D ERR_PTR(-ENOMEM);
> > -     if (!group)
> > +     res =3D group;
> > +     if (IS_ERR(group))
> >               goto out;
>
> Assigning `group` to `res` seems problematic, here is what AI found:
>
>         Return -ENOMEM when copying the DART group configuration fails =
=E2=80=94
>         /home/joro/src/iommu/linux/drivers/iommu/apple-dart.c:984-984 If =
kmemdup()
>         fails in apple_dart_device_group(), the error path drops the grou=
p reference
>         with iommu_group_put() but returns res, which now holds the group=
 pointer.
>         iommu_init_device() treats that pointer as success and stores it =
in
>         dev->iommu_group, so the probe can use a freed group. Preserve ER=
R_PTR(-ENOMEM)
>         on the copy-failure path while still propagating errors from the =
group
>         lookup.

Indeed, thanks, I will send a proper v2. Sorry for the extra noise.

>
> -Joerg
