Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912663;
	b=fTp522/Cs9x/bGRM14KfrDSeU6vDgyAt+eBikVDzoOrOn//LZeX0BEAT0wipYj1TzwPD
	 ioGefMQFVR6KlH16JzixQHULgjROwS2FdH4C8A8UH1LVpIsxLgyBRLjfOYXv0AOyfFpOo
	 RqFFYJYIceXevXX7MW7+GLWNTOAq/XQ8lEUkgeSyJYPq8rUScgeXK38zPFAKdCh33hPm6
	 nq48Aypx8iOCrOWaU6nln49MhHjuflmwhg+rsP8ARI8CaVLSy1xBbEEozmjnSEe6F5KFo
	 V4A0hKRpS+T4UNpSeod5D3clqDGuLNaIgPHsZOy4WGa5WvhbJx7bGlEJ0MYuYCy14ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912663;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:User-Agent:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
	b=JZ1ziueKHeG2vWR1ez0rVivuItHppRN5ZOlYTnpESI/A26aGlj3z7CiawdSAGWteI6Wl
	 4QmY+YqCDbVd/4euhCjb/mHleQFOp1+IA2Z3nv6YgACJm3ig1r2pwkL6O4JgJtbJNuxtx
	 9dXpwOGztsmbbMmldiwsMwvtKtCu8nc/0TOyUY4iaYl4z+WpwLRWMfLecoLd90Ma/ojbW
	 u0sxipS6FpQI4G8Xd9kIut6c88hpYTT9EQ78C77cuGSS2caxeVW8vxo2KBtw5L7mpLN4m
	 kWpK3U2hCjLd5ynmcT/EA0kj2IX6WI2AdQLV7qyWoFsY+vRujxPzOTCWYwkoKU61Dyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JQMe1ixJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B75606A329
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 14:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B75606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JQMe1ixJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796912662;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
	b=JQMe1ixJ3N0bYW8QfbAeomzd7xRjjACVdB27oJRI7OS05CWUSK9ZNmXLq9cSgHTADyb6hu
	lZwl9W8XqvGLrBSikUCyBjmrq6/oa5tsc0l7sfHIkemM3BGOB090e9eCn4c/Xf5/ygyIiJ
	5vTfPXeZGABEL41taxYTOXM6TinIhjM=
X-MC-Rep: binary re single
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-368-tyZchxBRPsudRrhnkuOK2Q-1; Thu, 10 Dec 2026 14:24:19 +0000
X-MC-Unique: tyZchxBRPsudRrhnkuOK2Q-1
X-Mimecast-MFC-AGG-ID: tyZchxBRPsudRrhnkuOK2Q_1796912659
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-544019b1831so40294191cf.0
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 06:24:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912659; x=1797517459;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xn1MOU5Z6FqvfmU785OPNI6NrgiMTS1MwzmHBahp2t4=;
        b=tUN6uwpWhKXcAH/bYM56qXMtuniZBajdAyk8OnFG75BqmyNyS8L/DmzM7lcdkPTJJ+
         NtfB8ufQUn8UL39/0W7+zm10GCGD9jjDFafOKfhrsVn0nIx9WL/DxB6AlnVsNCB1jvWt
         w87PeeCqNXKwoWfjxheupP+oyEhJ9LIMNgWvSZEbB+24Kah7eJnkGqLng2oUGE6sKD8f
         AaP2r8IoHM5y5cMc5klzohkvSNS7Getu2zFpFSSWxaEVEios2Fvg92h1fb3PDfnATs1J
         D3zhIDsyBGaK5Gqwz3GJ1UCiB5QUOqe2uPkmTPcu2K9WxzC7QNxELYOEqPOccZeqJJ2D
         j0UA==
X-Forwarded-Encrypted: i=1; AL+hErGDswCN600Xdb6ayFYbtwjfGjMGhc3lSkcu8soo+Nzkk/Amg+7LDeINLHi1yghzaTzka0cU8w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+gMxgn1IS/7yMNkaa7roFVA4+9oYTcn7Y42ZRwhrEtXVZG3rKR
	SG4hDw3YWuXuNLXwGbAeaoQ1rFmTy8EvnSJxcnuGPfVrJ4SwkikS9Pyuhp3v+0w1e04yhro5wqV
	gdbt+tjpc3hGvaoqkfbB7T/IMuaqRVMTcui97FHhIN3YYLJBRps7OPXIt
