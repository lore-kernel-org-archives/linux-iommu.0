Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318968;
	b=xes4obPSK065HcBVHHk4clygD3XoqUNL0RmrbjOwALmDFMBZXY49WZOZ/C8Noix5Wd8L
	 AQNMYDlzhh6vDzYJgJbP9lF6wmJj27rHvnzhMxO+xsPkM/uGiLOr6JhPMqAk62LM6+VO9
	 4SBq995z6TjwRhXkqSXYm7NayBLAY/tsTPZI8tW2df9JA8hCr8uXmX+aTZRC60IQdWgiQ
	 szYNTBwzhhr+8NamILAmgoOY5PDe940OuLvy3jafUkNDmKwVuhZUVcjZoMJT9I4psDMlJ
	 bXeMIHjeK60DSSZjBAqz0a9lz8VE1gftet0fOCe5dLbSIzknbAdhEuGTXXYPvHsC4bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318968;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=hHcl0LXrh9g1VYphEXTVffp0Xn5aIwTvYODc3mu1vM4=;
	b=DTqcDSKZxLMWVDM6+FRDYVBAJBQPQHbMSnnE5gzX3ilCO157+oSNyr5p+Jp/V02rhvAn
	 yVdvyzj4xXse9kaB00w8A8i3cg8BPtVqwom9TM9UuF+/asotOpsb+4eHw7uVavA8khUbO
	 N/HuL5O/jRJubdOwUulk9q6BSH2pYXH3TQbaLmAUogrCSccJ/DUUffk40cbY20DMbAvPV
	 sLn/Bumdnm3ziot80MLvBLKKJRkmMyFxvOFhOJQkMi4yZL4TC9fCPYJFuL8kcgXruyKaw
	 oBEtXtWfLhlhDZ9+6Nq1LYOadDOMvRnrGa62KBrgNlnk0wdQqXgJHg0gGbA8xcchwLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=VGc4+yN2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="d1La/KmL";
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A62606A32F
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 17:29:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A62606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=VGc4+yN2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=d1La/KmL
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DDD317A0138
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 12:29:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 12:29:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796318965;
	 x=1796405365; bh=hHcl0LXrh9g1VYphEXTVffp0Xn5aIwTvYODc3mu1vM4=; b=
	VGc4+yN2Zw3FquNyAFHfqeBBEiZ6fE6m1G1FUTSp91XuYRUEp89nLzmpcZDMfOVs
	8eUdMiBYJqDGpHPN/509cDfTQOgkMpKM8wQh3QtrI0kkOV7vJ29b1x/D+gFU5gzy
	A2liSINmSHNw/Hz5MtkWrbe1kU/l1QSQL+0sgRHNrGUc07ff49YLqEQCT3S3Z+Qa
	oROZK4eqy8pn3VxOifmfUlfB2HIA4uiX0hpXcW0cK/VT0GNc0+p3dGPZfOq5Wb77
	hWKsFwxC9A/vGb6Z9GTxeIpk6B+0Lc13GO4Of59Cb7+RSj/AH5/BF13vlpoQNdQi
	q3wrfWP+IzXhTnaZ/TK4xQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796318965; x=
	1796405365; bh=hHcl0LXrh9g1VYphEXTVffp0Xn5aIwTvYODc3mu1vM4=; b=d
	1La/KmLhxNgAux8Myo7X1SQXRjPcgLPVHkx7XMnH9BXwLX7EYwTrNi/RuvVTO13r
	az9qNG1MFmOPJSDU8qIWZQJ7wStU9/iFzBiRSLblEetzq2Mb56S/71td3J5fKZdq
	oMi0rqRRRgDTLWdXk03ymSrnH0G5KYq/eExuOs3IgEYL3JzIwGX7Ozk8p9iAGP7Z
	mM42PL7BVqPiM73NbHg1ATfc2DM9xL4J95pctiQr+UKFmpxwVLAukD9K4fYMcZzf
	ohXwTil9h65ZWgLq7+9eun4/GVm8rYfrjYkYxV0mGvqmk6Ss8ZvgqEUrGzE67Cod
	EEtSlILF6BzJ0EsISE+3w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796318965; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:BH6xnEo77/E9fOcAcVfC4D4dXVftme+2lc/B9q8xoMsYVSf
	jXOyR6XxFLvJdFMz/G2lkbeuRGHpzzwSCIYmk5CGAk+ydZH+qHZZma4UYzPj5PXc
	4xMYMgpOSPTYk8zz3I8HslzSSMZndTTN5qrlmrt45mREzTkuQSOsN5LoLYcHf/Pb
	rKA+9oSDYpswUn29KvWWGu3miRzfyiAvvK6/7LzDvm3pp0TqlE5b+ZQW3SnLvXi9
	HwEaXTDUamglCj3Dga6P/7zIL2hAMxs+EvSxYDGuthdYqZpyhyzBKdeBWxLmrJxG
	ai4+8/uO8KPugh37jbcTR9ix/WbwA/S6beXcXig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mzpoZGq48JXPGLRAf3VOSrAVUzD2wUDR0Y2CVFHMbtQ=:NvTTgRN9B8L4rlfq1gXId0LrHyodd22ItBjpKQo6uT0=;
