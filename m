Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275092;
	b=JebqahT0Q9XNrKrLtzrwdduTQpQvOw+XJ3H9wjP9v1r+Pt6WVamxRKHoMLXO07lrHDDi
	 tPHX2QXLEACKsU6PSsRLKoRDgz1jaufMuJsxJfSPzhHwRlMrmXVzPwV9MRuT0cIPJ4AnD
	 oV5nrgfdS0sA4+QQT611Km+BO+uBQMnhZeuaRy6C0O7gWc5f21xlzEzGrqWdO798sANdL
	 wsAvolFzEHLviUPhb4GYPm3Dzw3k6lqaw7nz07bYisJGy0LRvFEoAiQ68aSSWQQs5Oq8s
	 mJAte5pNSppn6i7/eSnCpTuuKzU+DgC+SBMaw22XKKbV7i/0DAo05/MpPatDNXhv0Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275092;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
	b=cAL5yQT9zfyLT+dD+2hquEySRPqARIujdL3Gz06sgp/TE1ntWhR6k8yuGmdxmXCKY0EI
	 CCaiRGN4+fN39Z2w4snJCqkL1b+kVOq9TeJvwVbEFf/0XARabH/YDCii6WFZxV0XvnAs6
	 i2lWGmpnatYSITMrzvcugTRm+yR8GfPGPOvjNe6XxfHI+B+FXzoYwDuNB8o1NTrsVUY49
	 EcedW5ceCLSESP/cLSVcoNjnDIc6VSC/XEIrKYkWXFZZFc9OJyLG95iaIGTPIYqDNJNhM
	 Fvx7WLGwVvtuVTHSUs51F3LiEgial9rndqnJsTdTvq59AinnCHoQBbkV6fthN7++ltg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fl9gnpQF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7939F606A32D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 19:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7939F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fl9gnpQF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275090;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
	b=fl9gnpQFZhnwxlnAp9UDZRjluOtR5kFj/IRTLUtdn6jqrj+TH1EkMszm3U37bd9Yc+ZF70
	HPtYrIN1gIMrbORJE2dwElpTW0CuD4jw9bKQw18CsXXm7xhvPb+XECFNzH2HDUSNNfYrEQ
	YilrCfcDdkoU9ttSsBGDB0xxtoDgd7w=
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-301-2wTmK0h4Om22O7Jggi1ang-1; Mon, 14 Dec 2026 19:04:47 +0000
X-MC-Unique: 2wTmK0h4Om22O7Jggi1ang-1
X-Mimecast-MFC-AGG-ID: 2wTmK0h4Om22O7Jggi1ang_1797275087
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a3ad5fcb9so231679eec.1
        for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 11:04:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275087; x=1797879887;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjWkeu5EvvlaTctRjHNVYiHsUz1TYCtAYyeK/M4ok2Y=;
        b=2h5D/+fsz0M6H/3cHOQf9cOgtopQL7MwxBG5zn2hkV7wyg/9Zt1/aXrlO0stw1239M
         AwQ3DA8D2jaBggmlpBnTiH0SxkF+Q0Wl588JwedjmWAZO8dKcPFLaXHh6Lw4kf6adCpz
         gL6+Rp8Nx9CD63OXBdtItwwtN43ExrVlrBPbYszwxvIQlSr0pWGXPIzwWkaZsmTrIx2+
         qNfHTFqpQJqiXd1nsSsV6WxS4TZuc/3gt0YJ3co5hjo7Z0cGQ/qv1BoiD2nX95Bn3y58
         rpJ70cVpHm2Jslv7CSyuC/9vLPak/CqSoZqy+OvkA2FVDM3RZs1Wxnqw+LFUda32m+Nf
         EU+w==
X-Forwarded-Encrypted: i=1; AL+hErHgSGh0pMXhAkY0hQh7xSttNIM4WcPpe62URcTPFk3y3AQ19L3BQoEAncqII/WzS2uR3Ro+5w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+nTtRtFXRUYRcWTN6g/b4iCOb3BxGOKx+JHZ79a1pq3jkDNKYV
	cEcL2WTa/4PAUCAEJn4LWOV389TKoleQkq28hWTXRbiZtUn2b4i8jvvSzLJION5fPAKaL9vwvze
	khogvogwdArM/WLOrfk4YUTC8LPhb8KcghKdQVNalJhx+vXrIErv3uOp8
X-Gm-Gg: AZFdTZfJIR8GmrBLREmaqzjQ76hao2LL/TbKjlUtN/4gWaheYZbizEJqY0ixa2e4H1w
	nnSQBhvOa2bITVd4ogiRXEOEOWPhYjRXhu7AsnWolQOdFBb7jTJ6B5uOvlnIFY+yieuS80K9/7f
	x4ouR+100xM9a3sUJ2tHtICL2UZdmuilzuZq0+/hQ/iPX27RM5x0cewB1SK/UFwKRzfg6IKGDf6
	6XCDIRwptuqrC9Xx8SYjfiAj2rXKPayRAjvHJRMIYMag8IaC11SxdKAwu54EH17ZGcU9YhaEat1
	5cIW0eKe4pXaloLJftgeS3j0oOzvW6XkMpfViJ7Lph+88y6uIdX7G8ezrkiZWbdGONdROqzmYB4
	STycKRxNlyvi8lZfRN7PHI3J+48EPr9Ul1NCcVjr71Wc/9Ab56JkftTQGnIRVzasStBwinh5tS3
	Ljd2Iqbqd2tZzs0lc6HqUAWH/4np+DSqzl4fe8njIKfP+ybDhugVbzT3IaEtcXjn5QvEexsTxF+
	9Ktksh/mA==
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr7520037eec.12.1797275086485;
        Mon, 14 Dec 2026 11:04:46 -0800 (PST)
