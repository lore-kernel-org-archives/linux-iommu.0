Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798486283;
	b=u222QayNcOkkZxOG9+PIfyaZC7+4ggR3rGRLtqiKfhXO06+87LH4SLeDBM5CYoiTtA9r
	 F8mUrGQGcZQClPYqBBas+zv1iYInY18rSW5XeSi7fI/SFageGMKlNxQgK5AUtKEqweEb2
	 EWKgj3qyfKFCNvUClWvyevjuGqZnxl1IpVBYQ+HR0R1Mp9Qd3F1QoGIzSHnxq6TAEDbHY
	 NtbXFqojasXdoODaOIUrqVtl4mCgtpHIxeXb/VVaW1lxub/NYf6SFLDtr1/Qnvl3iIDQT
	 SdTzRs7ap/xwufCb8KqJmVonYiIc5+7ZP0JLiViMZsFaRcuvgRRjR2T5+BV7Nodwb2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
	b=Xx4mOzuum+S8f9XTS+G060Mixb+Be+J6l0miftTbvEkMU9CTd7iEfQwqE5ApSFEDlPnV
	 z/fBa2Kj4hfDSLgF8zpI2YZoVnSpXdYFhgGNIrXui3g8XL2Ydt8WQ1rDdaUIKc0BnT6Y4
	 SBo5k0Yx7eTqSPz92pS26VK0GXhVzipx5EgiPs3E7CaiMapchuFT6TCAHnYV2cg4U91Vq
	 QujHs3sVoKSN+Yah6fld7bnQYEbFBg1hOG01Y4ZjOI2/7HoRSaCpxBI0ckhF8cx5unwSo
	 1J9K1drTnrnxm+xmSfy2ISkALgXKZI5tA86bOWZDQUvJzkMUFlubDTc+Z2jv8aAijOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JTdXgnkp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3EF606A684
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 19:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3EF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JTdXgnkp
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b8f6f6b224so49663887b3.1
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 11:31:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486281; cv=none;
        d=google.com; s=arc-20260327;
        b=sa3IzPDqRlVuW60JOaA9FNAV3VcxD1wv97grIYzL3Bpn9dJuUnHX4P5xVc8vu/JJDv
         PAighbaBNdQC6SIzfJ1wefIys3Kp3hb27kp775wB2Km98kaC6FOqqP/NdbrtpQVyzXFF
         NcappRo7hAhdwNA/Dxvf1hImXMgI9rZpyDfRlnahPmHaPJ9z+UFdePn8S8zV2sFZDHsx
         t58qotjo8Kk74RRoWG7HUQy40Y0cvAw5f61OKJWdgwgq4fyzs3r/Ect+BvxEHYEcLvWW
         kDw/0rh/FXQBWNt7D0uwlE58cZBJAmyKd5yR5roPLaK8YN3ki8aZqVAiM+U9DVcATipO
         zaSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        fh=1HZ3ssp3B7y752o2FISbyXGTMexf9qYpY+pWJtvElIk=;
        b=WRvKkeoOOGS3AnHtc6WRus65hUb5ND+igImjWU1lr3kJdCuky8/+3DMZ8IZkTK2ESg
         CkAg1XHuMXImZex89u+BaDyThzZ/Hq3ueXDEUJb4/nub4gYoXsGXpge6G0H01c+d46+T
         YyJ27bSRpfur5j/1KVEGZGj27H9doqP3O6WwXuFPJ3T/5s4cmvlTWIYkzhh6OLBTKW63
         WWjH3vDasrtRqjArWx0MrT3y4QMTnvUsE3fwIDLODeRNv3/VGiX9Gl7DHOfYmPA0b2E3
         acFDpJ8TBuudWU9hrKoTGkAUUYCiRieMQAnGumzYMkNPqYBrPvHYLjdVv9L2GXKMytog
         5IaQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798486281; x=1799091081; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        b=JTdXgnkpM0T63XkYIz4s4BQLWToIQhRg4eSA7czEKG9xCYHfRF8CtRf9A+d+Qc2M7r
         ys6iyvhOPIGc/IK1dIKV4nFqGc8VKr9PUAjewc7XFhNxcRFaS4bP3f88wy2Nce0Bbu9o
         gOUYic3aVomg83GNQJyMCA+ZabeFUz1yHV0CwnVSbcdAoD/EM8/N49w4at12HVjqhIke
         3xGx2MmUK6D6Ynklpd5n8NOU/bXLIWvYDZEY1Al8f4KmHDxI93UVFYMWAC4EXEiS2G9c
         F5pGpoPqyD1ywBXd1i+Utrjn6zlbTBsqXm4FAjypoHesW15Ny8kWM6OBfIhBcdN9lSnO
         pF9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486281; x=1799091081;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aRHTln0ZY+9EBG9u7BC49brFu8+ihb8z11aDU/ntdaY=;
        b=UAXjUq8aeKscnyhFSStM8h9sS5IQOUjlqzhY0G6JCE0uM0Heh+5+15/PDG8qReiX0D
         SszmuFTuhwon9ApRp/Ne5Wj5ubhQkOgnNSw8WfN9U1i2TXXaN7QY1DDVG16uFkT8sBBl
         3CFlQkTqz7voIxTzny4+kz4qQHqb0x+5ha8h31p7q/6pvG0hB4rmCWDt3fO+B1LJ8Gg5
         Ybgx2KuBjBabLDR+Hpf/FSNtsTKbNT4MkTQVNLArFnfuV4F5boPHk5n7IY029ryrgnXc
         RAWVJypGWLrHYvf3KJOCLef4YQjBKiN+XEnAnb5jSOBas+Et45JBUzQw/4oCfXI2TNII
         ZUfA==