X-ME-Sender: <xms:9KYRazUGnibz-xUWqxYgFe3rHdHIzF_seC2qlM8jGHF5ZEmbRlSpwA>
    <xme:9KYRax_BImxiOwX43Wo3_9zqyDE4FrwAE9Teo0hfl8PLmYDDx-AqnGBWZILL2b0p7
    JjSSbD_J75N96QPKBlJ188HD-QK3eceQV0qTS2IvcZytb-P3jzFHHrD>
X-ME-Received: <xmr:9KYRa7o10qv3B8PA4YtiqQ39yTwBFVsLB0ct1cL0iENmpii-VDt08F1y1nlaLnkyz7OZoZtrS-Re4By8Wy0>
X-ME-Proxy-Cause: dmFkZTFkPidiWVZSrLZFycZG9fF5FypzypnlGjHveUc5AX+9219wASrFOa+JouFp/17R9+
    Ft5/ZGWUEwbUuz0B0W1Vgp2kn7YINlsV9bvjyAZUuN70VBCQUpZfrziftKd7HKBLkgks8/
    B1Zr9G1y3Jk141BZg+GsWiUedXmkq1aGR8/mFeJeKwRstJXAqxlXnR3BOdp2bdSKLfLupz
    nuL8eC8Vp67e9PRdoQt/GOjy5XM3CG5YV69H23CalUXc2mSBWPz50ZoUvFPxwpM9JSKCW9
    2s23Fs44JYt+l2oP4SCy9YLK5W9kc/+giAYXgtydc+IVDGVzkH4tPj70pVv2TxuUFN5PhR
    bSR7Jf2X8I3SHmH204B4ebHT9ESVHe2o4DWzLWNFP4gU6o05yKpiOAmIBvxT0xdGy8lSfi
    0S5CdzvhICFb40Oyav4sWFf1fFPqjRb6piyflJwwExn0yyT9OKzITObw6hu2DxBiTr4oJF
    h33qOaxaQnmtsqmWuAiXXkSg3uB+HI0m8kwAzTyqHUhIsBya8unnqfRIlYhLBVMZ5TKcUm
    Qv7Mt9W16cGr0vxU7BEu84D2Zyt4gYF7N4KAqDDBp32p6+T4UwBQ3dvIjJa3mZDz5CPyXz
    a1lOMxFwtn1ISQNifewK4oy1A6TwNXVNKD7R49NvYeP+CbELyPWQd8aWxOZw
X-ME-Proxy: <xmx:9KYRa8Kbqz2feUDN6DNYcHed9QzL38SxrRJ2fSDaxbnxByL0EBycnw>
    <xmx:9KYRa2Oow9t4TUowXtCewci5EACO4c51H5vLHzmNIqWo3-nPSvs6jA>
    <xmx:9KYRaxrwhX7SdlvUgSMM2TnrM7FThbOynY2Q_KWtfV0Fsnp01ch0SQ>
    <xmx:9KYRaxJ6pJKLVQsxilDkyfL6wg6Qv-CKMMzPElrel80d49nW4jolaQ>
    <xmx:9aYRa3_t3M9Nip3hiKbwuiKVMDQhABuNFxeJXAY1q34EeMbu41-peei1>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 12:29:24 -0500 (EST)
Date: Thu, 3 Dec 2026 09:29:23 -0800
From: Juanlu Herrero <juanlu@fastmail.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Robin Murphy <robin.murphy@arm.com>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, iommu@lists.linux.dev
Subject: Re: [PATCH 0/3] dma-debug: skip irrelevant buckets for partial syncs
Message-ID: <axGmK54eeH7A436k@devvm8761.dkl0.facebook.com>
References: <CGME20261110213736eucas1p1eab83ca5602049b731a5e4937b7d8c4f@eucas1p1.samsung.com>
 <20261110-zcrx-dma-debug-registration-v1-0-48743ea61631@fastmail.com>
 <778b6afe-b25e-4906-bf4d-c6cead3bddd3@samsung.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <778b6afe-b25e-4906-bf4d-c6cead3bddd3@samsung.com>

On Thu, Dec 03, 2026 at 01:17:34PM +0100, Marek Szyprowski wrote:
> On 10.11.2026 22:36, Juanlu Herrero wrote:
> > Make the ZCRX area size configurable, skip DMA debug buckets that cannot
> > contain a partial sync, and add KUnit coverage for bucket bounds.
> >
> > Earlier Fastio ZCRX registration means with DMA debug enabled:
> >
> >   driver   pages    before     after      time saved
> >   mlx5      65536   4.720 s    0.942 s     3.778 s
> >   bnxt_en  131072  10.658 s    0.556 s    10.102 s
> >
> > These runs used an earlier patch revision and workload. Later
> > SG-controlled CX7 runs showed no overall registration gain.
> >
> > Validation: KUnit with KASAN/lockdep, W=1 build and checkpatch passed.
> >
> > Codex assisted with implementation, review and validation.
> >
> > Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
> 
> 
> It took me a while to understand this optimization and indeed it looks
> correct. I would like to take the whole patchset to dma-mapping-for-next.
> Any objections about taking also the first patch via my tree?
> 
> Best regards
> -- 
> Marek Szyprowski, PhD
> Samsung R&D Institute Poland
> 

No objections from my side, but I can also re-send the dma-debug changes
separate from the zcrx selftest changes to make life easier. Jakub and
Paolo what do you prefer?

-- 
Juanlu Herrero