X-Gm-Gg: AZFdTZcAxfJznbYjIyw5ihuinkK/e/PBgtpz9Dc0MKyVPhltOWbWqJ/tbaGFPQmLdip
	tXf+32yUT/Tq8PyQdWjoPXZP0rRc3HPovWzvB1fn95zFpoZ6L91bkkn2ooV5AlK79cgZTgcZX70
	eX2ojPFpEnWWZW2IS3jHl1lzOTneE6PwfsmD3RzMzwxFtnJQgO4jSKQH04b5/BNh0iQOiYa+bi5
	tZ3UhscxF1zyChw0PT8V75dTPlN/5LoV305fqjUnVfGeakTSxZirw2Txm/8uAs7liyRd350Gmcd
	Gg0At8XuYnBWhvf5yKt1on8DbMguGApJxFkI/QhmV7S8GwKwOghnYqWwSKhSa5FlvGBxZugDONy
	jF/FDijo05CJ2drf6o7IK0BPMaqvxTbR/cvf/2tMLsGaxtC2oU9IVAuywcX9hmgVsy/msWMQuhu
	Ro4YOZPupiUGUhFhCSK6InV0rrXxn+dipkcy+IHo3ArCmtcA0R5L510K6dkdUjnU6s8j4iktU=
X-Received: by 2002:a05:622a:4d93:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55e7da2e746mr98043801cf.28.1796912659090;
        Thu, 10 Dec 2026 06:24:19 -0800 (PST)
X-Received: by 2002:a05:622a:4d93:b0:54d:812b:ac2 with SMTP id d75a77b69052e-55e7da2e746mr98042971cf.28.1796912658453;
        Thu, 10 Dec 2026 06:24:18 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c4b5725sm48274421cf.27.2026.12.10.06.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:24:17 -0800 (PST)
Message-ID: <3d51f157ee18023bc3ac79a0496bae027fcac35f.camel@redhat.com>
Subject: Re: [PATCH v2] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
From: Laurence Oberman <loberman@redhat.com>
To: Tobias Laas <tobias.laas@posteo.de>
Cc: linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
	iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, Johnathan Chan
 <johnathanc@novasilicon.dev>,  =?UTF-8?Q?=C5=A0imon_Posp=C3=ADchal?=	
 <70sp@protonmail.com>, Thorsten Leemhuis <regressions@leemhuis.info>, Baolu
 Lu	 <baolu.lu@linux.dev>, Bart Van Assche <bvanassche@acm.org>, Lu Baolu	
 <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel	
 <joro@8bytes.org>, Damien Le Moal <dlemoal@kernel.org>, Jens Axboe	
 <axboe@kernel.dk>, David Woodhouse <dwmw2@infradead.org>, Will Deacon	
 <will@kernel.org>, Niklas Cassel <cassel@kernel.org>, Aigeus
 <info@aigeus.net>, 	regressions@lists.linux.dev
Date: Thu, 10 Dec 2026 09:24:16 -0500
In-Reply-To: <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
	 <sashiko-outbox-256317@kernel.org>
	 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
	 <7832a248e041987a7138fabe16713cc94cef6d6c.camel@redhat.com>
	 <F054EC73-3287-47BA-A4D9-5B77FFE62834@posteo.de>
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
X-Mimecast-MFC-PROC-ID: UgQ-4X9Jxx52ustz3nHGXNGNxNVTpOF-mqXFOlfTEwA_1796912659
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 2026-12-10 at 12:23 +0000, Tobias Laas wrote:
> Am 09.12.2026 18:25 schrieb Laurence Oberman:
> > Hi Tobias,
> >=20
> > Reviewed-by: Laurence Oberman <loberman@redhat.com>
> >=20
> > Nice simplification using INTEL_HSW_IDS.
> Dear Laurence, dear all,
>=20
> thanks. The Sashiko AI review is really cool. It suggested me to
> double check whether this many PCI fixups were needed, because they
> were expensive. Knowing this simplification, I can see how some of
> the other quirks could have been implemented differently, although
> they may have been in place for a long time.
>=20
> In any case V4 has passed the Sahiko AI review. Do we still need
> someone else to test the patch and add their Tested-by tag?
>=20
> Best regards,=20
> Tobias Laas
> > Regards,
> > Laurence

Hi Tobias,

My Reviewed-by still stands for v4; the v3 change to only call
risky_device() on a match looks good.

An additional Tested-by is not strictly required, since your testing
on the affected Haswell system is documented in the commit message.
It would still be valuable if Johnathan, =C5=A0imon or Aigeus could confirm
v4 on their systems, particularly the GPU passthrough case, as that is
a different path from AHCI. Beyond that it is up to Lu and Joerg to
pick it up as a fix for stable.

Regards,
Laurence
