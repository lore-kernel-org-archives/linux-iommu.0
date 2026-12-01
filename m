Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127775;
	b=u2Od21NRgUac109YU3Ly87Dwmj1fTVm0Hy5n7dYXvAKg1oyQoX/rrYUAmH1WUIgfnlJZ
	 tSU57ch1SeeK9AAAEMo9OOdah7aCFcsTffu0u0Xlp5YfVbcoUPn02sxuLVSSjYpmBwGB9
	 FotTUHLUlIfFLlT6WMg/AYPvwAybJ0XDiQzgo92emZmU/A6bUPvgjQpRyNhXZ1bmMTcij
	 kuawIo0xY55ctNLTKk3JkDhyv6/OjlVCJoKCndHQV4jJueQca+DZCu8+hzMnyvQiGOMfc
	 RG/MwJCj9IhWRTXGDREPrkkBiV3hWXOxBEaIM1SfNrOudaOR9QAIrEHXI1ICVJ3ZTUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gJeHxsEyoROCcqKXMs8+rWAJxEkB8PmZRpViWbomfEA=;
	b=mPfLfhEuBUPxkbMKOWWZUz6yNTHVQCUUiRMfnPek8Mv62e8/cWIudCeaDKFBScGzS3d1
	 b4LL3SVlk+bb7vfGRrwsD6Z+ofnvY1NAI1eIXIteb3i9PGRH19KygeOOdEWIx9QF6YC/1
	 H9QlDIcFSNA1+DsbLXdxbH+f3ffTPuo7n2/YKSXl3BEuQkie3gNrAXjTrRXk3qN6lXAhS
	 QRbDBKZS50oT3WIYfQgxOUWPFmbtKVoAohwNeH7DSvVmNeVRm4p2zXcP5brBdkyrpF/9H
	 UwWA+TMDhmJjlFq4T9rhhMuTkjgBSXYx6S9DuaJWH3Rkj8Y2Q409eVod65JxSZLfiOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E2QzVdMU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D97606A31A
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 12:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E2QzVdMU
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so106846a12.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 04:22:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127773; cv=none;
        d=google.com; s=arc-20260327;
        b=BOJBrunk+XRLIG9udz8bcNy8MXt6JlRcN2kJlahINtA5QNC0LdRKkdMeqKP3TJG6n9
         P+w6geYwjVvFu5jPiydhU18YbzL3znQ3etrNi13dpXCFCrmNzBR5H/r9Fr6ufnPnAOyb
         bpvhNs4CglfZXp5XwC+JiJWjD90o2kok7GhaE2rxwuMPcnl9X+xJllSa+eDkzmPezF+2
         Y2T5wNQPgYRLvFB3hv/XTgzJm8euJYQf2NxO8/B5ZM6MGGhuTa1obiuRMJ1JeusgXY2r
         ycb9lGddACg3x5mBMZx/prXzXD5wzCpqTejwKq8eMhkFLP7+KTdjnj90/kqJTFNa4amy
         Bdug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gJeHxsEyoROCcqKXMs8+rWAJxEkB8PmZRpViWbomfEA=;
        fh=XCpYz72WWqoZJ5b+F2OtuLaI90CnS3KZq2ZmIQdR0Dk=;
        b=l0mlupYKcO+n8dj0+/VSmZD3lpXm+krVwOJTo9Um7P1iujtIQkHbxWzfurC5ovRlzh
         uw7ZVYkJDsQk4bPBAuSZO5nEhd3JX99HTJTIs1X5b/cw4cwT+cmGRep6m+WgGpsIxusb
         541l+igTTHD3WCPFcS1Qyh6voVYjy0K+h+SM6RU4jeg1EZPElRTWbJhwC56L3XDRkpbY
         e2UunfTSvsxXYk+/WZgufQeeBUP1NVkrGYcnvGD0LOemfAvZ2IC3yOgZpZ2+05hMKrOy
         fIRe6LNvbn5KE07zAe/BNAOEjGrl3qxnMh2SuYkEcOc9WoMw+ebiXiXjRuHSyr44KXbv
         iGQQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796127773; x=1796732573; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gJeHxsEyoROCcqKXMs8+rWAJxEkB8PmZRpViWbomfEA=;
        b=E2QzVdMUPCoC5SyYzMMN6KUuciFnmmkVo3CwvWcptOIqyvJHLxL1fR9j0HjHJs8zvC
         BZeHr4Bo5IVDCyMSS0EXZegNeEpy5lc5HEfdCDB9XSknV2TNu0ZK3UqUXnFlw1CWghbM
         5OwX7T0yEZkiXY8mrM2ULt/XeqE8OiZWGeLMoM7bGqaufZ6pnvNRIttvfLTFa0+lb6xu
         QKoV+vDapHvId/9j7knWWmqJhfs3NG54cIF0Chd471JVI+47qjYewO0lgkVQKHdKXR+P
         Xch287FjA72+JfUZlNzXEuVKnqD0rIABQWNz+BE0WBepxo+cfhUPr8aJdJiDwa7S5oMr
         E+Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127773; x=1796732573;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gJeHxsEyoROCcqKXMs8+rWAJxEkB8PmZRpViWbomfEA=;
        b=tGlA6J6NNr3p2v7GsB18wi11A06aH+Qy7YbnesUgUjchMlaazmatoHCtKoeMw6evFo
         LlC7CzRVckZ3JTRemo/UT7zo7Tl2kwrkdGv/1UllBd2CPJ9IiRMI8BvPiGKQcLoT92Aw
         1oTla0UmhNCH+xFiY1LnyycLhkvW1IptWS7qKVn8telPtMgYnD3v3bcMZzUH+2etntjn
         9gqo8Cnj5tviWI0maJuSMD4kW0LOHxAI+sQGPYiSNSRp0Kfr935xHaJozc4U6UzXpVfP
         AHqf4DDh32DBNowxKAiQH9mGwmi/Mf0aoqO4y1mVP1Nio56eIezW2b+Xpq+tqUMAh8V8
         2QhQ==
