Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971402;
	b=TotJKcsj0r+s9fQB25q54h9kXEp5FmYHwEaVVDDlslrIaxT61vfLqRVX0j+d7GQzAgmq
	 PBLysQXu3affJ5JGL7hEahXoWpnxVNahGbcGnNYk2Y/eV3wj++ZPIms7OAC2TMEXD8wnR
	 ycaW36mDFzI5cUrjz4EC9MeMd3lHE2zddomH2407IO11iw+ae8H1/jhejfajIcoVpQUdd
	 ugoViqGiLmvh+TjQdTOg3y/TV57+cgl0++sKQGqEK9y2PxVQAgH+dh/oGde/WS9J8chcJ
	 7Hf6aNz0i1WEY/SLX/T76GtSOoKizV6NnhFIp4wDjyNJGCQxLvzwBKGkchC/m7AaxOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971402;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nD5EvpaF1mdH7HV+Lx433zBiVBPy3A4ns4jG5XB2n3U=;
	b=UkUj9vKegIuYCVVGlOg/6VzZ/b5ua7yURIyfJVQYrateKU/9rQWAVaIYu+2cbGHFH4R7
	 W5WRJzny0LcuYXOOWH3rIbeRhZpciqqzzBVEJglaRfG3qopw2nlSEmARIbELiL1OohdrI
	 6fOumk6eLRoOxnf22vmNY8J+XoOHs4DO9/Z03rsNAg36s4e4PB2rHlxjyYhPctM8Rj9J8
	 ykOP9HZQ6e7bEmknPiy3vP4LLiqfltOuSfuuZ3jpbgL0fuYBmpEzF/20h8XHjKU+2VlLL
	 ZAxp9ip4xDEsWwDRE7U3GH7pMI+akJaQxMNCJZD+qtv0bLmz7oAbd8+L4waHzOw/V/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Be1S5wGW;
	arc=none smtp.remote-ip=109.224.244.30
