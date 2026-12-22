Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983251;
	b=SXlVQPiiduZtTK1/zNeFjqiRucMTQJiwsnAjIxb9O5drSN+H2MeuXOfaFokOjHcvzYCI
	 j/E8DTuBr9N4ZPFrj+vmmV4i3PYZphoULAXGWwz2M/TybF/YrpzNMkdxm+huJ6haV9CtN
	 n95eHcP2w4SkcQsSBV3ogLiR0LF+Ko+rABT+qfSkxxeNMqr6zJuqk1yKZDSRpIDaPx46N
	 5dp9ZB8WkN9Ph5VWrM0MeL0o8Bq3nMR4/d9v5R6YwPmuGRFvEOv52xSsC+DYiRwqLmSFI
	 WOcOHVFyCfs8TZei5rdtUetLE1fCDYA9a7WY9P/WJnTXvvcQGuRg09u1OZW7AAYv5eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
	b=SvHPz3OlTBZp/woVYpmmAywpQw/NNCQrI/8iIlKsKO1hqP8UyQ36A5CIDKTd9nxRkagS
	 6rUvF6yhKAm5WMwjV4LxP45+GC08cfxjHEFfDrf1lA/8xvX3bDmBpSZeDUwyRtjC9utSK
	 Zw8P/K+AnhgqK+gi0Wuv2tgBMDtTJ7y5g5B5bG+tYWVOve97xGnm6VqrIZ37Z4LTv+Ghf
	 5VxmgUHJV8hX0Qa/D2957DuDuUJhltmCTSTAI1DK3VAeFHN4xyl+BKHRPwIlPtynbP3za
	 7OmFTSCxdaRGoF8xwsM5v42QKIK7EUZygGtNqO8Q2DQnIg/NDhYNTbZILRUM+6zfx7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rdtS/BNz";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238B8606A337
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 23:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 238B8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdtS/BNz
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8a4f9e8dso851755e9.1
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=rdtS/BNzkssBhE90l5nXIdoA9FAUR+MCwWOd6ExSRxgF+9ptYrPkOfj4rNGN3k47/j
         Rd8riUI9+/zQZo87PcvcUvgb+4dNCMu8f6AQe+2hSQLDsRnFog4kPpJzUd+GDx2Tx5tQ
         JrUFCsiTPs+DTBWqN9X/GRaFZIw8yqC8Buwd9UwAPxHCCda16tYN4z6VpLln921osFQZ
         Ng/ziaEOErnJPDzk/IwJ+ss+u0ZoyYbLOdC6E/O5Yq7CtK2Cy7lyY62QKJfzWXITQLsb
         S5cSXfNSpUhe9sgcXtKUNxZWyWhgZI0VHnVB015NIvhoPpGxHuW1sH1Ffv6QTYxetHHB
         TUnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=BKh1ZmvqeYLlvu3rHlcsl6ZLKo4/CG5YLCAGN+zb0Hz6FfR8SooISGiJQEhAJlHQLN
         Caec+9nbPa6LG4nCoahn7kW98Jot1cFmOpEo6Hh4DdKw718E5UMW3jEDvWfxTgxpVYyk
         FVV1IXp8H+ldMDaBXSZOItVPoDFpY7DFkOGOPcYRCF44Vq5aKmlce4dsFzjXPzDmlPYB
         t8HJUsamJ4wqlnSyDC2d8Wqur8bMG+25tdf91k3d+Gp9xKv2PETgtozog52jfNkhBfxB
         yAbe3n5TmMkPKO2NBud5ErfJoh5f69ZFkIBYzTNc2YzRqk0nIkJXiCyLJ0rNOIPqQqNt
         XTEQ==
X-Forwarded-Encrypted: i=1; AL+hErFJo7eZOLXa1lwnBzBqhCNhxqTK3xIuisiOfbmt12cRa3cwKDJwzSws3LizRscX4p6Mvb/Gmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGbc2yZoLlWf5im/3ulP2eKQWoQH1COD6s1dnSGh0VT+UJX+yv6
	cX1NwKYxx4dXf2DsqUfOaEuzeG0lpO+x4Eb9fI452u+92w7zi8oA+Cep
X-Gm-Gg: AZFdTZdQAub1vUToyu+JCc8iXH3jbciak7+/nt9LJNGVKgxSgq+ITFKssLNevSiLUuc
	ZRMTJ6L81R6UIDVMhFpU4+VtWxhUW6qE9h8sgdDBMY3jCDdAGJ47KuEd6PNv3XiIlEcXSpdvfaO
	MG3CUNtPMRtpnuXXN2GinR609fIJ+QLo5xquLeNHp7zotxazEynXvQ90Qx+s2Bvof1hSzKgFPHx
	sgSrscatt1CgZnzaIHtk0vn3ZMq5iUHWgYKtiB1BPvO5iGB2Nobj0eggSRSwbIPGD3NAcfXNsIk
	6DCUAvjonJgii2oP5Dfx/+5EFVPwwvJ0rfrI88IWKcpVnNx7qQB8PxyI+SMbD/up0GTOWEdzBEK
	I42LQiNAeT112y8iYjtPMhdZ2b2wxO5ElVbpsitPxHtMmugDKsLelDHYK1QZgjSxo0reRXnLiZS
	ONEQD/fDkktcOGAcvj5Sp4ajhL8pA+CeMzCVVVnh3dm3xubZPuX9I2HZQP5kw2PhqxxM0mfFzpP
	nVWjGcrfSwuuoOhMj9KeI+SptRfsM5/YT/lEmL6BAos8mfa6Vm7KxTloAegSsR58tgfXWT2Jipq
	Vy+iJr8M181CHyf5cbaul1mZ628eRoSwgqVudxoWSOVWSigi+3MAiCP/kAjyG9QoDOMrIATGQud
	aZ5sWdUyVW3b+pVpy3QVHGH8TkdwATDluZiE=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retested on a Motorola Edge 50 Pro (SM7550) with this series and the
clk v3 series on next-20261221, using a board file for this phone that
is not posted yet.

Boots to the root filesystem on UFS (HS gear 3, 2 lanes), USB2 gadget
at high speed, cpufreq, 28 thermal zones, ADSP and CDSP start at boot,
modem and WPSS start and stop, suspend to RAM with RTC wake. No
deferred probes. Not tested: display, GPU, audio, camera, Wi-Fi, modem
data, UFS inline crypto.

Tested-by: Andrei-Lucian Bogza <«redacted:secret-source»lucianbogza@gmail.com> # Motorola Edge 50 Pro

My earlier tag was meant for the dtsi and the driver patches. I did not
test the OnePlus Nord CE 4 board file (21/21)
