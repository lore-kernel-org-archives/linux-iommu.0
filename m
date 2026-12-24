Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103233;
	b=uhNMzLwVApRs1JVT5rXl9xjtYFlWkfPObzh1mU2aixCCM/b6VH7B7mp7ADvYPpuJ5eH/
	 Yi90zHdyojZfnK7RAm7iWOVCOxz5PnI65wPlRZ8YHsoseWDW8uvV/LsiaPc+8KAo7i09+
	 zqS73U+CykNxE9eHxXX/gY/4VHd11eutv5jaT+W3ZF27FW+sOGhBEOFqGQUJq0h0e5sJA
	 /VNiK1RipRd/Zhsqb8QYWf5NQxfvlz+TA6Zl0TRNC6n79VKWV0NRiOWE0jAN6hEZYFddE
	 Ggz72+KGvND5fc7KjAfgJ8ZWJfJJGYTtNx8Ui3n99KUZp6EGcyy30TNm3LqyX3AD3Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103233;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ozriVbTGpHF0LgAe/b2vXJPUT0RfgdRu/FtAnag+qaI=;
	b=rIyyisGSQrkB4aupLut1IVXdhT4S1JjtOra8ryXimU/j/Ui3zPziaaCQ3DTr1CqO6WIS
	 zR5GFZy+NqzkYJV45uwZCh7CtL1pFSILmdn/zxb3Lf0JUg307lIK69f7Yd4njdvsQIzBF
	 CUchb1oVJGR5djVvQX6DbBkOQFfmuM+7x7UxwBP96Ipcoruo2SAGiBOGU3I4KbndxG0Ys
	 4NBJxkRcb7OskOaLIVPxxWN8Pag982ZHYNYQ0Kp9X8PWrmcIxyLJUTfd7J46P1KXvcp1q
	 5Z9cIBaYF8NndBWrNHuokIWNmOTRWKx0JMs7S5Rk8msF3VVUS5Whg6U0y8n9zwveBtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6c2y0DF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77229606A31A;
	Thu, 24 Dec 2026 09:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6c2y0DF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30751F000DA;
	Thu, 24 Dec 2026 09:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798103233;
	bh=ozriVbTGpHF0LgAe/b2vXJPUT0RfgdRu/FtAnag+qaI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c6c2y0DFz9CelnJCvVbLY26ZyjsMX2ZMaG8djVlrRUs7wEgIUdSR22DV1G7lPY7sh
	 +1pAaidYO/kdr1ipHCsM7y0O5mUovLcrQNjzUOxd9UJIJTME2e5VSm22FhOqFlhkVa
	 OF1fyuwjOHkDrK4lkyZcfoqcKM3JekQUQAxkAaNnk2CCILwHbioV99PxBZ95JwBL32
	 BF9AGNPRvBjXvLuDQQ53nGVRax5WMhrrg7LmTDMqPn0YOORXDE5C2zFHGQ43m2btqI
	 9OZ7qk3LVIfeuKgK3Bdk4yZDHrfRliHF8bh1ck0Cj0jnDsYCHtVS93d/fptJoxAd0u
	 COJ49izBzcJtg==
Date: Thu, 24 Dec 2026 10:07:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
	Marijn Suijten <marijn.suijten@somainline.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jean-Philippe Brucker <jpb@kernel.org>, Sumit Semwal <sumits@kernel.org>, 
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, iommu@lists.linux.dev
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
Message-ID: <20261224-thundering-neon-pug-f9a52c@quoll>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>

On Thu, Dec 24, 2026 at 11:27:03AM +0530, Jayant Shekhar wrote:
> Add a binding for the Qualcomm DCP VirtIO display function.
> Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
> indices, and connections to the external display chain. Firmware-owned
> display resources and internal paths are discovered at runtime.
> 
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> ---
>  .../bindings/display/msm/qcom,dcp-power.yaml       | 115 +++++++++++++
>  .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 177 +++++++++++++++++++++
>  2 files changed, 292 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
> new file mode 100644
> index 000000000000..7ece3c5b92b4
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
> @@ -0,0 +1,115 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-power.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm Display Co-Processor power and VirtIO-MMIO host
> +
> +maintainers:
> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> +
> +description: |
> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
> +  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
> +  channel used for power notifications. The VirtIO-MMIO device is described
> +  as a child in the DCP address space and references the DCP power domain.
> +
> +properties:
> +  compatible:
> +    const: qcom,dcp-power

No, I will not be repeating the same feedback again.

Best regards,
Krzysztof

