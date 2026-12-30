Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663526;
	b=MlpMzk7EBKe6bPuBFAIzlYfWuYZMN4tl39FzZRIgHfz81tKDO7QXtRHQyEoNVtEIRfdP
	 BVDIPlsTgxw7NhihABD+BJhOqxFfGSpJkIHV9ntmvRfNm/h/6/DZMba5n/1WmxWdRIHls
	 DXNDMsgoihOei6julZ3Y1HvjNspODuEn1noCuDU8Zm+1VNLt4bV13VPl8UUsYeQzN7Vq3
	 sr9Wm8RUfvZeOXwqz4MybrT84GylhRyIJK+NVRmWY896lLv03PBZanjUPSyz8UN+HOmej
	 93jd3WCrlO+jH7zN96ZTbUZ2lwycmiCbqNglHbUePj/q6U8mJ77atowAQvBJTC6N4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JNyiJ+AuoihuK/ORsbDmrJkRudJjTpAnNL5B8hQ4egA=;
	b=Z5HdtR/L3qgMvJW7G06XdZMhhKEeDmHTZu/4YE7Dm/G+mWqyWcY0xeTKQYKMNLLHnmXW
	 lSg202PpqTHv1RDgTNjLXgK2DwDQ609O18cavMd28Br2+7lw2KseXzGNdpxkaQl+qje7Q
	 9PjfuOJUhJgMjsxNvjMkzYMbu/Mo7NnQQZds26F0pfEHkBI+6ATkxLgT/YlX5Dcjmly6r
	 ztoOjY0ZMA0b6rGC7KXulH0/ymCqfTM1kIBM257vPxSFErYRqOGzy4bsoGAe2XWm+xwVZ
	 SJ+g44xRANLnr23kL6EO+PcQ5PJGvNVYU5C05oxwIoENkvzpTKOcj2NE0ZdVsZczUYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KI/E5GbY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF2B606A688;
	Wed, 30 Dec 2026 20:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KI/E5GbY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5AA81F000DB;
	Wed, 30 Dec 2026 20:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663526;
	bh=JNyiJ+AuoihuK/ORsbDmrJkRudJjTpAnNL5B8hQ4egA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KI/E5GbYn9vgLxwOvZZxEGc0Niq9Hh3pgbg3ZZuNYVZY04TmaPHAw94lL2kiY8vqY
	 x/QgYhlM4XBJHtVWxn19BTZ/wI7QZNwagB94vFCRuaRIiaeQW72EiwV63+a9g7cFWj
	 eTpvWeUlJMGC/5fv2HQ7oxrmuQtIfztTcRDdffoB+Kc9H66mqm2QhJJkbsyEV2AjLh
	 dB5Er6Dl3ZFDLmnWKMfDXSkExJPPRC03po53zKbuzeBdHsNUMYru2njcqWw0SfwV3d
	 UGrIPknkQBzjlH4xw0HU6joIWx41VSsMyxIYKY0+O+aJUt3TfAHjL2ETbA4lQTvxM0
	 OIV/o7qj2QIeQ==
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
Subject: Re: [PATCH 6.18.y] iommu/arm-smmu-v3: Handle ARM erratum for CONT under invalidation with SVA
Date: Wed, 30 Dec 2026 15:44:52 -0500
Message-ID: <2026-12-30-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229223028.15486-1-wanjay@amazon.com>
References: <20261229223028.15486-1-wanjay@amazon.com>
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

On Tue, Dec 29, 2026 at 10:30:28PM +0000, Jay Wang wrote:
> [ Upstream commit 84c6089a365ff5547f9ea30cb407dc5fe3124fd3 ]

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
