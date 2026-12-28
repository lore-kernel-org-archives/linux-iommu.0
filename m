Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798486377;
	b=fAJMAfOIwBYzI850J+2ffKWSHdDwXA2iR3GB3tO2EbH7paHvwIOUgSW48+iFZwMNdpLv
	 h4AJGJNU98bBmxwygfOZLSqMFum3Peo9H4L0SixHBAOQ/CDO3PRkOYKgDyH7Uf4yqy0i7
	 TecuLQOjb/knsbhm2aQn+u077RMpvZiiXaUdJfOQrWjctjwqw+n1GNWhcCVZ43zTEtNbu
	 zMW+jxmVvFdrwfnKVtNv139a5NhTOQVjggn5zILsVkZPgLmg6DGZQFiVGt6wrrOkDYwtf
	 Ngtgwa8Z8Vz2bwtndZ1bnAxD9t1WYzYdnFeadz3DRoZNEfjTqu+evRseqfTZ7cbFLsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
	b=WN6mxmzr1U6AJ3TDGzYZhVW3QNlNQexXK/qOTn1JxJue4wQbYITAqaiaiDU4bq9omMKg
	 9fKumkqgm37MYvfSzKkWpU2XuXY5eesfH44Uv7HOJjWcmJPYSy/YxqPTp2IFuhoGvY/+y
	 RHUw9HW0jtcyoWJgK40pa8ahINvgJQIXuAFB+BS51ZuRNKTo6GqCP+qR6EVHcnOBfMZXn
	 2Jyxn4+mLh+SivG0icDoyFc0LCsA3K6d16Vvn04dW/C3NNcnBnI3ev7f3+rVq2vs2auHa
	 4+Ffv9Hz54HU0XwIIFAYOo/Bwhtn5litXaTZ3MMvIiSv5RH3wX6mHlyHawswKih7krQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AeeIfszu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1106A606A687
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 19:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1106A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AeeIfszu
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b8fd3018cbso47538527b3.3
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 11:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798486376; cv=none;
        d=google.com; s=arc-20260327;
        b=VTX9jcJFKCyPMmZDM+f6rwueULlj9KZYXNVqgdPBtyyot7IcGXyOUqLsXbQ0cBQb7x
         h6kuCtwqGCTe/NPtY+v8mV/2gWWnIB6QG+jWo2NLrCAcAR3ViYnjeh+iwzIP/kfAAnAN
         RxxwTb52qxoVYoPXLcsp5HydLwQFF2QAk92GdPP5Zd94vre/oueaoomAHlh4x3FnGLa1
         2HGP9jcilKvUIpOITlw94pclqzgmSWarPMfWbzCWxErOwxdvsSFbuJOW/H1xmq2ULzGX
         Cy26/dTAxAJpfqQjjfYSnNu70bTyPaTEiMsvtwX599Tyo7q8m66ggblJKFCV9D/+oAA2
         f+Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        fh=ADgU1Iu8cwyxCufXDvbYAAbYnE4sjDnANbCvzJJuT8M=;
        b=lVvBh0Nxz+OsUPqBk20Hu64w2EgY4QRXNfBGk9eiNjWaoUUZ5O57hX5xFhPbQmOCDT
         /KWmcyzVUfz7nWHSffzaZW6uvgg2YJqd3RWN1Npc1JRCxHe+Qh0GgZZ6vcoVibVKdoYg
         NMd4mKp2VFV7lep+lkc4OreIIPon0riRGbtSVwNJKNqWukrQUUW3Bn8tptYd3TMyIIL2
         GvUY9Hezh3Mj0Gp+WXkEhceErR6Edi8f+KKbQieCl2QwNrN0BY2p0WL7wir6H31mz5YE
         7LtC0HR+ZpU5SEfgdbaoVzZiY0oVXyZDcMJlL7PBbDfmWbcO+nFspEEF7sKwLv7ZD6D+
         qvfw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798486376; x=1799091176; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        b=AeeIfszuTDmW8ao3X2zqsbKrBFCBhn9xRwDp/5vTXdL+3uXrpfueXJPViJUEYJtAQQ
         hW91yXnsaGp18gZAd2tjmoV8TD1oQYY1AeHk7q0bygCsP6a5AwtnnJ2uBOAkfpUnzVpC
         QntAXPpRLWU9KZ2WhMXquY+c1lHMUhEJzhrG6uYFmgz4lRh3QmQlJDj1GCidQ4sVEJI1
         cr/PTozzbMQYKyqtvWOO+4zUkfXvRWksQzVvbnYFdYm6TakY3nvej3i80px1FC7Nrv5e
         PtzBSzAB80I4Ck9Dc5oabvFSuHiqC01bsaB47RBWlgnkOlTqz5q9xUg39NVdkfVZH8rM
         CEbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486376; x=1799091176;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xOzSLNii++cs4lVrT++nw8RfYR2VxC4nKZ02yJB1VJg=;
        b=pAAEymQtMADCdmz/wS2Ge0g+jHfJCfTWlhmJZJZ96el9icapPR78OGZeK7ECMnHVxP
         EMmMiI4x3MJJEx9ohH0re4Yvov4CbBExNtAt9fI8ylB2HWHdwq3+jpmu9is3X1uCOouD
         yWBkD/RueyW+Ejyjcf2ggg32fDcuJ+WwrCv86Eu7y37bFJYwCx6SDSPW9iVkPslmLJg5
         U0npMhOvTaVaZxHv4G11RRV3JXOeU5ncHp1CU1wlzmgd+2UJ+PTiESO3lW4KwKKwd4CB
         sBbzfbHBrtDurXvp+PPwq4yWWXs/uBoy8ZzXMju24L+9GHTQBk1JpqXn7uK1ficpkBlD
         b7Jw==