X-Forwarded-Encrypted: i=1; AL+hErFstl1R/DBgiJp/9XLnOsomaKJGj+Lz7YnCrDEBS6RzbXIzrjBgZD/+qrxepegFgxvqSgWK/g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFpKO/QhLfZSTqgvOk083ILb/F8V7lRbUECx/Q28EuzfHZKTlbU
	VoSXJk+b01H2bqhl7IF7iSjWxfLqGQPmgC/5Kur6RwzBIMcCxgJ4o4qfLKl1NrqdBQz2iomNrzV
	jSbCdMmQjO+v0WbMIIWhY7wGhwXu/v7jSDZCHbXsHNQ==
X-Gm-Gg: AZFdTZf89FTNKqnzEFCzgvJshN2KPH4gAPVNuD8vN+VPY5nUC+n8BUvfGuJFOPB4GxR
	/6THna/LJsJyhmCmyIrWAbgKZ8NiFgQ1NUHEQVJ1SLw9//Y0X4/eLhmZe+0C5O51uoCkNASDu9k
	T6cMYr7cXN9+vUmwSoEhbi97hUdu1YTgm8iNAeDGWxjhAeGkj3pWBuk7f/ZjWsJy1bgCUdDJHG0
	kXqociprmalSE5YvkgNanZSG1qT7znQjuLNXvCxyq4707qVzw4+nshVzuHMHksia75j/ayFisSR
	S6TeKlf2lEYtM9+BKj+8oW1aH1dZx6Teg5GE7qg2DCFEfvzKHuehXcg9CNlpEjFn96GmVr4z+Bb
	iODGgE8oGTQOVtFzOK9Kb52Z1T9oLRTBjhTcWVCR/5z8P9dXaf06EIleuc7Np8Muqp0Mob3ZzDs
	X+FUbQmikQPv6CcRk=
X-Received: by 2002:a05:690c:7108:b0:8b9:4c25:4ebd with SMTP id
 00721157ae682-8b94c255108mr22776627b3.20.1798486281266; Mon, 28 Dec 2026
 11:31:21 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com> <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <8e9eb05a52abc8a64ed5becdcb634273ef7d3e40.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:30:44 -0400
X-Gm-Features: Aa3M54oNv7HKafsVPKXrIbUIzG5mN3-xk4-Ny4D6d5E8O8yXUOxtsf8pVD3pjfU
Message-ID: <CAPGwodp8xgVNJ4CpCMYE2eVLLXzshSpb1Sww_3-qs3r77wEvXw@mail.gmail.com>
Subject: Re: [PATCH v19 7/7] arm64: dts: rockchip: enable the NPU on rk3576-rock-4d
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> Enable both NPU cores and their IOMMUs, and make vdd_npu_s0 the supply
> of the NPU power domain.
>
> npu-supply is set because the binding requires it; no driver uses it
> yet.

If you submit a v20 for other reasons: This would be clearer if you
were to state that its use is for future voltage scaling
functionality. Otherwise it raises the question of "is the binding
wrong then?".

In any case:

Reviewed-by: Daniel Drake <ddrake@baylibre.com>
