Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905388;
	b=loDRJv2N07Zz8TshbQz5Kk1wdPR7/XoaCG4C/BfEo4EQtDLJny8WefC35AcHoRaHnLOj
	 b9fbuULGButzKls9W4yww/d/9rSNOlunL2SzkCUnlMNb6HhCA75Nm+6hOPkVfK5awc2xw
	 87r49lAWzOkP1PVeErotJEg2VuOJuwcqozzyfR13aFC3dsB532k/Wa04I15cicE9ld6L7
	 q86utmtvHcG6334YX8RuXXHR8nmVyJPhM7xM/NmNl9Diyladvvs0zctPZ4SVwgsSuQfe9
	 64IeLaV6wmhVfnOIGS/nHQ2epMBHgk1x6xgrWn+ZttDPOeQV692gdpIgnUsFOV7+IyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905388;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:CC:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pk+3V76atUleYL4PvFG1xGa8X28mRJ+QBboAKvz8/hw=;
	b=ErBsUKypOIJbrY+auDUu6h6r5p+cYw6kVMgh0wqv5zMZYNxxh0OZEvwdRNqE9g2tUApL
	 Y255+VGOHD6ZfI5ddRIR1lp+xrIeL6TnTRhl9Gg6x/5pU21DTXTE0gYGxxS2dQk4oHMlE
	 ae7za+GUOhZmvmpbWlo8syO/49Qbgv7HvCIzIjUri5mfG1sRvZDQFunl0DcWAEA/wPp0p
	 3wJZw/xuYjpKtGSt1KTYWo3P2qIEKiuouL/TRHYUttHuauQ8VxqvY4j7Mab6y29rFegyC
	 vEhxAPdGPD+dkP3sTufEQtiS8hqsyfRF1P4fyGQeZPSVtX6z6Xw44EsaYbTohZnXRiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=dYncaCGd;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1194D606A31D
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 12:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1194D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=dYncaCGd
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 03817240103
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 13:23:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796905385;
	bh=pk+3V76atUleYL4PvFG1xGa8X28mRJ+QBboAKvz8/hw=;
	h=Date:From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From;
	b=dYncaCGd8p6fYwu+Bxrbwc+jp+qR8t/gIXbWUJQhGrS8uQQy8ZTQiaLmU4jOpo88e
	 cTCt5+76c5VYcsLeTJd53BaS9Dh8qDE4r/YIKNiqkrAgkXeH1M6W1BjZQNgXO7gUMN
	 jCFrw82gqa4dcCVdWMHxkLcK4Z5hd+kLurQM2gxLGQOAvafhFV6B3piNqMEW00Dqdf
	 lQJwLL3Z864LyctDexUNDykTQu7HmwyGFOtyGBSWDsaZbH6sMWY6UAefTD8imIqRrT
	 RFBKSZx8uSDWl8e+WRPRyGnJF523x/hXnJi4XnIwGZLqkrcNvKrUiXCisdBILfnVQI
	 6HEo4rAqa/cIQ==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jlX0j5Zrfz9rxS;
	Thu, 10 Dec 2026 13:23:01 +0100 (CET)
Date: Thu, 10 Dec 2026 12:23:04 +0000
From: Tobias Laas <tobias.laas@posteo.de>
To: Laurence Oberman <loberman@redhat.com>
CC: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, sashiko-reviews@lists.linux.dev,
 Johnathan Chan <johnathanc@novasilicon.dev>,
 =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?= <70sp@protonmail.com>,
 Thorsten Leemhuis <regressions@leemhuis.info>, Baolu Lu <baolu.lu@linux.dev>,
 Bart Van Assche <bvanassche@acm.org>, Lu Baolu <baolu.lu@linux.intel.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 David Woodhouse <dwmw2@infradead.org>, Will Deacon <will@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, Aigeus <info@aigeus.net>,
 regressions@lists.linux.dev
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2=5D_iommu/vt-d=3A_Disable_superpages_?=
 =?US-ASCII?Q?on_Haswell_when_integrated_graphics_is_enabled?=
In-Reply-To: <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de> <sashiko-outbox-256317@kernel.org> <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de> <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
Message-ID: <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

Am 09=2E12=2E2026 18:25 schrieb Laurence Oberman:
> Hi Tobias,
>=20
> Reviewed-by: Laurence Oberman <loberman@redhat=2Ecom>
>=20
> Nice simplification using INTEL_HSW_IDS=2E
Dear Laurence, dear all,

thanks=2E The Sashiko AI review is really cool=2E It suggested me to doubl=
e check whether this many PCI fixups were needed, because they were expensi=
ve=2E Knowing this simplification, I can see how some of the other quirks c=
ould have been implemented differently, although they may have been in plac=
e for a long time=2E

In any case V4 has passed the Sahiko AI review=2E Do we still need someone=
 else to test the patch and add their Tested-by tag?

Best regards,=20
Tobias Laas
> Regards,
> Laurence
