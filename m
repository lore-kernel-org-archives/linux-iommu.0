Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591853;
	b=47+xYz+LOItfHoITiwCS1KA8CK24ctCV2DK0KnBz/7/+opnyqeHxfMnTLjTzKMxf2Vnv
	 IQXGmycMMDFbay/M72q0YlS6df9NVBSdt2w8R5YeH2+YIOfuvWQYjpJ/dHJf0bibLy8id
	 kUguX1bsmBf1ECkfg5gdpWEF8PH3nvzuBaJUC7GnSRdb80+yncfYT3Qv041KU6AvRmbT3
	 U49HhkFzUjh6Age+yJ629TrRbcKY8naA/Jb4hlc+r11r05OZoIfxYA1DYCXWZot9faeTm
	 ifIFrYS1UCNjn9+mmAGMj3zS0ydDczF0dT+EggmyiNPH8NnAbyeOYcdwIs08V5o9Sgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591853;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=109W+hnh/K+Uc+v3plvvRl1NxRgQZHRETkP3C7sRNnc=;
	b=c48he3NPQBECn5MLYL2IWtrybpruS/E6zvAGfYxWVX3c3qKkqFCGDIXfoisaexSPzvVp
	 Ztg6Vilal/Upw+C8NLa3nJg5qsZKHNcsLWoo5Z8Og1q4AlNBsvZ1Y8NLnvWI2bLSO9oQX
	 u3P+pHgoNiSV1IxaseZADswUdCAO2Hj9cC4bU3TbjBSVGdyBp2j+c7SDg61K/q+Pm7fVS
	 yAMuk3hwR0vK7BqslvUiX5umdC59xLAKHsqc2Rg+yKzdxpqlnLJwHT4gVPP9CRHrlDeZO
	 fRJj1FQJRvqEsp1PAAij3GqbCQRZ7uCvqK1uXsqJfIKgBZs5EaSWQDmIn8yXbL6pFUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTeGxBF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B07606A32E;
	Fri, 18 Dec 2026 11:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTeGxBF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956351F000D9;
	Fri, 18 Dec 2026 11:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591852;
	bh=109W+hnh/K+Uc+v3plvvRl1NxRgQZHRETkP3C7sRNnc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TTeGxBF3Tl/Q1ZtcQapRYxAxn/IfqucuWsxAX311AhrisXGRqlI9KeYJ6ZGfUdmVA
	 Y6gmI56SxAYLrT9RcPt2V/DA58efDAMQGyTUpCAT7L1ZrAp1NOHgUU0PpfZSzKF6qd
	 bSp3NU6ec/zlXgthjl0CweHQrZCZDM9GSip6NnWyZrzS8bfn9PGPE9xNbxpndZNX9E
	 36LyGPMibnkxA2zaVpNVi80Auwjui1rJKIiAyq6AokZ8TJDLpckQOli6JGJ4znOnXC
	 XSkW293zpX3xltuG3Gf0MIRdwhK8mlqiD7WQyd3OdE503loGq+BkaquayLtDqyLu/X
	 HimamLzCUALvQ==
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
Subject: Re: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
From: Sumit Garg <sumit.garg@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
 akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
 sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
 thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
 iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210175209.224169-6-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-6-vdonnefort@google.com>
Date: Fri, 18 Dec 2026 16:33:54 +0530
Message-Id: <179759183488.13118.5897968737301215369.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=901; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=4eJJtElWIAMRkN49ncJRlwtKMemcfJqA3PhLvLaQuFI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVheXOnFEVjj638kiBbsrGAgm2X4cZzTuFAlPF7M1eX
 y8/tJ67o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACZiMIPhn1GFW7XYwgcWk/2X
 Ji3QmHwzb4ZVlSrvuu0vVh4+u2JvZwHD//z32QqJzT+d56wwnrzw3otFf9/1PauaeHd59YHTh1Y
 +EGQBAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> On arm64, when memory is lent to secure world (e.g. via Arm FF-A), fatal
> CPU speculative reads can still occur while it retains a cacheable
> direct mapping. Introduce the "lendable-dma-pool" reserved-memory CMA
> pool to force PTE-level mappings with MEMBLOCK_PTEMAP in a specific
> region instead of having to split the entire direct map to PTE-level.
> 
> Devices may use the pool via "memory-region" or "linux,cma-default":
> 
>   reserved-memory {
>       #address-cells = <0x2>;
>       #size-cells = <0x2>;
>       ranges;
> 
>       linux,cma {
>           compatible = "lendable-dma-pool";
>           reusable;
>           linux,cma-default;
>           size = <0x0 0x4000000>;
>       };
>   };
> 
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
