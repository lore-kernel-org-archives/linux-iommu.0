Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500607;
	b=Mfr3kLiO8Y/fkH1UtWAn+L2lQOfgqnQvN0N8Y1fZAJlkNJDM0XFI4Cb2DvkSqkkKBasg
	 mZ4cz+MT1vkLPiwS9DxQh6m5A1dML16ubm2M1KiLS+lzw+iV7P/AJHlqjHL2biOZziVyt
	 H6tzOrJah3phglfeLpIsCxhF3dZdmfsD18O0bkaF1DySONpuQ8XaKDwYrJ+cr/e8Dg25o
	 hdPP0peIPhnX31vfBBpv296BPplc6IT+yu0Cu1ingP7cmeU104O62RZxMXveXjDXrrXxI
	 tTwB6CeXRBcgJ/YC144ozYMgcLsLCZ9kt6h14qzmiKbf2c7HrdsY16zoN2BxC/tKiwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500607;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=fidLP8rGfML9jXa9j1RTiB/50+p9yM0dZKp2LxEmmyk=;
	b=hzcHeLVBhzYkfBDlN6WBBRlh2OD3T3Z7kLwtrXQVENj2r4fmsu1R9t5xlPIc7eBgTtIj
	 50FeO6Ln9s0qgCxvzQeQjXqHIJNm6VJw1n7wnPZyKTrqnwcFGrOGjYHlGQE4TPZp4EGT+
	 sSCZxXhPGZSSAscz6A1aGArkXydpj7c1gKm3lRYBnL/cDoVVSBDk81Equq7R7LcYn++bV
	 Cj2pOnXsmcSn/Zl1+aBEzXjnW4FM5q8xIoSjc9ioK6x1ezHkEtnHdJzSpD/Dr+DthbVBc
	 i4kOPRr8dvYaKTchy0/OSxJaX+b96nyBmPEMgCKRy3R5fGYreFqY560vBzm1WkdnpCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=U0yda1kK;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B19F606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 09:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B19F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=U0yda1kK
DKIM2-Signature:  i=1; m=1; t=1797500597;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
 d=web.de;
 s=s29768273:rsa-sha256:iMT9ctcI7Thk3W+G0kNhPHl8YWjn
   4y3Elyr88USc+lt60WSDs8BtXxeDIfs60D6aTwmdKH9Y4UbO5TFlnaAhAB4oJ4QgW4KM7i0VqVM
   0tsePaXMpJ/15sCsDC6DD8WBUO3fMZkZeszplZ0iWDvH7z5CV2Cqcee424ADz9/mIXg8655buZH
   XmIMEj9D9Fg4+PEGGw3zowyG9P6yvfH56NRy393izlt4g2dt98QkhGtkggXLoBBd7VX9pLGCmhd
   YS53fUSAJFx14X2ky7Q7BWJaYedQrJNCQYzzv3pxGLv8oy8Ne5LR0ZjBg1MYdHlTTwlOUt++H8j
   X4ppn9z7vZBE6A==;
Message-Instance:  m=1;
 h=sha256:
   bZNd08KKPy8mGdZ5bUOxIglvTDN0/HWGFPvbdXcM89c=:
   SfHyMn+yaOJKnWkHre9WX1kvLZ9OvqSzIMo2JdhEvBQ=,
  sha512:
   ENooZQWegX4gsJFlLa4RY/FI2CXdRxFIuQGrJQUQjOjJhwyUQrSzm3fyom2A24ROeEBwwNn8Tv+kkvlgcZvK9g==:
   QNOZQSaXcv9UZL0Nk2xIwlqpRGdL8W++X4fSNOEGHjETuinHO+GtyN8sKczXnas/O4lq6nfv4jgbzWwM9+1Xig==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1797500597; x=1798105397; i=markus.elfring@web.de;
	bh=fidLP8rGfML9jXa9j1RTiB/50+p9yM0dZKp2LxEmmyk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=U0yda1kKwya5HeS1ICvEbst9X5SOG0Fb0lQieIKoP5xWpC76INOT2xIzlps55oDb
	 by3JSH6lbYvnA17nCPaZZL+VcMb1xchWt37ULT02yYuKs8fx0MgIz0oTCF8cGfl5i
	 RABPTiy+mVTJH60CiBZlIzJpINMsOufB091rmcWWmv2m1uLAgU0aDqpMh04E4cfWT
	 ZFBTgfvrhADYRn0H1ZfAIMWx1SJgGpT13ccUS9GdP5YuQ11yYxaNOkn5SiWEvoDs5
	 ZFSAcr3Q5WeUmQLmnR5RUD6gxZW4F/4giyQRpUBuqXvK5ZBrZuC3SeDIk43B6liEA
	 AdWQ8mIbX3qawhlDOA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MLzmv-1xvWRY03Xt-00ProD; Thu, 17
 Dec 2026 10:43:17 +0100
Message-ID: <615272a7-b283-4730-b41e-36a3740804d4@web.de>
Date: Thu, 17 Dec 2026 10:43:05 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Yangxi Xiang <xyangxi5@gmail.com>, iommu@lists.linux.dev,
 linux-rt-devel@lists.linux.dev, David Woodhouse <dwmw2@infradead.org>,
 =?UTF-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>,
 Lu Baolu <baolu.lu@linux.intel.com>
Cc: stable@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>,
 Fenghua Yu <fenghua.yu@intel.com>, Robin Murphy <robin.murphy@arm.com>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Will Deacon <will@kernel.org>
References: <20261217083605.3841096-1-xyangxi5@gmail.com>
Subject: Re: [PATCH] iommu/vt-d: convert latency_lock to raw_spinlock_t
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261217083605.3841096-1-xyangxi5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:6OAVq/CNi4XmPgExvRFTRJfKwLG5742KI8oFQB14YzFs1G2u0pQ
 85hV/3IW0aOlSzCS3lcZWu5Pl2aKPf3PuBtXCyMbvf7s8LxDUn5K+ImIl0LVwzbp7dp8T7r
 bpAeqBMZi+LK50sDE9ePaG74qeZFCAlO6Eywl+IcwDPZpInK/NhHwcUBO8aKs9mqL06XO52
 dw25Y0qw4L9z30+KL2xVg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:uXR4Ms6wcSA=;vXReUBzb0YwRWJmeZRno6jGsJrw
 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
 hlhvhKsslAKrKpmuZQm5shZnjmVP7hS0Q

=E2=80=A6
> +++ b/drivers/iommu/intel/perf.c
=E2=80=A6
>  @@ -62,9 +66,9 @@ void dmar_latency_disable(struct intel_iommu *iommu, =
enum latency_type type)
>  	if (!dmar_latency_enabled(iommu, type))
>  		return;
> =20
> -	spin_lock_irqsave(&latency_lock, flags);
> +	raw_spin_lock_irqsave(&latency_lock, flags);
>  	memset(&lstat[type], 0, sizeof(*lstat));
> -	spin_unlock_irqrestore(&latency_lock, flags);
> +	raw_spin_unlock_irqrestore(&latency_lock, flags);
>  }
=E2=80=A6

Under which circumstances would you become interested to apply a macro cal=
l
like =E2=80=9Cscoped_guard(raw_spinlock_irqsave, &latency_lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h#=
L594-L597
https://elixir.bootlin.com/linux/v7.4-rc4/source/drivers/iommu/intel/perf.=
c#L57-L68

Regards,
Markus
