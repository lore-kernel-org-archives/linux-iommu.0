Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692203;
	b=GGMdveLJ2tyEaR88JvT9FOuLIRIDgobneC/9lV4k5WcHveBJ/zr77VdAy8gIw/CFCwKD
	 oHZUC76gL91fIGQRhivWqIGeSMazDeRIn2Wu1g/neZ/KoxxB8IXWGYPPtRn2IEDGuB7t3
	 W0QIvbRl8DDt6zXd3d4tN97tWYi5JeShHrHcIEsokB3IYOTYtcz0sfaoC5vs6aqadQ5eR
	 a0PZGS2/FBiArH98jBQSLNXWJeqfZbFMkXKJOlwGwubIvcRIyen/KSCHwekxecDdjDS7s
	 x48uRNXNFTiRyn1sKTJOxwcvA95/+vu+t4sx/Sti2RtqfLkfwKksjSjQ9d0KTEhd/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6tBgEZ/0TvpM0wmuJ3w1oWqzYLT+W6RZm9zD0DBCs4k=;
	b=nzquig0aeNgap3gcPrmAHN0JMqSRY/zabGbujlVXJyBbSoW3zpQU5LGsXLJfqq/zkRzN
	 O19EhsBx/CE+r/uAps6FdOfXyMwyryCNXT4khUbcX5bS+of4xF/Pj+DGZhS9XVTov+kBm
	 m5A/A4SgHLyNScWxooyz4oAwQc15zuSzRVh9880aP6ay56YWwh977y2vAF4D/MZ109rQr
	 MVgFa+t7mcKLyf+NvkG8QVBgU4FOSM+Dq49piHXTg4oE34h2zdlVIVX7MY+AeHEfAnuXC
	 iqxoKal0QHB1enI4z4lqI35HqbQoTwypVtu4Cdbn9fZOho2iRXzsly+YZYibxhg9O2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=cTkpb8Tw;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E55D606A31D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 01:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E55D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=cTkpb8Tw
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9495f083657so31896585a.0
        for <iommu@lists.linux.dev>; Mon, 07 Dec 2026 17:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796692202; x=1797297002; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6tBgEZ/0TvpM0wmuJ3w1oWqzYLT+W6RZm9zD0DBCs4k=;
        b=cTkpb8TwJbyvV4CNPQ+inS8sa6Z4yb3UkI4tMJFYl+quwkkmdZi4uwfiGH92e1jlXG
         +kfjBYebLunx1rUcNKAOyz3fif9WacARz4Q+9t43BwXkSWG+WD+rqEWbTR8Wr4jDXqAK
         /38zQhuI49ubwAg4qpQoosZIgz+zeWl0yctZC0KasNQ1S7SvhwrHRC1irfkCPE02/iIC
         RCoc4E+N+DmQEOebj1U7JAIswSzN/BpbYDcjU4TGut3q3ay+NDy/AdZxBlv1qUhzJhXw
         Loefth5nZRWfvj4qcRKekyrhpF7HWL5B9S3tK953IgscZrWKUSm33kGm7TmD7nyronlU
         aISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692202; x=1797297002;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6tBgEZ/0TvpM0wmuJ3w1oWqzYLT+W6RZm9zD0DBCs4k=;
        b=PrPpJ2Ij7e0XaW63d9T+X61/sRAPZZufJRS1eutSFx84UNTfL9szkiiCextVvm6p7z
         kXlUCDz2wS4LrcF8P3CRsykWco0BUnSmTfWNLVHO6C3be5JHM0C77tHptvZXZ/nqq5WQ
         J1pFvIwt90cco1hCoUuvBEXHzo6WNrdYBpR/0zITEVCAHzExVKmuReFa8VxqdZq+TSQc
         sB/ZM3queqgOxQyHaRg/nEgwuphiE32ylZ4ziEICMA6Al5FBKmSnn+6gBu5ID+wD2bcY
         Mx+MS313N/Gat77o34GMuAi4gDbMerxgVSpG/zR3bJvGf53c3CLgKVlv/peEOxPnaM7A
         9/VA==
