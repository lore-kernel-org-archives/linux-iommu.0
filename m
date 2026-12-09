Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785242;
	b=am7x8Pq9F9U6Q2WR1nrz/2GKsgYeHcXNq6Y+BRGqEDULf5+zKaWB39R9Yz7NGIzxFHVN
	 TBtkGIlCRsZSrpmtxilP2ZdfLlA/Fbl1SXy7GGy5TBpdiUEZ3wrG1lCe09clZqlYPKDhz
	 KIf6I5uH6SZ2SlkwmoN44+kcC0cjdc5zCmuMxmn140OHZjcluJCCLth+wdk84wYPVFcTV
	 IZQN8KkLYFheoN5uTse3tzfxgi5x4iIgB4EeGUJORgP4ErjTXl+kcJ4/pOKraZbfpxxAA
	 9NtwTnQi+5fWofqva9xwBHW34pzKokKMPM0cSe+jA8b1P20MATU4mcPPMFAkZhtzy0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
	b=sXoo6rvjTpfoltdnJAOY/ZLYRRvqTWJjfVxXNy/VhCK11yY/YevRqNuSV51DHzOO+VFh
	 cVPnshCQaqJpxbf5WsbeV1etZFJ3EHrqUJsPWTCaoyKiIZ2HiegVDXD2UbPDSVVG/eJ0u
	 mUHdyRzXaSjaLj1j2id6Pr623TZE6WNX02gER7bFKR42C7Z3qCdB6XLeTn/spmIzmTCvq
	 OZaijj+BtWHR8+cGTZMrQbmj2IlJ4KbSqI+qaz2pbdyLul5ge9bjvBRkid1QTp127MyO4
	 ww78+6j53asDRt6GfM8lJfTrVC/oJpZDIA6DAOD2shIbLQHo3Y/MJG+lp2bali7MT0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoySEQ9w;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA396606A32F
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 03:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA396606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoySEQ9w
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so198217b3a.3
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 19:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785241; x=1797390041; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
        b=BoySEQ9wFnv+4VEgMm9pxsuX/jdOeedIP414lYdg5LLqu/U1XGRgjsymWpc/h69UCR
         iayx3Gmz+neBEqpzy/NYYFRn1GDlk1FYNycBxINFzglPOp2gak8mUhsGMqwgYZkBFc6R
         QfhQuwN2Gl996HHQM9ENMnmpb8u4yyszV4sBTN6mKQnJVcksLhxSnL1HvY8VKQKrdwJG
         Q9eXY9bEay9UT97vlmNkRSsl4nxUVVUK7aeuj+rYIJK8LkFIINqfyvhuoMN0YDN2NTlT
         djR0MFCzx+vCpUpi1P7CANorpm3FGIyerg+Py89pF82fZLybvhbmjcOnD866vg0Tr/p+
         zb0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785241; x=1797390041;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VfVmMfyIYGM7DUEELa33BSqOnNebZ1bMx7Zm7XziZYI=;
        b=FBFb5LRCv401XrjAqgDhg1ioIryQwJBijKxZjedzcMbdH8VSDm/Lgkd7nIt+2LzD6P
         dILgWD8ziF+TlK5Bzy1tZSXTcIl82l90/mgcNrtRr4I/god51lBbu+7sIVFqKsi6c6DZ
         iEJfIe6nzTyOtz1SDdjSAfzfGt5WgdpOyC5fvPXu7p5Y6GTiiD75D/Zfbq5XC8Jvta0Y
         n/Hz9pZvSmX9fnbnTdNDPBc+03Zo/CPwbp3GpX8NoCdzkeI1thSxt5QkztIiBQ2nWMib
         LDH4LIY1WyrM4Erkp/x4Cb/nkzrHqYDOYQloyDOaTCS46E4gCuMUhUKAn8gI4UJuW9zo
         tfUg==
X-Forwarded-Encrypted: i=1; AL+hErFH7f7iq9v85a5byJHRsi7yKmm/RrjmQxTD/eg/kMQLGxlNCeU+cAkOZlYVXHEqtzRlV5AQfA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEQSa5XlAZSjSgzZplsELGaRb88d4qNgVFjxmIB4fap9WhLRu3v
	yFPjk3INdOzx9mD+usk57c7bIjhTS6vm1dgruszuAs7qLDFGBgJQ0hg+
