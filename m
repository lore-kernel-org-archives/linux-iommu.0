Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261523;
	b=JrmkIEfdFTR3a9h9I6iaXddkNmyNe46rQCYMej8YJAmIBmhbvr0JAx84O5vfE4xIYxiJ
	 RoXAMXp+uD+0FHLVPtkP/tQr/7/h3P1091eVoA+y5UjCKXs1Aa5koj2bqUYegGLyKBCRd
	 YOfB/Ah+tLHDX4VnnI1zF+NwsDMESgjDBQ2qKNY5FFe3z3T+T+Kqa2GHcSybPOlWLs+b5
	 9DoCklvTTs8G8Q8l/rQLlPgy8hnScpIXuvQEnuLpexHjtAFISg6Tz5dwFH5Mds3inEC49
	 eKydmHodd5lckNBVZDs2HKuqLGjC3XwVpoz6b3rdImAA8CXRjBG5fBc8d8YBFp44paQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qEH0QwR6f1XgYNKsiulcBJepU68KK0g2Ev8db1+otu0=;
	b=dThyXcLUc/xB+Qdzg4Itmm5O+lbn+cD+XBDhm2IXzIkWgfuXekAfAEz3FyQg/ef2KHbq
	 SBXjqqdyWbTuxrqhgPC+visEm4vcI3oSifvXKF3FCl/xPHo+EjS7cgkNtQXIk8XuVVQFe
	 1HqDy2zWNSET/f+FclXZ3WxY6KlRQUuVpWUQn9vfAwkYYuPcpJcW60zYqWgTi5/4U7sTm
	 LfMm8Q4ogqmne/5xf3Yickkuz3pqO82rbD+WEfv0Gal9LoN0Ol+zFIdFft1TgSCG8T93k
	 t/rE+xIqFVSXdKt1Cc/r9VVaWHnnl8BcD65EnflLRSELD4Tso17nt+hPytNr7QbSY1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ow2UsSv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A524606A339;
	Mon, 14 Dec 2026 15:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ow2UsSv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F0E61F01564;
	Mon, 14 Dec 2026 15:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261523;
	bh=qEH0QwR6f1XgYNKsiulcBJepU68KK0g2Ev8db1+otu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ow2UsSv5Ro8tA2w+1ZhZbzC+w+SdkIN3fuQJVjxl/VB/oLbvTUifSgXDIIq1Vd76J
	 IpZ4NvuXa+MvO1Mg3+uKHaQWjbM5dMvGp2zW6XqvxVCoy7XrGlQaqbB/bwImIvWq11
	 QKLOsHlnkx/8f2Dj5hog9j52e9wKOTWBLsc/EbGQdbtjH7xmb6zhlO96pvWyZg0D6y
	 H8hjsUFA+oaGYoT5wo9wGFrH79ZyRTEygVGbNs7TVMlreKodKO4ZQXDdE76QiM0vvw
	 thRo7ly2KI0JvRToNlHMMkScpi3I9tpQo8jen/AMHb16JUc0GEaT244H1QMtlBrYqP
	 KTCmjYWoJryvw==
From: Will Deacon <will@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add Kaanapali MDSS to the client match table
Date: Mon, 14 Dec 2026 15:17:08 +0000
Message-ID: <179725240836.352824.9360081310826094270.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
References: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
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

On Mon, 23 Nov 2026 00:50:11 +0530, Venkat Yadlapati wrote:
> The display subsystem on Kaanapali scans out the bootloader's splash
> screen through the application SMMU. Use an identity domain for it like
> on the other Qualcomm platforms, so the handover to the display driver
> does not cause faults.
> 
> 

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-qcom: Add Kaanapali MDSS to the client match table
      https://git.kernel.org/iommu/c/b12e46112861

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