X-Forwarded-Encrypted: i=1; AL+hErGap8qJrJRnyb1L7oaR2xsQpdGReGus025Lwad1KJjafhxHQ3iYRI3UEKZkA+qBPsrYPGlW9g==@lists.linux.dev
X-Gm-Message-State: APuU4Z8K2jQUL+3WeIQtnu/WywC/dsYO1HcEBDpaQcWnPMW5d4efByj0
	ZpY0c9HXzwT3w+lM6jenJ63G8tCJrAVTtO2DADg3i58YnCJ377Q1r8xX4TIilev9s38=
X-Gm-Gg: AZFdTZf8EvAWrs1OYC5N5lW5kSJCM5FnBbQZhEMbxz7lBaDltlObMTaBKNS3j095Fpd
	WUC6X6e8yl6hZ/Ue77ZkLMziNyA4EHz9Xrbf3cElqx3y2SbGlfW+oK5NANV3UHg9eXpNtDczkLz
	psksY+jlx40LQWRKiMFgDpWSoqCi2+4HrJki8PIvLsl9tnr34e3X7x7scBZUVXlxKY5QQGa/4PQ
	gJq/nFnTj1V+hWcavP8jwcAMjDglxuAc+U9s5hyAnq7JE5hdeGAMh5Jh0Jk8eLxs02ZWFBzvPqv
	TUz1DAq3gJ/jDLjZ5gKc0q4NEApY77aSupni5kHAzwyEbcNob9I+Pn6UH5e+KgdFKj3XjQ0dMo1
	gQdKdPPCExK8p1UOu6Paqv2NlFupy9qv/H5QMmgeBfBJ4Esdsy61bVDECNo3/GFPGsWsQ1/cGOS
	vyXBJRStXx/0Wm2xOs2xg9zAGLUhek6jge6chx9mMP9Rw76ZYRTZkd02MhsBI6mqRBaciU/Staa
	9Nb3DtycZb8H1ni4CBcVJoOAUBAi7knc7mCW5OL2KCgSKb52+i1PdBsacvU4PuaIcv3cw4mfJhU
	/hY8G/oHaPRNB1XBHGI25Xb0W7/LW+gRkFbpdGBlLJ4y2WBVJNPdOnXUhNfVtTkFHhrc0Y4Xra+
	pZaqdSgPy
X-Received: by 2002:a05:620a:319a:b0:94a:7baf:a2cb with SMTP id af79cd13be357-94a82f23475mr1895857485a.80.1796692201857;
        Mon, 07 Dec 2026 17:10:01 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4787a8sm1067334585a.15.2026.12.07.17.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:10:01 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xajiS-00000001nUI-2Z2S;
	Mon, 07 Dec 2026 21:10:00 -0400
Date: Mon, 7 Dec 2026 21:10:00 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: James Widner <jameswidner2@gmail.com>
Cc: Kevin Tian <kevin.tian@intel.com>, Joerg Roedel <joro@8bytes.org>,
	Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev
Subject: Re: [BUG] iommufd/selftest: real devices accepted by mock-only
 operations
Message-ID: <20261208011000.GT1074888@ziepe.ca>
References: <CANY+HFef7_Voq+kEy1YGaBCz7pAMp9VDntuynSLRHNJin-goFA@mail.gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANY+HFef7_Voq+kEy1YGaBCz7pAMp9VDntuynSLRHNJin-goFA@mail.gmail.com>

On Sat, Dec 05, 2026 at 12:51:41PM -0500, James Widner wrote:
> Hello,
> 
> I found two iommufd selftest ioctl paths that accept the ID of a real VFIO
> PCI device and incorrectly treat its struct device as a selftest mock device.
> On the affected test/debug-kernel configuration, this can overwrite unrelated
> pci_dev state. In my exact-current vulnerable test, TRIGGER_VEVENT changed
> BAR0 metadata from 0xfeb80000-0xfeb9ffff to 0xfeb80000-3.
> 
> The attached report explains the trigger, affected paths and versions,
> exact-current vulnerable and patched A/B results, limitations, and proposed
> fix. I have also attached the proposed source diff for convenient review.
> 
> I would appreciate your assessment of the finding and proposed fix. Please
> retain reporter attribution to me in any resulting commit.
> 
> This finding was researched and validated with Codex Daybreak and DeepSeek
> 4.1 Heretic. I have reviewed the submission and take responsibility for it.

It seems OK please send a proper patch

Jason
