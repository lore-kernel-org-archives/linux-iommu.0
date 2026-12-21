Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826990;
	b=lFdt10am2TE0cnb7PMqPrnj19GLRB9uIKo7FgRLW+gcWDPYoJFk95eNeR+OUfC5CcMOL
	 Hi//sai4e2QdXSDnHiaBDYaQbrtKMEOLHbAQPMmqnyWApEGBsPD60IaGRXtoAwUKRxClS
	 NlIaWItnWL5f7xpnaw9/8k/VM9iOU96LiuKfjoNuTdjsosAkCJdomtxzvejzTjUGGISeJ
	 +gODwRSDvlcZhXKO1Gy5jgKy8fnAM2oODQO6wxXIKHv9MdVteOrdfup2Ups5x/1DIaYnq
	 N6uYorCI3DHNFP+StAll5XbYTN1+TFtRWH0BlrrMcRPE92kNzVXzuB6/852Ibf8DMpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
	b=DYEOpw1oeuYknGWtglZB/e/dqyhbp/wneMFDY/5Hdj15itkJWWglNa/svfpcZhIn3l2g
	 gBdyU23WHS7/Km3jVDE+JFgH4HOhjoVG1rFZRK2VppuKJThr0BpHdjmzSFWpVsbmiF8wL
	 iWNLC458o/BmBq0R+pSfJh9QsrjH32EjxTnHJ1cbIf3QL0kl2+WppqUbgcg+u9k040Ne5
	 l4C+9b733oiGlQyTwHj4jNr8vVuzrWxyL9PXw5d4L3QUtn8sLfag9I6xnjYg3zpbW88qw
	 PP1YpFf+hZKonWoaQjCcrmoin/9n3/q4lV9hH1EY1GPP029le1/pOia3wY8xJvPdVdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="vz/Q35+Z";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF4A606A337
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 04:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAF4A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vz/Q35+Z
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so8074455eec.1
        for <iommu@lists.linux.dev>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=vz/Q35+ZMsRUQWkFta+sDDdn9zzBYBKTTx26N6MP26stx2mjiX+YFAig5MOqBxHqB2
         dJJiJe2yW7IKch/JVYwqg/GvSrmzf+N0dnayQN/x5xNEa1YABFCP6WalCOaSCVjnEsVl
         IT0urr8OlJLHmmBvNAtKPEDGsfL7sI2a8+tuHazX+FJBMQ8oQGCIkIA8Ekr81tAj+fg4
         bXb5gEyD8SrqNjnfEdrx6DnWcV/AiBPD5q2hbRTxksQfbflEHlArhvyWX9fWgUCIS3Rq
         8EyuB/2boYXA/vEd0bmq1Js66y6ixtgyslPfQqTFJY5+N3XMbl8lubUNHHPC8dluPhri
         zSAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=b6cLg/rTKBEb5ak77TtzZ0jJ1m3giCjO+3Gq6oH75PDWHPkqYvF0NlRdh1YW2krq5E
         6as61jb04L0e4MSW4KuDoGFUH6LWDixG2OEVerzgwvpUDTWIcK+wVFKzjobRhktU+Suq
         BsOtIyj7nkoT5I2fINNURYdlHl8M5D8xJlSfrmthQCccsrVq5vYQDSXw3wVpbuR0hfHI
         3rjlns1frQyWQhXf0ejlYzjiqLhDIRq6D3qoF8nroZxi2WVbKAeLcUck0mpAm75bOvGa
         eQc21//KmRlNl4eOKCIMiIswIFMcXl5K3Z4mzyw3SyzavlrqNUX8nVW2KIcutfyk2lxy
         ELwA==
X-Forwarded-Encrypted: i=1; AL+hErHXQn76BpL12gQUS7yA0smIRe05Qubmd1A6zRfhMfcicl1LZnuwf96qiIQGbNixChrCZu0pmg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFXnDvWHSCh4U2c1xbhekO+q2vcsrR0xYUywFtmo5VFMDGC8NWd
	xern4Qf/K7qsVyQpiaCwC5tjy+P/thEP53KT5hSLn14ZT2DaNwy2moQJTKGKnyHco+Q=
X-Gm-Gg: AZFdTZeLvWwk8w6XHYa5ofSuTyUxdZR56GVn6ZNZPBdr9nTFW7+xoKobmTq7ZQ3DDfF
	nl48N89Z6K6DGjMuPQ2EfvjxLw+u+FEXAnUlbO+NxtLR4O8P+oRnvKxzRk7bXp3eVFaxdP83YpR
	sY93EEcl4lnsGryeunwLwHxxdN98duP+2IYiTRKSOQ8QTwh1YNUhMTLf5WW3DRfWuUCYl9FG1rN
	3TwmYbn/O52nc67hZz3WzHLDwQ3Dpc5UCswlpqLW644Df0FsIB87E135mVlbfcH1XV5TtPtHXyG
	VyUtmcPyUv+FyNbEgZL3j1A+t7wmdYv8FFZKQ7JRqqgPWpKTa+jKOLu0Mc2bPvQPyUKCNNAR1cy
	tQuKcsLRuZgPcIyZsqYfGZonxGKKkztr+eUQigfh0/jOK5v5ob3xdVBZJbQ4qXoMETnGmxnzyYs
	qA9fLzZGjD7HEyqdSIHyVmbTFREl7cdPscYoLsXk0Z1HrZfn8d22S37EzWWmLCHiSXHSdOvAyir
	jYzFw7eyckWbDKiSd4chZ0qkH+E+oG1StZr09vYrGIITM8jOkf8ZOT+lzXjyYLp4+DxkK/hv+/J
	45PFjWBdXiosOwQI+x28fN3KyVa9OlBKkpzhUaq26EqFwiqVp1s=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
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
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