X-Received: by 2002:a05:7300:6da8:b0:386:b26b:d67a with SMTP id 5a478bee46e88-389fc90ad5dmr7520008eec.12.1797275085742;
        Mon, 14 Dec 2026 11:04:45 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d76efsm30280495eec.17.2026.12.14.11.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:04:45 -0800 (PST)
Message-ID: <691caaea93878178f90805465a34c10e5f0d9538.camel@redhat.com>
Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: =?UTF-8?Q?=C5=81ukasz?= Sobala <lsobala1@gmail.com>, Tobias Laas
	 <tobias.laas@posteo.de>, Baolu Lu <baolu.lu@linux.dev>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Bart
 Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>, Jason
 Gunthorpe <jgg@ziepe.ca>,  Joerg Roedel <joro@8bytes.org>, Damien Le Moal
 <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, David Woodhouse
 <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel
 <cassel@kernel.org>,  Aigeus <info@aigeus.net>, regressions@lists.linux.dev
Date: Mon, 14 Dec 2026 14:04:41 -0500
In-Reply-To: <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
References: <52E424E0-407D-40B8-BEB7-B1EBBF504C55@posteo.de>
	 <20261211230317.809355-1-lsobala1@gmail.com>
	 <CAMmVqTFKC57F0bqvw8G6WmPAyU6m0j_MV3qgFV86XnWMB6MFtg@mail.gmail.com>
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: eRz4lyfPlBPTQFmgK2RPwyXPT8sKyieTjn6BZaeQrE8_1797275087
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-12-14 at 19:20 +0100, =C5=81ukasz Sobala wrote:
> Subject: Re: [PATCH v4] iommu/vt-d: Disable superpages on Haswell
> when
> integrated graphics is enabled
>=20
> Hi Tobias, Baolu,
>=20
> (This refers to Baolu's suggestion:
> https://lore.kernel.org/all/c42933be-35b5-4621-9981-a32dcb544230@linux.in=
tel.com/
> )
>=20
> Since the early return is being reworked for v5, one more case could
> go into it. Some Haswell CPUs have integrated graphics but VT-d fused
> off (e.g. i7-4700MQ). There the quirk has no effect, but as far as I
> can
> tell it would still log "Disabling IOMMU superpages". The same goes
> for intel_iommu=3Doff.
>=20
> iommu_detected is set before PCI enumeration, and only if there is a
> DMAR table and remapping is enabled, so this might do:
>=20
> if (!iommu_detected || !intel_iommu_superpage)
> return;
>=20
> This is from reading the code (with help from an AI assistant,
> Claude); I haven't tested it on such a machine yet (but I can).
> It is only cosmetic, so feel free to skip it.
>=20
> Best,
> =C5=81ukasz
>=20
> On Sat, 12 Dec 2026 at 00:03, =C5=81ukasz Sobala <lsobala1@gmail.com>
> wrote:
> >=20
> > On Thu, 10 Dec 2026 08:00:14 +0000, Tobias Laas wrote:
> > > Since booting with intel_iommu=3Don,sp_off avoids the problem,
> > > disable
> > > superpages early during boot with a PCI class fixup when a
> > > Haswell
> > > integrated graphics device is present
> >=20
> > Tested on a Lenovo G50-80 (Core i3-4030U, Haswell-ULT GT2
> > 8086:0a16,
> > Intel 8 Series AHCI 8086:9c03, Crucial MX500 SSD) with v7.4-rc6
> > plus
> > this patch, booted without sp_off. This is the AHCI case I reported
> > in
> > https://lore.kernel.org/all/CAMmVqTEg=3DiT5-MqKZpr3iKepk3RZH2qAUQJjB6ih=
buFLbxAJBQ@mail.gmail.com/
> >=20
> > The quirk triggers ("pci 0000:00:02.0: DMAR: Disabling IOMMU
> > superpages"). There were no DMAR faults or ATA errors using the fio
> > reproducer (30 s, 12 GiB read at 411 MiB/s, err=3D0) or with a 4 GB
> > write in 4 MiB blocks (dd bs=3D4M conv=3Dfsync). Before, large writes
> > on
> > this machine caused fault reason 0x0c on 00:1f.2, ATA link resets
> > and
> > ext4 corruption.
> >=20
> > Tested-by: =C5=81ukasz Sobala <lsobala1@gmail.com>
> >=20
> > Best,
> > =C5=81ukasz

Hi =C5=81ukasz, Tobias,

+1 to the iommu_detected check. On distributions that ship with VT-d
off by default (CONFIG_INTEL_IOMMU_DEFAULT_ON=3Dn, e.g. RHEL), the
message would otherwise be logged on every Haswell system with the
iGPU enabled even though the IOMMU is not in use, which could be
misleading when triaging unrelated issues. From detect_intel_iommu(),
iommu_detected is only set when dmar_required() is true, so the check
covers the default-off, intel_iommu=3Doff and fused-off cases.

Regards,
Laurence

