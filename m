Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798485844;
	b=as/3G1GDLxseCEWD5q4t3YBpDslDEsbS+HXsLUz16BklYD8kkZxQ2iscX5T7rEdGtgd9
	 e+kxLmsgFgaRT8xLg605txftAlnd5eiVRgTyBPUmvpfdceVlfvxDDLSY+SZq+2yhwuweI
	 S5FF+c/y+/ulNBiXlvI2ab7KByoUVlYTqmL6OV2P+LbmBkadMWwLZmJEG1cJgp7moBF/M
	 3ZmjgAX/E2yAY10u/SFAiTBSapAAwW4Fv3nwP34QpYckOE4/QPaRhrTABCB7Y/QYLWBs9
	 auDp5HnVe3icTbCPMQF1ax9DJ6KWm2y40vWjkKuOt2SS5Wl/Ny+uEwj5QBAl9MJBe4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
	b=bhopa9ilnX8XbwafFqYVpiFfSsz7gtMtIjyxxl6+ZP57N25a8fvJY/bpNGMfO80VNtEA
	 hUkbH3qPa/tGwYr/CNDkCEKMSFnLmDBckgn2jJP9rm9ul/8I9xhH6CgC8Et08fqCe41UM
	 T2K/djAcMp/cG8ebBjKf9dT4d1vMZRTKNICBhb2+6x4m/7i9ylEJytMDkLxw4IWYhsu8n
	 SFev2WYciWmvKzljsG6nWHn2TT9I/3EbsdPFq0eB3WaW0MeRd/4F1gE7yxux2FwAUiR/Z
	 uZcRi2Fsnfn59CGDsGsfLbe0h+nRYU9BPwXjn1NGci6Js/iw51PmBZm/T2tu4Ni9cDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="iK/YT8Ug";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7855606A335
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 19:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7855606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iK/YT8Ug
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b92a98d179so29375517b3.2
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 11:24:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798485843; cv=none;
        d=google.com; s=arc-20260327;
        b=MdSgpi1bk6IG91f83pr6SywJ5VVCbeaTFZ/KcuQNFWnhQ6CK4Nw18BjzJtvJNmRodh
         Arr7iGONpIMwVvxsATfkc6bGw6QtmHpaJlGhBh5bsxN+YZ35/ZDnYTxidj+1tCMtn9gN
         h1693x6OFDKx3Zas3Fe+J2OimMFvehZDS01qconE8xYAO9PPUFpPfUUPZeCDNjUgX9GM
         kTRN5o8zIpEQ05cppgo9RRGk5oYPOHMxBdmUIAUpYP5aoMFscDnl+fIhttBypN71GlLV
         6YOER2uWMU0hk0OPaOQoOhlg2AObvga9tySmG1m1P2xbBiaAcU3L6MALYJbVREmxpSqi
         qgvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        fh=jpphscMAkXqz6JByilQwOgpLrxMvYlCiWN5v5NjRYZk=;
        b=mdy4ymQaCGKkt93t0d7y7XkZvHnS8rem/NhhMCvOjkvKfoQGHNJIx+HU/uJvvMr4Tj
         wl0JPZE5Np744AitHfMolviJevnPN9KTbMeGHSiIwZVnRW3lSvYnfv/cghuhPFiWi5cb
         VaZI7iMoJjYgERqizXuQVYL4NmC0w+5s1n3HNIH2fpvFSj28SH+1JeGOmbUdy95BYqgJ
         PoLOwa5ddl4ahwAIgaEhlPvF0IE7xVeWrmBHUxfqG9qw3T5rHBkN0SY4T2DuRK9oBss9
         Lb88WogOn71NmlpdYHQFTLfyxL4P69cd6Majl5/xnNHrbQ6hsbGOgaasB5sNAPupYDlj
         W7xQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798485843; x=1799090643; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        b=iK/YT8UgEVHqIq2FfGAKYl9P5C9qct+/2BHdsVYuXv4VJsRiQ+kRAXlbgvI4OQJKHt
         oN+bCkGJoZOggf3k/hT8uGTWJLb3Q95O3DzVi5MWwygTyNZngd1OaO0D1scZLExCEpni
         yxaGCO/2Z93PZ60+Dow7o6GHT4UlhR2LXHGGn+UzVZknfS3kSdChxf0O5niJDvjz13H5
         ccLh1gkXSz5YEsivpCNGB8Gg6MomCnOyGAkpdndVzU69uTTg+M2uIYddBlaYKfqA8s7k
         ywOFvLgSQNyWQ/Z9Pocg6V2Zhb/DrBlqhWrLcYmvuXe+8TBk6CTRO+/O3sJfrHaRtzZ1
         6oQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798485843; x=1799090643;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
        b=SQaI4sXx0bReAurjgFwlllkiA7CvZd/xswVEDdqXpr9wIUQn3zLhzO2lWomGcLW56Q
         MVsUQY4wJnE90MXohaqcJELvjHgDDz25MZIv/dnKgCClk+tuAtyVUhEynA95kcG/1w2R
         wur1bOxGSFd/ix0dDJku9QYZAVbS1JcgynmmZsDj7SDdc/ed02AFpuVP+/k6vZJ+nPZ7
         2goZvWPA54EniLImVT616V8E7xJvDL7HZ4eoSJn536kT7ETMeEWN5C1QDwqczMbFZ/94
         kte8huDxjUajqSPFt0QDD0Cc3AnE5gYQ/C1huY7tLzgK9AC5mCwnMfkVYjYx8CmSl6yw
         lHsg==
