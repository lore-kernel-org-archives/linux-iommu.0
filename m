Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261499;
	b=NMF99UCF1nNz5CivMi+3UXsX2DOLcBBaJevI1bHXsWe0vJ79IqL4VmuozcGq+4zd9FAC
	 KLngpYXVAPE5/+g07I2qY/jl4EPXjhkanDsQ66erFTcngjYkj+oQ+UptsaaMu8+ORLOBt
	 37vnx45GTr5jXnbn6J9dwSsYGZ9xtMxnBUU1G+neiRRvaJSqz1s/kEh8vNaASCOlynbeY
	 kruxmM1VRlzKXN57DHtr/kh80prXw/Sl6j5DlApjsUhXeEEhwEOfz13XbXb6CSvpi95iA
	 BjpCR7PW/zT4Gkxk3TIPui7famxhAZXCzzBhGktmS7jKXdCLKfx2rNjZchu5Suv3Uqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261499;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OjbrA4pPW0HuC3lVKEH9nWre+ULdu7fy2w8zwvwuJfU=;
	b=MLcuzT9ivv8OrkoiJsNOG6fwcgekpHSSAzRLnsf0KizaJdS+iYiMs0zJelf5HBiE9OGx
	 QeWDKkb6RnEWrqHOdbeCpCVf8/ZSZd3F4HbCfwRIpUsBqa2Cv51MWaskucC5vIJlOafJ0
	 705LOuxpfmHAdDWWGWDN0J1QKhwCXWP/sToRcaG1OTms6EH75wyQhOcff7nCno8C4agzl
	 S3StOKGNTTTUM25wuP7k7cgbetrNGnYECrybVY7x6E4O9F+RSVgmfJyYvL4DwMLKzL8x3
	 xYKghjAkKYo9L5naWxr9ZAeCEloRG9mnPX+HCouh7i2Y5NLJDXlJmeWsZcqZexymb2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h92FrpHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76098606A329;
	Mon, 14 Dec 2026 15:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h92FrpHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3D981F01568;
	Mon, 14 Dec 2026 15:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261499;
	bh=OjbrA4pPW0HuC3lVKEH9nWre+ULdu7fy2w8zwvwuJfU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h92FrpHYb5wozgenWyAau7oSqxa4nbXJbgD89bCaFRJek+53aoaCGMiZXX6Yaw7Hh
	 03e/3MNeL2yYKBKUc+F54d9lIHwfF5t4BRNDnRU4vvbILSeIPDcW5l28xRIY7kT0Wx
	 /2WxduulXlraKakI6dv9oIuaW/FtkQYySH1bkplsRR3985z3yjvE/kVxqmkLNnk1fd
	 g8OuCJNWj1U7wrgbCIb5RbfiLZGLrKbfbLzT7JSXP3Qb40qzy8Sz3H5pdFVqwEdBAd
	 1Bu6of58Y9mWYydLHbsTvalM86z1dhnxEdZnV4Q9mtu49bf6eTdh+EuWZkSAfy62PT
	 OWNpGZg6v6cug==
From: Will Deacon <will@kernel.org>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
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
	Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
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
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/8] Add Initial Support For MSM8952, Add General Mobile Shamrock
Date: Mon, 14 Dec 2026 15:17:01 +0000
Message-ID: <179725631004.450057.15251488135242131470.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Tue, 01 Dec 2026 22:43:42 +0300, Muzaffer Kadir wrote:
> MSM8952 is a SoC with 8 core cpu and Adreno 405 gpu.
> 
> Ported without uart connection. ramoops and usb
> mainly used to debug.
> USB is not enabled in this series because it
> depends on the not yet upstreamed (and not developed by me)
> pmi8950_smbcharger.
> 
> [...]

Applied SMMU bindings change to iommu (arm/smmu/bindings), thanks!

[1/8] dt-bindings: iommu: qcom,iommu: Add MSM8952 IOMMU to SMMUv2 compatibles
      https://git.kernel.org/iommu/c/d543f9a0e17d

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