X-Gm-Message-State: APuU4Z95TlsCcSz0x2CTSzj36+PlVXIJ+vZFJkagNlTP8pteMUj8qXX/
	DQJo9pehSOp4F6eNLC5arxDNCO2RegtAKrb2EJ3wdjvE9n9u4Dau7VOgQ3n6xvg/nAZiJaEne+R
	9ZrehrFYPWxQyqcxbS6iA14hejtjYmsEF2v00dAcs
X-Gm-Gg: AZFdTZdvAQx1HKJkPkY1rix/AxMru5JnEQbYoei7D/XHnrlMDEcD7X69p25yzK9qPyh
	+0aNKS5WNwrcUxgCZ7uX82hs9wlNrd9vPn3e53IOBVc0DmLZZQJf6b/qe970OVMRN0FZ01QY/WR
	GK1ZvD1RtH0FerSLMolVuizpLCLgr/QQqo3PeL2IV8L6wJi2G6u7m0k9FJSgyvAuVZJChl68Hsh
	JgVJ9KIIBRHE9CNmnJLeQYzgfmBr/Ykx8XGh+00ryetgwiKyT1UfnWjhmbwBYPpCDToTi638Xy/
	qCyAsvO9u2UhMwbLhSQiCZ0BSWyrqafINCNVKaFBGrNLloIZBzbTTYrTU0KW7xaITR56qmpAfRb
	D9HzpjBVMZO7slv2d4sDxTaDfEruK1iVxDozT
X-Received: by 2002:a05:6402:4019:b0:6b8:a64c:7bae with SMTP id
 4fb4d7f45d1cf-6ba65b60300mr970340a12.6.1796127772649; Tue, 01 Dec 2026
 04:22:52 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130164628.3170884-1-smostafa@google.com> <20261130164628.3170884-2-smostafa@google.com>
 <aw6oAp4Q1Ca7Ww4W@8bytes.org> <aw6sQWcQUKEithht@google.com>
In-Reply-To: <aw6sQWcQUKEithht@google.com>
From: Mostafa Saleh <smostafa@google.com>
Date: Tue, 1 Dec 2026 14:22:40 +0200
X-Gm-Features: Aa3M54pl_Rpzb-_9M5FV4NOPvi1jiDEqK95toF9SVFQ40RBchyq3zlk_ZkGGNhU
Message-ID: <CAFgf54qgT2zU9RA-uKXQHphvpzyYUWfYoJmM5iks76RZ6MwBZQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] iommu: debug-pagealloc: Check map overflow in a phys_addr_t
To: =?UTF-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org, will@kernel.org, 
	robin.murphy@arm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:15=E2=80=AFPM Mostafa Saleh <smostafa@google.com> =
wrote:
>
> On Tue, Dec 01, 2026 at 11:57:45AM +0100, J=C3=B6rg R=C3=B6del wrote:
> > On Mon, Nov 30, 2026 at 04:46:27PM +0000, Mostafa Saleh wrote:
> > >  void __iommu_debug_map(struct iommu_domain *domain, phys_addr_t phys=
, size_t size)
> > >  {
> > > -   size_t off, end;
> > > +   size_t off;
> > > +   phys_addr_t end;
> > >     size_t page_size =3D iommu_debug_page_size(domain);
> >
> > The __iommu_debug_update_iova() function has the same bug.
>
> Sorry I missed that, I will respin.
>

Looking into it, this case is slightly different,
__iommu_debug_update_iova() adds iova (unsigned long) and size
(size_t) into a size_t. All three have the same width.

We can change the end to =E2=80=9Cunsigned long=E2=80=9D for consistency bu=
t that
won=E2=80=99t change the behaviour.
Also, looking into other IOMMU code, overflow checks should use "size
-1" instead of "size" so that a range ending at the top of the address
space is not reported as an overflow.

I will fix that for v2.

Thanks,
Mostafa

> Thanks,
> Mostafa
>
> >
> > -Joerg
