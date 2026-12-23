Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798051070;
	b=w06h1yKlGQxwMIL0AnIkZNVcBX/Psqfz9ctWCwCiOVCk4esElkDFN73FboUyGdsCt34+
	 oAL/Q0PJ9+r5zxNbySom/22O/YY4xsGO2xIPC02JY1LIhfLSIc9v0Yoq6232pnpf3GvTB
	 xXbVo2L6QESJ+EIfgTEHZH+SGZpLIAbf7vGXG8dCUS/ftJ127jzhEFrzjAhCux2zurjlp
	 p7is5Z6cdSpjmPmiMoGYE8fjZvEBCwpk8ExcBPgmuZXBgA5k8nBoGAD1ctpwn/dggTs5+
	 kyfCwFXjaeV1LVPYotVfku9hX0UEqZs/Z12PbibJxfXnpXIt367MZckRxGIyexXniDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
	b=xBh8Wnp9ewH1/arALiZQX8pTjevZ+qKv0xALjOLGxEalKeVq9NHD3uYoK30/bf77E5Ux
	 1NA0Wh+obImJVmzf/0q5W4OHQaJdJsCIwMAqWbsg5pY03D9y9+YPNC20+qd+Ko2ZHv8Ww
	 5UdZkTC68T7s21AWdRzibdCSzJi7bXV86EqL9eG92WhDTe9HYh3i6ttCY6qeUblOHt3xf
	 tCOsx/fI5AzZH4vV8OR2Rjnekz5aaWO/zNHzFY8pNMPRxVWsc2Vfiu+xV2MLVdO5z9gjX
	 uspTycnJnxirOgTmO3CxZwOtSkLRQFxwARFs4g/LMolEInlGdVGavffs9cKXBfIsOCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRXmCQ0l;
	arc=fail smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AD9606A31F
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01AD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRXmCQ0l
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86288992de5so1577313a34.1
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 10:37:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798051069; cv=none;
        d=google.com; s=arc-20260327;
        b=rFqnhQhdxHESnHHNGq+6srwdokZRe85aZUY8aInkN4m07gVcs7h85cBUrMyRRTi+55
         1sPjbS6o7GEifScLDmItBydwz9/DdvRlOTAJqtR/VmTVg6JFnp0LDVlJoizr8Xn0Qb9e
         oPGZdhKOkC9Xp3NmNLW5N0vUezWM+EmKtqaEJRnExteVXm0wIUTwxqHyJ93qN0J/wwH1
         /mG2gsb5r9OQhkNNZjYZMEJ6RnZa66pJbFKpcPhIiTjYDOiatLPFNQEF1Bx4u/gVVtFj
         xQxMQwMNybdceK+kKqd5iJPwY1g0l/t2V6jCRhtUMnOEeecldqVbueEmCaSUtXIPyQ8n
         hieg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        fh=ez5DtsRoyRc7e+XiuHfyhUyOlcwrjAiBgOG1wtmN+N4=;
        b=m7vHLUDcmKTwL41ykDdypkbNSE6fsttVJRMcTJsO9EzdfBLeMn+cLp5DbX7TcfvE1D
         gHQ7ki8e3TIMd7o9lXGy1l/uETdqA+yY/ToMwQhBS1tDEJPtOZSz01LAmNyNreBn7Lwz
         ZRRzJGKki9cpmiXgXIm898GxwYEvLOkbLjfqJxGxM14YZwc1Io/J/W3ze0J9Aec6af8Y
         yhTPsEXWcT6MxwrM5cpo/hB8sqvnqnS/UVXp/enGSFf9U6kVU2JdaSUD3IHCFkD2uFI/
         qF5RZ6jff7oTDEMrcrU0+aBaUmsBedc1kX5bu9YMxjslz5rwxBQXrrSKy4jbLpcRHTRw
         x6wA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798051069; x=1798655869; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        b=qRXmCQ0lhXPPQvv75ay+KQPqDKYgcfMXS9mu91TuftoiVkN1yVEkMEm+f3GhXvdHbQ
         RRruHoqGz7r69hMApo0x0o/q9TjAw61HYld8L4Ne+9STLbbr27HQnZshjGb/1BukCSuo
         eciEqlAy1Nl0rrZ0dLzG22KwZhGvkxpgqEkYx7keo6vpSkwCiewecCap5+rZMwPzubMd
         qw4Cwk5Md8WTX7T5qfs1PmUa0LhYzSaUnI4pPNn6c9jNt0VSC7WS6d9O1VBI5BLACWR6
         X0d7OhhC/4a+nmfglpkTkZUEokzcaYuaUO2Y3MbBT+x1XrEWG8U+MRE3lUCxybZswJOq
         Tlyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051069; x=1798655869;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        b=T9MoiZxePSJXNDQ1qkWr4c6aNfA09CewoiZ9izsNt5rn+4tZDNMcrRIRzUkK84Yjak
         iZiXg8ro+2/J3qr6yAHaKb2/B4kmVJWbHuqD5SpajsrmZ5olyH/NcYmOxPtRCLEuDI7u
         0Ox4vGUFY5kEXMr88qxv6c9uxk3XbxdXjmwlio7sIduMqmIEDi8lr2m/qJPNJzxTJnFI
         sHW0NRJWOqka3VPlQWAh/R41gIbsmOYOneJav2lq2CDdNLbg18eio0BTg32XYeZCa2CR
         UkyJinsQIKTv571+7eFQilFlgSL3+x4MjfX02bLwyzqZ26A4isyCzjZ26AI9kMOnsrMz
         Qayw==