X-Forwarded-Encrypted: i=1; AL+hErEkRlj+dza4+F36xy4mT+cQH+Yl+ZspjLvP3F8X3pKOn/5SSXw4r8rO3qMehafqwi+CMkDRfg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHLBfrDwVQIp4Dk/d5/OzOr33PMSk1YSDdohFO3jIMOztQPC2GM
	ii5pkMqjRojcBAlr354xX7uauXYeoe+dBy0ka+PvUOoxSl5ApynOF6Rc9sZXVxTrphkNAPeOYou
	04QTXFzUWdw1wZrYOhlSqb2/+o2WeKiYmj5IdsoVH6A==
X-Gm-Gg: AZFdTZdKVyhe1uQ6OMKR01oLILvfg2fTtcxCka9ZM3fDZX3rmItbIpl4rePGEjP4sJ2
	fbVAhicsAAZ93bCzQPGTeC6rcLhqY6WfQS0g+G6dX04U5zymXhZdHSxhD+s0LNUIqq9WAPNJE+r
	mCDXU80LeTbBDcw3o/kU9MYdPRZJfwzajYP4R9jeRuAWMMuK7S0xY7G8Mm5af46/x8dNwWE4kw0
	JQ1QHyBWwaYuRkphW1ZULuCCfHElsN/6qyIj4D3WWdFQgSQmkVHu/OgeyZe2+vGe2TOkSTByyz7
	OpUnl6LD8JADp5vhLvTO5ZXbwMBmunXJOG1xrE76QLQy1grWpiRtP6rldpZ2LX/EdTrF7FpobtH
	t7zIBwdEgLrWOBcJ1/w+64ZlWHckbG24+4iGuTpUalXpQ6+PsoX0B5T/WfZ8cH9+O22XljdOOr/
	/VJOEfKUAc7Hs82Yc=
X-Received: by 2002:a05:690c:e147:10b0:8b9:2e8a:dca with SMTP id
 00721157ae682-8b92e8a12a6mr34154877b3.32.1798486376119; Mon, 28 Dec 2026
 11:32:56 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:32:20 -0400
X-Gm-Features: Aa3M54oCvsp565dsw2Z4UqhMOSzKiN83hyKZH5YOy5c_69Vb7HO_oKLR2nPHa_4
Message-ID: <CAPGwodo1_VH4ttKz01kQwXF1sA_NeTJu6tp2ybsd+DiJzA0mnQ@mail.gmail.com>
Subject: Re: [PATCH v19 0/7] accel/rocket: RK3576 NPU (RKNN) enablement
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

On Tue, 22 Dec 2026 at 01:30, Jiaxing Hu <gahing@gahingwoo.com> wrote:
>
> This series adds RK3576 NPU (RKNN) support to the mainline rocket
> driver.

Tomeu, pending any final comments from your side, I think this series is ready.

Thanks Jiaxing!