X-Gm-Gg: AZFdTZcw2x0WZm9wbzmNUHsn/qN6U7zw4MniBt4iFLShlq+fCwMZnrTHOeqry0b3pgh
	7g+BGJ9Cr2ZduQ6TRb8QjtjnyFnQ3wfYPHjTIGny7RjIq+B6RpuwJ+oK61bxbFFmZBVUqwf3BVY
	zc9t4czhzO+ys+4Ne3yvHjYffNbfGwx/Ka8wFb/QzgHONIm5lU6dOClDM+7XXQsdTd4Ou3OKYb3
	oNI+iVsIghe8WLeH5dTPAbJSrBU4lj0ntfYeizB7OBrXMDSAZN2TnneTsuCHdHUiKEKwFhizIDO
	qzEDorgoOoR7CN/kUi03Vx6la6nM9qPmwXfJ7CBiQjeawvtbWl4ZfJsj0OtE6UL0kgVpB4wklAY
	BfaXV3Gpnv5FGzFZIQJbv287fNorLhIPqaxVFqkMOYcgvXPwwfHDTnOYy7O5SrfoC6ODmyaoU+P
	7unScPq59pDfIKqwkL4r7XqmdGGfTwQhGxXiPIBc7PHM4730QkU2pNFEK1xAjnDlwgZ37j22PzW
	KKVr3sdQ2fwGSjUFyZQ2s+iFjO6aUFxT+tDmCdtxmbum/rjpHKg7SKL1BwnZs6q3wglqo70l+Bo
	jQJ8EhfUhzsbkZlwE8hDxqa82JPcO7nE8EjEjQi1JeeudPDgNMyuDGsDAUFRF3dfJmXF0zaYvSy
	qaOFTWR0b+g+ACfc66EYLR7hlb0yAablXOiM=
X-Received: by 2002:a17:90b:4e86:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b86f102448mr1904254a91.9.1796785241165;
        Tue, 08 Dec 2026 19:00:41 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b870ade415sm1567752a91.14.2026.12.08.19.00.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 19:00:40 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 03:00:39 +0000
Message-Id: <DNFV7JXCPQX2.IE0R6Y7R9XJ8@gmail.com>
Subject: Re: [PATCH bpf-next 11/12] net: bpf_nic: mlx5: Add the queues
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Alice Mikityanska" <alice.kernel@fastmail.im>, <bpf@vger.kernel.org>,
 "Tariq Toukan" <tariqt@nvidia.com>, "Gal Pressman" <gal@nvidia.com>,
 <dtatulea@nvidia.com>, <noren@nvidia.com>
Cc: <netdev@vger.kernel.org>, <linux-pci@vger.kernel.org>,
 <iommu@lists.linux.dev>, <torvalds@linux-foundation.org>,
 <gregkh@linuxfoundation.org>, "Jakub Kicinski" <kuba@kernel.org>,
 <bhelgaas@google.com>, <robin.murphy@arm.com>, "Saeed Mahameed"
 <saeedm@nvidia.com>, <leonro@nvidia.com>, "Mark Bloch" <mbloch@nvidia.com>
In-Reply-To: <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com> <20261207205900.4033348-12-alexei.starovoitov@gmail.com> <79f32e58-fcd2-4374-bda0-57f0df14c261@app.fastmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 03:10 AM Alice Mikityanska <alice.kernel@fastmail.im> wrote:
> I see that the error handling in this implementation is different from
> the mainline driver: instead of tearing down partially open resources
> and reverting the "open channels transaction" to the previous set of
> channels, this driver just bails out (and then the BPF-NIC
> infrastructure resets the NIC?). That's an interesting idea, so...

I made it minimal, so the patch series are readable.
It can be anything.

> Ccing more Mellanox folks to open a discussion of pros and cons of each
> approach (maybe the simpler one is worth adopting in the classic driver
> to reduce the bug surface? maybe the simpler one becomes not viable when
> there are more features in the BPF driver?).

networking folks for long time has this philosophy that
change that fails to apply should cleanly restore the state and keep
things working. I recall few debates from the past where some
people argued strongly that it's impossible or very hard to do
while the other side put the foot down and demanded transactional semantics.
I don't think it has to be such a hard line.
Imo the simpler the better.
For C-based NIC the cost of reset is bad, since netdev goes away,
so I can see an argument toward recovery.
For bpf NIC netdev stays, so simplicity wins. imo

> with the guarantee that the traffic will resume. How would it work with
> this simplified init sequence? Does, for example, the admin's attempt to
> change MTU to an unsupported value cause a full driver reset?

No. The core refuses an MTU above max_mtu and doesn't call the driver.
There is a reset only if the card refuses a smaller one. dev->mtu doesn't
change then, so the driver starts again with the old MTU.

> Would the heavier implementation of the classic driver survive within
> the BPF complexity limits? How many features (hardware offloads,
> different RQ modes, XDP, etc.) from the classic driver can be added to
> the BPF driver before it stops passing the verifier?

The verifier was rewritten twice in the last couple months
Most of the limits are gone, including old dreaded 1M insn complexity limit.
I experimented with 250k lines of BPF C that JITs into ~1Mbyte of x86.
You can write pretty much anything you want with bpf arenas.
