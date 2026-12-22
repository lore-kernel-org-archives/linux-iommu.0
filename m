Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954218;
	b=VRynsaDbDS05WT13PF+lnHDtSHCjFrMv1RE/9eOlRV3ltrLCa5YyB/bUKyvdQxomw8B6
	 LQ0FPYnr1sBIMSoV9jWHnZ7FkNoCbW7xM0Okt0Hcujtg4u4PYoDE/TmYi9XtOTcWbox1y
	 MKgMnCz1UQSrDydWOnavQ4il3QBYxI0ZIb7j9dC7Yq3hocEAP3gUl1VSyuhnXgq1JfuR+
	 RsAjt2IyXROJVc1JjT61DTGfSzwPIcEOaQD6XL5pUH3sNs41evAbrCAq2WA40c3Dbu9A/
	 CjoShjbhdoz2VOUO8YGTKSg/NuF4fVImTPDQDSO0Z2fqYVpY5gaTnRoat+M3olkWmSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954218;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=/boLZ0K5rb4qW/Qh42xPwbNigNXwtDGfAiAw91kp5PY=;
	b=Izt+rSG1i/WwtTJMJknE0Q0UybiB2PCWYkvkz+ikpr1UlFB5wkLBg6mf+HLEOkc8S412
	 ylP6ORSHcmPZXZGae2nUvndDwh9VHxe4/D/ra+GSwp4bJmOjG/OMYmyfahZFHoAmWju2K
	 o6mAsUlLWs4UVTsqCv4MUvXazycwRrBBKP1E0QuN1ZkPgdgbtIETdLeejXDGg1b240XrV
	 7YEopo3ofxVen9NOdQKl2VWZ2YCDNIziDBfLMlOMROobPf3vm0/xzVe9WbTbVo90R46EJ
	 JoR8Th9NfKWtZBC57VCcG+X/7Te/HH+b3fmFBf7EUSIERVZo42Q+oVoAqXWL11+QeVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2KZJ9uw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D66D606A333;
	Tue, 22 Dec 2026 15:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h2KZJ9uw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4311F000D9;
	Tue, 22 Dec 2026 15:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797954217;
	bh=/boLZ0K5rb4qW/Qh42xPwbNigNXwtDGfAiAw91kp5PY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=h2KZJ9uwU8yNdFSaV9H/Iz2KY11v+Bsguy6DdJjkO8tMk6DmFF0wCpy5PxMYHDLWc
	 cuI9mWjIuSGIv3Hvn7zBMRE4mVfr4BhP9dX3YdnxAkMdYD64P+2+PUcHCzLN1VGkSt
	 RElNH9mKC2Lca/cfDd9QtO7HAloPovjXsf8Y4AG8FnIjRVKyoL4IQDZ4CqKV9kwWSl
	 uoxIUlopGVCOaVmIlYIRn6F5qP5rBrBPB/m1hlxJUKEG6e6J/UxIaROW+761jozZK9
	 LzLZk4GpbhZkcjtj9Vobnrh7GUFqj37uLuGkE7KKC1QU0D47zgrDmlhZwOnhQS3Hbf
	 fbdGvPvq3AsjQ==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v19 2/7] dt-bindings: npu: rockchip: add
 rockchip,rk3576-rknn-core
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
 zhangqing@rock-chips.com, ddrake@baylibre.com, royalnet026@gmail.com, 
 sidong.yang@furiosa.ai, ulf.hansson@oss.qualcomm.com, 
 abel.vesa@oss.qualcomm.com, sebastian.reichel@collabora.com, 
 chaoyi.chen@rock-chips.com, shawn.lin@rock-chips.com, 
 finley.xiao@rock-chips.com, diederik@cknow-tech.com, alchark@flipper.net, 
 leonard@lausen.nl, vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 iommu@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <7031c1b5dc20ae3b41cd1278887d6435950b42e7.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
 <7031c1b5dc20ae3b41cd1278887d6435950b42e7.1797916149.git.gahing@gahingwoo.com>
Date: Tue, 22 Dec 2026 16:43:34 +0100
Message-Id: <179795421476.221401.13470484182166941515.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-22 18:29 +1300, Jiaxing Hu wrote:
>    - npu-supply
> -  - sram-supply
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: rockchip,rk3588-rknn-core
> +    then:
> +      properties:
> +        clocks:
> +          maxItems: 4
> +        clock-names:
> +          maxItems: 4
> +        resets:
> +          minItems: 2
> +        reset-names:
> +          minItems: 2
> +      required:
> +        - sram-supply

All this will conflict with other patches in-flight, so be sure one of
you rebase that part correctly.

> +    else:
> +      properties:

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
