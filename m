Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997254;
	b=KE9HzGOY6zGMyM5i0GDOg41R9Ld+o8t18csK2uOJSaWM2l0fX1+9jw4zxwbY6etF9RMv
	 8Cm9a4SYfhoSqwSm3GHA4qh2nPb2yJXJculMB4wR4c40TuJp5YBV9rS/E34hMNMudbRug
	 Wkendp5MtbxPDqL+SMr3wGQTduKYBRArK882OgPYrwzdsb1otRpKk5z+VNaaN7XUcgcdP
	 CxwdTi6GkuF7rMNj8CvAuW4ds4sZk8rAIJUAiYfR5AYgegI7B3CfsFRiqXEYZonr65NwC
	 4MsJiDtH9bn2bgVy492ZZVqOyiE/P+/unvZlStVcAV54gZGrXObp8nKT4PGcr+HyasA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997254;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=vMLdaQjIaJ/05D5ja7BNb8bHiqSWAlQVzpsu4ISdYTk=;
	b=Dhfver0+WjkS/ZRLLV9i7rd1Gg7j/K0xm9maouN7U1ZbivhHaPNHRQ/Ceux4LjRSsMVg
	 1EazeG1LIlEe/8xHHeZWxYEiwUD2AQSjbebUAuAXG1DPia9zVdDM1CX261CZwllhAHGF4
	 9BfGcp6MVtsoy6VSWqXDH6FZF0sXoebJrZroRZ1yEfhDWdGYcOiUBMmlt8R2XvWR9aWLS
	 5NuBr0oZTnesvbzXr4R5K8P6DuykkvsEG/BI8x7PXLX2e5nHiMZglSoHvmAkpJyCagwPg
	 mEPfPlFgfgrrK7oYJepGi+GhVBTRecn5O5HO1CEilXP9jYwWQbwxjb7ktQbK+7A3LoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=Wgvw5rG1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OOm3YlBh;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21801606A325
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 13:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21801606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=Wgvw5rG1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OOm3YlBh
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 3360B1D0020E
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 08:54:13 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 08:54:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796997244;
	 x=1797083644; bh=vMLdaQjIaJ/05D5ja7BNb8bHiqSWAlQVzpsu4ISdYTk=; b=
	Wgvw5rG1mkphYHwsE1yst2kcOG/yzKurQZ4WAgacxzLXTe9z5D5go1VU3nY4NHnB
	01OAbS2EQseRcVxvFM6lt97opXy+f/JU9bTGrRf+PVEBGGw/9HcnaQsUqMV3jVdb
	lX/7/+Q0N7/aL3uGs+QeHKvl+tm4liac21HWg6pqUVc76k1ItT8N4Yntzt5ZyznK
	+6brI+Vx+F4cJ1YTY1eoyCxpFYOA2OwbNitrBBlYtaYKDEBv3n+kl0Q3UR9Cx9CA
	nhXW7d6QijRefio2UKlkTbFH3h7QwqiXqTJPsO53FNFcvCjENiagc1XgQbt2uRMX
	QczZjPrDTFEVPf+AsU4p8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796997244; x=
	1797083644; bh=vMLdaQjIaJ/05D5ja7BNb8bHiqSWAlQVzpsu4ISdYTk=; b=O
	Om3YlBh3GlJd0AO1vQz7EKyw6iSU+zQx3+IAw2jWpGIriD6JWDwL02AT4u0I3cU/
	7ztEdzNUju3sYZgjIsSgkNcVhr69M5/WRMjpoOa5Wdmri73EmbItl55At6QLxGP9
	O8w4m7zQiGCJSzp8igaXwsU33Sk7gJfjE44pjLnQ2R/+dcsRi8fEEZ4HGsOfxgYb
	lZt38V30MNlPN14jU4BjlPaTTf1oRO/vgrWYkO7CM1wuFtkDJzSzG2QH7Y1lKs1X
	QQrCVt3su3o7JrO2cLEFDxXqrl2U91cIuu5RF/1rb7m6hIDjF52zrRoDI6sKPYRt
	cVDLPffenBKv5gQIOzrPw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796997244; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGlvbW11QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:dCbJ3NEw1YIq3ZGV/xxuXeVAvKM/zeH1WKI5HpoLIZtTZML
	NVhQi6mfPDHzG+FaEO09G/7pYtMJNJkMrArDHj88fW84BTyjogsdek6kBnvGtOLP
	xsj5HMjV/qbpU+88d5caq845UECs0xiEs6cFA9Ei4KQti/JP59MeJxr26KSIMLMi
	n+nb7FYXP/kydn5gFHP3thZpkmvMNtGDVwQhjrdqwcutGaiuSNBu15skfQYJ/kqT
	3LABwBQD4zxzCcybeMW+axBXeSd94QgKNk+PC+wLXKNUlg5zWVIWsjv3/f2bfenJ
	UHn8sh8AE39odFR6cARllvUpwI1n8x9hdpitppg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Bhxpp7VaabWVA9waiNV1PI3mqFcvV9AV1C4ZQkQBKuM=:yQuJ55SJuxMY6YIZw0gyYUVghyf8h/alszBd5W7e4ng=;