X-Forwarded-Encrypted: i=1; AL+hErHFoEtSELnlXDl7ZMAvcRQAyd9bB5vCcHWGyWwrCXl+jb0FCl96ReMCYG5EcQHTyB6thmPuSw==@lists.linux.dev
X-Gm-Message-State: AB4q+uExKLVUPivDKjEkSgGYy6rHULplV216Jv2XJMuknb8WsMPY8Wcj
	fyLwrNE6IFs0+CaFLF1CMJ5PVQqHofsHkQ+0rOZ1LwXnSLLMj9NCYCCTpS0dvsfClu0qERdYIQc
	C0rM4YGLmTRDv6fWam0ULH+ODr23cipsxgeJuSwHQHA==
X-Gm-Gg: AZFdTZfTS/BkVv8mUFHYZj0JTZuKO/TQIqJ6BHGwEWjk+/KCO6jYuAO37184E8jYTDo
	u7+ogvhDwOBzA/y6FC6Lx9/Zi0/Q0sQSA1RsPsQpScVjDly6oqjGSlFA2baa6m6AGTbx0IeJBGh
	h64SXrsjjwrHPRIhiDoZRkudd7qp+buELof/Wsd3xZDgv1NqgCFSlgJNsXbMFXifaorbyn6tVkw
	c7yWzkSgli9U9fULMJU5k+qrjcUZWYbXXAzjdW8gUEVUeYpprAiPz22+5rBqV6IqpbcsHhmN2oO
	asG9bD3Vy+pQoxwII6FUHVaW8EZWKKX7E4QL2lvFnsDa2JDuogxfV3ZVIjP/epu1u4+xOuD0Rdh
	JNgjQ/ICV0DoWsJGJNgS2BBbhE17dvq/wgKlcoc6licR+VslH5gQfIPzDJ1LMDQkxs0XP7rcGEx
	Og+0sRs2yofhWN728rxjtHuEaWHm/vvWVQTNjZ
X-Received: by 2002:a05:690c:ec8:b0:8b9:d6f:7344 with SMTP id
 00721157ae682-8b9193bc6e6mr47513937b3.100.1798485842804; Mon, 28 Dec 2026
 11:24:02 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com> <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:23:26 -0400
X-Gm-Features: Aa3M54rzL2pOmHXShGbMzJwD5WjOLSeVWrDuLs2EEKX2UFh11H9uKoMT09W3h80
Message-ID: <CAPGwodqfA6Mszidym2qnpsL-BYqKJmaBkomLjZ-md4oNU-E+=w@mail.gmail.com>
Subject: Re: [PATCH v19 5/7] accel/rocket: add RK3576 NPU (RKNN) support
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
> Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> Chaoyi Chen confirmed:
>
>   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock-chips.com/
>
> Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> registers.xml, and use it on the RK3576. Count the cores in rocket_drv.c
> against the match table, not only the RK3588 compatible.
>
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Assuming Tomeu is happy with the register being defined in this way
(will have to agree with Mesa):

Reviewed-by: Daniel Drake <ddrake@baylibre.com>
