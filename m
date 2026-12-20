Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782763;
	b=ZT2OGczWFLyP8I/YYR2SgETtQsJG1XBTGAlx+8Pk6Id6MYACcpf+cWAJ2VG7uwvJBCUb
	 /P0swP1hNPu0+u3wUvvdjB7l4HF9V0ny504JEFpADF78DuorGx4hqiWS0PxP6FIPcfBdY
	 SbjhnmbV+G5nWDvuc3SEHDYgvXHHcw/kIh9L6TH6uywvJuRo6GAMrtDUIrYRiID9jyTyu
	 n2JjxkRS3oAsWOchRISAKUZFZ9WbGRMpZH+km1J1A7Z3QuQKzfq38zWaybCypuwt+ufhI
	 l5tANiiqsNrVtIeMp+scvUW2mSU6wJXIfaAV27QckcL+IbXDdM+YOWyx6+xR9V9EVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
	b=IIPHFzg4HZ5lFtpZ2RfjGHHHL+oZISUDoNHg/7Zin9zbwBigTEaoUghfp44dfVkXV02s
	 mn/EuVL3dxxctuzj+BSSxUeTlvLG0AaYYUxDwokskS7iumDYGSgmRhLggRazDQZP1QaIG
	 8W1Co72zCW8v+9c72aMKqkx1vniPzc4rVsOorCO4zznFIXiC5vMyFds/YKr9oxf+rmkC0
	 XMM6dopg/Eyha7Cou9MztuxO6kanu0sUb+lWNvsagdyeV1fsezhT2lHyOOLlXKj6/Ue9W
	 dFHL3QcVXvdV1sfu+eStYrXAOW/d2O1DpeL9FXaM8F688EnWqPCl/ZTQmDH1nDQNY4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZVzr4EC;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3DF606A336
	for <iommu@lists.linux.dev>; Sun, 20 Dec 2026 16:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3DF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZVzr4EC
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso3311475e9.2
        for <iommu@lists.linux.dev>; Sun, 20 Dec 2026 08:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782761; x=1798387561; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
        b=jZVzr4EC8ScDO0t1NjKHNRlNskRXoQDlXmCs3tnCH1EIso077L5Aje9U2UekZ2EZ3q
         dNPqZwKUT3djYccSsps5bsUseSrIS7So0nVcp8MD/0fBYhR26CUakiWFgBrCUEWwUuQe
         jox0zd4RfuEAlx3xKVG5q3maHzjbYxBvKnTnZI0kOqj8oo6o7aS8xfZumR17jZXxOGt8
         +NwFqkpPdubzOrq8O++FtT/R41aAgfMxCoRPJvIp5ejdIR59orPuEyhtqj9y/6qzn8Xc
         15Q+OCITq33J9SZy9KmAV7o3cUXGUneaW7KF2onCWWSaW4+SPRUIb9R/+3YRI9zJJZ9D
         lsQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782761; x=1798387561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
        b=2w4jK6AWjiNidFIX7erMGl67rlL8wnBDhDuIlm3qCaMGijlJijTdlj6cJgansALHzg
         CoJpuYw87XdzlLHFh5JDGO7+chePR7NkDH8pH90DkybfgF6NV7nmkx23eQfi4hDC4bpY
         FFjWlMvtgszei3zlSNE1WPXwtbX7w0Yf1bfHqKimxcYtBWUjcEEE8jZM5eOiFS8M+qtF
         whyDbrITkTsePds1875ZUzhXtuo1ytRDYdiUJ0/K6gCQZ7txwSQ29NiaJ4WdRHqO1olV
         yO5LCyc22aMR9a6YM3lfqND7RWcJ2nO7VpPGMWPZNZTTDraKQVo36Ts9oeDPl5EVpKZ6
         Xhtw==
X-Forwarded-Encrypted: i=1; AL+hErGwyJ592YJvX/oRLCNh9OwpAAieSRzizH+rYmlGEaOOTZbfmabeuas+fnlqe+mmmsCORHykXQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEKq547Z0TjoBR7AA4HyVIyQ7+7Yi7DQ4dX+Flid4rTW4uX9s3i
	gnG7BzVq2TBj0An1QQtwjF5Arhrkf9uhs8wDBXJoXXGkVeaJ96/UEvUL