Received: from mail-24430.protonmail.ch (mail-24430.protonmail.ch [109.224.244.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0581C606A323;
	Sun, 29 Nov 2026 16:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0581C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Be1S5wGW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1795971399; x=1796230599;
	bh=nD5EvpaF1mdH7HV+Lx433zBiVBPy3A4ns4jG5XB2n3U=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Be1S5wGWtwOlRW1I5cJEy7qnduOPCKo/oQ71R4kB9qpU6IdvJpV5x2XrRNMDjslfY
	 WzwrTUdo+ZZ/uZxLc0TgkyzN8wDl6sJrEqlj0Q/p/khaotTWZVO/DM5wxDnWHm1cvm
	 3fyUOU/IxhikZhOeHdZSydGQYLcYUDYSh0VL2auDXnvCIPsVsYTxP+SfwKN2k4/AL6
	 3u2xZpaGZ9ch0JX+BwGcWQUx+k0TT20oof8eeKNd7ibpyTX284nJhHo0NZoV6oNCyz
	 M+Mq3Xp3cjmjno8HEODGjYHE4xODKHniRSGUbXOX581/QeyyYR0z5o1zqLhMSIM0MW
	 mJLaxZs+x6PPQ==
Date: Sun, 29 Nov 2026 16:56:32 +0000
To: Tobias Laas <tobias.laas@posteo.de>
From: 70sp <70sp@protonmail.com>
Cc: Laurence Oberman <loberman@redhat.com>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Thorsten Leemhuis <regressions@leemhuis.info>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev, linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
Message-ID: <q2-gzKUAywuOpFe0uOGmqk1m4ShU6YealA4TdH-gm4TU3kdaiWOTiSDo7VeDWL9XQPB7I9LqvA1_1yVUhWNfZTC6I1OrxnNhJ-MhtPgyERY=@protonmail.com>
In-Reply-To: <8af3946c0809f007bf0669ec82f701ec@posteo.de>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de> <a0ff3156-add0-4f7d-8373-09f95bd7036b@acm.org> <2adaf0ef9e1a2fa18590f7d8dbf203c0f7de2be7.camel@redhat.com> <uJluFNYGCCrdvnYT3MatN_4Om8UczTJX_dzxumJxyCAC7F-Ubrekb7LPwlRxhCW0J91UBf-TqeRoJQfgYIYBRvMsPmE-Qs1eAg5zbDP0s58=@protonmail.com> <0edb9525-5068-42e6-b6c3-a1dcebcbcea7@acm.org> <f323c3d62265dfe90fa71514028af4d35f6e2420.camel@redhat.com> <e_efhbm0Vxq0FxO3-QqPkyhGrjzTvBDYmUOsGgmebVSyd0qsXXxYFXwC9sSjRAP06gcpsttHunBLtc0Mmt0cIjEI_0sDXL61lnxHhmuaxWs=@protonmail.com> <l7ImnFzOgVkMzGhZoxCBcI1dAbMnO2NlsstuK-4sh3CyOpWhWAC1RqFIr4CW82iTy3FZe2r1k4EFFtecv5PClmy_mvh10vI9W_W5Z5p-jlo=@protonmail.com> <8af3946c0809f007bf0669ec82f701ec@posteo.de>
Feedback-ID: 144929603:user:proton
X-Pm-Message-ID: 8642df8d1346ddf243d8284041e262de9aa3b2e8
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello Tobias,

> thanks for the update. I highly appreciate your high standards.

Thank you.

> I see that your patch sets intel_iommu_superpage=3D0 similarly to the
> sp_off command line parameter on Haswell desktop&mobile, whose
> datasheets (volume 1) all say: "IGD Intel VT-d engine does not support
> superpage and BIOS should disable superpage in default Intel VT-d engine
> when iGFX is enabled." I just wonder whether one can use superpages in
> the default VT-d engine when the iGFX is disabled. If this was the case,
> an additional check whether the iGFX is enabled similarly to Bart's
> patch (or by checking bit 4 of the DEVEN register, see section 3.1.14 of
> volume 2 of the datasheets) would be great.

Superpages should theoretically work as expected when the iGPU is disabled.=
 I haven't tested it though.

Bart's patch is more universal than what I sent out in my regression thread=
, after all, as I already said, I generated that one just to test it. I'd l=
ike to take a deeper look at possible approaches to this.

> > I think we should wait for confirmation from Tobias and if it's
> > positive, we can send out the final patch closing both cases.
>  From what I can tell, the patch is highly likely to fix the issue,
> because it automatically sets intel_iommu_superpage=3D0 similarly to the
> sp_off command line parameter that I tested, which resolved the problem.
> I am afraid I have only limited access to the system at the moment, and
> other than my question above, I don't want to delay the process, because
> the patch works correctly on your Haswell system as far as I have
> understood, and because setting intel_iommu_superpage=3D0 with your patch
> is the same for all Haswell systems.
>=20
> Best regards,
> Tobias Laas

Since the "intel_iommu=3Don,sp_off" kernel parameter fixed your issue, I ag=
ree that it is highly likely that the patch will do the same. The only diff=
erence in the patch are the checks compared to just using the kernel parame=
ter. I wanted to double check just in case something unbeknownst to us was =
going on.

I would really like to work on the final patch, but I sadly cannot do so un=
til Friday. I am not going to have access to the affected machine or enough=
 time for this until then.

So to conclude, if anybody makes a patch, feel free to send it here and I'l=
l test it when I can.

It's also possible to use any of the patches that were already sent out her=
e, but right now I cannot evaluate which one would be the best or how we co=
uld alter them to make them better.

If Bart or anyone else wants to submit their patch for review, there=
=E2=80=99s no need to wait for me.

Thanks to everybody.

Best regards,
=C5=A0imon Posp=C3=ADchal
