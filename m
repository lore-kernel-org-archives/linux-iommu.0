Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261466;
	b=rSvUGHkXH6FEs0ZWiJ32BJGLEvwoCjGMb+ehPjwRYVmD8T1JUirbC3CrBQO94FKGlkHp
	 QqXEqyf3a2BtaA4ApsyYa7zIQ/MkMaBw2JBAM1FBbEn9mFx8tICfIyIRudVl9jm3pHnb6
	 7d4aoFInD5ot0O82aT/849cQ6xYccLLaqaA7nxsTEupEcOqrdc1ceHnQHi9QV1/8EKD9/
	 MHslp3ul0ly8yDvxMspZPBtKXVKGd5U2Jd0HBDlb0X+jIRjSGe4XleBFSi4R4eh2/S04A
	 WIWJcyHvTFw9+paEmG0Q+wWR3HyRS4rC/sBPoV2tHcqxHD79fK4U9/CUvG+/ZXK0wOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pol1XvnxR0y1d7cSexZMwot37Vl+hGAXRfiCcmafMnk=;
	b=opeHe6x9fyy01f9n6r+wd76r6GcbNJ298dZtAr1Wd36AHK4/SrqgKJv82K/vZcmy4CjT
	 G6PulO0oLV7QVJxiMkNOvQbgHg/4WVuZkRk3x8J1ngm8QY5AyIkeQN7TTGho8I6GBZp84
	 0z6/HlsjaR72WFb73OVwi4/5rHE1IiL4M0Z9puVRqiDj9swEc1mGverGnyKFbhAcWqDze
	 7+sSUaC7tyfOX89ntH75arCPTN5zIHLhMtRn06s0SXkAgLlHp4YZ9KO5Bm/MIpFzVgD8F
	 xMVgBtcK8kq1ST5DFHxR/ZaUCoczsr5KRFvBtLWqVUxk8J2QY2FG324NlTu+cPGdsmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2V77VN4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C276606A339;
	Mon, 14 Dec 2026 15:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2V77VN4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C411F00936;
	Mon, 14 Dec 2026 15:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261466;
	bh=pol1XvnxR0y1d7cSexZMwot37Vl+hGAXRfiCcmafMnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f2V77VN4uG32F+j6wNUGDliTRt2AjwZRuiGPiIO4hJGRB9UNcLMbV/gxXzTlzAO+O
	 hli6/JgC23+r1OLOy2khBRkfWIhYPCHh4deXo4OgWvYLD4BbgGfBQjrdcu1ry+7ZEP
	 B0618CEEisTs+Gg3G2QgXb6mbJLjSsehWN+5vzqdKCv2vA/ZIp0b2hdEEm0OAVsZ3N
	 LojPfXGa2Q0wfIxQ3u0aAibRcXE6SxEKTMPL0N6F9aYlx9qp3uu1Hs5GpSzfsroQK7
	 sYK5IHuMSWSPYgrILZMMuatFrt9NwsrdM7WNmm7acVKbGocXSNJTzwLAQtXyfOlXa9
	 +O7Eqm4Gqup7Q==
From: Will Deacon <will@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] iommu: qcom: Fix the MSM GPU and display with DMA-address based mappings
Date: Mon, 14 Dec 2026 15:16:54 +0000
Message-ID: <179724840402.261879.14394043062782514439.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261031-msm-smmu-identity-v1-0-a2a70580eebd@oss.qualcomm.com>
References: <20261031-msm-smmu-identity-v1-0-a2a70580eebd@oss.qualcomm.com>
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

On Sat, 31 Oct 2026 00:04:56 +0200, Dmitry Baryshkov wrote:
> Rob's drm/msm series [1] writes the addresses dma_map_sgtable() returns
> for the DRM device into the GPU and display page tables, so they have to
> be physical addresses, i.e. the device must not use iommu-dma. On DPU
> platforms that holds, the DRM device has no iommus of its own. On MDP5
> platforms it is the MDP5 device, which ends up with iommu-dma: the GPU
> then fails to start on db410c and sda660 and resets db820c. The last
> two patches give it an identity default domain in qcom_iommu and
> arm-smmu-qcom.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/3] iommu/qcom: Invalidate the TLB in flush_iotlb_all
      https://git.kernel.org/iommu/c/2732dbb43a0c
[2/3] iommu/qcom: Use identity default domains for the MSM GPU and display
      https://git.kernel.org/iommu/c/05a933e6883f
[3/3] iommu/arm-smmu-qcom: Use identity default domains for MDP5
      https://git.kernel.org/iommu/c/cfeb187b4dd5

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
