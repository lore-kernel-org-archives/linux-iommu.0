Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659277;
	b=as6/fTCI+mbMeD2b/6+sAonp5p1AbGXhBvLH9xhK6EoyaGSQjGdsGv1VXMXZ60CyWx/a
	 nm9w128YH+tl34cRDvjqLiMDAPc6hzrAPbpoI1llThv0IMRJQ68BMKrix+EWHfOynmtv0
	 VsayvVlJavlHZiBRG89pkgUGgAYlPMBDo5rZTPoLUcYJKurAES2q84F2UhI41K/kGXkBH
	 SSo0oViUI65vX5TPNUrtGE+RN50pA9+XWX6Vz/vVnHKVG9eOl4pT2z5JcDvI8fXWjlBDG
	 R9L8tgi921iFWPebENf7pR9kF+HAmjRsRl7+2DsEBDPLy2+qS1wRDSRVr99w4/EFS7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659277;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=agyswj0mc6U7Eq6a/j4Q9QD/pgH7kqW5DH3PXj/9WDk=;
	b=KlA1dhgqeDXBM6zlg2tXGMhgTt3lg9HEozKZBONSxLUvYzTHtb7bL/IttsrGNjPop2Y1
	 B4V8Ebwor0ycdlHpT+ThODoZWfM2jlWTQQ6/dujUqJnR4Rf2bUAe7Y92K/xSEZAUbXpz9
	 VQTW4ei+ncv6dXUhK1u15bWGiC8yqxwbb2QrTKJgNaVGbMGmxMccRiqAoqN5Fdv7yTMEI
	 t3RLxq6QYkS3S2kcbnNOW+Qe0q40tReII4leo0AAQ8u1TOpm0siCngDWo9VRdr2VK2kxW
	 yoiMxuoT/IxxBHEbKVlCCUV08BLsz0Ja8c5IJPSld0/uhjXaEwEsJBJ2hE9/ZSylXFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=XDPh2n2X;
	arc=none smtp.remote-ip=79.135.106.104
Received: from mail-106104.protonmail.ch (mail-106104.protonmail.ch [79.135.106.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDFA606A336
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 16:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDFA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=XDPh2n2X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796659273; x=1796918473;
	bh=agyswj0mc6U7Eq6a/j4Q9QD/pgH7kqW5DH3PXj/9WDk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XDPh2n2XpOEnKAz8sGbm2sB8+UuAQ/oHrVbDi3y0YpiDaXC/PU9ug/eLm4gf7gKgo
	 6JWQEk++YK5qhobnlMqcOo7kuDUMS4NAMcS8aPSL6g8qClvCfWJI1oRCURc1CZGW3i
	 N10BMQyX/LmGo+vNkdiY3JTzLUwZnZd70+QhM6duA6JXdmDuEO9+hF12Xc386o2QoI
	 zVLh+pQT6f4AIXBeaYYR+h7dAP0b4SII5cvI5kcumkWK9zvZBRd47r+QjRX689P+VE
	 iE89CYvat4N58DHjKcImAF/SwK/wW6NMKKXu3rf+7w3XEe+FUrJ/z+5+KGDsYh6eBW
	 QaadDMzXpZBcg==
Date: Mon, 07 Dec 2026 16:01:07 +0000
To: Laurence Oberman <loberman@redhat.com>
From: 70sp <70sp@protonmail.com>
Cc: Tobias Laas <tobias.laas@posteo.de>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>, regressions@lists.linux.dev, linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev, linux-kernel@vger.kernel.org, David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, Johnathan Chan <johnathanc@novasilicon.dev>
Subject: Re: [REGRESSION] DMAR fault by Intel H97 SATA controller since "block: Increase BLK_DEF_MAX_SECTORS_CAP" (6.17-rc1)
Message-ID: <mEStaAe060mxlGEykVSPwUbNwvKyYIPJ1D_SaA8YJFSAP7sWV_o7pt7bKjk_-s_y6gMHdbq8u6dECQjigRASsktL8lvxWep5syPEIkfuXoA=@protonmail.com>
In-Reply-To: <24bdde86205142ec5e6b08546a12c297e311126a.camel@redhat.com>
References: <5ad27a97aafbc08a8702d5b90d09cd59@posteo.de> <672d7d54-a485-4e5b-9d5e-d2fd87fe292f@linux.dev> <a02184bb-5ca2-4d3a-a7c8-9a55d1f18f16@leemhuis.info> <82B1AB2F-EC1F-4A79-B791-9C14FAFD6F62@posteo.de> <b60754d048d6eea9bcf8efcbc17fa3b822a374e5.camel@redhat.com> <8be5db5c24af59ff7f83a1b9de978953@posteo.de> <f870897aa128c1dcd38d35d01833469ea87262f9.camel@redhat.com> <2DB1AA7A-ED46-4E7B-83CC-3DE5483D0DFB@posteo.de> <24bdde86205142ec5e6b08546a12c297e311126a.camel@redhat.com>
Feedback-ID: 144929603:user:proton
X-Pm-Message-ID: 8b84b569244aca92bf481379221dfb56bf097f83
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

> Hi Tobias and others
>=20
> Thanks for bisecting it, that matches the Fixes: c376a3456d8b tag in
> Bart's patches. The hang at a98db518dde2 looks like an intermediate
> state within that series rather than a separate problem.
>=20
> To try to summarize where this stands, as I read the thread:
>=20
>   - Root cause: on Haswell with the iGPU enabled, the igfx DRHD has
>     no superpage support but the BIOS leaves CAP.SLLPS set on the
>     default DRHD. Since c376a3456d8b (v6.13) superpages are no longer
>     masked across DRHDs, and since 9b8b84879d4a (v6.17) block I/O
>     produces 2 MiB mappings by default, which exposes it.
>   - Scope: only with the iGPU enabled (Tobias's test with the iGPU
>     disabled is clean).
>   - Workaround: intel_iommu=3Don,sp_off.
>   - Fix: a quirk disabling superpages in that configuration. There
>     are three variants on the list (Bart's capability check,
>     Johnathan's/Tobias's PCI fixup by device ID, =C5=A0imon's), all of
>     which fix Tobias's system.
>=20
> Remaining steps, as I see them:
>=20
>   1. Lu: pick the preferred variant.
>   2. =C5=A0imon or Bart (Lu asked =C5=A0imon to repost formally): post it=
 as a
>      proper [PATCH] with Fixes: c376a3456d8b, Cc: stable, and the
>      Reported-by/Closes tags for both reports.
>   3. Tobias: confirm the final version on the Haswell system.
>=20
> I'll check the final version is a no-op on my Coffee Lake system
> when it's posted, and pick it up for our downstream backports once
> merged. Otherwise I'll step back and leave the rest to the IOMMU
> folks.
>=20
> Regards,
> Laurence

Hello,

Tobias should post it formally since he made the final touches. If he doesn=
't want to, I'll be happy to do it. I would feel like stealing his and Jona=
than's work if I did so otherwise.

Honestly this issue is so dragged (my regression thread is the oldest and i=
t's like 8 months old) that we don't really need any more confirmations. If=
 the patch works on Tobias's system (I cannot test on mine right now), just=
 send it. It either gets approved or rejected. The patch is very simple and=
 definitely better than what I generated (which was approved by Lu).

Please, Tobias, if it works, go for it.

Thank you.

Best Regards,
=C5=A0imon Posp=C3=ADchal
