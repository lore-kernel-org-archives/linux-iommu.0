Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214220;
	b=qDPXYhMzfs5As9bHN4DMAAA9WioK9Kd/E5lIK0lvlvIYogOKRe+78oHU2z+I+qwzgLgu
	 rPr29sizyTqDMAP84KkndxDQIhtY+ILcFejgB9Vl6nxyrPvCL8u4TSDHbYa22BH6j4mX3
	 /Nr7ndkIHF0jEr/Ps1f4yS0i7d5cpXNCphOgrzzFSs6DOdnZ06R3Jzh2Q5AsamYtqogSY
	 UzfM1cYhYKL78QD9JT5EW+IXGeYEIxKviSDVFf8jW2RVzIXYCOCGVU5MEBqcscGeC1tcv
	 TzKlD4n0bk+uxZNZDSWSEiq+3jThWL5ICotaHR4JgtbBWXx6gDu+DN6o7Tpz/sAr8yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
	b=BazFKXIBtFKQE6Q9RsoMlkROV5sLd5I7YSrsdNoApXOBX0qP8W4L1D4BH1BKZvO260JA
	 /ewsFiPeD/95wrMlS/Kq730T0Ip+jIg5tuBeT8w4ApHfU5KF25OBeROWhmIC2aLSfAqRj
	 j/n7UhtAUQvIZJ5jAO3KVTRhSko6m3oFPKoWBI6HF12Z59AyFD0pQChFnZx9qeSEwfoAZ
	 BXDR4cB0wmQj7KV6EbdHxeCTBYt8gPf0hseuLos9fjfYY9bUPxIwwvrR5S+O4pStvyis8
	 nKQ2D4rXiNqCCwsnIE/FnUK8LH6Mm1Fjx0oO8bFGPBJWBqKxbJPIM3Z4c69/FZEqJ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suKl9Xpv;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81562606A336
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 02:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81562606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suKl9Xpv
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-499f20c7054so1416719fac.0
        for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 18:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214219; x=1797819019; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=suKl9XpvgYwYI7riKuZavtJnf0nbFi2Itr+LiZj+STS0sbgu8DzM7Q5XAK8XQNCE95
         0R9ZxtLUatGkQ6LKCA/GMxfoXFmovhfYjYx/fcVDzj5uLypmgUxjXrqU+IbDeSc1Zm0X
         0BiJctYif1QkA3LMbRpL2SYpZzN9Z6U5AyvxHd4ZTFZ9aU6Nc2KTpJl7CH5kqCNHyidD
         0nE8HRdtjfXsxNGb0ZML8iTVR2RYlUabu4hLcwOK5Wdp9brFRsPkgKZ9z27krt+YMLJl
         pHfAf2k/kU8w/QgT0RN+dij0qvmleG9U9pdGNZwBU35trGvxjYCkJNn3OVU75EmkCxSA
         5ymQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214219; x=1797819019;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=yfmVDGjqoJ3biEfuX3RM2A23VqHC3WQzKOEwjDm2whO7Q6i+IE4AEnTMp5DzZg+8Ha
         svmyTUCg2CP9i/gnzAUlUmysbREqwa3OavR/sXGFP2rFHYLGUAvCd6SWFPtqr2GnFjZd
         Az5dwonuFs5k81Hzh/lYHT/l2mlHtImKbm2oC/lJVWq8Y4xxfrACXG1R2t/vpe6lkSNB
         3cLEDJPFNYemYRM9xPYTkDaENGim6h2zRw4sP9C/TYuETEWHzMZeZFF6uC0Amx5jZrRD
         QI+ns6MK2sn81wd2YjRhdIgu+Yej0LKbAEnOs89m+FHoT6TEZ/r70D/7xtcpJIdeNq0G
         YDRQ==
X-Forwarded-Encrypted: i=1; AL+hErE2M4opfTgVtFVG3cR/xTuSdBiF89f5C9qrU0sTUnCdJgoC1y2xDNiUQS6zsQqw1mcJSqrsyw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9UL0ddeyHeSNAlUzcvDHPo5ZP+uXjFwsd7vTzDcW2bXTezeYu/
	qQz+XQ2+GP7bzo9J2pHKmSDNFiuS5a342yTf/QK+QXwteCRXSHtfmsXr
X-Gm-Gg: AZFdTZcr2wk8a2N+hXwRpcw1OskJjgxLRBqJ9NSyLfHNsE3AUwvTeBtB++pof58yM32
	/cGn/MV3ybP6HSVPcvj3Cw7dSgVZGj8vM7uDLxnt67TRrn8E4bK6R3wcRInYEDX/H0ec9NUzobz
	g65ojF+PUCFRM5CS9wkFfZedyR/TMacqNysWEJRqZjwJB6vuZLLJVFGahaYeHUNUQQHtprBUB12
	PPfELw2md0sDr5Vog3KDFUWV8YjK4EnbO3cV8nxYUTR156uBLCXSEE5ehh9WdLMch5kLqTnfFIg
	bWKMjj/D9JhHE4ZZXpJ6YdeytrI1bZ+dL6VfFeh9ioa7eA9NJb84zeFNSnKhe/V9A/Pnt7S7+WT
	g5aaRc6RN0UE9yPINW9fwMuKdYeJrdXac/N0qYjwk50612jkWpZFfDaFXlz1upxOJ5R3cYArT0U
	FSYYraCUACQel4yziN+BCzgfccKuwZSUFV0AKUzRQ0x7nwBjkWe3ip3voy6GWx5o7fvh0sDr3u0
	miRlICRyATXar5P7jIIlRU/tu502QaHfBGqeuybPJ8VVBTlZxs6nBMuDwZWPitsaRgy3s7D+aHs
	L7+DEPhAPi8PNF7WpMgca1StJKahe4owJ6hEb1hqQUd6K89pm7I+hxRIoaMlg6pRbuMagP4NaGh
	gRqBUA2XgZJZ21AuWFbiNfe3J4HuEhf3R2aYg8cA/J5PQTAX8xwI=
X-Received: by 2002:a05:6870:2c8f:b0:494:988d:1a50 with SMTP id 586e51a60fabf-4fef42e3e7cmr4594574fac.30.1797214219512;
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5ba8c856sm3928046fac.14.2026.12.13.18.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Krishna Manikandan <quic_mkrishn@quicinc.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	David Heidelberg <david@ixit.cz>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
Date: Sun, 13 Dec 2026 21:10:15 -0500
Message-ID: <20261214021015.2367509-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org> <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
      commit: 7045c2c5d3eb

Best regards,
Jassi
