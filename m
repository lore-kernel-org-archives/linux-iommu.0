Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970424;
	b=LM79jeliIL02cPlok15+9d+b5szVc6ucH4bkB0Oq3GMqq3a9fFnAbFGcc3jiECQhgKU8
	 EqXrMTS6q4/g8p71g0xcX689XZHhdpeCl0kEpwYkWz5Jjht9WwQHRFb4IdpW2M5feQfKa
	 +c9CU2/FQWr5+vleqVAXGLwnoJIYto+z/7QgUul7C7iQWgePfpJOSuVvqgFfWDzpNUOm9
	 T4ZLKuDccXorH1rNbeS7mMVUgaODhdJmKBnYB3qmp6AtZQpma1kgst+T5ZfLqpX4oT7yH
	 PBv1Bb+4Bxt3Fw5S09Y47iEk0ghIpMnNpJfBqDkQkqV7DBjDg8boH3x8AVljOZeNEPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=FDwglqMz7iJCbpFAIqoDDGQ92oJu7DQwAK5LyXHbs9E=;
	b=JxXmsvM9Wb0xLibg1Uud8jm36+iMM/DGIwL8QkB0q0uH+rq34ru0abk4kdt3DnKu6zbU
	 wyesFKqcqPL/70JSk12Q0Bv3y6w1uZUs6O5G7WZKU6w1yIYre1hHNFdmMaon1lH1mHrmD
	 Dph+PlyHBdy7CfFAoH8YbPiub5sYN2vUcP6SO+RyqDsIo1KMMIeXZ647+xItIPWg8sQZu
	 xAEvwbc3N05OwqV0Mh3HZ/z94vRL4D8bC0HO70IEPgZoTd4yJ2OPB2CALxJwtoBLVeElJ
	 B6rZcRgx6kYpI+4W0N8G6hfugA7ryUxUR6QPipElIks04ZPEEK98SDQkfQmzQHPCQmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLtJlUkH;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCF1606A31C
	for <iommu@lists.linux.dev>; Sun, 29 Nov 2026 16:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCF1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLtJlUkH
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso263546f8f.0
        for <iommu@lists.linux.dev>; Sun, 29 Nov 2026 08:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970422; x=1796575222; darn=lists.linux.dev;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FDwglqMz7iJCbpFAIqoDDGQ92oJu7DQwAK5LyXHbs9E=;
        b=hLtJlUkH3e4Kf6XJa/VhHJ2ZMwVe0n2CtjcQ7jxnkUGx9wNOkA0WMOL6hHsZut1flO
         lQRec6oz/tn7CZ3ntDWrMrngM65/76V/z0lGlV8XcfFQBaTCZ4dyIFiU1c7hV02wqWkL
         Vr4d1Yeltu6vJPRy2/CiNBexflAUM9l5I4GKLyFRQ2/7wox7si9TEOMgoDoisGpAdQwt
         bNGJbeJEuKvhhopPSDCtM3Cefk2yWF1mmbG8nJHAJZSaGC6nPz7drjCgiwqUPv4IgF3U
         3Pyw/px3+9g+WE2P7mR5gNeC3O1AIxu/PUghuZvyUpagi5jaSSiuXQ28oCdl8kW2Ftrx
         +/3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970422; x=1796575222;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDwglqMz7iJCbpFAIqoDDGQ92oJu7DQwAK5LyXHbs9E=;
        b=0RoF669kUU5UJiBEGc+2xi8+tLHLzBRVvdwSTgGl0JCmOUKhlVcQzF1QnlKCe8Ib0f
         wrDafKrZ8KIMJkEesnotY4snusHA6TlYKuVpSSvsThDnDPCAh3tYUH5LXGQ7uixfbNFL
         ef89JfcRldCCu5R71AafsfmAuqyQWTaXgEQoI7F7g02rhBiZlkH+JQSSwpL1R2wU5TvU
         MTedqAfYErSfhNqZId9VTfgur8x8mEEes1Hw+glVF+8FZ/JPT1gGQQ43QZDxR2CYxTgw
         l7b61QQ5sYz09HLZQXCgJgTYwqCmr0aIeuEqnBYVPdGlDLJ8YtJiusyUnCpUjaCPddMG
         yDAw==