X-Forwarded-Encrypted: i=1; AL+hErEoDIT47pZBMbQEbvrqs9Iwv2WQ5zBff57RsFh+N7Yy71l1oNbgAYUrEqLjNkD88rnR4zkBHQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uH6de7F+cuuwXIzvMmYILLkmN4W/VX6LOgZeFfRZsHODYf9zwRg
	m+DqHIO2x5Nase5rEnfNrWU5NuHLPX4NyxhPpGOp6fPj9JpYEMv+Z5Rfp0MiqZbgc4WwHTr3FWm
	847JPfX9mfW66Q+J4/UVPPsTjT8Thu9g=
X-Gm-Gg: AZFdTZfeEPjgKlinAIhncKGpuoUlF7HThEFuAl/Nsm7R+rBYFMAmHLmjB0veryLxxmh
	TY7gMij6CbtVJ9dR8xpsCOffPsnWLAWvJkQRFnH0OlKqjHVeKFa47mG170L08BGWE9MoU72DksT
	QifMqyxsoUyYTHwRh+mbNMJqBBC4WgEPouOnDWbVitiQGBTS9m6ztBIgKg/MSE9VB7a12IKnVwT
	KFDsEE5OpJsSV+f1zTYN96ZvrYphiFsOV2T7Zgws3PpqHUkRCLYlRPuFOLaVblskS/Z/LTW2AUM
	913ZtpiAEIbXM9qi6dywMekwuI6OAwax0RAP4gLpFpXcuaUNGb1JUM2iKV/qIAW0TIcx0vUeNO2
	WcYa2nGrhpc3ccyk1t9LFu1HP0gR7sYBzzNFgzFisIlib4oizPvh2KxE0q/Md
X-Received: by 2002:a05:6830:4c08:b0:7f9:555:1df0 with SMTP id
 46e09a7af769-866840229aamr4022397a34.12.1798051068955; Wed, 23 Dec 2026
 10:37:48 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
 <20261222015853.1089366-1-fabricioakio@gmail.com> <aypRUlGOmcN63u9-@willie-the-truck>
 <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
In-Reply-To: <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Wed, 23 Dec 2026 15:37:12 -0300
X-Gm-Features: Aa3M54o2s8NqT777s2KvoamlM1268mGdWjP4-wvSEFjGNUu5rT28BO1E7yHZw-k
Message-ID: <CANxzQdHwqY0p5Yd1Sy1jYUfadio5xTeV21xiXiQeyqkiOBe0Sw@mail.gmail.com>
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth
 voting support
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Val Packett <val@packett.cool>, linux-arm-kernel@lists.infradead.org, 
	iommu@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 02:03:45PM +0530, Bibek Kumar Patro wrote:
> Thanks Fabricio for catching this, and apologies for the mishap.

Hi Bibek,

No worries at all, and thanks for the quick fix!

I'd have been happy to test it, but the only board I have is a Moto X4
(SDM630), and its GPU has an SMMU-v2 rather than an SMMU-500, so
unfortunately I can't exercise this one.

Fabricio
