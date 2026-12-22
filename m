Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904193;
	b=N0ECYNrbgKCl33rKlEoeNOyhurdv9WY2AwH5Yk+yWMqwX6Fjf1W4TIqxgKenSl8+wExv
	 whVuv19XSqv4jVisUUPfCMhVO01fYAXBxHjSuh/n/3CbdfMVhGi85O3zBd365/EnRjGXC
	 WW4ogZf2V+UgmoXnTopWLHuxPcuOseCYCeOGCtqe688TY2arjf4ifyQGFAPXwNaTMVNy+
	 K6RIb+7dTjbZrUoQbnWdhu3/U7YZDuw4o3GKNM/iPSKcNNXgyVQ5IqZGMBK7k0QWVh+nI
	 AYhODi/ra8MXv2VuyUUSzdratBGiCACUm6LpSbNbbBNw3kBnI7lpIKzTpqSSBzgyg0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904193;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=R0nygtMAm/LT5jrOJMuSjaKuLAfCWzxXABbbkfA/xu4=;
	b=oN1tpIsAtT/96CEgqj+d0B/ttK/BsGyuCf9jeYuW75s9KrpNE6qDZ/PelVxZArSPK8+6
	 1iKPzZAM8LS49m/q4fyqIuZYtSqZZu8MdOot41zm261uSA4eIENtMLVbHsAmAfCyYHmbg
	 lTh38rZKufpXP6WpuEIuErzHMO4J5Kzy7ve/GlqG28YDiv5vjiBKAdJEgWUe+TZq6st4O
	 nl81CsBr3qnoG9cKWZpQqHetmPGmYam7Qjis0C//IBe1RlahMzp+5+hS446Q7gXWzgBLJ
	 8USdoFKxDV0XLZCWIDyundf7rAi0nva7BRIXehOB5sijR2LEYpBK1P0zaaBUkL04kNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FurP7Bwz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F1C606A681;
	Tue, 22 Dec 2026 01:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FurP7Bwz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF71F1F000D9;
	Tue, 22 Dec 2026 01:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904193;
	bh=R0nygtMAm/LT5jrOJMuSjaKuLAfCWzxXABbbkfA/xu4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FurP7Bwz96bssb2Rk8kiXPxnrCgtjQ452qqM8gP6dRCMI4moVzDYZ2n6J9Tvdhgvm
	 fU+DV4Pzv853HM11qcYMCCZNmkmCmPYpcYQnysI7whGg+92wFvkTLLh7/GuEofYQ1y
	 cvK4wRRMkK0+e3en/wZcaCbk/73FbU7X+u7PeR/ANWOn0OlW1ty+Gji89U2hSRIsrM
	 oXM+kB7XTE+N0K1v+lxma+MYQ8w+JfU6cW7yd7xnvUSKZViHmp2voIgtkFqjDTVJ1p
	 cEu0ty387MNTqYpEZLCpQBQzXtJMQKmcRMNGsax65oyhAQ4eN+zBSqao8zIKPys2TR
	 vpTR/7jJhWvUg==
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
Subject: Re: [PATCH v9 17/18] iommufd: Add APIs to preserve/unpreserve a
 vfio cdev
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, 
 Pranjal Shrivastava <praan@google.com>, Robin Murphy <robin.murphy@arm.com>, 
 Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
 Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vipin Sharma <vipinsh@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
 Nicolin Chen <nicolinc@nvidia.com>, John Starks <dev@jstarks.net>, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-18-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-18-skhawaja@google.com>
Date: Mon, 21 Dec 2026 20:49:44 -0500
Message-Id: <179790418428.2593083.1167255007949398970.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=463; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=ViT0LkyFb6owdg++iHSwLfV2xT+NKK8Kje4n6zMF2tg=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKdc7JYf3TT449qDzQ0ueCQf7mBmLzLz46/cg1
 /i07go2D46JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynXOwAKCRC7dyhM23N6
 3ulBEADD6i2olMJRX0zAhDmgJq1ZXeGxInnL86sXagyZHtZNIAL1jCm/UdpZs/8zr3gGU2kTHW8
 0eA6tpXeQI3ft+euOwoN2RgJ7YnrfqaPkG5xwwAqaD71UVcb4zjeDU5Nw4TMwc7RDObBmxZH81R
 N9ivPzHJYvCfWeD3WGHSCBb++DOJaurWptuy6jJFyCnyFOQGPcfmUXmrkkvhKmEFs96g657r497
 ATpvdNlq3MorSeL8Jg+EGCQ+FM1DcpEHQ0+E1+ZR6tRm6STrF5YU5S0DQv9dkUttJ+lppLhAA/3
 D0jotePpE9r+x01a0OAQQHSVyl1e3C9KVuItWCqrbswMhSyslRF1CFbJHEEO3qxQf/xQ870yvYw
 tLqG/Sxttrv4ob0HpYkF7W4UmQBRPq4ObqXPx4js4fwOh4ZD8S6k8B8AUo90dNrWZKbp6BTN7u8
 AESORSb01HSMvD8Yjm9UelPKCVws59q27pCv4HeY1Pv35ZPorinPEJxkmtEeP9DZg2LnFpdPIuE
 PTkdszo/3mvsYLl6i7mVS+sOfhoWYKtTJ+dOo35s/S5VP5vcQiKkpm5JCfw53JgeHQCVU1KBFmY
 M3c9GJYWwqHNGeKmASPr2t+feiLapmCJAO+sVKV5fKawPZ6wtuw6tV6kFMAOYoEO+hFlR9+AJae
 2gCOuEoqADGHMhw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 14 Dec 2026 01:16:47 +0000, Samiullah Khawaja <skhawaja@google.com> wrote:
> Add APIs that can be used to preserve and unpreserve a vfio cdev. Use
> the APIs exported by the IOMMU core to preserve/unpreserve device.
> 
> The LUO token of the preserved iommufd is fetched and returned back to
> the caller as that can be used during restore to get the restored
> iommufd.
> 
> [...]

Acked-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

