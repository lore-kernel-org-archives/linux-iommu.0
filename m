Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103194;
	b=zMymzClJPa0bs2t8Z6ARbn11hkRG9WMzC9qb7x3Vjzdd/EZc/ZRfJPthuHRNZyy7jvqc
	 d85s908VytbhKaMzNPYKXQDln49IXeGNJC/LhCngfWXEysIpmEGP0pYkI8aqeOMLCEMKs
	 zkcVrlcSi7vW44n8yJgckHH1TKQiCMl3XTUQllOEF6hkwRTa3/QSeOY+7YxPtb1aAz5uT
	 E3ANm4E6aNPYe396rpxvUmdOnet26nfDLSxGz02vrjUa5ilASrG7TlwDn2WKzut6npUq7
	 glIyekgcaHk0XjZSpvg1Dytrw0NP69QKsYGVjcd9dcqGfrkyir9T1+FCt1m/YOKuEmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103194;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lHsycJuP2o3wqZkYh1Y6foa2wNHI4DJvIgDIZPMlLOc=;
	b=xvIN1ezbLrGu8yQ/GHzHTtUXUTVI8caAzWO8aWqjfwaNBdnFJDr0KqYhQiz00YsaoC95
	 uZM9he6bEjO7tQBD8HTdyxis6nhTYbE7b35WQJDMK/VtZVATjbjy6dzuPgIa4bC1ZnoFo
	 1mPQt55JybZZbjGCUa2fQGLKgmMQUhLqg6pE0O/gA815SZ+nY+XQLgp+M7H7Q8iKKfOpz
	 sTXtshkLjC8DIyBf3549Y9Vov/A2C0yUnbuQvHYWKKP7GyXQFIY2O/HN2lWUMdHna6plS
	 0Payi+CJ2OCwDb9Tuizps5sWdd2PBy5Qk541f9lsuxYeGWoQS4QdTXUduQn0jjjyWkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZGGPtZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26754606A31F;
	Thu, 24 Dec 2026 09:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZGGPtZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2598B1F000D9;
	Thu, 24 Dec 2026 09:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798103194;
	bh=lHsycJuP2o3wqZkYh1Y6foa2wNHI4DJvIgDIZPMlLOc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FZGGPtZZ5cAQ3EofMe16BxxB5JUIXjqY5Pq4OBowfzyVacdNZQCYD8wjuk+M6YIkk
	 yqZNv4JJDZHj4iujrmD20SN02AWjxu31XNbRGRwinfCuY0qpvLjyIrM2tk9tVTpGto
	 4Xx72oMOJRdg8FoG/5p9zQxudY4+USg5faVB9ocgx8Q0UG1Z3czf9n1FRTzCKr1KoI
	 SD/UQDX83EQLH7ZM7DcSdZdccV2V4/OYPkYWQmmzTTqHhxF6/MwjRLh64JduFIOefN
	 fCJgm+uHGFZAQaAxMZ57wU33DjOy4W6jKP8QhaOslEjwR3FCROxeevHDVo489choFJ
	 uAM+mgFjghqZw==
Date: Thu, 24 Dec 2026 10:06:31 +0100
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
Subject: Re: [PATCH v4 02/25] dt-bindings: virtio: mmio: add optional
 power-domains and iommu-ranges
Message-ID: <20261224-secret-barracuda-of-chemistry-1f0843@quoll>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>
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
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>

On Thu, Dec 24, 2026 at 11:27:02AM +0530, Jayant Shekhar wrote:
> Document the optional power domain for accessing VirtIO-MMIO
> registers and the optional IOVA ranges available to devices behind an
> IOMMU.

Does not follow basic rules of new properties - constraints, types, etc.

Please run this through your LLM slop tool first.

Best regards,
Krzysztof

