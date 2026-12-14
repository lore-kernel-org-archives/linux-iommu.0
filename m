Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261513;
	b=U/7j9jmCRSFzqqhkV4sxyYpEMETT/1cffOp3XT5G23mKKWrwp18eVY0QR9r+6fp7BceL
	 mT/HiqkimfMWgrnZtSvfmgGq6skfQGNxsxTvG42uPntlWeQ+xox5+QZzmgL7GULZONRV+
	 XzuOtROHSGHocXzJYaDQji2fmqvWPuMSBEoNnnZYP/Dem4HqiRH2GB8gk/ARBXDdDcDzS
	 IUViSCxRO3hfdNYxpk+7K8/b941hOR4isJnZErJaHf079j4GD7+p9jUAAAK5DJcJiqRIj
	 QcWi5/HURNs4Q7AcN9WucAM1qo3tv22NnykWxBRqNnZWSbsmf2+O4L2ErGC4yKbJUPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wFlFy+mj3mC0YDtqQLpLogtfE0OQG1UGNKWycgbwRRU=;
	b=ulB4coq5bHl9UE4CVvx0NyGseZmhEeiWeWiWq/rwJ2r3y1YyiAxUv4kKWnhoxa4Ds4Tj
	 /GttHPB5e4Y3+61TbZFuZPXJagNTo8EGatMK8n0fZgQrtbnYmuWtcax4LeKyoOVCp134J
	 O0StKonFErVRmy0NEdzq3UCWZ7aXXmA57t9ZCjM1wsrVEZt5HUx51g3fVMfevirNLuuas
	 MlzEXPKrUeVACpQAX42n72TaQfmqQS1HOOlM4Qu61yadOnHYrOVmCJk3XcRG7PxNsj8XW
	 aMMadIBPtW3SZTomrjqnSzEUjs1xfCqhssIB63hyfLIlNF/ma3q3P83BMxQ33+vJetw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkaio0b+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0AD606A682;
	Mon, 14 Dec 2026 15:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkaio0b+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB5A1F01570;
	Mon, 14 Dec 2026 15:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261513;
	bh=wFlFy+mj3mC0YDtqQLpLogtfE0OQG1UGNKWycgbwRRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mkaio0b+3Izxu5M6R92WE4PTO1WlYU2kJintiHviC0TPhbg/Qc56j1Yy4fUnGj7Xl
	 NW3HnH4ULXO2ZcFIIK7+LT5gRFyQ+a2LHAvTZecIM4p70+l1yrvJ42IBY1y9JaEXhY
	 z7LB1ShUO5NAISjNxH5avpqkIcbCH1DQhnlYt2/40AvMvcsD3oeZxfXD+qVnNk3271
	 Hw9fvKQ2Lg55/cA9OKo/gEKqshQoKYAyyT7wHJBaup1fgJlMqio0HcA0L17YNEcjAk
	 V9t/WJX9mlK8DQRBHE8N8O98Jqou6CFCIqOZs8i4NgKvP//3d0pHw0jCrDS/3qhzm6
	 tGxebUhxfNurg==
From: Will Deacon <will@kernel.org>
To: iommu@lists.linux.dev,
	Rob Clark <robin.clark@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Robin Murphy <robin.murphy@arm.com>
Subject: Re: [PATCH 0/2] iommu/qcom+msm: Use identity domain for display/GPU
Date: Mon, 14 Dec 2026 15:17:05 +0000
Message-ID: <179725181517.344239.3629707910087543482.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029212344.346069-1-robin.clark@oss.qualcomm.com>
References: <20261029212344.346069-1-robin.clark@oss.qualcomm.com>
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

On Thu, 29 Oct 2026 14:23:41 -0700, Rob Clark wrote:
> Similar to what is already done in arm-smmu-qcom, match display and GPU
> compatible strings to pick identity domain type for them.
> 
> So far, we have an "evil twin" domain kicking around after drm/msm
> attaches it's own domain.  Until now, that has been relatively harmless.
> But it becomes a problem with [1] when we start using sg_dma_len()/
> sg_dma_address() for setting up mappings.  Which is required to avoid
> problems with CONFIG_DMABUF_DEBUG (dma_buf_wrap_sg_table()).
> 
> [...]

Argh, this caused me quite some grief as it conflicts with ("iommu/qcom:
Use identity default domains for the MSM GPU and display") by adding the
same stuff in a different part of the file. You even reviewed that one :/

Anyway, I think I untangled it all after running into the build failure.

Applied SMMU change to iommu (arm/smmu/updates), thanks!

[1/2] iommu/qcom: Use identity domain for GPU and display
      https://git.kernel.org/iommu/c/76c5490c99a7

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
