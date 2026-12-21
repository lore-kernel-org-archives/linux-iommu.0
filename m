Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829086;
	b=4cI32B+uB3Pn1pDOODUFJiQqyjppFRjZcmykBJbxWo+Wm3vFGmXehmkNVidC0ORBlVk6
	 j/gFB/ifv+zHeYri8DymJR+xuqqjaDxzaZnzZYTMTUsPWKE+QVo5CRAlNt7w0M713EHOO
	 HAuI0oVru57ZsDBEblDBjW+a6ze+eIWQMz9IY7XBzIqzi5VeCjE8m4imKPawmMrikiJ3J
	 je0OcOKpnwZEGCthboQ47SG97oEZ3w/E4IPWIm7rUazj6RgsJPCK57hz0BZcm1b/CDAUl
	 7Q3sQrxW46zYCCpbgG91k8mHn1i+M1Msqfc9lm6vQcha6zvJl84vFyTgGH08gib1UJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
	b=rvJA/+5e7TpCdXzuXKlrCCjwQCaXgZhWhbmY0kULmxHo0xySkTpc0poj/4lTkQyIx1qP
	 wqvR3384egl6pUydQxhRQthMz/a+yT6Grj+Ufquk3RfWgZinvD/QjH2CItaHTaW0QNqCM
	 bPr17IRMYJKSha+xwvpLUct1Pes7TyeuVxWZvuyITZUCwP/b7e+uu57BAuAlR39gA1H8s
	 M9OupTWIhxLND4Lf2qCpUr/JdhhzDw+1+KrInyFcX8pvqfy06cAx8Q1/ORbCZmWLqRv3q
	 Mq/ksYRPxatqgvTyZZDp+Ef7Bg6KwGqdqUjx7cC70P6pKtTzo/Ow+r5tn+GMwG5D/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YzM8zRho;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E8B606A339
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 04:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E8B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YzM8zRho
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso2286194eec.0
        for <iommu@lists.linux.dev>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=YzM8zRhoQpn2Cz8+gXqmi/agXwzYawf6hMu+IY3TcFoLKoHO1UmJGj8W8PAhcQoptx
         i7GYplGZwqlWLyEenpSSBPTOadBosIA/Wn+M1BNqJVaGu+tKqQTQ+dbcCEpuM4YAAUw6
         fokqPyu+CpJAFdPlWNoO8bWyLofCgbSWZoF6vlPFqdk19h2wZsAvDHhrq2OcKg1mhn4U
         Z90MrCV6zKCyLwSPOW83Tc9Y9Mp+DH68qZ6h1Tuwup+7TXAFEVc5/+rG52u//k5HWxyf
         TR6JK6rfkqqTtTnXIGLkAU2tr5wh1hPOYiSrUTEspIykkFunMUzRE1nSucR/lMLpEVN0
         4iLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=Zhr6OlmbJpV4g8h8v2xs5rI5CytFf1yxFHT+2ZpdArUm8A7FZ+DIV8hXtp6MlxCsVR
         bk//MnnAW/GqiksjIUFeWfykuD6npjGMcOAuppWIhTBpHGExAhgZv87trPXFWghilvTc
         fswnmQ3QH4IuVacFQNGXBnGn78nwQNBKq22xz7wUX81a6mHCCXCmktklZ5xKRH3+IG9g
         bSaoEqpSCNQ40wl3ltQelQ/YhZojCeQdn1CZuqDJZJWMXxmOPXiwbJqB2W46HgFH5oAN
         liuPaR45LqS1KahS+XtXyf95NCPOhngYz6Vh5VWIdaeBjj7Huv9fYB/HzLL64RqD4A8U
         ZwVw==
X-Forwarded-Encrypted: i=1; AL+hErHu09MECeIYa3N5XJpUrKSHxhXsptx26qC8sonoQomZwVpZMoQQtmDEX6GHM11WC36X8kxyYQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGX68/DPwvPmIx2xKKEXznOLgp5ZhvEkmHG+n3YZD3lpJa3jQyD
	7cYYq5Ccwx0qiunoS/qHRTGWQRdS/A4bAuOkTFkn0ObKCJ2jT0xZDVknIy62ZJPzr9Q=
X-Gm-Gg: AZFdTZetT4jjIb7msV8j+Ph44HmzB9dWluDxgcQIxF45GMNeBOsaT65H8rqRYFnGycV
	XvKvMERu7O6/ns/yCSPd47AWHYqsR6AG9GxYOw4O2whCkbm5/fbV2DXvJfnP3Cv50YJjir3Uoz1
	+Lc4ZsOvF3fvsW8TOg8PLFYzqFefbI/0vJK/wbtsuO+UFbYRnz4XlWI1qxQI3CmG6UJD9BL7NsU
	QS7q54tCrfOqDyWI34koG3CaCEjcqjinNDDQ5dxBCfxkktr2rhQLAwGe5kG996QvgH7O758XQae
	IW3mHXwZSDRb+uFZORd0GS+Cin3G4ligKHky5xigjzbvjEmQzWgPxTt+XgWfsSA6nIxftQ31if9
	NdMzDHNrxeyZcdUOUU7vHP3+7cDi82SMfkBynUcHwh9biX0pkM2xDrqx8TFJen5EU3zMkS743bY
	fRh8IUdDcZqFY1W0kINyDiY/odCOub1F8T3uF+xqk0t6TErWTPZKo2LtnbXl57xilZFuyqT95Fu
	kV2Yzk6m10Bjeiig7kr8spO9J9VfaU0///dKaB0j/VcJ2yfByjj7b7ZI09fVFxsGkZ7dozFK17e
	b3t8dIKjOVvC91njP9kbqSwcB6r2qgNAK02jNRt/S+hSeK0FroOB
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh
