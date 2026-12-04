Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398359;
	b=R2n5Ocm54aF5BRxDfGHy5glrBjs0Sdbnq8J8iRvs08sZBEc2qGD4VDneYeU1yPBiz8U7
	 57E/MWnbNlLDkR1D5AJNoPT+PDCxDFv40TQDNQFxPs1fxgUu5af/sxHOu5jASKTnMHN2J
	 rV7If51WkraA9UZERM3hqAI4nIaoc/YLD3f623nAJqhBmQsLUP3rQvD/qVR7vh2ZDHga8
	 NfvzLtfwYcL7/7OON3C9g+GhYXecahXDmgdb0KZvfKHDceud1A1C3b9I92G8Ew2yN2zOe
	 nfCj6JuVyssz255j9F8e5fjefNO5fWLGrIInd44MCmPeajysPCFUQqECyqmgysayLqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
	b=R5w8ijF/IuJThPp8++OPKHFc6v3vjIrxSgvsmTfDUyw4GmvlhVcMWM9es/eCr19VcAV/
	 heW7XErWAYfGmQBHU0y9TwNq81ujs1ZMMO6fxfrvHSMU69gLPmy076WeUTsVgHvr5b3BZ
	 5sFhmMH3ktAqdSqWMnR3e0Qn8Q3rZRH5P9DTukgE0gI3spDA/uXvojo3aOYG50h5Gync/
	 Dec4McsQ86As1U+xQHUZIlG/NFIFDZNLJ+SwYYv9U16gEV+nOFArWJhI97qUsXx/jxXf4
	 Q3hi+6nSy5PcZEHw8z2uDFn/U7eJHn3vgQhwFVEsTXzdPLnd7Zo0vHGuBbtpKApyLiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Su4IdqrT;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3392D606A32C
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 15:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3392D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Su4IdqrT
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so7583035e9.3
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 07:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398357; x=1797003157; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
        b=Su4IdqrTSIMPr4LXHWlY2UxTdCFsFbH4piIv4/MH4BxL28bw2aTsrTgAP8DkQBJsGz
         oEXDRmUcLibPJrwHg+FTim+kBQcZFRP3X1RFZCBe9Jl3YrvVthaxnrd63LKY8dOA3pM3
         vl0lm92hJTitV+nU4waSUhcINuLSoZkGv4tOFNckbByQRW2+5qG4vkxjvcXqsUOJDFdD
         T3S1DvQH+PuIy2d2qK5m5bKLDg+vRAS+uNk3FEw11tUkXRNHjq+62UJiHoEhjL8OU3zG
         k6lr6wVC8fuk2LX3ci5r9/Zj77ZULma+wdazydFuP35vXFoZVNz4p+O6RGPeF3R3tZ/x
         I2iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398357; x=1797003157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVyonaXWef6MUMcgddVOvAsBogaTwvNGXt4WKRgnREs=;
        b=aameWPKy4Zo2yxtbHcPyj7cu9FjnUjq6kfJMcuvvxPIddluXYaz5QQeYWjueyZIWyM
         IsXoET0NcijQ+QSUj/Zj/9IA37OGEf5glsCrJv6wW6BYHweWQ4NdoNp4CwiUJtnQwY1p
         Ppa5tm6wkQlutGbo6ZLuMiVvUhsZNbwYuTS3tDcd5rSxPItN2mehWRAU8xtrcJGHo+jo
         qbQapquWp5GDlqc9KGYLKdbXRDx1JkBKaESIQyvTiy25sMNibiBLkdds51uX6aWnEKib
         0yIFLXiyEQxSStWcWnsNsYKrtRyKI78LXIZ88yULIpsPk7H8fC2FqAD0EA7+BJyJmW1v
         HJ9w==
X-Forwarded-Encrypted: i=1; AL+hErEayiAJGltGKsXEFJc2YEB8sgGobyJ/lLp4EonwzdEbdh54b4ea6FTlDgaYlJ7GnKX3wbkn7w==@lists.linux.dev
X-Gm-Message-State: APuU4Z/qf6rg0VjG9IXisPMpGc7BE0q1TuEiRRlcUzKC9EOt6dEpypJR
	rFgxLoPrZHKttplcM8d8PPzQxp09C/2b2Au6YHowpvfFJajiUki7/Oo=
X-Gm-Gg: AZFdTZecXIFeAsbse7Jsa6eLs9PZ/aNM4KZJKx0qETTON+PX/O1sKGsnxi3IENLbEPD
	W5aEH9zybmVoSTaekJ7Ourr+VtCKZrlzN03ZZiE2Bnb2czvQSROVFvNFrWeBUSCugiLWcM9ePcA
	k7nonF873lFtrGdcbk1z45FW5gMiQokIGZAnNi2uIL+d9jqInrGRkqwyGZi7n++nYtBmNbLCCq+
	nKd3Fjk+JaZMzOmwRUDoZ3lK8ZwWH2g9EFCQV5qj0wbyCIaNSZJ24b5OjYLCmyKRO1fnWG59UBJ
	8I2MQCbozuQjFYLteNBFg+AdDqTvF/bkM5VzrNKQqIV+GkBZEmhHbVNiuFmPSsQ9thZifhn8h6G
	xtb8JwOrA55z+dTjpVUkFI7iCogQcFbHktvEu8x+gSSqeECMFFoaxURrP9qzphZghqZSWWkfpik
	vxO44BWUE9JDbsmTs0vvEaA+5rTQMaQNgqtmAUttB/i51t5tk5n+dDiR1Nf/W14JD5RMHT3NhGw
	stTupDJ3kBjWi/M+gZFhz3YjN8RpDeuliHjGLrOkHFJH1xs0X5A+tK1WKei9tfby0WPyevN6TaV
	n7UGtss0gfN23oEc1InbM2xKizssrHDQ0Pm4uBvYwKKp+qRHwgjjrw9qKWDo8Q98BoLuKhqfHcX
	7PjgSIlmqsxLsrPYR
X-Received: by 2002:a05:600c:4595:b0:4bb:6a5a:783d with SMTP id 5b1f17b1804b1-4bbeb8e9c5emr42962115e9.18.1796398357232;
        Fri, 04 Dec 2026 07:32:37 -0800 (PST)
Received: from localhost.localdomain ([151.57.49.230])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm65722055e9.14.2026.12.04.07.32.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 07:32:36 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH v2 3/3] drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain
Date: Fri,  4 Dec 2026 16:32:26 +0100
Message-ID: <20261204153227.7794-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
References: <f32c3bfc-366d-43e2-926d-8bb6366ba929@arm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Robin,

On 2026-12-04 12:00, Robin Murphy wrote:
> If you reach the point of creating private abstractions of entire
> IOMMU API concepts inside a DRM driver, you should probably stop and
> think "Why aren't other drivers doing this?"

Thank you. That was blunt, and it was right. I went and looked: no
driver outside drivers/iommu walks the reserved regions the way my
patch does.

I am withdrawing the series.

The driver already does the standard takeover. I think the real gap
is smaller: the VOP2 is not stopped before it is attached to the
IOMMU domain, while the older VOP driver resets itself first. I will
look at that instead, and only send something if it removes the
faults on my board.

Thanks,
Francesco