X-Forwarded-Encrypted: i=1; AL+hErF2tfteWqoCDDIaRRjdSjzLVTalzRLDcFJJjhCryZlAl8IlPSN9OB9rsZVnWgX8ZpSYGFpWNw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+1BsnO1/+1sZ0mopnXn1+2UTSAuhjI6AT2SUD+x4F7BSqadQD5
	U0E9SJuzimB6cHkRXnMSTBNsc5QFNk47uvnhcm2ukKqElViDN+Yc/lE=
X-Gm-Gg: AZFdTZfe0oXjv4v2bKsSCyoskIVXyNDFih1OzeJtkykYZR+ZtCiznVvV+nfodM5UEXo
	YuvV0O6jza2mYE09/RUkss7jSaJKh+jR5OhiBZhvJW6kt47GH9CQ5O3uftDj1W8aEDGcWY7Qxw/
	iXyJsR0WsEswx+CRJ2dlKW4NSvo2nrYHQs8w+wP09WrC2PIiPNs/Ogu8tS/lVexnkMBnGr8hpF6
	ibobCBlThYXlH/RLY941asV3iFyjVDeYF+toIHTxU6nnyJY5VTUsW1MW/U8WXpo9xm8pzY0omXU
	yK4XWH5pRU1VdKFkJ7xmHExvkFtHFsERYndo8fNMBNXb5WO5ujR8YVE3ki5ll3GUUIGSnHcbObV
	6zfxwj6rmEhSiouXOOKn3mB8WRrMzKNgF79sb4VU+vBvszCUKkB/KenUt6SdCGnepygkDf1+MX0
	jHk9RNW3BLbIeaQHZ8QejoAyGfR1VCxHh4GH8xKnhBC7PUXM/7y1N3q+Ys2Hfhea4O6o+mxHgNg
	aVeJBr0AnDNAxwASLRdFMT11yHyjYeXH5IzZCyZ8g28ERlYVwEY1BZaevl+h7A/qcksDWW7Nx2d
	1Tv5u31lepb0ZBn0w0yqHy1/4FHm3IQ/9W2+e58aOPvyrU8lCmRTbhYM0pbG0ak41+jj9jthWdX
	3UYPgIlvi4Q==
X-Received: by 2002:a05:600c:3b8a:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bb8892da25mr610681205e9.22.1795970422394;
        Sun, 29 Nov 2026 08:40:22 -0800 (PST)
Received: from smtpclient.apple ([151.47.227.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849247asm883526845e9.7.2026.11.29.08.40.20
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 29 Nov 2026 08:40:21 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
In-Reply-To: <20261129100436.290926-1-gahing@gahingwoo.com>
Date: Sun, 29 Nov 2026 17:40:09 +0100
Cc: Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Lucas Tanure <tanure@linux.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev,
 dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Content-Transfer-Encoding: 7bit
Message-Id: <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <20261129100436.290926-1-gahing@gahingwoo.com>
To: Jiaxing Hu <gahing@gahingwoo.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Hi Jiaxing,

Thanks, that fills in a lot.

> A CM5-IO running Fedora (where rockchipdrm is built as a module) showed
> none of these faults across 16 boots in September (7.3.0-rc3-next). I
> suspect clk_disable_unused gates the VOP clocks before the module gets
> a chance to load, though I haven't verified that yet.

With rockchipdrm built in, the VOP here binds at 0.23 s, with the two
stall timeouts, long before the late initcalls that switch off unused
clocks and power domains (around 2.8 s). So I built plain v7.4-rc4 with
DRM_ROCKCHIP=m and booted it three times on the ROCK 5B+, changing only
the command line:

 (nothing added)     no rk_iommu errors
 clk_ignore_unused   no rk_iommu errors
 pd_ignore_unused    two stall timeouts and a page fault at 13 s

In all three the module binds the VOP about 0.5 s after the late
initcalls, and the bind itself is clean. So with a module it looks like
the power domain being switched off, not the clocks, is what stops the
firmware window. One boot each, and all three had
drm_client_lib.active= set; a built-in kernel with that option still
shows the timeouts at bind.

I have not seen POST_BUF_EMPTY or a bus error here, only the timeouts,
plus the page fault line on plain mainline. On mainline the same pair
comes back once about 13 s into the boot, which may be your "on every
DRM enable".

Quiescing at ExitBootServices sounds like the practical fix for now,
and it is probably worth raising with the firmware project for this
board too. The identity mapping would be nicer, since it keeps the
picture, but that is the get_resv_regions work in rockchip-iommu, and I
would rather hear from Robin or Joerg whether they want it done that
way.

Francesco
