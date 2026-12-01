Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123719;
	b=pq6SR5mN5R8vIH1vJr1w0PIT2QRTekzXieuouhlhsJpEa2UYag9L4qPIDsEtMaQF3NWY
	 1+JH0Vjwt/4RUD5F5lcKexslWB6V7dPyvGMw8Lz5h68g6osmYFCg6CwbW6jWgY4drSnuM
	 roPESGoiE6THiShGf9TzQ1yLpo3RORfCC8bhnjrSz5Q0ARm+sEiCVcl2Iucz61H/Mc0v3
	 MUZ9fg8ob3OeawzFgYGm59udrP7Q5kKp2+Bawb8AQgC7gSaUVtSoqytv0vIuB59csak2K
	 hoOezcgjGAeG4falrU+NIRNvDEr5j+QNlSr3lSlyzU6oAfHUb0S+IekHS8q1n/TIfYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=tadjJJqmKTgmfJdOfyv9r85Lm0dxtyn/z8p0hhiVzps=;
	b=XsuY/tqpUNH7KRaELfPjEoOtX4HjHlSDGdg60jYC4lICR6KWkUztBQMCdSTAPBX7t8uC
	 E6OHGkuRR9pFED5+1ZV/aZM8Z4J4orDTT1OhVMybfh3ZSXKTrn89etgK7KFQD45l05lGh
	 c5MGTIPQ+OOnI1ctSFCn2NpEMazMTBDP/AhDcsPC/MBXFeGmNOfKLIlQeyO2cvD158hz4
	 ILt8kBAlSpP4dMFM7M52Zd/bGurkCiUS8bw7O0+uLnqUQ8jf7ztbnnhpBVce2Zye4pLyl
	 9e785Ehqf0CEAXfheuHUVHDUTn98pZIplp7s5o2dI3IAgdSwUn43aqw0FdW24s10MXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UfJjZn7Q;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4948D606A337
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 11:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4948D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UfJjZn7Q
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so564145e9.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 03:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796123718; x=1796728518; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tadjJJqmKTgmfJdOfyv9r85Lm0dxtyn/z8p0hhiVzps=;
        b=UfJjZn7QBd060ulYMN9lwzTerwsRt7z0NHs4x3VqWuqmIHqFHSOTsE74D+ziUksdmu
         XnyfTt2G4INo/xdufLQpAHh06ryz6dG6alg7m952RB3MjR3nC4Cg8gWl83olaHe2Zwg7
         tGpFANKdx9l5ze1XykdR6M01vJMzwAYK3UIIaY6A73dKA5EFwdH4S6TaNltmnTqV4jL8
         xAT/V5cnSYg0LHwqtlPTxdEiEZQl0fF5oCZkyCGAyAB5ffp94bDffeppXK2oOV2gfqPU
         HjORYf0ysFoPxw0JlLcMJKMWlJOuuPE8auAK1Z2RWkknsvpXI3hx7YxuRTPZKD5s60jY
         4Vyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123718; x=1796728518;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tadjJJqmKTgmfJdOfyv9r85Lm0dxtyn/z8p0hhiVzps=;
        b=PV41n6kVoxrBplYdi3hX2XdwGkYoCVM+LdpNGiibMQdcOC4ly946wOLk9Fu8blqtmB
         v/H+2TU5PbP7zjOabbpbVj39I0+1CLPGOV0XB/6AAtE8mEh5aU+K+4WzpiF+IJIfW3NS
         AvaBfU0BQRH+nSIJ9U684zt7y9uOsRuJP9GsXEKYhKFWruhrq5r1cnK+Hbk9nhFBOtL9
         wEWotpEDRBezlSb6z0yXJKd+xqNkJ2D4v8G5XLGsUQQJuIhz+nszdq7zvszz+RmyWSRh
         vTDXrxBFAHe9MROQCR3AzMTv/wb7QcnYLEx5vAxLsr8mNfVlPzzbo3YkyaZittH8y4+G
         B03A==
X-Gm-Message-State: APuU4Z8WF+7yyatS+mW6/kaKHXnTP0PU2SEkomQ69tZ7njxIacFE1H0P
	mUdvJQspqMohxXAS/xO3a4d0EKZ76ywG81kF+mRMwXoIMZvMPDJrhP84yMo94RGufA==
X-Gm-Gg: AZFdTZfLmQ3Y3TwVp2+Nq06NEh8Pw//gRXAnDBHqQqdR2YhjzBRQY31APksnqoiGSN4
	HpDYie4dzWuRUlhogNi0Sk5dChPo0I78CnfY82J1ZUjKjPkNCyjIbC68lmgmImYNvPIcO/D9NmY
	zkyQWpZmuY+Jz604z45L0+mtM6zELh3li4Uw8kS/pkpZk24BZpheHi2k1bQRR5F+ZadvoGX60Kd
	cryZVaW5agE1WWXZC7k3+tbLehFfzUEuoTnOgf0fawsLcslhHiHy0kP1eF8cXP0zgdBbl8k/d5Y
	8P7VXSzhE+ZwHLWsPMo7BJTWjqxh3n5gtMudaE4iLXXDJJMI+uya0p3SLEgN5G3Ne3/LS11vawj
	oGdryo+0Vy0mwnNM2yDXiGUD/Sl2qWexfNfDmgogy9AG2cMXgyr+AeutPyiogkmSG9vEZs2Wqmu
	nhDkVsJd5y2s4nT53IxgWAzvNszpMvnC/6WDWhVi/lRVK1fSmcjob4m30/uWzibutcre0q56mVE
	oRsRxz0wZn/FI8XnFCdAWe6kg0uzkeciqaAIsa8IwJWCmUF0O8tQ3TRbOvwux0HQo9LsB2LuTRB
	07hpgSomiFv7SrNbJlslMewB6JKszEqqZDty3gh1SqrTk/qtvKChc21LrSQktrk/UR7HwQ==
X-Received: by 2002:a05:600d:6512:10b0:4bb:7ae3:3517 with SMTP id 5b1f17b1804b1-4bb90bc3163mr5004415e9.4.1796123717325;
        Tue, 01 Dec 2026 03:15:17 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm58415072f8f.35.2026.12.01.03.15.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:15:16 -0800 (PST)
Date: Tue, 1 Dec 2026 11:15:13 +0000
From: Mostafa Saleh <smostafa@google.com>
To: =?iso-8859-1?Q?J=F6rg_R=F6del?= <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org, will@kernel.org,
	robin.murphy@arm.com
Subject: Re: [PATCH 1/2] iommu: debug-pagealloc: Check map overflow in a
 phys_addr_t
Message-ID: <aw6sQWcQUKEithht@google.com>
References: <20261130164628.3170884-1-smostafa@google.com>
 <20261130164628.3170884-2-smostafa@google.com>
 <aw6oAp4Q1Ca7Ww4W@8bytes.org>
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
In-Reply-To: <aw6oAp4Q1Ca7Ww4W@8bytes.org>

On Tue, Dec 01, 2026 at 11:57:45AM +0100, Jörg Rödel wrote:
> On Mon, Nov 30, 2026 at 04:46:27PM +0000, Mostafa Saleh wrote:
> >  void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys, size_t size)
> >  {
> > -	size_t off, end;
> > +	size_t off;
> > +	phys_addr_t end;
> >  	size_t page_size = iommu_debug_page_size(domain);
> 
> The __iommu_debug_update_iova() function has the same bug.

Sorry I missed that, I will respin.

Thanks,
Mostafa

> 
> -Joerg