X-ME-Sender: <xms:dwAcawWRqQ8aIWoBF1pxtWhfq0-Hnr-K7KVBlOJJ_N-zQSoFdytsSQ>
    <xme:dwAca_YQqOVmYz7dTM-IlAnoPvcJjEV02721ZICTFxzTQp-UYFb61nYT3jMndML46
    pmga8f60OMueZzbCt2CRC0mCO3JlxrJakwdyPPUNqzr4Dx79Iyyikd->
X-ME-Proxy-Cause: dmFkZTE8bzRR2OzNPybllwTJ9laK3pn0JM4CfN36r3UeyfgIK5DYfz/bndSq3luPlPbo09
    j/wMweg/eQdxxziUzMhz9QPxxYxqSNjkGJ6mp5A9puyixVOHVlGfxRRQvSWAiNQE7FmfvE
    51snXtvXLnB1PRxVVNC3POzIMdBLYAzwngyAjyOePh+NGAiZTmu+w5NmvrRcyXI8tyKg+s
    pS7UDhaotVMjZtsl4kYybCzAAPXuiUynRNeRbIxTTqC0rLyAGeFy6XKVM9ZeXK1JRRrubf
    TI/WFmxsFSSgExWGvUIFSz61ukTXTCuv+jEwiJdwB2uf2nnfwzQDK/gMIl43pbPqODnaep
    9bPY3MVNGfJjvfJ1wMjHekxypdUdNLw0NBW4KqKDG3eg+oaF5ADMNlA/vT04j0Sbbi65Ty
    PtI+dKhmkdcougC1oOoEesz+HOwE0IJnfUYLr6tGhenxHk1gQonIkCvXLqw3TX5FojL0OA
    EjqyDmk7eKidcO7TK90YVR1Wc6cuEw5zLvziCurXh9tVacu9HNXEhL+MCpUXTmqYvBXC/T
    a+CPYIWXEpZR25piTMus+PBI1DhfrKck3NndXFCZe/4k14NHSGhsVUASgyasagfBS86fbx
    sO2KAbEdou0rEOmxBlKqg4/N8SJkM4pOD4vpZ5KTmjsQRH5282kfwUAykqEg
X-ME-Proxy: <xmx:eQAca-NWVNW6cCRX4wb4YJ2n1UwM0107mMHNhnF7uNw5chnl4J-jvQ>
    <xmx:egAca3rJ4rCXn4AIbLvWUWSF2Xdha2mGQs7Can6__MCpsEs73Vd-mQ>
    <xmx:egAca74Xy6afW2qW_BIVF3DQy8dJHg2lE_rXI3hHnMx_hlT12QyNGg>
    <xmx:egAca5prHsBDeVCpr4hGZXUdUVvU8RQW628fHd1PsSruDK24X8ECEA>
    <xmx:fAAca3h-8j6HfMCD79ANGYxI8XDZmX56gct5o-UieWeYOVzZ5OcPpHWX>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 3DE0132A009C; Fri, 11 Dec 2026 08:53:59 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ALRtkti0wgqB
Date: Fri, 11 Dec 2026 14:53:38 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Robin Murphy" <robin.murphy@arm.com>,
 "Sven Schnelle" <svens@linux.ibm.com>, "Marc Zyngier" <maz@kernel.org>,
 "Mark Rutland" <mark.rutland@arm.com>, "Joerg Roedel" <joro@8bytes.org>,
 "Will Deacon" <will@kernel.org>
Cc: "Catalin Marinas" <catalin.marinas@arm.com>,
 "Sudeep Holla" <sudeep.holla@kernel.org>, "Ard Biesheuvel" <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 "Christian Borntraeger" <borntraeger@linux.ibm.com>,
 "Hendrik Brueckner" <brueckner@linux.ibm.com>,
 "Ulrich Weigand" <Ulrich.Weigand@de.ibm.com>, linux-s390@vger.kernel.org
