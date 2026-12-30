Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663528;
	b=lhI/4Peeg6OKwe39Gtxv1AhnMmSqgEqVWJxnJRZoojmU+N83Vi1QPNc49xDqL1OKVhg8
	 zJoRrZ8Rn2Rz/6nvVKkf+9nJZ0WqOtn2eRMudGthQfqqydQsJhjwUiIJlE+F8b294zuj6
	 jJHiyzB3nK9FK09grFtghNSkifmVKMYoAlyHm/USyMiHm+ZOnvGFTvrRzXvWYO5XClK2I
	 WYFEB0mv0ymZPteToofbl2ZeC8tH3d5rkkaW20cG26d0tZKFeNJcT483hhSXSXXlmr+QO
	 dndEn5WYjc7kkYE0VLXNXrwOJDpeNrjeir7QOloUzwGkytVSgzD59p+M+S0V1WN8uHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663528;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=npJjHGJGoJaLq+jJNc8JALz8GiVxia3arZCyEWts6GY=;
	b=UjlDUuAXa48OPz53GDi62uprOBzbhDzFLw7q8TtVSvKy7yzJXoC27F4izX1ESy9eVppj
	 m20W0FtXZ3sL0sCXY0vmZE3MmT+jRRbT4tbF2GAaVqHdPAlmXkxyOq7pWaxKyhFyXQrco
	 t0efYPleBu45cfjhYvBedVgx6kApD1sb3YaqUOqNcgpGVZJTur8BTR70KdkY0aJj0Eezz
	 KVhbvQiy9EjQ3HCzedbvK0qVR75VySU6RsU71c//mQs2Zfx3MCDM3nphhkk3FBjAjL0vl
	 U2VZGIXT3wsCunLhnzB5/t3+9LaSbjx1jQzYtaGU3rv1AAgGr1QTDET9z220rSZnifA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpGU30cA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6131D606A683;
	Wed, 30 Dec 2026 20:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpGU30cA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75F511F000DA;
	Wed, 30 Dec 2026 20:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663528;
	bh=npJjHGJGoJaLq+jJNc8JALz8GiVxia3arZCyEWts6GY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SpGU30cAfV3MLGj85a83lWVd/DOMhKWIXKGE1ezLvZiweaqx58iJfsft2cMocxiJw
	 v4GAO518Tl0sdZ7LupZNDKP3xHNjOtwYw6aY6+KeVXui162HE68nLFSyARv7SjASMP
	 MtpBTU/TvBGRQLWN3sPL8qtPLGf2WhWGCIVMANu14pZn5fyS+nEO0ozobj8foY/zJO
	 0J/LR3gBulcza4P1uVWlleSoEV671beTGUL8IvcHdpp+NTQeylDOwofjdoWanVoqK4
	 NESoHhNAhyoI0yHzaWx1DqZDudaSeYv0s8jy1B2T1UlGrqxRhYoAtMAamD/IhmcecF
	 o46nFlSzCFhqQ==
From: Sasha Levin <sashal@kernel.org>
To: Jay Wang <wanjay@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Will Deacon <will@kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	Pranjal Shrivastava <praan@google.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.12.y] iommu/arm-smmu-v3: Handle ARM erratum for CONT under invalidation with SVA
Date: Wed, 30 Dec 2026 15:44:53 -0500
Message-ID: <2026-12-30-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229223030.15535-1-wanjay@amazon.com>
References: <20261229223030.15535-1-wanjay@amazon.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 10:30:30PM +0000, Jay Wang wrote:
> [ Upstream commit 84c6089a365ff5547f9ea30cb407dc5fe3124fd3 ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
