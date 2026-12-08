Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.67.55.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701098;
	b=AUqbNMrS994adRl/z4ehxy89Wn7dm5KVjtVwov4PPtFFk/M0ZTaLIHnfjBAF1mDBtNO1
	 iOfKqpTmXcKEb61TPf92xgmHQB3akg8dkgU4UgGvHgQosVPkazgP6D31vUQo6F6EM/4co
	 UgHBMp6mZ/yfPVI6i6gy8AbJfcSeKUS/0vLAiS6ojcRKbn0OX1JOQWzX09u/dDSSQCM1U
	 ow3JweLrFsWDdqRqXeJvDrG0HURDnqqM27TQ6dCf8k5dJyt9KH1I128G+VvyD2IrWlH/C
	 VOIvB7yE83BbaE3aJAFwCPeQmlmN+makUFu04ylGQ1RVuqTwtRoQvYEXKDzfeubuQ/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701098;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=lcxRUU0Mp2e0lv9XgCSWQmDVJxSN6t5KKo4su3Znri0=;
	b=rmvGp8QoF3gqnn0Ux/avqHnD0wehhlbhYn0NW9ex5ACg8OcFz5OnMxlpzsJN6JuD+ZJx
	 Z4/Clfu6bXFY/5zil0k11svpdrYTvdpMJ72TtIYhaocHg5mUyMbGVORaW8gASZErWnZ1N
	 Qy4cWpCA/usHf6lTjQfJ8TG7siX1y8wzj/GsZSgGJTm0d7/fdqrAhnlhChy68Zk4vRAN6
	 BsmOeyhgktCAhqEsCUsRYRXHj1oCuQtJ6P2xzy23gIvCmu3dNn8uFVcglvWTKPQ0lLwvd
	 lEEa+REuml/ttjdd9BRsAU/W2SJIEsSp87Le31oNowyznzZCI7D+cqMYj52WfmEyqIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=surriel.com;
	spf=pass smtp.mailfrom=surriel.com;
	dkim=pass header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=dFKd7egt;
	arc=none smtp.remote-ip=96.67.55.147
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A9D606A31D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 03:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=surriel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=surriel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=dFKd7egt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=lcxRUU0Mp2e0lv9XgCSWQmDVJxSN6t5KKo4su3Znri0=; b=dFKd7e
	gtLYJbc3QDj/sAqcXQnCWDrhrmqigtD3c6hcoKgTt75H6IvUzbe1ihzU2AiJ6EsSNVzxzVzrxDrqr
	G0IxBxl8miz1EtOOx+GkxWH8+rr4cRUrs7+/dWESVGLW6WVrRidMTLQEGNQXnXZakA0L7WZAZsKMx
	w9vYepY/SQ6u2PH2EtJSiAd6RoaLWg2RcwITwWMPTp0OFWYginSIAYJzkbb2fwYs/SmIyp5uy9ias
	C+sRU1opND5VEPijTVUt95KuIHJxhMxvNRVFKimMDYKFOSQhpJVRKYl67bxxJ8RM4aN/pGfL5TOwa
	sbVSf0TpEpXcsLVHZ1Zj3wwks+Ng==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xam1r-00000003Frf-2DYg;
	Tue, 08 Dec 2026 03:38:11 +0000
Message-ID: <706d7850077aa3add318581df6e736d4cb2bcaf3.camel@surriel.com>
Subject: Re: [BUG] iommu/iova: millisecond IRQ latency after HIP host-memory
 allocations
From: Rik van Riel <riel@surriel.com>
To: Jorge Corte-Real Palma Dias <jorge.palmadias@gmail.com>, 
	robin.murphy@arm.com, iommu@lists.linux.dev
Cc: joro@8bytes.org
Date: Mon, 07 Dec 2026 22:38:11 -0500
In-Reply-To: <CA+JtMhFKuO7gbiNthteMk92GnHJk4FGL3upO3cUNbqnkKxWHxw@mail.gmail.com>
References: 
	<CA+JtMhFKuO7gbiNthteMk92GnHJk4FGL3upO3cUNbqnkKxWHxw@mail.gmail.com>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

On Tue, 2026-12-08 at 03:15 +0000, Jorge Corte-Real Palma Dias wrote:
> Hello,
> I have experienced persistent desktop and audio stalls after local
> GPU inference workloads using Strata and llama.cpp on an RX 7900 XTX.
> During the investigation, a timerlat capture recorded 82.957 ms IRQ
> latency returning through alloc_iova() in the AMDGPU DMA mapping
> path.
>=20

> The existing IOVA allocator work, including Rik van Riel's Maple Tree
> v5 series and the October 9 hardware validation results, appears
> particularly relevant:
> https://lore.kernel.org/all/20260818152505.1057922-1-riel@surriel.com/
> https://lists.openwall.net/linux-kernel/2026/10/09/755
> Does this behaviour correspond to the known IOVA allocator latency
> problem?

Those patches were developed exactly to solve the kind
of issue you are running into.

I would like to figure out what I should be doing to get
those improvements merged into the kernel.

Are we waiting on maple tree changes?

Should I change it back to an augmented rbtree, but
propagating up only the maximum power of two aligned
size, to make it easier to keep allocations of different
sizes packed in the iova space?

Robin, what can I do for the iova alloc changes to
make progress?

--=20
All Rights Reversed.