Message-Id: <a794f755-c7cf-4da6-868a-b1bf13a36449@app.fastmail.com>
In-Reply-To: <a875f435-ceed-47de-bfde-499e890e829f@arm.com>
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-2-svens@linux.ibm.com>
 <ee186ca5-4523-40cd-ae9c-a3e414e7562e@arm.com>
 <b4bbf75a-15d4-461f-a1f5-e78717d85b29@app.fastmail.com>
 <a875f435-ceed-47de-bfde-499e890e829f@arm.com>
Subject: Re: [PATCH v2 1/3] iommu: sva: allow SVA without PASID
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, Dec 10, 2026, at 18:24, Robin Murphy wrote:
> On 2026-12-10 4:02 pm, Arnd Bergmann wrote:
>> On Thu, Dec 10, 2026, at 16:21, Robin Murphy wrote:
>>>> Create a new iommu_sva_bind_device_no_iommu() interface that lets device
>>>> drivers install an iommu_mm object in an mm for such devices.
>>>
>>> Why? The first paragraph has just gone to pains to explain that whatever
>>> this is neither needs nor can even use a PASID, so why on Earth do we
>>> now need to do all this hackery to set up fake SVA just to allocate a
>>> fake PASID to then not use?
>> 
>> The idea is that st64bv0 can only safely be enabled in a process that
>> has a valid PASID, because the same process can in theory use another
>> device over PCIe that does use the SMMU PASID feature.
>
> But why? Sure SVA (currently) depends on PASIDs, and it is logical that 
> using ST64BV0 in conjunction with real SVA devices wants ACCDATA_EL1 to 
> hold the one true PASID for the process, but what exactly is "unsafe" 
> about using ST64BV0 in a process with _no_ SVA attachment, with 
> ACCDATA_EL1 just set to 0, or maybe the regular ASID or whatever?

It's not necessarily unsafe, but it requires the architecture code to
know about it when enabling st64bv0 for a process.

There is a risk in enabling st64bv0 without a valid PASID if a
combination of things happen:

 - One driver provides user access to an MMIO area for use with
   st64bv0 without a PASID
 - A second driver provides access to another MMIO area on st64bv0/DMWr
   capable hardware that requires a PASID but the driver does not
   allocate a PASID or enable SVA.
 - A malicious userspace process manages to get access to both devices
 - The contents of the ACCDATA_EL1 are interpreted by the IOMMU
   as valid and allow the device to access physical memory somewhere

You can argue that this would be a bug in the device driver, in the
device, or in the iommu implementation. 

The way I implemented it should at least avoid that specific attack
vector even when those bugs exist, by ensuring that any device that
accepts st64bv0 transactions can only go back to the address space
of the process it was called from.

>>> The code appears to imply quite the opposite of that, since it
>>> apparently allocates the fake PASID from a range many orders of
>>> magnitude larger than the largest real PASID could be (in PCIe at
>>> least), and that's before we even consider that devices may not even
>>> support that much. Thus if anything it appears to have the maximum
>>> possible likelihood of _not_ being usable by "any other device".
>>>
>>> Yes I'm being pedantic, but things this non-obvious really warrant being
>>> explained properly.
>> 
>> The allocation should normally get a small number that would work
>> for any type of IOMMU (or none). Unless I intentionally pick
>> the IOMMU_NO_PASID case, any limit would be artificial, though
>> maybe limiting it to a 20 bit number would make sense since that
>> is the largest that any PCI device can do.
>
> Sure, but "should normally" is still a long way from an unequivocal 
> "can" - all it takes is for someone to tweak the IDA internals if it's 
> found that some other kind of allocation pattern works even better ;)

This is a problem we already have if there are multiple PASID capable
devices that can be mapped into the same process but support a different
number of PASIDs. If the first one gets a PASID that is out of range
of the second one, iommu_sva_bind_device() fails with -EOVERFLOW.

I also realized that a malicious user may be able to deplete
the available PASIDs by creating a lot of processes and have
each one go through iommu_sva_bind_device().

> I'll also point out that "SVA without PASID" is an actual use-case of 
> interest for IOMMUs (i.e. just attaching an SVA domain as the whole 
> device's regular iommu_domain), so in general we don't really want to 
> conflate that with a different "not-SVA without IOMMU" notion either.

Makes sense, though "SVA without PASID" is also barely "SVA" depending
on your definition if that is independent of CONFIG_IOMMU_SVA.

Any suggestions for what you would call a device that uses st64bv0
to access a process address space without an IOMMU and needs the
instruction to be enabled? I can try to come up with a different
interface for enabling that, but it seems that the naming is the
hardest part here.

     Arnd
