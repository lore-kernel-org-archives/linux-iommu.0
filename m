Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261516;
	b=HUJX07UaPCZ8BpWiMpAq9RQrIH9cGCUE9oATx9h+4UCNZXF1EaWXOp8teOhnpfRFs15w
	 CV5x74Bn2ClIczELZygCHxVXT80cL7nS3iopRFKbGx1Wgaz3f9CES2DL+HvgSEfjy4pl1
	 pq2knBDlNJBRIOGwnoFRp+dFAti/zdPE2WTxp2pWAjAmody7VB2fRZSnUZUj5LVH91U7U
	 57FdSEdCF8dgeFtoeUpP5vMNmRGSvJ5+T05zr9RuuNgrXouaPxP7NMuUwNUG7KZKWVbrr
	 kC20KCul5JChExsaZfzBlCxeKUZyrhuJACxoioTfykB/WuNA6Hlc81/0ej9QYA82WtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/QP+8oK3Sxj8BxFYxyhX8rewZpuP1HdrzKGBQzwKoOk=;
	b=HCac4g/UPTkr4tqI9YcL80dGKNwbfp1RPBpNp2Hzfdm24AyvvUjOhwJ8a9THPZl1ir3X
	 ZGqDJgFgSLwyNPMLEduNGAdJfXE8ewheVYNFuh8cpv8Z9Tk7CznldSmb0LjUXdNqcGPSh
	 jDnrHqugxM5NmUcxri3n1JND0MfJ1O7O8boDVgIuXrqj1iqHCMpAgE1e9DXcoPl1E5H+N
	 wzmkK2uY8XMTDC6okttLLG++yEpKeWAc3f9INC6yc7z408HYZijIC8MfLcsXFUTf/G0Uu
	 jPAq+q/gCiafL+4ToNrPJFxxGfblMCbBTmMyrl+fEkLDiDycFY0/geEtcs4EqUux9Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXEpDTm8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73239606A32D;
	Mon, 14 Dec 2026 15:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXEpDTm8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45171F01572;
	Mon, 14 Dec 2026 15:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261516;
	bh=/QP+8oK3Sxj8BxFYxyhX8rewZpuP1HdrzKGBQzwKoOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GXEpDTm8rIA8Wcam+9FMdBRLDiRNgeMnHk5yRkl8NJ4TqFMHScbVwKbyOVeHH0dUV
	 8xpaJvuSMb9O9FpnAItKk+gNH1bsQMgCEnv3BIEyDbkIPbmtXSJRAFOIKYpZt19uVw
	 /+fRavv+BqyEiyZviGmMAL0yqg7xqgOi3iMoAFmo1h5gPXQSPBSESUva3ygyUWDo/k
	 rXUC8kXpLoUx1GuzEZ9av3j1LYgVNzDNz+EKm4hebQKrXNFMoEEOIDmB3tJWcHG2PO
	 sFryR8ev5W06lYLG2sJK95t8S9wIGN4z/q57zG2V87mm1uQvFfID6AuJltUgc22uTX
	 O98UcaOYdFIcA==
From: Will Deacon <will@kernel.org>
To: joro@8bytes.org,
	robin.clark@oss.qualcomm.com,
	Suyuan Wang <shyckless@gmail.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev,
	robin.murphy@arm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] iommu/qcom: Disable clocks if restoring the secure config fails
Date: Mon, 14 Dec 2026 15:17:06 +0000
Message-ID: <179725200801.347532.18219431619359637869.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261122-qcom-iommu-v1-1-ecb20a28871f@gmail.com>
References: <20261122-qcom-iommu-v1-1-ecb20a28871f@gmail.com>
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

On Sun, 22 Nov 2026 10:11:52 +0000, Suyuan Wang wrote:
> qcom_iommu_resume() enables the clocks and then, for an IOMMU with a
> power domain, calls qcom_scm_restore_sec_cfg(). If that call fails, the
> error is returned but the clocks stay enabled. The PM core then treats
> the device as still suspended, so qcom_iommu_suspend() will not run to
> turn them off.
> 
> Disable the clocks again when qcom_scm_restore_sec_cfg() fails.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/qcom: Disable clocks if restoring the secure config fails
      https://git.kernel.org/iommu/c/6204294be4d6

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