X-Gm-Gg: AZFdTZee/zXlGjavAhmNEZQqwvm4rZxyrgcFRRWuMVy4YQmHItMcQ2T0nyfbwA0KmbP
	WXoOnIfGvBKI8ViGhO8djj40U2mkuOmk6n/efrgMDMpUzKDxLCCGXf38xhUp07jDgv5DxjGhqfG
	8kBFoIeFBuNachxKlF/O2yU2Go0RAxdxwUxEOA3yA4RsWa0ZkeFsmMgcnyR/vRREO1cz8A21ovc
	ajFWGF18/oNvXw72WdLPBfwnSJ+y4C6YIOk3HPkIAKr/macrwoJmk1Y56m17n3x4/KiNRfgd7j0
	zfSn0fSszagKsDSV3sKOdkUgb+/adzItzkUBDFpaz0EjLEf2pIIGd0mFB3hdOgQ9kN1xUQGEWDd
	+yTJ0/Mb1MqTPjfYc4jLr5YmukxWLuB0KP1E106DE6KWYQp7BU2C9gjPKdI2H5ruch/Hh8K9cOk
	lxyRiOtk+V5lpTv3/5hFeGLq3ZCpITcw+bjyMJHqSwprfgJpcFrHCj89dlsCdB1bZkI6UnJnHBT
	HeMpRwmnb6cBvn1r86LIAgGS8igKOcLzl41qJS+a37abA6sMuNPGMZZ+5ZyEs8D69vlUsiYwCyc
	SThPAmi4mjuFcZCHp5HmR2MlJgHtDJt33bujX1b/pojrYBsENimT+JxFKCiiEsufQjlKR1lDd+Z
	0bJdF9RxU1Nq5cAJI1EghFksEE8PxdeUxMFE=
X-Received: by 2002:adf:e007:0:20b0:4ef:88e1:cea2 with SMTP id ffacd0b85a97d-4ef88e1cf96mr3491307f8f.2.1797782760441;
        Sun, 20 Dec 2026 08:06:00 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd03dasm10251208f8f.55.2026.12.20.08.05.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:05:59 -0800 (PST)
Message-ID: <82057631-d47a-4d65-bcc3-08049c8b1d3a@gmail.com>
Date: Sun, 20 Dec 2026 18:05:56 +0200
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
Subject: Re: [PATCH v3 00/23] arm64: dts: qcom: Add initial support for Camano
 and the OnePlus Nord CE 4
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
 linux-mmc@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Aditya,

I tested v3 on a second SM7550 phone, the Motorola Edge 50 Pro, with a
board file on top of camano.dtsi (not posted yet) and your clk v2,
pinctrl v4, rpmhpd, interconnect v2, remoteproc v2 and UFS binding v3
series, on next-20261210.

It boots to a full userspace from UFS. GCC, RPMh clocks, TCSR, TLMM, PDC,
SMMU, IPCC, AOSS, SPMI, SCM, GPI DMA, both BWMONs, cpufreq-hw and both
TSENS blocks probe, all eight CPUs come up, USB 2.0 works in peripheral
mode, the four remoteprocs boot, and suspend to RAM with an RTC wake-up
after 30 s resumes cleanly. I did not test perf, QCE or ICE.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro

Two things I ran into on this phone. Neither is a bug on the OnePlus:

1. Node labels. The Motorola bootloader applies a Gunyah device tree
   overlay at boot that targets the labels "firmware" and "arch_timer",
   and it refuses to start the kernel if they are missing. camano.dtsi
   has both nodes without a label. Could you add them?

	firmware: firmware {
	arch_timer: timer {

   The overlay also expects the SCM node to be named "qcom_scm"; I keep
   that part in my board file.

2. Reserved memory. The stock Motorola memory map differs from
   camano.dtsi in three places:
     - ADSP: 0x2400000 in size on Motorola, 0x2900000 in camano.dtsi
     - camera: at 0x9e600000 on Motorola, 0xa1b00000 in camano.dtsi
     - rmtfs: allocated dynamically on Motorola, fixed at 0xd4a80000 in
       camano.dtsi
   I override adsp_mem from the board file and that works, so nothing
   needs to change for me. I mention it because these three look like
   vendor choices rather than SoC properties.

The test setup and this report were prepared with the help of an AI
coding assistant (Claude); the results are from the device.
