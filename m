Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394986;
	b=zuy8osYbSG1UG3YM+8Upp2juT4eiSQP/WoH6HJlla9hIcc6mrFxDLT94o1lBrdsTGrQJ
	 Tg3yCIMEDn8rCAtsvIAAIcECadoVRx0q7sp9cNEIbAn/2EmyX66/7kNLCO/Z3sJKLb/wr
	 5hi3FXCf9d3zwLFRAHuOH4yblz0q1CI3xBnv2WNHS+q4JkPSFEXtOhOm3swk4VjXsfdZc
	 h9vLmSNv4ylyg9MoWbZB82clXyJ0kjNdLHJh3LUstGIJEGbzSqsyPM3auRTvTHjxZvPHL
	 oqh34HMnscfXcESUgyEueH0xuy8Sq2AwGJ4XYrW41AYAF5DhWQ0rnsOIi1mdJ0LsTYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
	b=Mio1r4G2v1IzFzTKbcSI71B4m0Gh4LhuQ+dxwmNQ1S8ZxtgzXzI3G3vmvirSTZRz2FdC
	 5/LfT/N0sGZzS/JQ5KQUsPpoMsFt1kzNeyQnzRL1OgVUxBoQYf1iEsosKxBBQhww6Nxu3
	 YtlQYezG1t0Ja0as9bcuIk08XYQDOpZdHQjz3Yc67PG0VtJxnphrgKmLK9dRQdZDUUtwh
	 pCNIS+8B8S3LYaiFuulb0qLEMJ7KU10TvFZxwV06jQdXnpzc41y8UKfzTalWB+43jXzKU
	 QKLkGnk/mVUhQnbtdCRRbZVLg4EkF7lULwooxC7Nczt8b9W7wcv24aEYV3ITClNPTxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=KzjKEgM1;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860C9606A334
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 14:36:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860C9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=KzjKEgM1
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4d3dc583029so670239fac.0
        for <iommu@lists.linux.dev>; Fri, 04 Dec 2026 06:36:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796394985; x=1796999785; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
        b=KzjKEgM1MV2o8QFRJajY45TXL+0dkDQv2Jqem1t3pPdHUtm9oOSxXgyPCza5jIgRAB
         nG4LX7aIvl7lgAk7QpCt4fZJo3ZRdOCbjfXmpmi6uW/ChWuihNjNb+qc3hb6GtlHY3JC
         oj9oWcsBuFSpf4qCD/lRgI14/ipQgOQGXs818=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394985; x=1796999785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
        b=I+7w5QmOpEDrGyvLqC43UQ+CxVPsHfVzUqy04C2B0onmNv9CVwDInk7xCv2jlDnUc9
         spWy71dckiV0Gi4SDBtMtiQdSAZP1iYAGQGMkN7/wzuRqtTQ58HBxzaIBhck80bu/YtO
         oMK704PAZLcZF0RfXc/WIU7/IkuhplwdNsRPCWs6CjMI6sh5jouQ4Yp08UuXSUGM02qj
         DAH+Ax/iDg5TAKqGltvv5I7BbAi3800X8p/kEIko/D7SwmnLiGglEaBdNufHLBmSvbZS
         /P6TBLDzVTwYF3wLEuSg4Qq7qWYxvWCQbvC4Sx5k87ZwT2HDVhs/1f5pAQVlndBMTxfO
         8D1g==
X-Forwarded-Encrypted: i=1; AL+hErH1aMKnc5wK0dELKN26zz9JnYwNuudWoNiAdVE3j/2mcFZGWObwZxFPWBNE1WN+vVEsdsdbtg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/VgCCJUEltJRCg5NOTyTmQs99bGB7XboqGTgMUFkEdoVS3N6rx
	dqDnauU9ifKHm9BBVCqBQqnh0gv04cb3BhTTDO9C5ahcqNRaNOPD4OeqNmKrd+h6Ag0=
X-Gm-Gg: AZFdTZeoF5f0F+i+gHZVjZhMw4Yfmh1Y/hL8K7Zo785BhNuGSrzrcHrVvE5fNvss4yL
	L1LV7TlY03fzvSM3XoZTV/CXcoH7j9Ux6f1ljw6frSEcMfZWb7TES0GyMLalS0LS0K0X5SDG4Pk
	yiTpvu6NHZgEjvXBbBhUqFkuQcJbQr+RqZISr9yS+q0vYAdokw47VC8Cs+VYkj6PoGI4+9sSJAO
	ybrYSmKBBV9647HrQw8w6P2OOC9sqkLJfANnluUz4YQB08kz80LmdEk6cYIuF84QT94SAYY10YP
	jbv2nPJC7LZvg0MA0xTUoZDyOVx+7ZOK3SIjclTMWTc67UWIk65CQznT9LkA5P9305XKGX5SIyz
	LmPpfPAYxtqzLqDHPureyDGsNkywMo57J6LOaglFz/G+VpABTy0pNFZ0ah4iyDcZoz6FsdBcEzd
	Gr2c/dtDje2wGKwvQYdxiDS2h2sGdMzz1QfgRf/QZiW+qtBw/lrkgpUpciR7naaMmjpObmN4Ncv
	TI3lEoBanZwd7yQW671F9HcUnP1S437yGGBsAC2aCZxNPDDKstZrulPvLM/Bl1FayZVTZpJIFgO
	g5gF+GgOPDAYEWjWl+jVoR4gHuZnWDkOVFpJM3nn+sPnppvChdcPGPpNwO7iSeTfNBJRHt9d4QW
	uapMkWgD5TEyz
X-Received: by 2002:a05:6820:5711:10b0:71b:cfa4:c1c0 with SMTP id 006d021491bc7-71bf208a789mr1314021eaf.46.1796394982139;
        Fri, 04 Dec 2026 06:36:22 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef14b2b4sm2708684eaf.13.2026.12.04.06.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:36:21 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com,
	ddrake@baylibre.com,
	royalnet026@gmail.com,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 0/8] accel/rocket: RK3576 NPU (RKNN) enablement
Date: Fri,  4 Dec 2026 23:35:36 +0900
Message-ID: <20261204143550.252679-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795478392.git.gahing@gahingwoo.com>
References: <cover.1795478392.git.gahing@gahingwoo.com>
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

On Tue, Nov 24, 2026 at 01:01:35PM +1300, Jiaxing Hu wrote:
> Sidong, could you test this again on the RK3588? The reset and recovery
> path after a job timeout matters most, since the deassert order has
> changed.

I tested the accel/rocket patches again on a ROCK 5B+ (RK3588). Recovery
from 474 forced job timeouts, 381 of them with 6 concurrent clients,
MobileNet inference, runtime PM cycling, core unbind/rebind and
GET_PARAM (returns 1) all pass, with no warnings.

For patches 4-6:

Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong
